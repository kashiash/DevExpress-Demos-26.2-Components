using System;
using System.IO;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Spreadsheet_DataValidation : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            SpreadsheetDemoUtils.HideFileTab(SpreadsheetDataValidation);
            SpreadsheetDemoUtils.HideFormulasTab(SpreadsheetDataValidation);
            SpreadsheetDemoUtils.HidePageLayoutTab(SpreadsheetDataValidation);

            if(!Page.IsPostBack) 
                SpreadsheetDataValidation.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\DataValidation.xlsx"));
        }
    }
}
