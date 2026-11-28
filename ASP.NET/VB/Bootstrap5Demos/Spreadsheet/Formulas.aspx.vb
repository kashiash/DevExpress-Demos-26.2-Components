Imports System
Imports System.Collections.Generic
Imports System.Configuration
Imports System.IO
Imports System.Linq
Imports DevExpress.Internal
Imports DevExpress.Spreadsheet
Imports DevExpress.Web.Demos
Imports DevExpress.XtraSpreadsheet.API.Native.Implementation

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Spreadsheet_Formulas
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SpreadsheetDemoUtils.HideFileTab(SpreadsheetFormulas)

            If Not Page.IsPostBack Then
                SpreadsheetFormulas.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\HomeAccounting.xlsx"))
                SpreadsheetFormulas.Document.Worksheets(0).Cells("J7").Select()
                SpreadsheetFormulas.Document.Worksheets.ActiveWorksheet = SpreadsheetFormulas.Document.Worksheets(0)
                SpreadsheetFormulas.Document.History.Clear()
            End If
        End Sub
    End Class
End Namespace
