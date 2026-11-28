using System;
using System.IO;
using System.Web.UI;
using DevExpress.Spreadsheet;
using DevExpress.Web;
using DevExpress.Web.ASPxSpreadsheet;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ToolbarsAndUI_ReadingViewMode : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            if (!Page.IsPostBack) {
                SpreadsheetDemoUtils.HideFileTab(Spreadsheet);
                var filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "ViewMode.xlsx");
                Spreadsheet.Open(filePath);
                PrepareSpreadsheetControl(Spreadsheet.SettingsView.Mode);
            }
        }

        protected void Spreadsheet_ViewModeChanging(object sender, ViewModeChangingEventArgs e) {
            PrepareSpreadsheetControl(e.NewMode);
        }

        void PrepareSpreadsheetControl(SpreadsheetViewMode mode) {
            bool readingViewIsOn = mode.Equals(SpreadsheetViewMode.Reading);

            Spreadsheet.ShowFormulaBar = !readingViewIsOn;
            Spreadsheet.ShowSheetTabs = !readingViewIsOn;

            if(readingViewIsOn) {
                Spreadsheet.CreateDefaultRibbonTabs(true);
                RibbonTab readingViewTab = Spreadsheet.RibbonTabs.Find(tab => tab.GetType() == typeof(SRReadingViewTab));
                if(readingViewTab != null)
                    readingViewTab.Groups[0].Items.Add(new SRFullScreenCommand());
            } else {
                SpreadsheetDemoUtils.HideFileTab(Spreadsheet);
                Spreadsheet.ActiveTabIndex = 6;
            }
        }
    }
}
