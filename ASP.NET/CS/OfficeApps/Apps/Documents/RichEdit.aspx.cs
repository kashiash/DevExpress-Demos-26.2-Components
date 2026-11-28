using System;
using System.IO;
using DevExpress.Web.ASPxRichEdit;
using DevExpress.Web.Office;
using DevExpress.XtraRichEdit;
using DevExpress.XtraRichEdit.Services;

namespace DevExpress.Web.Demos {
    public partial class Apps_Documents_RichEdit : PageBase {
        public override bool UseResourceManager { get { return false; } }

        protected void Page_Init(object sender, EventArgs e) {
            var loadingContainer = Master.GetLoadingContainer();
            loadingContainer.ImageUrl = "~/Content/Icons/rich_menu_orange.svg";
            loadingContainer.Title = "RichEdit";

            RichEditRibbonUtils.HideFileTab(richEdit);
        }
        protected void Page_Load(object sender, EventArgs e) {
            Title = Utils.GetPageTitle("RichEdit");
            if(!IsPostBack) {
                string documentID = Request.QueryString["id"];
                if(!OpenDocument(documentID))
                    Response.Redirect("DocumentErrorPage.aspx");
            }
        }

        protected bool OpenDocument(string documentID) {
            int itemID = -1;
            if(!int.TryParse(documentID, out itemID))
                return false;
            var item = DataHelper.FindDocument(itemID);
            if(item == null)
                return false;
            var data = item.Content.Data;
            var documentFormat = GetDocumentFormat(data, item.Name);
            // View Mode emulation
            if(Master.IsViewMode) {
                using(MemoryStream ms = new MemoryStream()) {
                    ms.Write(data, 0, data.Length);
                    ms.Position = 0;

                    string documentPreviewFilesFolder = DocumentsUtils.GetDocumentPreviewFilesFolderById(itemID);
                    string documentPreviewFileName = Path.Combine(documentPreviewFilesFolder, "preview");
                    string html;
                    if(Directory.Exists(documentPreviewFilesFolder) && File.Exists(documentPreviewFileName))
                        html = File.ReadAllText(documentPreviewFileName);
                    else {
                        using(RichEditDocumentServer server = new RichEditDocumentServer()) {
                            server.LoadDocument(ms, documentFormat);
                            html = server.HtmlText;
                        }
                        if(!Directory.Exists(documentPreviewFilesFolder))
                            Directory.CreateDirectory(documentPreviewFilesFolder);
                        File.WriteAllText(documentPreviewFileName, html);
                    }
                    viewer.InnerHtml = html;
                }

                viewerWrapper.Visible = true;
                richEdit.Visible = false;
            }
            else {
                richEdit.Open(documentID + "&" + Guid.NewGuid().ToString(), documentFormat, () => data);
                viewerWrapper.Visible = false;
            }
            return true;
        }

        private DocumentFormat GetDocumentFormat(byte[] data, string fileName) {
            using(var ms = new MemoryStream(data)) {
                DocumentFormat documentFormat = DocumentFormat.Undefined;
                using(RichEditDocumentServer server = new RichEditDocumentServer()) {
                    documentFormat = server.GetService<IFormatDetectorService>().DetectFormat(ms);
                }
                if(documentFormat.Equals(DocumentFormat.Undefined))
                    documentFormat = DocumentsUtils.GetRichEditDocumentFormatByExtension(fileName);
                return documentFormat;
            }
        }

        protected void richEdit_Saving(object source, DocumentSavingEventArgs e) {
            string[] idStrs = e.DocumentID.Split('&');
            string currentDocumentId = idStrs[0];
            long id = long.Parse(currentDocumentId);

            var item = DataHelper.FindDocument(id);
            if(item != null)
                DataHelper.UpdateDocumentItemBinaryContent(item, richEdit.SaveCopy(DocumentsUtils.GetRichEditDocumentFormatByExtension(item.Name)));
            e.Handled = true;
        }
    }

    public static class RichEditRibbonUtils {
        public static void HideFileTab(ASPxRichEdit.ASPxRichEdit richEdit) {
            richEdit.CreateDefaultRibbonTabs(true);
            richEdit.RibbonTabs.RemoveAt(0);
            RERFileCommonGroup gr = new RERFileCommonGroup();
            gr.Items.Add(new RERSaveCommand());
            gr.Items.Add(new RERPrintCommand());
            richEdit.RibbonTabs[0].Groups.Insert(0, gr);
            richEdit.ActiveTabIndex = 0;
        }
    }
}
