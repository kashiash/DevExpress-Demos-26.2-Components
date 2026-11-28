using System;
using System.IO;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class API_ClientSideEvents : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            if(!Page.IsPostBack) {
                var filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "ClientSideEvents.xlsx");
                Spreadsheet.Open(filePath);
            }
            SpreadsheetDemoUtils.ApplyCurrentThemeToCustomRibbonIcons(Spreadsheet);
        }
    }
}
