using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using DevExpress.Internal;
using DevExpress.Spreadsheet;
using DevExpress.Web.Demos;
using DevExpress.XtraSpreadsheet.API.Native.Implementation;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Spreadsheet_Formulas : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            SpreadsheetDemoUtils.HideFileTab(SpreadsheetFormulas);

            if(!Page.IsPostBack) {
                SpreadsheetFormulas.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\HomeAccounting.xlsx"));
                SpreadsheetFormulas.Document.Worksheets[0].Cells["J7"].Select();
                SpreadsheetFormulas.Document.Worksheets.ActiveWorksheet = SpreadsheetFormulas.Document.Worksheets[0];
                SpreadsheetFormulas.Document.History.Clear();
            }
        }
    }
}
