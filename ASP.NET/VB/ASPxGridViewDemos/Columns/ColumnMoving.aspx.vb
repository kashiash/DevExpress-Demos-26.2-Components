Imports System
Imports System.Threading
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Columns_ColumnMoving
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)

            Grid.SettingsBehavior.ColumnMoveMode = CType(cpColumnMoveMode.Value, GridColumnMoveMode)
            Grid.SettingsBehavior.ProcessColumnMoveOnClient = cbProcessColumnMoveOnClient.Checked
            If IsCallback AndAlso (Not cbProcessColumnMoveOnClient.Checked) Then
                Thread.Sleep(1500) ' Extend the callback delay for demonstration purposes.
            End If

            cpColumnMoveMode.Theme = DemoHelper.Instance.Theme
            cbProcessColumnMoveOnClient.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
