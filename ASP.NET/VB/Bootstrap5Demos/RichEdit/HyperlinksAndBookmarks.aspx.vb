Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_HyperlinksAndBookmarks
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditHyperlinksAndBookmarks)

            If Not IsPostBack Then
                RichEditHyperlinksAndBookmarks.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\Hyperlinks.rtf"))
            End If
        End Sub
    End Class
End Namespace
