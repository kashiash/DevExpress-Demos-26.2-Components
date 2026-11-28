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
    public partial class Spreadsheet_Charting : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            SpreadsheetDemoUtils.HideFileTab(SpreadsheetCharting);

            if(!Page.IsPostBack) {
                SpreadsheetCharting.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\InvestmentPortfolio.xlsx"));
            }
        }
    }
}
