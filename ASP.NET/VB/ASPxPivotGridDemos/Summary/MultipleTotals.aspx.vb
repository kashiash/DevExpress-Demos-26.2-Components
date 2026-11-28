Imports System
Imports System.Collections.Generic
Imports System.Web.UI
Imports DevExpress.Data.PivotGrid
Imports DevExpress.Web.ASPxPivotGrid
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class MultipleTotalsDemo
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If (Not IsPostBack) AndAlso (Not IsCallback) Then
                pivotGrid.Fields("fieldCategoryName").ExpandValue("Beverages")
            End If
            SetCustomTotals(pivotGrid.Fields("fieldCategoryName").CustomTotals)
        End Sub
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 230, .RightBlockWidth = 230, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
        Private Sub SetCustomTotals(ByVal totals As DevExpress.Web.ASPxPivotGrid.PivotGridCustomTotalCollection)
            Dim newTotals As List(Of PivotSummaryType) = GetCustomTotals()
            If CustomTotalsEqual(totals, newTotals) Then
                Return
            End If
            totals.Clear()
            For i As Integer = 0 To newTotals.Count - 1
                totals.Add(newTotals(i))
            Next i
        End Sub
        Private Function CustomTotalsEqual(ByVal totals As PivotGridCustomTotalCollection, ByVal newTotals As List(Of PivotSummaryType)) As Boolean
            If totals.Count <> newTotals.Count Then
                Return False
            End If
            For i As Integer = 0 To newTotals.Count - 1
                If Not totals.Contains(newTotals(i)) Then
                    Return False
                End If
            Next i
            Return True
        End Function
        Private Function GetCustomTotals() As List(Of PivotSummaryType)
            Dim res As New List(Of PivotSummaryType)()
            If average.Checked Then
                res.Add(PivotSummaryType.Average)
            End If
            If count.Checked Then
                res.Add(PivotSummaryType.Count)
            End If
            If max.Checked Then
                res.Add(PivotSummaryType.Max)
            End If
            If min.Checked Then
                res.Add(PivotSummaryType.Min)
            End If
            If stdev.Checked Then
                res.Add(PivotSummaryType.StdDev)
            End If
            If stdevp.Checked Then
                res.Add(PivotSummaryType.StdDevp)
            End If
            If sum.Checked Then
                res.Add(PivotSummaryType.Sum)
            End If
            If var.Checked Then
                res.Add(PivotSummaryType.Var)
            End If
            If varp.Checked Then
                res.Add(PivotSummaryType.Varp)
            End If
            If countdistinct.Checked Then
                res.Add(PivotSummaryType.CountDistinct)
            End If
            If median.Checked Then
                res.Add(PivotSummaryType.Median)
            End If
            If mode.Checked Then
                res.Add(PivotSummaryType.Mode)
            End If

            Return res
        End Function
    End Class
End Namespace
