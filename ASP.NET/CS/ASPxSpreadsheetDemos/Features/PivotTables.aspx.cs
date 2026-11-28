using System;
using System.IO;
using System.Web.UI;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Features_PivotTables : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            if(!Page.IsPostBack) {
                OpenDocument();
                UpdatePivotTable();
            }

            SpreadsheetDemoUtils.HideFileTab(Spreadsheet);
        }

        protected void OpenDocument() {
            var filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "PivotTableDemoTemplate.xlsx");
            Spreadsheet.Open(filePath);
        }

        protected void UpdatePivotTable() {
            Spreadsheet.Document.PivotCaches.RefreshAll();
        }
    }
}
