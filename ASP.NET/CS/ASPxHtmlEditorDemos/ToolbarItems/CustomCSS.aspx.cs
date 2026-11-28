using DevExpress.Web.Demos;
using System;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ToolbarItems_CustomCSS : Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
        }
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                HtmlEditorUtils.SetHtml(this, DemoHtmlEditor, "ToolbarItems/CustomCSS.html");
        }

    }
}
