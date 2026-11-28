Imports DevExpress.Web.Demos
Imports System
Imports System.IO
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class API_ClientSideEvents
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Hyperlinks.rtf"))
            End If
        End Sub
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(DemoRichEdit)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
    End Class
End Namespace
