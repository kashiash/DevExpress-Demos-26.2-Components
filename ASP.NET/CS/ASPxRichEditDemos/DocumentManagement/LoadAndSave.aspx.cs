using DevExpress.Web.Demos;
using System;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class RichEditDemoLoadAndSave : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                DemoRichEdit.WorkDirectory = DirectoryManagmentUtils.DocumentBrowsingFolderPath;
                DemoRichEdit.SettingsDocumentSelector.UploadSettings.Enabled = !Utils.IsSiteMode;
            }
            if(DemoRichEdit.WorkDirectory != DirectoryManagmentUtils.DocumentBrowsingFolderPath)
                DirectoryManagmentUtils.AssertTimeout();
        }
        protected void DemoRichEdit_PreRender(object sender, EventArgs e) {
            DemoRichEdit.Focus();
        }
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
    }
}
