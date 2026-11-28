using System;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class Features_FullScreenModeStandardUI : System.Web.UI.Page {

        protected void Page_PreInit(object sender, EventArgs e) {
            DevExpress.Web.Demos.Utils.ResetThemeParameters();
        }

        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                HtmlEditorUtils.SetHtml(this, DemoHtmlEditor, "Features/FullScreenModeContent.html");
        }
    }
}
