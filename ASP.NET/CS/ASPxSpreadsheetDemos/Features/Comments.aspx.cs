using System;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Spreadsheet;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Features_Comments: OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            if(!Page.IsPostBack) {
                var filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Comments.xlsx");
                Spreadsheet.Open(filePath);
            }
            SpreadsheetDemoUtils.HideAllTabsExceptReview(Spreadsheet);
        }
    }
}
