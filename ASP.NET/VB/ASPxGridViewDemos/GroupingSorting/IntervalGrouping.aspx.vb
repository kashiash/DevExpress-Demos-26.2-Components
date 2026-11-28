Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports DevExpress.XtraGrid

Namespace DevExpress.Web.Demos
    Partial Public Class GroupingSorting_IntervalGrouping
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            Dim intervalGroup As ColumnGroupInterval = DirectCast(System.Enum.Parse(GetType(ColumnGroupInterval), cbGroupInterval.Value.ToString()), ColumnGroupInterval)
            SetGroupInterval(intervalGroup)

            cbGroupInterval.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub grid_CustomUnboundColumnData(ByVal sender As Object, ByVal e As ASPxGridViewColumnDataEventArgs)
            If e.Column.FieldName = "Total" Then
                Dim price As Decimal = CDec(e.GetListSourceFieldValue("UnitPrice"))
                Dim quantity As Integer = Convert.ToInt32(e.GetListSourceFieldValue("Quantity"))
                e.Value = price * quantity
            End If
        End Sub
        Protected Sub grid_CustomCallback(ByVal sender As Object, ByVal e As ASPxGridViewCustomCallbackEventArgs)
            Dim intervalGroup As ColumnGroupInterval = DirectCast(System.Enum.Parse(GetType(ColumnGroupInterval), e.Parameters), ColumnGroupInterval)
            SetGroupInterval(intervalGroup)
        End Sub
        Private Sub SetGroupInterval(ByVal intervalGroup As ColumnGroupInterval)
            CType(grid.Columns("OrderDate"), GridViewDataColumn).Settings.GroupInterval = intervalGroup
            grid.DataBind()
        End Sub
    End Class
End Namespace
