using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Editors_Validation : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            string formAction = "~/Editors/Validation.aspx";
            ButtonOK.PostBackUrl = formAction + "#validation";
            OKButton.PostBackUrl = formAction + "#custom-validation";
        }
    }
}
