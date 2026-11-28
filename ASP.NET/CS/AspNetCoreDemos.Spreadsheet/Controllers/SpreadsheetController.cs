using System;
using System.IO;
using System.Linq;
using System.Text;
using DevExpress.AspNetCore.Spreadsheet;
using DevExpress.Spreadsheet;
using DevExpress.XtraSpreadsheet.Export;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Mvc;

namespace AspNetCoreDemos.Spreadsheet {

    [Route("[action]")]
    public class SpreadsheetController : Controller {
        readonly IWebHostEnvironment env;

        public SpreadsheetController(IWebHostEnvironment hostingEnvironment) {
            env = hostingEnvironment;
        }

        #region Overview
        public ActionResult Overview() {
            return View();
        }

        public IActionResult DxDocumentRequest() {
            return SpreadsheetRequestProcessor.GetResponse(HttpContext);
        }
        #endregion

        #region FromFile
        public ActionResult FromFile() {
            return View();
        }

        [HttpPost]
        public void SaveToFile(SpreadsheetClientState spreadsheetState) {
            var spreadsheet = SpreadsheetRequestProcessor.GetSpreadsheetFromState(spreadsheetState);
            spreadsheet.Save();
        }
        #endregion

        #region FromBytes
        public ActionResult FromBytes() {
            string documentName = "SportResults";
            string documentId = Path.Combine(DirectoryManagmentUtils.GetDocumentSampleFolderPath(HttpContext), documentName);
            Func<byte[]> contentAccessorByBytes = () => DocumentDatabaseMock.GetDocumentContentBytes(documentName);

            var viewmodel = new SpreadsheetDocumentContentFromBytes(documentId, contentAccessorByBytes);
            return View(viewmodel);
        }

        [HttpPost]
        public void SaveToBytes(SpreadsheetClientState spreadsheetState) {
            var spreadsheet = SpreadsheetRequestProcessor.GetSpreadsheetFromState(spreadsheetState);
            string documentId = spreadsheet.DocumentId;
            byte[] documentContent = spreadsheet.SaveCopy(DocumentFormat.Xlsx);
            DocumentDatabaseMock.SaveDocument(documentId, documentContent);
        }
        #endregion

        #region FromStream
        public ActionResult FromStream() {
            string documentName = "Invoice";
            string documentId = Path.Combine(DirectoryManagmentUtils.GetDocumentSampleFolderPath(HttpContext), documentName);
            Func<Stream> contentAccessorByStream = () => DocumentDatabaseMock.GetDocumentContentStream(documentName);

            var viewmodel = new SpreadsheetDocumentContentFromStream(documentId, contentAccessorByStream);
            return View(viewmodel);
        }

        [HttpPost]
        public void SaveToStream(SpreadsheetClientState spreadsheetState) {
            var spreadsheet = SpreadsheetRequestProcessor.GetSpreadsheetFromState(spreadsheetState);
            string documentId = spreadsheet.DocumentId;
            using(var stream = new MemoryStream()) {
                spreadsheet.SaveCopy(stream, DocumentFormat.Xlsx);
                DocumentDatabaseMock.SaveDocument(documentId, stream);
            }
        }
        #endregion

        #region Export
        public string DocumentPath {
            get {
                var documentPath = System.IO.Path.Combine(
                    env.ContentRootPath,
                    DirectoryManagmentUtils.GetDocumentSampleFolderPath(HttpContext), "ProfitAndLoss.xlsx");
                return documentPath;
            }
        }

        public ActionResult Export() {
            ViewData["DocumentPath"] = DocumentPath;
            return View();
        }

        public IActionResult DownloadXlsx(SpreadsheetClientState spreadsheetState) {
            var spreadsheet = SpreadsheetRequestProcessor.GetSpreadsheetFromState(spreadsheetState);

            MemoryStream stream = new MemoryStream();
            spreadsheet.SaveCopy(stream, DocumentFormat.Xlsx);
            stream.Position = 0;
            const string XlsxContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
            return File(stream, XlsxContentType, "ProfitAndLoss.xlsx");
        }

        public IActionResult DownloadHtml(SpreadsheetClientState spreadsheetState) {
            var spreadsheet = SpreadsheetRequestProcessor.GetSpreadsheetFromState(spreadsheetState);

            HtmlDocumentExporterOptions options = new HtmlDocumentExporterOptions();
            options.CssPropertiesExportType = DevExpress.XtraSpreadsheet.Export.Html.CssPropertiesExportType.Style;
            options.Encoding = Encoding.UTF8;
            options.EmbedImages = true;
            options.SheetIndex = spreadsheet.Document.Worksheets.ActiveWorksheet.Index;

            MemoryStream stream = new MemoryStream();
            spreadsheet.Document.ExportToHtml(stream, options);
            stream.Position = 0;

            return File(stream, "text/html", "ProfitAndLoss.html");
        }
        #endregion

        #region Charts3D
        public ActionResult Charts3D() {
            return View();
        }
        #endregion

        #region Tables
        public ActionResult Tables() {
            return View();
        }
        #endregion

        #region DataValidation
        public ActionResult DataValidation() {
            return View();
        }
        #endregion

        #region RibbonCustomization
        public ActionResult RibbonCustomization() {
            return View();
        }

        [HttpPost]
        public void RibbonSaveToFile(SpreadsheetClientState spreadsheetState) {
            var spreadsheet = SpreadsheetRequestProcessor.GetSpreadsheetFromState(spreadsheetState);
            spreadsheet.Save();
        }

        public IActionResult RibbonDownloadXlsx(SpreadsheetClientState spreadsheetState) {
            var spreadsheet = SpreadsheetRequestProcessor.GetSpreadsheetFromState(spreadsheetState);

            MemoryStream stream = new MemoryStream();
            spreadsheet.SaveCopy(stream, DocumentFormat.Xlsx);
            stream.Position = 0;
            const string XlsxContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
            return File(stream, XlsxContentType, "ProfitAndLoss.xlsx");
        }
        #endregion

        #region ContextMenuCustomization
        public ActionResult ContextMenuCustomization() {
            return View();
        }

        [HttpPost]
        public IActionResult GetContextMenuCustomData(SpreadsheetClientState spreadsheetState, int rowIndex) {
            var spreadsheet = SpreadsheetRequestProcessor.GetSpreadsheetFromState(spreadsheetState);
            Worksheet activeWorksheet = spreadsheet.Document.Worksheets.ActiveWorksheet;
            rowIndex = rowIndex + 1;
            var discountInfoRange = activeWorksheet.Range["J" + rowIndex + ":N" + rowIndex];
            string resultFormat = "{0} to {4} units - {1}, <br /> {2} units or more - {3}";
            string[] cellValues = discountInfoRange.ExistingCells.Select((c, index) => (index % 2 == 0) ? c.Value.ToString() : c.DisplayText).ToArray();
            return Ok(string.Format(resultFormat, cellValues));
        }
        #endregion
    }
}
