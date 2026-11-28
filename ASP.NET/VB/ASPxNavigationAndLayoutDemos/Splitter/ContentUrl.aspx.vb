Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Splitter_ContentUrl
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1200)
            ASPxSplitter1.GetPaneByName("ContentUrlPane").ContentUrl = ASPxNavBar1.SelectedItem.NavigateUrl
        End Sub
    End Class
End Namespace
