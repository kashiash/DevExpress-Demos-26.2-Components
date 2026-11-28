Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Records_Selection
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

            If Not IsPostBack Then
                VerticalGrid.DataBind()
                VerticalGrid.Selection.SelectRecord(1)
                VerticalGrid.Selection.SelectRecord(5)
            End If
        End Sub
    End Class
End Namespace
