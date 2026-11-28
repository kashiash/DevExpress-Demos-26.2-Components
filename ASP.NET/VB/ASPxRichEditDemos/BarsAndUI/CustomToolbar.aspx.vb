Imports DevExpress.Web.Demos
Imports System
Imports System.IO
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class BarsAndUI_CustomToolbar
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Example.rtf"))
            End If
            DemoToolbar.AutoSeparators = DevExpress.Web.AutoSeparatorMode.None
        End Sub
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
    End Class
End Namespace
