Imports System
Imports System.IO

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Spreadsheet_ExternalRibbon
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SpreadsheetExternalRibbon.CreateDefaultRibbonTabs(True)
            RibbonExternal.Tabs(0).Visible = False

            If Not Page.IsPostBack Then
                SpreadsheetExternalRibbon.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\DietAndExersiseJournal.xlsx"))
            End If
        End Sub
    End Class
End Namespace
