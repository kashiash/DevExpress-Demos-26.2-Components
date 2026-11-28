using System;
using System.IO;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class SampleDocuments_LoanAmortizationSchedule : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
    		DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            SpreadsheetDemoUtils.HideFileTab(Spreadsheet);
            if(!IsPostBack) {
                var filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"SampleDocuments\\LoanAmortizationSchedule.xlsx");
                Spreadsheet.Open(filePath);
            }
        }
    }
}
