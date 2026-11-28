Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_HeadersAndFooters
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditHeadersAndFooters)

            If Not IsPostBack Then
                RichEditHeadersAndFooters.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\HeadersFooters.docx"))
            End If
        End Sub
    End Class
End Namespace
