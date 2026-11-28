using DevExpress.Spreadsheet;
using System;

public class SpreadsheetDocumentContentFromBytes {
    public string DocumentId { get; set; }
    public Func<byte[]> ContentAccessorByBytes { get; set; }
    public DocumentFormat DocumentFormat { get; set; }

    public SpreadsheetDocumentContentFromBytes(string documentId, Func<byte[]> contentAccessorByBytes) {
        DocumentId = documentId;
        ContentAccessorByBytes = contentAccessorByBytes;
    }
    public SpreadsheetDocumentContentFromBytes(string documentId, DocumentFormat documentFormat, Func<byte[]> contentAccessorByBytes) : this(documentId, contentAccessorByBytes) {
        DocumentFormat = documentFormat;
    }
}
