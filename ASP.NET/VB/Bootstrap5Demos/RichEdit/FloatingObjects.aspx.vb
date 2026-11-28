Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_FloatingObjects
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditFloatingObjects)

            If Not IsPostBack Then
                RichEditFloatingObjects.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\FloatingObjects.docx"))
            End If
        End Sub
    End Class
End Namespace
