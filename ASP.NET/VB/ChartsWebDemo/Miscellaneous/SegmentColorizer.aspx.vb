Imports System
Imports DevExpress.XtraCharts
Imports DevExpress.Utils
Imports DevExpress.XtraCharts.Web
Imports System.Drawing
Imports DevExpress.XtraCharts.Demos
Imports System.Collections

Namespace DevExpress.Web.Demos
    Partial Public Class SegmentColorizer
        Inherits ChartBasePage

        Private colorizers(2) As SegmentColorizerBase

        Private ReadOnly Property PointColorizer() As KeyColorColorizer
            Get
                Return CType(WebChartControl1.Series(0).View.Colorizer, KeyColorColorizer)
            End Get
        End Property

        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 360
            End Get
        End Property

        Private Sub InitColorizers()
            Dim rangeSegmentColorizer As New RangeSegmentColorizer() With {.Palette = New Palette("TemperaturePalette", New PaletteEntry() { New PaletteEntry(Color.DarkBlue), New PaletteEntry(Color.SteelBlue), New PaletteEntry(Color.LightBlue), New PaletteEntry(Color.Yellow), New PaletteEntry(Color.OrangeRed) })}
            rangeSegmentColorizer.RangeStops.AddRange(New Double() { -40, -35, -30, -25, -20, -15, -10, -5, 0, 5, 10, 15, 20, 25, 30 })
            colorizers(0) = rangeSegmentColorizer
            colorizers(1) = New TrendSegmentColorizer() With {.RisingTrendColor = Color.Red, .FallingTrendColor = Color.Blue}
            colorizers(2) = New PointBasedSegmentColorizer()
            UpdateKeyColorProvider()
        End Sub
        Private Sub InitControls()
            ComboBoxHelper.PrepareSegmentColorizerComboBox(cbColorizer)
            ComboBoxHelper.PrepareComboBox(cbView, ViewTypesItemsGenerator.CreateLineViewTypes(), ViewType.Line)
        End Sub
        Private Sub UpdateSegmentColorizer()
            Dim currentColorizer As SegmentColorizerBase = colorizers(cbColorizer.SelectedIndex)
            Dim view As LineSeriesView = CType(WebChartControl1.Series(0).View, LineSeriesView)
            view.SegmentColorizer = currentColorizer
            Dim isPointBasedColorizer As Boolean = TypeOf currentColorizer Is PointBasedSegmentColorizer
            PointColorizer.ShowInLegend = isPointBasedColorizer
            view.MarkerVisibility = If(isPointBasedColorizer, DefaultBoolean.True, DefaultBoolean.False)

        End Sub
        Private Sub UpdateKeyColorProvider()
            PointColorizer.KeyProvider = New MonthKeyProvider()
        End Sub

        Public Overrides Function ShowPaletteComboBox() As Boolean
            Return False
        End Function
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                InitControls()
            End If
            InitColorizers()
            UpdateSegmentColorizer()
            WebChartControl1.DataSource = XMLUtils.LoadDataTableFromXml("CityWeather.xml", "CityWeather")
            WebChartControl1.DataBind()
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            If e.Parameter = "Colorizer" Then
                UpdateSegmentColorizer()
            ElseIf e.Parameter = "View" Then
                WebChartControl1.Series(0).ChangeView(DirectCast(System.Enum.Parse(GetType(ViewType), cbView.SelectedItem.Text), ViewType))
                UpdateKeyColorProvider()
            End If
        End Sub
    End Class

    Public Class MonthKeyProvider
        Implements IColorizerKeyProvider

        Private Function IColorizerKeyProvider_GetKey(ByVal colorKey As Object) As Object Implements IColorizerKeyProvider.GetKey
            Return String.Format("{0:MMMM}", colorKey)
        End Function
    End Class
End Namespace
