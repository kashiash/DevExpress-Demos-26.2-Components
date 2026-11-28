using System;
using System.IO;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Spreadsheet_SortingAndAutoFilter : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            SpreadsheetDemoUtils.HideFileTab(SpreadsheetSortingAndAutoFilter);
            SpreadsheetDemoUtils.HideFormulasTab(SpreadsheetSortingAndAutoFilter);
            SpreadsheetDemoUtils.HidePageLayoutTab(SpreadsheetSortingAndAutoFilter);

            if(!Page.IsPostBack)
                SpreadsheetSortingAndAutoFilter.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\AutoFilter.xlsx"));
        }
    }
}
