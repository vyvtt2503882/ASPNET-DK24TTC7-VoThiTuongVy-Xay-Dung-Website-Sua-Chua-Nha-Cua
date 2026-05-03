using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Sevice_rHome.Employee
{
    public partial class MyWork : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HomeRepairConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Kiểm tra: Phải đăng nhập và phải có RoleID = 2 (Nhân viên)
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "2")
            {
                Response.Redirect("../Login.aspx");
            }

            if (!IsPostBack)
            {
                lblStaffName.Text = Session["FullName"].ToString();
                LoadMyJobs();
            }
        }

        private void LoadMyJobs()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // Chỉ lấy công việc mà EmployeeID khớp với người đang đăng nhập
                string sql = @"SELECT b.BookingID, u.FullName as CustomerName, u.PhoneNumber, 
                             s.ServiceName, b.ScheduledDate, b.AddressRepair, st.StatusName
                             FROM Bookings b
                             JOIN Users u ON b.CustomerID = u.UserID
                             JOIN BookingDetails bd ON b.BookingID = bd.BookingID
                             JOIN Services s ON bd.ServiceID = s.ServiceID
                             JOIN Statuses st ON b.StatusID = st.StatusID
                             WHERE b.EmployeeID = @EmpID
                             ORDER BY b.StatusID ASC, b.ScheduledDate ASC";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@EmpID", Session["UserID"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvMyJobs.DataSource = dt;
                gvMyJobs.DataBind();
            }
        }

        protected void gvMyJobs_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int bookingId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "StartWork")
            {
                UpdateJobStatus(bookingId, 3); // Chuyển sang StatusID = 3: Đang xử lý
            }
            else if (e.CommandName == "FinishWork")
            {
                UpdateJobStatus(bookingId, 4); // Chuyển sang StatusID = 4: Hoàn thành
            }

            LoadMyJobs();
        }

        private void UpdateJobStatus(int bId, int sId)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "UPDATE Bookings SET StatusID = @SID WHERE BookingID = @BID";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@SID", sId);
                cmd.Parameters.AddWithValue("@BID", bId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadMyJobs();
        }

        protected string GetStatusClass(string status)
        {
            switch (status)
            {
                case "Đã phân công": return "bg-assigned";
                case "Đang xử lý": return "bg-doing";
                case "Hoàn thành": return "bg-done";
                default: return "bg-light text-dark";
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("../Login.aspx");
        }
    }
}