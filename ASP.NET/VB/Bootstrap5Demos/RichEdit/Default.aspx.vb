Imports System
Imports System.IO
Imports System.Web.UI
Imports DevExpress.Web.Demos
Imports DevExpress.Web.Demos.Bootstrap

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_Overview
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim browsingFolder = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit", "DocumentBrowsing")
            If Not IsPostBack Then
                RichEditOverview.WorkDirectory = browsingFolder
                RichEditOverview.SettingsDocumentSelector.UploadSettings.Enabled = Not Utils.IsSiteMode
                RichEditOverview.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\DocLoading.doc"))
            End If
            If RichEditOverview.WorkDirectory <> browsingFolder Then
                DirectoryManagmentUtils.AssertTimeout()
            End If
        End Sub
    End Class
End Namespace
