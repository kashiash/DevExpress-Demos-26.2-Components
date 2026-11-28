Imports System
Imports System.Web.UI
Imports DevExpress.Web.ASPxPivotGrid
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class SortBySummaryDemo
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SetSortBySummary()
            ddlSortByField.Theme = DemoHelper.Instance.Theme
        End Sub
        Private Sub SetSortBySummary()
            For Each field As PivotGridField In pivotGrid.Fields
                If field.Area = DevExpress.XtraPivotGrid.PivotArea.DataArea Then
                    field.CellStyle.Font.Bold = False
                    field.HeaderStyle.Font.Bold = False
                End If
            Next field
            Dim selectedField As PivotGridField = pivotGrid.Fields(ddlSortByField.SelectedItem.Text)
            If selectedField Is Nothing Then
                Return
            End If
            selectedField.CellStyle.Font.Bold = True
            selectedField.HeaderStyle.Font.Bold = True
            fieldSalesPerson.SortBySummaryInfo.FieldName = selectedField.Name
            fieldSalesPerson.SortBySummaryInfo.SummaryType = selectedField.SummaryType
        End Sub

        Protected Sub pivotGrid_CustomCallback(ByVal sender As Object, ByVal e As PivotGridCustomCallbackEventArgs)
            SetSortBySummary()
        End Sub
    End Class
End Namespace
