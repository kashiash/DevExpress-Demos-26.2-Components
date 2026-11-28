using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Editors_Overview : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            MultiView.ActiveViewIndex = Request.QueryString["ShowLogin"] == "true" ? 1 : 0;
        }
    }
}
