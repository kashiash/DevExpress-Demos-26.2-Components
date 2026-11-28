Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_AutoCorrection
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditAutoCorrect)

            If Not IsPostBack Then
                RichEditAutoCorrect.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\AutoCorrect.docx"))
            End If
        End Sub
    End Class
End Namespace
