using System;
using System.IO;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Spreadsheet_WorksheetPrinting : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            SpreadsheetDemoUtils.HideAllTabsExceptFileAndPageLayout(SpreadsheetPrinting);

            if(!Page.IsPostBack)
                SpreadsheetPrinting.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\TrendlineAnalysis_template.xlsx"));
        }
    }
}
