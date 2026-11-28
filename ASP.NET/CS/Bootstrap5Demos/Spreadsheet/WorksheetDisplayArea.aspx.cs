using System;
using System.IO;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Spreadsheet_WorksheetDisplayArea : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            SpreadsheetDemoUtils.HideAllTabsExceptHomeAndFormulas(SpreadsheetDisplayArea);

            if(!Page.IsPostBack)
                SpreadsheetDisplayArea.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\WorksheetDisplayArea.xlsx"));
        }
    }
}
