using DevExpress.Web.Demos;
using System;
using System.IO;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class API_ClientSideEvents : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack)
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Hyperlinks.rtf"));
        }
        protected void Page_Init(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(DemoRichEdit);
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
    }
}
