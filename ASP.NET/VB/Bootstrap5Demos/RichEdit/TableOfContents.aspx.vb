Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_TableOfContents
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditTableOfContents)

            If Not IsPostBack Then
                RichEditTableOfContents.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\Navigation.docx"))
            End If
        End Sub
    End Class
End Namespace
