using System;
using System.IO;
using DevExpress.Spreadsheet;
using DevExpress.Web;
using DevExpress.Web.ASPxSpreadsheet;
using DevExpress.Web.Office;
using DevExpress.XtraSpreadsheet.Services.Implementation;

namespace DevExpress.Web.Demos {
    public partial class Apps_Documents_SpreadSheet : PageBase {
        public override bool UseResourceManager { get { return false; } }

        protected void Page_Init(object sender, EventArgs e) {
            var loadingContainer = Master.GetLoadingContainer();
            loadingContainer.ImageUrl = "~/Content/Icons/worksheet_menu_orange.svg";
            loadingContainer.Title = "Spreadsheet";

            SpreadsheetRibbonUtils.HideFileTab(spreadSheet);
        }
        protected void Page_Load(object sender, EventArgs e) {
            Title = Utils.GetPageTitle("Spreadsheet");
            // View Mode emulation
            if(Master.IsViewMode) {
                spreadSheet.SettingsView.Mode = SpreadsheetViewMode.Reading;
                spreadSheet.ShowFormulaBar = false;
            }
            if(!IsPostBack) {
                var documentID = Request.QueryString["id"];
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
            var documentFormat = (new FormatDetectorService()).DetectFormat(new MemoryStream(data));
            if(documentFormat.Equals(DocumentFormat.Undefined))
                documentFormat = DocumentsUtils.GetSpreadsheetDocumentFormatByExtension(item.Name);
            spreadSheet.Open(documentID + "&" + Guid.NewGuid().ToString(), documentFormat, () => data);

            return true;
        }

        protected void spreadSheet_Saving(object source, DocumentSavingEventArgs e) {
            string[] idStrs = e.DocumentID.Split('&');
            string currentDocumentId = idStrs[0];
            long id = long.Parse(currentDocumentId);

            var item = DataHelper.FindDocument(id);
            if(item != null)
                DataHelper.UpdateDocumentItemBinaryContent(item, spreadSheet.SaveCopy(DocumentsUtils.GetSpreadsheetDocumentFormatByExtension(item.Name)));
            e.Handled = true;
        }
    }

    public static class SpreadsheetRibbonUtils {
        public static void HideFileTab(ASPxSpreadsheet.ASPxSpreadsheet spreadsheet) {
            spreadsheet.CreateDefaultRibbonTabs(true);
            spreadsheet.RibbonTabs.RemoveAt(0);

            SRFileCommonGroup gr = new SRFileCommonGroup();
            gr.Items.Add(new SRFileSaveCommand());
            gr.Items.Add(new SRFilePrintCommand());
            spreadsheet.RibbonTabs[0].Groups.Insert(0, gr);
            spreadsheet.ActiveTabIndex = 0;
        }
    }
}
