Imports System
Imports System.Collections.Generic
Imports System.Drawing
Imports DevExpress.XtraCharts

Namespace DevExpress.Web.Demos
    Partial Public Class DrillDown
        Inherits ChartBasePage

        Private categories As List(Of String)

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim keys = DevAV.CategorizedProducts.Keys
            categories = New List(Of String)(keys.Count)
            For Each category As String In DevAV.CategorizedProducts.Keys
                categories.Add(category)
            Next category
            Dim diagram As XYDiagram = TryCast(WebChartControl1.Diagram, XYDiagram)
            If diagram IsNot Nothing Then
                diagram.AxisX.Label.Font = New Font(diagram.AxisX.Label.Font, FontStyle.Underline)
            End If
        End Sub
        Protected Sub WebChartControl1_BoundDataChanged(ByVal sender As Object, ByVal e As EventArgs)
            Dim diagram As XYDiagram = TryCast(WebChartControl1.Diagram, XYDiagram)
            If diagram IsNot Nothing AndAlso WebChartControl1.Series.Count > 0 Then
                diagram.AxisX.DateTimeScaleOptions.ScaleMode = ScaleMode.Automatic
                diagram.AxisX.DateTimeScaleOptions.AggregateFunction = AggregateFunction.Sum
                diagram.EnableAxisXZooming = WebChartControl1.Series(0).ActualArgumentScaleType = ScaleType.DateTime
                diagram.EnableAxisXScrolling = diagram.EnableAxisXZooming
            End If
        End Sub
        Protected Sub WebChartControl1_DrillDownStateChanged(ByVal sender As Object, ByVal e As DrillDownStateChangedEventArgs)
            Dim diagram As XYDiagram = TryCast(WebChartControl1.Diagram, XYDiagram)
            If diagram IsNot Nothing Then
                If TypeOf e.Series(0).View Is StackedBarSeriesView Then
                    diagram.Rotated = True
                    diagram.AxisX.Label.Font = New Font(diagram.AxisX.Label.Font, FontStyle.Underline)
                    WebChartControl1.CrosshairOptions.ShowArgumentLine = False
                    WebChartControl1.CrosshairOptions.CrosshairLabelMode = CrosshairLabelMode.ShowForNearestSeries
                    diagram.EnableAxisXScrolling = False
                    diagram.EnableAxisXZooming = False
                Else
                    diagram.Rotated = False
                    diagram.AxisX.Label.Font = New Font(diagram.AxisX.Label.Font, FontStyle.Regular)
                    WebChartControl1.CrosshairOptions.ShowArgumentLine = True
                    WebChartControl1.CrosshairOptions.CrosshairLabelMode = CrosshairLabelMode.ShowCommonForAllSeries
                    diagram.EnableAxisXScrolling = True
                    diagram.EnableAxisXZooming = True
                End If
            End If

            For Each item As DrillDownItem In e.States
                If item.Parameters.ContainsKey("ProductCategory") Then
                    WebChartControl1.PaletteBaseColorNumber = categories.IndexOf(item.Parameters("ProductCategory").ToString()) + 1
                    Return
                End If
            Next item
            WebChartControl1.PaletteBaseColorNumber = 0
        End Sub
    End Class
End Namespace
