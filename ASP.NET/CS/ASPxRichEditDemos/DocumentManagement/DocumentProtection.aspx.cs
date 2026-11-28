using DevExpress.Web.Demos;
using DevExpress.Web.Office;
using DevExpress.XtraRichEdit;
using System;
using System.IO;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class RichEditDemoDocumentProtection : System.Web.UI.Page {
        string documentName = "DocumentProtection.docx";

        protected void Page_Load(object sender, EventArgs e) {
            DemoRichEdit.Settings.Authentication.UserName = cmbUser.Value.ToString();
            DemoRichEdit.Settings.RangePermissions.Visibility = chbVisibility.Checked ?
                RichEditRangePermissionVisibility.Visible : RichEditRangePermissionVisibility.Hidden;
            DemoRichEdit.Settings.RangePermissions.HighlightBracketsColor = ceHighlightBracketsColor.Color;
            DemoRichEdit.Settings.RangePermissions.HighlightColor = ceHighlightColor.Color;
            if(!IsPostBack) {
                RichEditDemoUtils.HideFileTab(DemoRichEdit);
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, documentName));
            }
        }
        protected void cmbUser_ValueChanged(object sender, EventArgs e) {
            if(!string.IsNullOrEmpty(DemoRichEdit.DocumentId))
                DocumentManager.CloseDocument(DemoRichEdit.DocumentId);
            DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, documentName));
        }
        protected void DemoRichEdit_PreRender(object sender, EventArgs e) {
            DemoRichEdit.Focus();
        }
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
    }
}
