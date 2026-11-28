Imports System
Imports System.IO
Imports System.Web.UI
Imports DevExpress.Web.Demos
Imports DevExpress.Web.Demos.Bootstrap

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Spreadsheet_Overview
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim browsingFolder = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet", "DocumentBrowsing")
            If Not IsPostBack Then
                SpreadsheetOverview.WorkDirectory = browsingFolder
                SpreadsheetOverview.SettingsDocumentSelector.UploadSettings.Enabled = Not Utils.IsSiteMode
                SpreadsheetOverview.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\DocumentBrowsing\\BreakevenAnalysis.xlsx"))
            End If
            If SpreadsheetOverview.WorkDirectory <> browsingFolder Then
                DirectoryManagmentUtils.AssertTimeout()
            End If
        End Sub
    End Class
End Namespace
