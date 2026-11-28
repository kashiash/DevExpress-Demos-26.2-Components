using System;
using System.IO;
using DevExpress.Spreadsheet;
using DevExpress.Web;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Features_WorksheetProtection : OfficeDemoPage {
        protected string Password = System.Configuration.ConfigurationManager.AppSettings["WorksheetPassword"]; // "123";

        protected void Page_Load(object sender, EventArgs e) {
    		DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 210,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups 
            });

            if(!IsPostBack) {
                SpreadsheetDemoUtils.HideFileTab(Spreadsheet);
                var filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Protection.xlsx");
                Spreadsheet.Open(filePath);
            }
        }

        protected void CallbackPanel_Callback(object sender, EventArgs e) {
            WorksheetProtectionPermissions selectedPermissions = WorksheetProtectionPermissions.SelectLockedCells | WorksheetProtectionPermissions.SelectUnlockedCells;

            if(CheckBoxFormatcells.Checked)
                selectedPermissions |= WorksheetProtectionPermissions.FormatCells;
            if(CheckBoxFormatColumns.Checked)
                selectedPermissions |= WorksheetProtectionPermissions.FormatColumns;
            if(CheckBoxFormatRows.Checked)
                selectedPermissions |= WorksheetProtectionPermissions.FormatRows;
            if(CheckBoxInsertColumns.Checked)
                selectedPermissions |= WorksheetProtectionPermissions.InsertColumns;
            if(CheckBoxInsertRows.Checked)
                selectedPermissions |= WorksheetProtectionPermissions.InsertRows;
            if(CheckBoxInsertHyperlinks.Checked)
                selectedPermissions |= WorksheetProtectionPermissions.InsertHyperlinks;
            if(CheckBoxDeleteColumns.Checked)
                selectedPermissions |= WorksheetProtectionPermissions.DeleteColumns;
            if(CheckBoxDeleteRows.Checked)
                selectedPermissions |= WorksheetProtectionPermissions.DeleteRows;
            if(CheckBoxSort.Checked)
                selectedPermissions |= WorksheetProtectionPermissions.Sort;
            if(CheckBoxAutoFilters.Checked)
                selectedPermissions |= WorksheetProtectionPermissions.AutoFilters;
            if(CheckBoxObjects.Checked)
                selectedPermissions |= WorksheetProtectionPermissions.Objects;

            UnProtectAllWorksheets(Password);
            ProtectAllWorksheets(Password, selectedPermissions);
        }

        protected void ProtectAllWorksheets(string password, WorksheetProtectionPermissions permissions) {
            foreach (Worksheet worksheet in Spreadsheet.Document.Worksheets)
                worksheet.Protect(password, permissions);
        }

        protected void UnProtectAllWorksheets(string password) {
            foreach (Worksheet worksheet in Spreadsheet.Document.Worksheets)
                if (worksheet.IsProtected)
                    worksheet.Unprotect(password);
        }
    }
}
