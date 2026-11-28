Imports System
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Columns_DataCellBands
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)

            Grid.SettingsBehavior.ColumnMoveMode = CType(ColumnMoveMode.Value, GridColumnMoveMode)
            ColumnMoveMode.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
