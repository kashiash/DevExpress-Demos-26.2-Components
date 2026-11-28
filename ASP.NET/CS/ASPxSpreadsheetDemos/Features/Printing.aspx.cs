using System;
using System.IO;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Features_Printing : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
    		DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            if(!IsPostBack) {
                SpreadsheetDemoUtils.HideAllTabsExceptFileAndPageLayout(Spreadsheet);
                var filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "TrendlineAnalysis_template.xlsx");
                Spreadsheet.Open(filePath);
            }
        }
    }
}
