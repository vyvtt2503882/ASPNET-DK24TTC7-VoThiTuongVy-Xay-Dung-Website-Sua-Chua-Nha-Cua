using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Sevice_rHome.Admin
{
    public partial class ManageServices : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HomeRepairConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "1")
                Response.Redirect("../Login.aspx");

            if (!IsPostBack)
            {
                LoadCategories();
                LoadServices();
            }
        }

        private void LoadCategories()
        {
            DataTable dt = GetData("SELECT * FROM Categories");
            ddlSCats.DataSource = dt;
            ddlSCats.DataTextField = "CategoryName";
            ddlSCats.DataValueField = "CategoryID";
            ddlSCats.DataBind();
        }

        private void LoadServices()
        {
            string sql = "SELECT s.*, c.CategoryName FROM Services s JOIN Categories c ON s.CategoryID = c.CategoryID ORDER BY s.ServiceID DESC";
            gvServices.DataSource = GetData(sql);
            gvServices.DataBind();
        }

        // THÊM MỚI
        protected void btnAddService_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "INSERT INTO Services (ServiceName, CategoryID, Price, Unit) VALUES (@N, @C, @P, N'Lần')";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@N", txtSName.Text.Trim());
                cmd.Parameters.AddWithValue("@C", ddlSCats.SelectedValue);
                cmd.Parameters.AddWithValue("@P", txtSPrice.Text.Trim());
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            txtSName.Text = ""; txtSPrice.Text = "";
            LoadServices();
        }

        // BẮT ĐẦU SỬA
        protected void gvServices_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvServices.EditIndex = e.NewEditIndex;
            LoadServices();

            // Load lại danh sách Categories vào Dropdown của dòng đang sửa
            GridViewRow row = gvServices.Rows[e.NewEditIndex];
            DropDownList ddl = (DropDownList)row.FindControl("ddlEditCat");
            if (ddl != null)
            {
                DataTable dt = GetData("SELECT * FROM Categories");
                ddl.DataSource = dt;
                ddl.DataTextField = "CategoryName";
                ddl.DataValueField = "CategoryID";
                ddl.DataBind();

                // Chọn giá trị cũ của dịch vụ
                string currentCatName = ((DataTable)gvServices.DataSource).Rows[e.NewEditIndex]["CategoryID"].ToString();
                ddl.SelectedValue = currentCatName;
            }
        }

        protected void gvServices_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvServices.EditIndex = -1;
            LoadServices();
        }

        // CẬP NHẬT
        protected void gvServices_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int sID = Convert.ToInt32(gvServices.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvServices.Rows[e.RowIndex];

            string name = ((TextBox)row.FindControl("txtEditName")).Text;
            string price = ((TextBox)row.FindControl("txtEditPrice")).Text;
            string catID = ((DropDownList)row.FindControl("ddlEditCat")).SelectedValue;

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "UPDATE Services SET ServiceName=@N, Price=@P, CategoryID=@C WHERE ServiceID=@ID";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@N", name);
                cmd.Parameters.AddWithValue("@P", price);
                cmd.Parameters.AddWithValue("@C", catID);
                cmd.Parameters.AddWithValue("@ID", sID);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            gvServices.EditIndex = -1;
            LoadServices();
        }

        // XÓA
        protected void gvServices_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int sID = Convert.ToInt32(gvServices.DataKeys[e.RowIndex].Value);
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Services WHERE ServiceID = @ID", conn);
                cmd.Parameters.AddWithValue("@ID", sID);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            LoadServices();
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