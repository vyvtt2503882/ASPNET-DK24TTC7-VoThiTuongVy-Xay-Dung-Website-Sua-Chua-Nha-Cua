using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sevice_rHome
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            // Logic xử lý gửi email hoặc lưu vào DB
            string script = "alert('Cảm ơn bạn! Tường Vy đã nhận được thông tin và sẽ phản hồi sớm nhất.'); window.location='Index.aspx';";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
        }
    }
}