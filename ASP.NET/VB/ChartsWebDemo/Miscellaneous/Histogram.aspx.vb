Imports System
Imports DevExpress.XtraCharts
Imports DevExpress.Utils
Imports DevExpress.XtraCharts.Web
Imports System.Drawing
Imports System.Collections.Generic

Namespace DevExpress.Web.Demos
    Partial Public Class Histogram
        Inherits ChartBasePage

        Public Shared Function ConvertToSeriesPoints(ByVal points() As Point, ByVal toEmptyPoints As Boolean) As SeriesPoint()
            Dim seriesPoints(points.Length - 1) As SeriesPoint
            For i As Integer = 0 To points.Length - 1
                If toEmptyPoints Then
                    seriesPoints(i) = New SeriesPoint(points(i).X)
                Else
                    seriesPoints(i) = New SeriesPoint(points(i).X, New Double() { points(i).Y })
                End If
            Next i
            Return seriesPoints
        End Function

        Private ReadOnly random As DevExpress.Data.Utils.NonCryptographicRandom = DevExpress.Data.Utils.NonCryptographicRandom.Default

        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 360
            End Get
        End Property

        Private Sub InitControls()
            ComboBoxHelper.PrepareDivisionModeComboBox(cbDivisionMode, IntervalDivisionMode.Width)
            spnWidth.Value = 5
            spnCount.Value = 80
            spnCount.ClientEnabled = False
            spnSeriesCount.Value = 3
            ComboBoxHelper.PrepareComboBox(cbView, New List(Of ViewType) From {ViewType.RangeBar, ViewType.SplineArea}, ViewType.RangeBar)
        End Sub
        Private Sub GenerateData()
            Dim points As New List(Of Point())()
            points.Add(PointGenerator.GenerateCluster(DevExpress.Data.Utils.NonCryptographicRandom.Default, random.Next(20, 70), random.Next(120, 180), random.Next(0, 10), random.Next(70, 120), 800))
            points.Add(PointGenerator.GenerateCluster(DevExpress.Data.Utils.NonCryptographicRandom.Default, random.Next(0, 10), random.Next(70, 120), random.Next(40, 80), random.Next(160, 200), 800))
            points.Add(PointGenerator.GenerateCluster(DevExpress.Data.Utils.NonCryptographicRandom.Default, random.Next(60, 100), random.Next(160, 200), random.Next(40, 80), random.Next(160, 200), 800))
            For i As Integer = 0 To points.Count - 1
                WebChartControl1.Series(i * 2).Points.Clear()
                WebChartControl1.Series(i * 2).Points.AddRange(ConvertToSeriesPoints(points(i), False))
                WebChartControl1.Series(i * 2 + 1).Points.Clear()
                WebChartControl1.Series(i * 2 + 1).Points.AddRange(ConvertToSeriesPoints(points(i), True))
            Next i
            WebChartControl1.DataBind()
        End Sub
        Private Sub UpdateDivisionMode()
            Dim mode As IntervalDivisionMode = DirectCast(System.Enum.Parse(GetType(IntervalDivisionMode), cbDivisionMode.SelectedItem.Text), IntervalDivisionMode)
            CType(WebChartControl1.Diagram, XYDiagram).SecondaryAxesX(0).NumericScaleOptions.IntervalOptions.DivisionMode = mode
        End Sub
        Private Sub UpdateIntervalWidth()
            Dim width As Double = Convert.ToDouble(spnWidth.Value)
            CType(WebChartControl1.Diagram, XYDiagram).SecondaryAxesX(0).NumericScaleOptions.IntervalOptions.Width = width
        End Sub
        Private Sub UpdateIntervalsCount()
            Dim count As Integer = Convert.ToInt32(spnCount.Value)
            CType(WebChartControl1.Diagram, XYDiagram).SecondaryAxesX(0).NumericScaleOptions.IntervalOptions.Count = count
        End Sub
        Private Sub UpdateViewType()
            Dim newViewType As ViewType = DirectCast(System.Enum.Parse(GetType(ViewType), cbView.SelectedItem.Text), ViewType)
            For i As Integer = 1 To WebChartControl1.Series.Count - 1 Step 2
                Dim series As Series = WebChartControl1.Series(i)
                series.ChangeView(newViewType)
                Dim rangeSeriesView As BarSeriesView = TryCast(series.View, BarSeriesView)
                If rangeSeriesView IsNot Nothing Then
                    rangeSeriesView.BarWidth = 1
                    series.CrosshairLabelPattern = "{A}: {V2}"
                    rangeSeriesView.FillStyle.FillMode = FillMode.Solid
                ElseIf TypeOf series.View Is SplineAreaSeriesView Then
                    series.CrosshairLabelPattern = "{A}: {V}"
                    CType(series.View, SplineAreaSeriesView).FillStyle.FillMode = FillMode.Solid
                    CType(series.View, SplineAreaSeriesView).MarkerVisibility = DefaultBoolean.False
                End If
            Next i
        End Sub
        Private Sub ChangeSeriesCount()
            Dim count As Integer = Convert.ToInt32(spnSeriesCount.Value)
            For i As Integer = 0 To WebChartControl1.Series.Count - 1
                WebChartControl1.Series(i).Visible = count * 2 > i
            Next i
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                InitControls()
                GenerateData()
            End If
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            If e.Parameter = "DivisionMode" Then
                UpdateDivisionMode()
            ElseIf e.Parameter = "Width" Then
                UpdateIntervalWidth()
            ElseIf e.Parameter = "Count" Then
                UpdateIntervalsCount()
            ElseIf e.Parameter = "View" Then
                UpdateViewType()
            ElseIf e.Parameter = "SeriesCount" Then
                ChangeSeriesCount()
            ElseIf e.Parameter = "GeneratePoints" Then
                GenerateData()
            End If
        End Sub
        Protected Sub WebChartControl1_CustomDrawSeries(ByVal sender As Object, ByVal e As CustomDrawSeriesEventArgs)
            Dim paletteEntries() As PaletteEntry = WebChartControl1.GetPaletteEntries(WebChartControl1.Series.Count \ 2)
            e.SeriesDrawOptions.Color = Color.FromArgb(100, paletteEntries(WebChartControl1.Series.IndexOf(e.Series) \ 2).Color)
        End Sub
    End Class
End Namespace
