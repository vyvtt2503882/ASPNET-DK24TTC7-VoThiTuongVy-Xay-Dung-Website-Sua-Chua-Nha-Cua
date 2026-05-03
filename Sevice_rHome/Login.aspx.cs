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
    public partial class Login : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HomeRepairConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string account = txtAccount.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(account) || string.IsNullOrEmpty(password))
            {
                ShowError("Vui lòng nhập đầy đủ thông tin.");
                return;
            }

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // Truy vấn tìm User theo Email hoặc SĐT và mật khẩu
                string sql = @"SELECT UserID, FullName, RoleID FROM Users 
                             WHERE (Email = @acc OR PhoneNumber = @acc) AND PasswordHash = @pass";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@acc", account);
                cmd.Parameters.AddWithValue("@pass", password);

                try
                {
                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        // Lưu thông tin vào Session
                        Session["UserID"] = dr["UserID"].ToString();
                        Session["FullName"] = dr["FullName"].ToString();
                        Session["RoleID"] = dr["RoleID"].ToString();

                        int role = Convert.ToInt32(dr["RoleID"]);

                        // Phân hướng trang sau khi đăng nhập
                        if (role == 1) // Admin
                            Response.Redirect("Admin/Dashboard.aspx");
                        else if (role == 2) // Nhân viên
                            Response.Redirect("Employee/MyWork.aspx");
                        else // Khách hàng
                            Response.Redirect("Index.aspx");
                    }
                    else
                    {
                        ShowError("Tài khoản hoặc mật khẩu không chính xác.");
                    }
                }
                catch (Exception ex)
                {
                    ShowError("Lỗi hệ thống: " + ex.Message);
                }
            }
        }

        private void ShowError(string msg)
        {
            lblMessage.Text = msg;
            lblMessage.Visible = true;
        }
    }
}