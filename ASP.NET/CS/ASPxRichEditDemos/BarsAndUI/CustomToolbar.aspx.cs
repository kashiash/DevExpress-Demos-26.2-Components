using DevExpress.Web.Demos;
using System;
using System.IO;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class BarsAndUI_CustomToolbar : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Example.rtf"));
            DemoToolbar.AutoSeparators = DevExpress.Web.AutoSeparatorMode.None;
        }
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
    }
}
