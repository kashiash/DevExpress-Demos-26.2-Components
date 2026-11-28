using System;

namespace DevExpress.Web.Demos {
    public partial class Apps_Documents_Document : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!string.IsNullOrEmpty(Request.QueryString["new"])) {
                string docType = Request.QueryString["new"];

                long? parentId = null;
                if(!string.IsNullOrEmpty(Request.QueryString["parentid"]))
                    parentId = long.Parse(Request.QueryString["parentid"]);
                if(docType == DocumentsUtils.RtfDocType) {
                    var id = DocumentsUtils.CreateNewRtf(parentId);
                    Response.Redirect("RichEdit.aspx?id=" + id.ToString() + "&edit=true");
                }
                if(docType == DocumentsUtils.SheetDocType) {
                    var id = DocumentsUtils.CreateNewSheet(parentId);
                    Response.Redirect("Spreadsheet.aspx?id=" + id.ToString() + "&edit=true");
                }
                else
                    Response.Redirect("Default.aspx");
            } else if(!string.IsNullOrEmpty(Request.QueryString["id"])) {
                long id = long.Parse(Request.QueryString["id"]);
                var docType = DocumentsUtils.GetDocumentTypeById(id);
                if(docType == DocumentsUtils.RtfDocType)
                    Response.Redirect("RichEdit.aspx?id=" + id.ToString());
                else if(docType == DocumentsUtils.SheetDocType)
                    Response.Redirect("Spreadsheet.aspx?id=" + id.ToString());
                else
                    DocumentsUtils.DownloadDocumentById(this, id);
            }
        }
    }
}
