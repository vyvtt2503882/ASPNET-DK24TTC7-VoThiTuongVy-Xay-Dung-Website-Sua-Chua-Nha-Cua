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
    public partial class ServiceDetails : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HomeRepairConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string serviceId = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(serviceId))
                {
                    LoadServiceDetail(serviceId);
                }
                else
                {
                    Response.Redirect("Index.aspx");
                }
            }
        }

        private void LoadServiceDetail(string id)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = @"SELECT s.*, c.CategoryName 
                             FROM Services s 
                             INNER JOIN Categories c ON s.CategoryID = c.CategoryID 
                             WHERE s.ServiceID = @ID";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@ID", id);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                try
                {
                    da.Fill(dt);
                    if (dt.Rows.Count > 0)
                    {
                        fvServiceDetail.DataSource = dt;
                        fvServiceDetail.DataBind();
                    }
                    else
                    {
                        Response.Redirect("Index.aspx");
                    }
                }
                catch (Exception)
                {
                    Response.Redirect("Index.aspx");
                }
            }
        }
    }
}