Imports System
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class API_CommandsAPI
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(DemoRichEdit)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            RestartButton.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
