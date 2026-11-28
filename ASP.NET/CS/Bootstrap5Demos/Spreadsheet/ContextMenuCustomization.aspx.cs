using System;
using System.IO;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Spreadsheet_ContextMenuCustomization : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            if(!Page.IsPostBack)
                SpreadsheetContextMenuCustomization.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\ContextMenu.xlsx"));
        }
    }
}
