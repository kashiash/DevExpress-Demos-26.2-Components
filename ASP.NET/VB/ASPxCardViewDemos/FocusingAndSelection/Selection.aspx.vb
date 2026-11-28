Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Cards_Selection
        Inherits System.Web.UI.Page

        Protected Sub CardView_PreRender(ByVal sender As Object, ByVal e As EventArgs)
            CardView.Selection.SelectCard(1)
            CardView.Selection.SelectCard(2)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
    End Class
End Namespace
