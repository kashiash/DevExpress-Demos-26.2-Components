using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Features_ImportExport : Page {
        const string DocumentUrl = @"~/Content/Demo/SampleImportDocument.rtf";
        const string ContentFolder = @"~/UploadFiles/Imported";

        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(900);
        }

        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                HtmlEditorUtils.SetHtml(this, DemoHtmlEditor, "Features/ImportExport.html");
                DocumentHyperLink.NavigateUrl = DocumentUrl;
                DocumentHyperLink.Text = DocumentUrl;
                ContentFolderLabel.Text = ContentFolder;
            }
            ASPxButton1.Theme = DemoHelper.Instance.Theme;
            ASPxLabel1.Theme = DemoHelper.Instance.Theme;
            ASPxLabel2.Theme = DemoHelper.Instance.Theme;
            DocumentHyperLink.Theme = DemoHelper.Instance.Theme;
            ASPxLabel3.Theme = DemoHelper.Instance.Theme;
            ContentFolderLabel.Theme = DemoHelper.Instance.Theme;
            ImportStylesComboBox.Theme = DemoHelper.Instance.Theme;
        }
        protected void ImportButton_Click(object sender, EventArgs e) {
            DemoHtmlEditor.Import(
                DocumentUrl,
                ImportStylesComboBox.Value.ToString() == "inline",
                ContentFolder
            );
        }
    }
}
