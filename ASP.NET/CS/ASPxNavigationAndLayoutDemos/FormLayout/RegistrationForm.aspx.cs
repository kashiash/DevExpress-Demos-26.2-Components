using System;
using System.Web.UI;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class FormLayout_RegistrationForm : Page {
        protected void Page_Load(object sender, EventArgs e) {
            if (IsPostBack && captcha.IsValid && ASPxEdit.ValidateEditorsInContainer(this))
                Page.ClientScript.RegisterStartupScript(this.GetType(), "alert",
                        @"<script type=""text/javascript"">setTimeout(()=>{alert('You have successfully registered')},0);</script>");
        }
    }
}
