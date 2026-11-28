Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_ParagraphFormatting
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditParagraphFormatting)

            If Not IsPostBack Then
                RichEditParagraphFormatting.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\ParagraphFormatting.rtf"))
            End If
        End Sub
    End Class
End Namespace
