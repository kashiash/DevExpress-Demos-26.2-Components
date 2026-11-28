The ASP.NET Core Spreadsheet allows you to open and save documents to an external data storage. This demo demonstrates how to open and save a document as a stream. 

- To open the document, pass a delegate that obtains the target stream as a parameter to the [Open](https://docs.devexpress.com/AspNetCore/DevExpress.AspNetCore.Spreadsheet.SpreadsheetBuilder.Open%28System.String-DevExpress.Spreadsheet.DocumentFormat-System.Func-System.IO.Stream-%29) method's overload.
- To convert the document to the stream, call the [SaveCopy](https://docs.devexpress.com/AspNet/DevExpress.Web.ASPxSpreadsheet.ASPxSpreadsheet.SaveCopy(System.IO.Stream-DevExpress.Spreadsheet.DocumentFormat)) method's overload and specify the document's format as a parameter.
