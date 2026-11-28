The ASP.NET Core Spreadsheet allows you to open and save documents to an external data storage. This demo demonstrates how to open and save a document as a byte array. 

- To open the document, pass a delegate that obtains the target byte array as a parameter to the [Open](https://docs.devexpress.com/AspNetCore/DevExpress.AspNetCore.Spreadsheet.SpreadsheetBuilder.Open%28System.String-DevExpress.Spreadsheet.DocumentFormat-System.Func-System.Byte---%29) method's overload.
- To convert the document to the byte array, call the [SaveCopy](https://docs.devexpress.com/AspNet/DevExpress.Web.ASPxSpreadsheet.ASPxSpreadsheet.SaveCopy(DevExpress.Spreadsheet.DocumentFormat)) method's overload and specify the document's format as a parameter.
