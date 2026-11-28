Imports System
Imports System.Collections
Imports DevExpress.Utils
Imports DevExpress.XtraCharts
Imports DevExpress.XtraCharts.Demos
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class RenderFormatDemo
        Inherits ChartBasePage

        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 390
            End Get
        End Property

        Private Sub InitControls()
            ComboBoxHelper.PrepareComboBox(cbSeriesView, DirectCast(ViewTypesItemsGenerator.CreateViewTypes(), ICollection), ViewType.Area)
            ComboBoxHelper.PrepareComboBox(cbRenderFormat, System.Enum.GetNames(GetType(RenderFormat)), RenderFormat.Svg.ToString())
            UpdateChart(DirectCast(System.Enum.Parse(GetType(ViewType), cbSeriesView.SelectedItem.Text), ViewType))
        End Sub
        Private Sub UpdateChart(ByVal selectedViewType As ViewType)
            Dim generatedSeries() As Series = SeriesGenerator.GenerateSeries(selectedViewType)
            WebChartControl1.Series.Clear()
            If generatedSeries IsNot Nothing Then
                WebChartControl1.Series.AddRange(generatedSeries)
            End If
        End Sub
        Private Sub PerformShowLabelsAction()
            For Each series As Series In WebChartControl1.Series
                series.LabelsVisibility = If(cbShowLabels.Checked, DefaultBoolean.True, DefaultBoolean.False)
                series.Label.TextPattern = "{V:F}"
            Next series
            WebChartControl1.CrosshairEnabled = If(cbShowLabels.Checked, DefaultBoolean.False, DefaultBoolean.True)
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                InitControls()
            End If
            UpdateChart(DirectCast(System.Enum.Parse(GetType(ViewType), cbSeriesView.SelectedItem.Text), ViewType))
            WebChartControl1.RenderFormat = DirectCast(System.Enum.Parse(GetType(RenderFormat), cbRenderFormat.SelectedItem.Text), RenderFormat)
            PerformShowLabelsAction()
        End Sub
        Public Overrides Function FindWebChartControl() As WebChartControl
            Return WebChartControl1
        End Function
    End Class
End Namespace
