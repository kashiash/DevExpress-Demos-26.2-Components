using System;
using System.IO;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Spreadsheet;
using DevExpress.Web;
using DevExpress.Web.Office;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ToolbarsAndUI_ContextMenuCustomization : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
    		DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            if(!Page.IsPostBack) {
                var filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "ContextMenu.xlsx");
                Spreadsheet.Open(filePath);
            }
        }
        protected void Callback_Callback(object source, CallbackEventArgs e) {
            Worksheet activeWorksheet = Spreadsheet.Document.Worksheets.ActiveWorksheet;
            int rowIndex = activeWorksheet.Selection.TopRowIndex + 1;
            CellRange discountInfoRange = activeWorksheet.Range["J" + rowIndex + ":N" + rowIndex];
            string resultFormat = "{0} to {4} units - {1}, <br /> {2} units or more - {3}";
            string[] cellValues = discountInfoRange.ExistingCells.Select((c, index) => (index % 2 == 0) ? c.Value.ToString() : c.DisplayText).ToArray();
            e.Result = string.Format(resultFormat, cellValues);
        }
    }
}
