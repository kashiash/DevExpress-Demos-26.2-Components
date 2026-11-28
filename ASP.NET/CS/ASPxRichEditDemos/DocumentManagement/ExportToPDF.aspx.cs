using System;
using System.IO;
using DevExpress.Web.Internal;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class RichEditDemoExportToPDF : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            ExportButton.Theme = DemoHelper.Instance.Theme;
            if(!IsPostBack)
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"pdfExample.docx"));
        }
        protected void ExportButton_Click(object sender, EventArgs e) {
            using(MemoryStream stream = new MemoryStream()) {
                DemoRichEdit.ExportToPdf(stream);
                HttpUtils.WriteFileToResponse(Page, stream, "ExportedDocument", true, "pdf");
            }
        }
        protected void DemoRichEdit_PreRender(object sender, EventArgs e) {
            DemoRichEdit.Focus();
        }
        protected void Page_Init(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(DemoRichEdit);
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
    }
}
