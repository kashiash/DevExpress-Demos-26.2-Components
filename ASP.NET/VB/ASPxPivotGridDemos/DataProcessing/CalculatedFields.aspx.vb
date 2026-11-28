Imports System
Imports System.Web.UI
Imports DevExpress.Web.ASPxPivotGrid
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class CalculatedFieldsDemo
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            fieldSalesPerson.DataBinding = New DevExpress.Web.ASPxPivotGrid.ExpressionDataBinding(salesPersonFormat.SelectedItem.Value.ToString())
            fieldOrderAmount.DataBinding = New DevExpress.Web.ASPxPivotGrid.ExpressionDataBinding(orderAmountRule.SelectedItem.Value.ToString())
            salesPersonFormat.Theme = DemoHelper.Instance.Theme
            orderAmountRule.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub pivotGrid_CustomCellDisplayText(ByVal sender As Object, ByVal e As PivotCellDisplayTextEventArgs)
            If Object.ReferenceEquals(e.DataField, fieldPercent) Then
                Dim orderAmountField As PivotGridField = fieldOrderAmount
                Dim orderAmount As Object = e.GetCellValue(orderAmountField)
                If orderAmount Is Nothing Then
                    Return
                End If
                Dim grandTotalOrderAmount As Decimal = CDec(e.GetRowGrandTotal(orderAmountField))
                If grandTotalOrderAmount = 0 Then
                    Return
                End If
                Dim perc As Decimal = DirectCast(orderAmount, Decimal) / grandTotalOrderAmount
                e.DisplayText = String.Format("{0:p}", perc)
            End If
            'The Bonus Amount field displays 15% if the order amount is greater than $50,000, or 10% of the amount is less.
            If Object.ReferenceEquals(e.DataField, fieldBonusAmount) Then
                Dim orderAmountField As PivotGridField = fieldOrderAmount
                Dim orderAmount As Object = e.GetCellValue(orderAmountField)
                Dim perc As Double = If(orderAmount IsNot Nothing AndAlso DirectCast(orderAmount, Decimal) > 50000, 0.15, 0.1)
                e.DisplayText = If(e.RowValueType = DevExpress.XtraPivotGrid.PivotGridValueType.Value, String.Format("{0:p}", perc), "")
            End If

        End Sub

        Protected Sub pivotGrid_CustomCallback(ByVal sender As Object, ByVal e As PivotGridCustomCallbackEventArgs)
            pivotGrid.DataBind()
        End Sub
    End Class
End Namespace
