Imports System
Imports System.Collections.Generic
Imports System.Web.UI
Imports DevExpress.Data.PivotGrid
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class OLAP_CustomTotals
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim [error] As String = OLAPConnector.TryConnect(pivotGrid)
            If Not String.IsNullOrEmpty([error]) Then
                Dim errorPanel As Control = OLAPConnector.CreateErrorPanel([error])
                pivotGrid.Parent.Controls.AddAt(0, errorPanel)
            End If
            SetCustomTotals(fieldCategoryName.CustomTotals)
        End Sub
            Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 230, .RightBlockWidth = 230, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
            End Sub
        Private Sub SetCustomTotals(ByVal totals As DevExpress.Web.ASPxPivotGrid.PivotGridCustomTotalCollection)
            totals.Clear()
            If average.Checked = True Then
                totals.Add(PivotSummaryType.Average)
            End If
            If count.Checked = True Then
                totals.Add(PivotSummaryType.Count)
            End If
            If max.Checked = True Then
                totals.Add(PivotSummaryType.Max)
            End If
            If min.Checked = True Then
                totals.Add(PivotSummaryType.Min)
            End If
            If stdev.Checked = True Then
                totals.Add(PivotSummaryType.StdDev)
            End If
            If stdevp.Checked = True Then
                totals.Add(PivotSummaryType.StdDevp)
            End If
            If sum.Checked = True Then
                totals.Add(PivotSummaryType.Sum)
            End If
            If var.Checked = True Then
                totals.Add(PivotSummaryType.Var)
            End If
            If varp.Checked = True Then
                totals.Add(PivotSummaryType.Varp)
            End If
            If countdistinct.Checked = True Then
                totals.Add(PivotSummaryType.CountDistinct)
            End If
            If median.Checked = True Then
                totals.Add(PivotSummaryType.Median)
            End If
            If mode.Checked = True Then
                totals.Add(PivotSummaryType.Mode)
            End If
        End Sub
        Private Sub SetProductsFilter()
            Dim values() As Object = fieldProducts.GetUniqueValues()
            Dim includedValues As New List(Of Object)(values.Length \ 3)
            For i As Integer = 0 To values.Length - 1
                If i Mod 3 = 0 Then
                    includedValues.Add(values(i))
                End If
            Next i
            fieldProducts.FilterValues.ValuesIncluded = includedValues.ToArray()
        End Sub
        Protected Sub pivotGrid_DataBound(ByVal sender As Object, ByVal e As EventArgs)
            If (Not IsPostBack) AndAlso pivotGrid.IsDataBound Then
                SetProductsFilter()
                fieldCategoryName.ExpandValue("Beverages")
            End If
        End Sub
    End Class
End Namespace
