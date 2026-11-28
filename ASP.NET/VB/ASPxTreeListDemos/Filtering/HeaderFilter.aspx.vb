Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.ASPxTreeList
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Filtering_HeaderFilter
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim headerFilterMode As GridHeaderFilterMode = If(hFModeCheckBox.Checked, GridHeaderFilterMode.CheckedList, GridHeaderFilterMode.List)
            For Each column As TreeListDataColumn In TreeList.Columns
                column.SettingsHeaderFilter.Mode = headerFilterMode
            Next column
            hFModeCheckBox.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub TreeList_HeaderFilterFillItems(ByVal sender As Object, ByVal e As ASPxTreeListHeaderFilterEventArgs)
            If e.Column.FieldName = "Budget" Then
                PrepareBudgetFilterItems(e)
            End If
        End Sub
        Protected Overridable Sub PrepareBudgetFilterItems(ByVal e As ASPxTreeListHeaderFilterEventArgs)
            Dim max As Decimal = 0
            Dim value As Decimal = Nothing
            For i As Integer = 0 To e.Values.Count - 1
                If Not Decimal.TryParse(e.Values(i).Value, value) Then
                    Continue For
                End If
                If value > max Then
                    max = value
                End If
            Next i
            e.Values.Clear()
            If e.Column.SettingsHeaderFilter.Mode = GridHeaderFilterMode.List Then
                e.AddShowAll()
            End If
            Dim [step] As Integer = 200000
            Dim start As Integer = 0
            Dim [end] As Integer = 0
            For i As Integer = 0 To (max / [step]) - 1
                start = [step] * i
                [end] = start + [step] - 1
                e.AddValue(String.Format("from {0:C} to {1:C}", start, [end]), "", String.Format("[Budget] >= {0} and [Budget] <= {1}", start, [end]))
            Next i
        End Sub
    End Class
End Namespace
