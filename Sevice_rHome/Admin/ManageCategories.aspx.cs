using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Sevice_rHome.Admin
{
    public partial class ManageCategories : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HomeRepairConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Kiểm tra quyền Admin
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "1")
                Response.Redirect("../Login.aspx");

            if (!IsPostBack)
            {
                LoadCategories();
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Categories ORDER BY CategoryID DESC", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvCategories.DataSource = dt;
                gvCategories.DataBind();
            }
        }

        // THÊM MỚI
        protected void btnAddCat_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtCatName.Text.Trim()))
            {
                ExecuteSQL("INSERT INTO Categories (CategoryName) VALUES (N'" + txtCatName.Text.Trim().Replace("'", "''") + "')");
                txtCatName.Text = "";
                LoadCategories();
            }
        }

        // BẮT ĐẦU SỬA
        protected void gvCategories_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvCategories.EditIndex = e.NewEditIndex;
            LoadCategories();
        }

        // HỦY SỬA
        protected void gvCategories_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvCategories.EditIndex = -1;
            LoadCategories();
        }

        // CẬP NHẬT
        protected void gvCategories_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int catID = Convert.ToInt32(gvCategories.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvCategories.Rows[e.RowIndex];
            string newName = ((TextBox)row.FindControl("txtEditCatName")).Text.Trim();

            if (!string.IsNullOrEmpty(newName))
            {
                ExecuteSQL("UPDATE Categories SET CategoryName = N'" + newName.Replace("'", "''") + "' WHERE CategoryID = " + catID);
                gvCategories.EditIndex = -1;
                LoadCategories();
            }
        }

        // XÓA
        protected void gvCategories_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int catID = Convert.ToInt32(gvCategories.DataKeys[e.RowIndex].Value);
            try
            {
                ExecuteSQL("DELETE FROM Categories WHERE CategoryID = " + catID);
                LoadCategories();
            }
            catch (Exception)
            {
                // Thông báo nếu danh mục có khóa ngoại (đang chứa dịch vụ)
                Response.Write("<script>alert('Không thể xóa! Danh mục này đang chứa các dịch vụ. Hãy xóa hoặc chuyển dịch vụ trước.');</script>");
            }
        }

        // HÀM DÙNG CHUNG
        private void ExecuteSQL(string sql)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                SqlCommand cmd = new SqlCommand(sql, conn);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}