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
    Partial Public Class Spreadsheet_Charting
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SpreadsheetDemoUtils.HideFileTab(SpreadsheetCharting)

            If Not Page.IsPostBack Then
                SpreadsheetCharting.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\InvestmentPortfolio.xlsx"))
            End If
        End Sub
    End Class
End Namespace
