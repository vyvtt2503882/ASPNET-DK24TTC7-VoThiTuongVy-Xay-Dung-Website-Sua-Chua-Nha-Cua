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
    public partial class AllServices : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HomeRepairConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadAllServices();
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "SELECT * FROM Categories";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                cblCategories.DataSource = dt;
                cblCategories.DataTextField = "CategoryName";
                cblCategories.DataValueField = "CategoryID";
                cblCategories.DataBind();
            }
        }

        private void LoadAllServices(string keyword = "", List<string> categoryIds = null)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "SELECT s.*, c.CategoryName FROM Services s INNER JOIN Categories c ON s.CategoryID = c.CategoryID WHERE 1=1";
                SqlCommand cmd = new SqlCommand();

                if (!string.IsNullOrEmpty(keyword))
                {
                    sql += " AND s.ServiceName LIKE @keyword";
                    cmd.Parameters.AddWithValue("@keyword", "%" + keyword + "%");
                }

                if (categoryIds != null && categoryIds.Count > 0)
                {
                    string ids = string.Join(",", categoryIds);
                    sql += " AND s.CategoryID IN (" + ids + ")";
                }

                cmd.CommandText = sql;
                cmd.Connection = conn;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptAllServices.DataSource = dt;
                rptAllServices.DataBind();
                pnlNoData.Visible = (dt.Rows.Count == 0);
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            DoFilter();
        }

        protected void Filter_Changed(object sender, EventArgs e)
        {
            DoFilter();
        }

        private void DoFilter()
        {
            string keyword = txtSearch.Text.Trim();
            List<string> selectedCats = new List<string>();
            foreach (ListItem item in cblCategories.Items)
            {
                if (item.Selected) selectedCats.Add(item.Value);
            }
            LoadAllServices(keyword, selectedCats);
        }
    }
}