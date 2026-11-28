using System;
using System.IO;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class API_CustomInplaceEditor : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            SpreadsheetDemoUtils.HideFileTab(Spreadsheet);

            if(!Page.IsPostBack) {
                var filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "CarRepairTracker.xlsx");
                Spreadsheet.Open(filePath);
            }
        }
    }
}
