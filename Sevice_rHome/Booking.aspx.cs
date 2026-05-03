using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Sevice_rHome
{
    public partial class Booking : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HomeRepairConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string serviceId = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(serviceId))
                {
                    LoadServiceSummary(serviceId);
                    txtDate.Text = DateTime.Now.AddDays(1).ToString("yyyy-MM-dd");
                }
                else
                {
                    Response.Redirect("Index.aspx");
                }
            }
        }

        private void LoadServiceSummary(string id)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "SELECT s.*, c.CategoryName FROM Services s INNER JOIN Categories c ON s.CategoryID = c.CategoryID WHERE s.ServiceID = @ID";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@ID", id);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                try
                {
                    da.Fill(dt);
                    rptServiceSummary.DataSource = dt;
                    rptServiceSummary.DataBind();
                }
                catch (Exception) { }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string serviceId = Request.QueryString["id"];
            string name = txtFullName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string address = txtAddress.Text.Trim();
            string date = txtDate.Text;
            string note = txtNote.Text.Trim();

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                try
                {
                    conn.Open();

                    // 1. Tạo User tạm cho khách hàng (Nếu chưa có Login)
                    string sqlUser = "INSERT INTO Users (FullName, PhoneNumber, RoleID, PasswordHash) OUTPUT INSERTED.UserID VALUES (@Name, @Phone, 3, 'temp_pass')";
                    SqlCommand cmdUser = new SqlCommand(sqlUser, conn);
                    cmdUser.Parameters.AddWithValue("@Name", name);
                    cmdUser.Parameters.AddWithValue("@Phone", phone);
                    int newUserId = (int)cmdUser.ExecuteScalar();

                    // 2. Tạo bản ghi Bookings (StatusID = 1 là 'Chờ xác nhận')
                    string sqlBooking = "INSERT INTO Bookings (CustomerID, ScheduledDate, AddressRepair, Note, StatusID) OUTPUT INSERTED.BookingID VALUES (@UID, @SDate, @Addr, @Note, 1)";
                    SqlCommand cmdBooking = new SqlCommand(sqlBooking, conn);
                    cmdBooking.Parameters.AddWithValue("@UID", newUserId);
                    cmdBooking.Parameters.AddWithValue("@SDate", date);
                    cmdBooking.Parameters.AddWithValue("@Addr", address);
                    cmdBooking.Parameters.AddWithValue("@Note", note);
                    int newBookingId = (int)cmdBooking.ExecuteScalar();

                    // 3. Thêm vào BookingDetails
                    string sqlDetail = "INSERT INTO BookingDetails (BookingID, ServiceID, Quantity) VALUES (@BID, @SID, 1)";
                    SqlCommand cmdDetail = new SqlCommand(sqlDetail, conn);
                    cmdDetail.Parameters.AddWithValue("@BID", newBookingId);
                    cmdDetail.Parameters.AddWithValue("@SID", serviceId);
                    cmdDetail.ExecuteNonQuery();

                    Response.Write("<script>alert('Đặt lịch thành công! Tường Vy sẽ liên hệ bạn sớm nhất.'); window.location='Index.aspx';</script>");
                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('Lỗi: " + ex.Message + "');</script>");
                }
            }
        }
    }
}