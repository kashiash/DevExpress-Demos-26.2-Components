using System;
using System.IO;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Spreadsheet_WorksheetProtection : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            SpreadsheetDemoUtils.HideFileTab(SpreadsheetProtection);

            if(!Page.IsPostBack)
                SpreadsheetProtection.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\Protection.xlsx"));
        }
    }
}
