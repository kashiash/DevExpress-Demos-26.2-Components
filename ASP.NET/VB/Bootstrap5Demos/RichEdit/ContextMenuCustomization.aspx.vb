Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_ContextMenuCustomization
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditContextMenuCustomization)

            If Not Page.IsPostBack Then
                RichEditContextMenuCustomization.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\ContextMenu.docx"))
            End If
        End Sub
    End Class
End Namespace
