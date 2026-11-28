Imports System
Imports System.Collections.Generic
Imports System.Drawing
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Data.Filtering
Imports DevExpress.Utils
Imports DevExpress.XtraCharts
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class WaterfallSeries
        Inherits ChartBasePage

        Private Sub SetupSeries(ByVal binaryOperatorType As BinaryOperatorType, ByVal legendVisibility As DefaultBoolean, ByVal risingColor As Color, ByVal fallingColor As Color)
            WebChartControl1.SeriesTemplate.FilterCriteria = New BinaryOperator("Factor", "Imbalance", binaryOperatorType)
            Dim view As WaterfallSeriesView = CType(WebChartControl1.SeriesTemplate.View, WaterfallSeriesView)
            view.RisingBarColor = risingColor
            view.FallingBarColor = fallingColor
            WebChartControl1.Legend.Visibility = legendVisibility
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim paletteName As String = "Palette"
            Dim palette As New Palette(paletteName, New PaletteEntry() {
                New PaletteEntry(Color.FromArgb(64, 68, 108)),
                New PaletteEntry(Color.FromArgb(218, 88, 89)),
                New PaletteEntry(Color.FromArgb(196, 220, 255)),
                New PaletteEntry(Color.FromArgb(84, 131, 213)),
                New PaletteEntry(Color.FromArgb(146, 206, 181))
            })
            WebChartControl1.PaletteRepository.Add(paletteName, palette)
            WebChartControl1.PaletteName = paletteName
            Dim seriesColorizer As New SeriesKeyColorColorizer()
            seriesColorizer.Keys.AddRange(New String() { "Fuel/Industry Emissions", "Land-Use Emissions", "Atmospheric Growth", "Ocean Sink", "Land Sink" })
            WebChartControl1.SeriesTemplate.SeriesColorizer = seriesColorizer

            SetupSeries(BinaryOperatorType.Equal, DefaultBoolean.False, Color.FromArgb(218, 88, 89), Color.FromArgb(146, 206, 181))
            WebChartControl1.DataSource = XMLUtils.LoadDataTableFromXml("Carbon.xml", "CarbonContribution")
            WebChartControl1.DataBind()
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            If rgDataAggregation.SelectedIndex = 0 Then
                SetupSeries(BinaryOperatorType.Equal, DefaultBoolean.False, Color.FromArgb(218, 88, 89), Color.FromArgb(146, 206, 181))
            Else
                SetupSeries(BinaryOperatorType.NotEqual, DefaultBoolean.True, Color.Empty, Color.Empty)
            End If
        End Sub
    End Class
End Namespace
