using System;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Features_WorksheetDisplayArea : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
    		DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            if(!Page.IsPostBack) {
                SpreadsheetDemoUtils.HideAllTabsExceptHomeAndFormulas(Spreadsheet);
                var filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "WorksheetDisplayArea.xlsx");
                Spreadsheet.Open(filePath);
                Spreadsheet.WorksheetDisplayArea.SetSize(0, 6, 20);
            }
        }
    }
}
