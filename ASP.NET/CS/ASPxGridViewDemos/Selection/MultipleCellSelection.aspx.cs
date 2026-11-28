using System;
using System.Web;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Selection_MultipleCellSelection : System.Web.UI.Page {
        protected void Page_PreInit(object sender, EventArgs e) {
            HttpContext.Current.Items["ExtraSuiteSpreadsheet"] = true;
        }
        protected void Page_Load(object sender, EventArgs e) {
            if (!Page.IsPostBack) {
                Spreadsheet.WorksheetDisplayArea.SetSize(0, 10, 30);
            }
        }
    }
}
