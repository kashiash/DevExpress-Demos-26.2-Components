using System;
using System.IO;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Spreadsheet_WorksheetFreezePanes : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            SpreadsheetDemoUtils.HideAllTabsExceptHomeAndView(SpreadsheetFreezePanes);

            if(!Page.IsPostBack) 
                SpreadsheetFreezePanes.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\EmployeeInformation.xlsx"));
        }
    }
}
