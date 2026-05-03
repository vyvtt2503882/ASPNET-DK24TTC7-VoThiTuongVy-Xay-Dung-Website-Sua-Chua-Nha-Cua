using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Sevice_rHome.Admin
{
    public partial class ManageUsers : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HomeRepairConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "1")
                Response.Redirect("../Login.aspx");

            if (!IsPostBack)
            {
                LoadRoles();
                LoadUsers();
            }
        }

        private void LoadRoles()
        {
            DataTable dt = GetData("SELECT * FROM Roles");
            ddlRoles.DataSource = dt;
            ddlRoles.DataTextField = "RoleName";
            ddlRoles.DataValueField = "RoleID";
            ddlRoles.DataBind();
        }

        private void LoadUsers()
        {
            string sql = "SELECT u.*, r.RoleName FROM Users u JOIN Roles r ON u.RoleID = r.RoleID ORDER BY u.UserID DESC";
            gvUsers.DataSource = GetData(sql);
            gvUsers.DataBind();
        }

        // ĐÂY LÀ HÀM GIẢI QUYẾT LỖI CS1061 CỦA BẠN
        protected void btnAddUser_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtFullName.Text) || string.IsNullOrEmpty(txtPhone.Text)) return;

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "INSERT INTO Users (FullName, PhoneNumber, RoleID, PasswordHash) VALUES (@N, @P, @R, @Pass)";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@N", txtFullName.Text.Trim());
                cmd.Parameters.AddWithValue("@P", txtPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@R", ddlRoles.SelectedValue);
                cmd.Parameters.AddWithValue("@Pass", txtPass.Text.Trim());
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            txtFullName.Text = ""; txtPhone.Text = ""; txtPass.Text = "";
            LoadUsers();
        }

        protected void gvUsers_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvUsers.EditIndex = e.NewEditIndex;
            LoadUsers();

            GridViewRow row = gvUsers.Rows[e.NewEditIndex];
            DropDownList ddl = (DropDownList)row.FindControl("ddlEditRole");
            if (ddl != null)
            {
                DataTable dt = GetData("SELECT * FROM Roles");
                ddl.DataSource = dt;
                ddl.DataTextField = "RoleName";
                ddl.DataValueField = "RoleID";
                ddl.DataBind();
                string currentRoleID = ((DataTable)gvUsers.DataSource).Rows[e.NewEditIndex]["RoleID"].ToString();
                ddl.SelectedValue = currentRoleID;
            }
        }

        protected void gvUsers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvUsers.EditIndex = -1;
            LoadUsers();
        }

        protected void gvUsers_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int uID = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvUsers.Rows[e.RowIndex];
            string name = ((TextBox)row.FindControl("txtEditName")).Text.Trim();
            string phone = ((TextBox)row.FindControl("txtEditPhone")).Text.Trim();
            string roleID = ((DropDownList)row.FindControl("ddlEditRole")).SelectedValue;

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                SqlCommand cmd = new SqlCommand("UPDATE Users SET FullName=@N, PhoneNumber=@P, RoleID=@R WHERE UserID=@ID", conn);
                cmd.Parameters.AddWithValue("@N", name);
                cmd.Parameters.AddWithValue("@P", phone);
                cmd.Parameters.AddWithValue("@R", roleID);
                cmd.Parameters.AddWithValue("@ID", uID);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            gvUsers.EditIndex = -1;
            LoadUsers();
        }

        protected void gvUsers_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int uID = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Users WHERE UserID = @ID", conn);
                cmd.Parameters.AddWithValue("@ID", uID);
                conn.Open();
                try { cmd.ExecuteNonQuery(); LoadUsers(); }
                catch { Response.Write("<script>alert('Lỗi! Tài khoản này đang có dữ liệu liên quan.');</script>"); }
            }
        }

        private DataTable GetData(string sql)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }
    }
}