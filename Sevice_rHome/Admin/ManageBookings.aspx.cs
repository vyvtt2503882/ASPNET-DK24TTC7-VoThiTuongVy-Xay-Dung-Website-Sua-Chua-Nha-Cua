using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Sevice_rHome.Admin
{
    public partial class ManageBookings : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HomeRepairConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) Response.Redirect("../Login.aspx");
            if (!IsPostBack)
            {
                LoadBookings();
            }
        }

        private void LoadBookings()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // Query lấy đơn hàng kèm tên khách và tên thợ (dùng LEFT JOIN để lấy thợ nếu đã giao)
                string sql = @"SELECT b.BookingID, u1.FullName as CustomerName, u1.PhoneNumber, 
                             s.ServiceName, b.ScheduledDate, st.StatusName, 
                             ISNULL(u2.FullName, '') as EmployeeName
                             FROM Bookings b
                             JOIN Users u1 ON b.CustomerID = u1.UserID
                             LEFT JOIN Users u2 ON b.EmployeeID = u2.UserID
                             JOIN BookingDetails bd ON b.BookingID = bd.BookingID
                             JOIN Services s ON bd.ServiceID = s.ServiceID
                             JOIN Statuses st ON b.StatusID = st.StatusID
                             ORDER BY b.BookingID DESC";

                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvBookings.DataSource = dt;
                gvBookings.DataBind();

                // Sau khi bind xong Grid, đổ danh sách thợ vào DropDownList
                LoadStaffToGrid();
            }
        }

        private void LoadStaffToGrid()
        {
            DataTable dtStaff = GetData("SELECT UserID, FullName FROM Users WHERE RoleID = 2");
            foreach (GridViewRow row in gvBookings.Rows)
            {
                DropDownList ddl = (DropDownList)row.FindControl("ddlStaff");
                if (ddl != null)
                {
                    ddl.DataSource = dtStaff;
                    ddl.DataTextField = "FullName";
                    ddl.DataValueField = "UserID";
                    ddl.DataBind();
                    ddl.Items.Insert(0, new ListItem("-- Chọn thợ --", "0"));
                }
            }
        }

        protected void gvBookings_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Assign")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                int bookingId = Convert.ToInt32(gvBookings.DataKeys[index].Value);
                DropDownList ddl = (DropDownList)gvBookings.Rows[index].FindControl("ddlStaff");

                if (ddl.SelectedValue != "0")
                {
                    UpdateBooking(bookingId, int.Parse(ddl.SelectedValue));
                    LoadBookings();
                }
            }
        }

        private void UpdateBooking(int bid, int eid)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // StatusID = 2 là "Đã phân công"
                string sql = "UPDATE Bookings SET EmployeeID = @EID, StatusID = 2 WHERE BookingID = @BID";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@EID", eid);
                cmd.Parameters.AddWithValue("@BID", bid);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private DataTable GetData(string sql)
        {
            SqlDataAdapter da = new SqlDataAdapter(sql, strConn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

        protected string GetStatusClass(string s)
        {
            if (s == "Chờ xác nhận") return "bg-secondary text-white";
            if (s == "Đã phân công") return "bg-primary text-white";
            if (s == "Đang xử lý") return "bg-warning text-dark";
            return "bg-success text-white";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("../Login.aspx");
        }
    }
}