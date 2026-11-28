using System;
using DevExpress.Web.Demos;
using System.IO;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class RichEditDemoContextMenuCustomization : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            chbShowContextMenu.Theme = DemoHelper.Instance.Theme;
            chbShowDefaultItems.Theme = DemoHelper.Instance.Theme;
            if(!IsPostBack)
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"ContextMenu.docx"));
        }
        protected void DemoRichEdit_PreRender(object sender, EventArgs e) {
            DemoRichEdit.Focus();
        }
        protected void Page_Init(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(DemoRichEdit);
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
    }
}
