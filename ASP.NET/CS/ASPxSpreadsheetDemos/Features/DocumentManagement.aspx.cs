using System;
using System.IO;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Features_DocumentManagement : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            if (!IsPostBack) {
                Spreadsheet.WorkDirectory = DirectoryManagmentUtils.DocumentBrowsingFolderPath;
                Spreadsheet.SettingsDocumentSelector.UploadSettings.Enabled = !Utils.IsSiteMode;
                var filePath = Path.Combine(Spreadsheet.WorkDirectory, "BreakevenAnalysis.xlsx");
                Spreadsheet.Open(filePath);
            }
            if (Spreadsheet.WorkDirectory != DirectoryManagmentUtils.DocumentBrowsingFolderPath)
                DirectoryManagmentUtils.AssertTimeout();
        }
    }
}
