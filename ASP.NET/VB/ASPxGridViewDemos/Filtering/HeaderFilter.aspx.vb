Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Filtering_HeaderFilter
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            Dim headerFilterMode As GridHeaderFilterMode = If(hFModeCheckBox.Checked, GridHeaderFilterMode.CheckedList, GridHeaderFilterMode.List)
            For Each column As GridViewDataColumn In grid.DataColumns
                column.SettingsHeaderFilter.Mode = headerFilterMode
            Next column

            hFModeCheckBox.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub grid_BeforeHeaderFilterFillItems(ByVal sender As Object, ByVal e As ASPxGridViewBeforeHeaderFilterFillItemsEventArgs)
            If e.Column.FieldName = "Total" Then
                PrepareTotalFilterItems(e)
            End If
        End Sub
        Protected Sub grid_HeaderFilterFillItems(ByVal sender As Object, ByVal e As ASPxGridViewHeaderFilterEventArgs)
            If e.Column.FieldName = "Quantity" Then
                PrepareQuantityFilterItems(e)
            End If
        End Sub
        Protected Overridable Sub PrepareTotalFilterItems(ByVal e As ASPxGridViewBeforeHeaderFilterFillItemsEventArgs)
            If e.Column.SettingsHeaderFilter.Mode = GridHeaderFilterMode.List Then
                e.AddShowAll()
            End If
            Dim [step] As Integer = 100
            For i As Integer = 0 To 9
                Dim start As Double = [step] * i
                Dim [end] As Double = start + [step] - 0.01
                e.AddValue(String.Format("from {0:c} to {1:c}", start, [end]), "", String.Format("[Total] >= {0} and [Total] <= {1}", start, [end]))
            Next i
            e.AddValue(String.Format("> {0:c}", 1000), "", "[Total] > 1000")
            e.Handled = True
        End Sub
        Protected Overridable Sub PrepareQuantityFilterItems(ByVal e As ASPxGridViewHeaderFilterEventArgs)
            Dim max As Integer = 0
            For i As Integer = 0 To e.Values.Count - 1
                Dim value As Integer = Nothing
                If Not Integer.TryParse(e.Values(i).Value, value) Then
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
            Dim [step] As Integer = 10
            For i As Integer = 0 To max \ [step]
                Dim start As Integer = [step] * i
                Dim [end] As Integer = start + [step] - 1
                e.AddValue(String.Format("from {0} to {1}", start, [end]), "", String.Format("[Quantity] >= {0} and [Quantity] <= {1}", start, [end]))
            Next i
        End Sub
    End Class
End Namespace
