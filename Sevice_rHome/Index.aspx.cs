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
    public partial class Index : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HomeRepairConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadServices();
            }
        }

        private void LoadServices()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "SELECT s.*, c.CategoryName FROM Services s INNER JOIN Categories c ON s.CategoryID = c.CategoryID";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                try
                {
                    da.Fill(dt);
                    rptServices.DataSource = dt;
                    rptServices.DataBind();
                }
                catch (Exception)
                {
                }
            }
        }
    }
}