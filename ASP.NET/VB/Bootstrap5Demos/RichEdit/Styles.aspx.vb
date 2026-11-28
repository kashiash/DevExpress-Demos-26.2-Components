Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_Styles
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditStyles)

            If Not IsPostBack Then
                RichEditStyles.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\Styles.rtf"))
            End If
        End Sub
    End Class
End Namespace
