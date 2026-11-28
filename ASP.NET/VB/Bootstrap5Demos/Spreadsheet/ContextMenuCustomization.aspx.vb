Imports System
Imports System.IO

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Spreadsheet_ContextMenuCustomization
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not Page.IsPostBack Then
                SpreadsheetContextMenuCustomization.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\ContextMenu.xlsx"))
            End If
        End Sub
    End Class
End Namespace
