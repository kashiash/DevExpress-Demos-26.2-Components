using System;
using System.IO;
using System.Web.UI;
using DevExpress.Web.Demos;
using DevExpress.Web.Demos.Bootstrap;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Spreadsheet_Overview : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            var browsingFolder = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet", "DocumentBrowsing");
            if(!IsPostBack) {
                SpreadsheetOverview.WorkDirectory = browsingFolder;
                SpreadsheetOverview.SettingsDocumentSelector.UploadSettings.Enabled = !Utils.IsSiteMode;
                SpreadsheetOverview.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\DocumentBrowsing\\BreakevenAnalysis.xlsx"));
            }
            if(SpreadsheetOverview.WorkDirectory != browsingFolder)
                DirectoryManagmentUtils.AssertTimeout();
        }
    }
}
