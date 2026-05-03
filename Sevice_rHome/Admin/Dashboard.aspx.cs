using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Sevice_rHome.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HomeRepairConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Bảo mật: Nếu chưa đăng nhập hoặc không phải Admin thì đá ra ngoài
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "1")
                Response.Redirect("../Login.aspx");

            if (!IsPostBack)
            {
                lblAdminName.Text = Session["FullName"].ToString();
                LoadStatistics();
            }
        }

        private void LoadStatistics()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                conn.Open();
                litBookings.Text = ExecuteScalar(conn, "SELECT COUNT(*) FROM Bookings");
                litServices.Text = ExecuteScalar(conn, "SELECT COUNT(*) FROM Services");
                litStaff.Text = ExecuteScalar(conn, "SELECT COUNT(*) FROM Users WHERE RoleID = 2");
                litCats.Text = ExecuteScalar(conn, "SELECT COUNT(*) FROM Categories");
            }
        }

        private string ExecuteScalar(SqlConnection conn, string sql)
        {
            SqlCommand cmd = new SqlCommand(sql, conn);
            return cmd.ExecuteScalar().ToString();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("../Login.aspx");
        }
    }
}