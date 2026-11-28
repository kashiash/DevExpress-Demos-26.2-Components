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
    public partial class Spreadsheet_Comments : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            SpreadsheetDemoUtils.HideAllTabsExceptReview(SpreadsheetComments);

            if(!Page.IsPostBack) {
                SpreadsheetComments.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\Comments.xlsx"));
            }
        }
    }
}
