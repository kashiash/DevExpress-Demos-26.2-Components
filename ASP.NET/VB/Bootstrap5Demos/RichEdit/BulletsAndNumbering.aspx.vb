Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_BulletsAndNumbering
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditBulletsAndNumbering)

            If Not IsPostBack Then
                RichEditBulletsAndNumbering.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\BulletsAndNumbering.rtf"))
            End If
        End Sub
    End Class
End Namespace
