using DevExpress.Spreadsheet;
using System;
using System.IO;

public class SpreadsheetDocumentContentFromStream {
    public string DocumentId { get; set; }
    public Func<Stream> ContentAccessorByStream { get; set; }
    public DocumentFormat DocumentFormat { get; set; }

    public SpreadsheetDocumentContentFromStream(string documentId, Func<Stream> contentAccessorByStream) {
        DocumentId = documentId;
        ContentAccessorByStream = contentAccessorByStream;
    }
    public SpreadsheetDocumentContentFromStream(string documentId, DocumentFormat documentFormat, Func<Stream> contentAccessorByStream) : this(documentId, contentAccessorByStream) {
        DocumentFormat = documentFormat;
    }
}
