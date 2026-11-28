using System;
using System.IO;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Spreadsheet_ExternalRibbon : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            SpreadsheetExternalRibbon.CreateDefaultRibbonTabs(true);
            RibbonExternal.Tabs[0].Visible = false;

            if(!Page.IsPostBack)
                SpreadsheetExternalRibbon.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\DietAndExersiseJournal.xlsx"));
        }
    }
}
