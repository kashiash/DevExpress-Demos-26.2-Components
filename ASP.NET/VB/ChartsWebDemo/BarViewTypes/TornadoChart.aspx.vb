Imports System
Imports System.Collections.Generic
Imports System.Drawing
Imports DevExpress.Utils
Imports DevExpress.XtraCharts
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class TornadoChart
        Inherits ChartBasePage

        Public Class TwoKeyColorizer
            Inherits SeriesColorizerBase

            Private ReadOnly separator As Char
            Private ReadOnly firstKeys As Dictionary(Of String, Integer)
            Private ReadOnly secondaryKeys As Dictionary(Of String, Integer)
            Private ReadOnly chart As WebChartControl

            Public Sub New(ByVal chart As WebChartControl, ByVal separator As Char, ByVal firstKeys As Dictionary(Of String, Integer), ByVal secondaryKeys As Dictionary(Of String, Integer))
                Me.chart = chart
                Me.separator = separator
                Me.firstKeys = firstKeys
                Me.secondaryKeys = secondaryKeys
            End Sub
            Public Overrides Function GetSeriesColor(ByVal seriesKey As Object, ByVal palette As Palette) As Color
                Dim name As String = seriesKey.ToString()
                Dim keys() As String = name.Split(separator)
                If keys.Length = 2 Then
                    keys(1) = keys(1).TrimStart()
                    Dim index1 As Integer = Nothing, index2 As Integer = Nothing
                    If firstKeys.TryGetValue(keys(0), index1) AndAlso secondaryKeys.TryGetValue(keys(1), index2) Then
                        Dim entries() As PaletteEntry = chart.GetPaletteEntries(palette.Count * secondaryKeys.Count)
                        Return entries(index1 + index2 * palette.Count).Color
                    End If
                End If
                Return Color.Empty
            End Function
            Protected Overrides Function CreateObjectForClone() As ChartElement
                Return New TwoKeyColorizer(chart, separator, firstKeys, secondaryKeys)
            End Function
        End Class
        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 330
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            WebChartControl1.DataSource = AgeStructure.GetGenderAgeItemsWithPopulation()
            WebChartControl1.SeriesTemplate.SeriesColorizer = ConstructGenderColorizer()
            WebChartControl1.DataBind()
            If Not IsPostBack Then
                chbShowLabel.Checked = WebChartControl1.SeriesTemplate.LabelsVisibility = DefaultBoolean.True
                Dim xyDiagram As XYDiagram = TryCast(WebChartControl1.Diagram, XYDiagram)
                If xyDiagram IsNot Nothing Then
                    chbShowTotalLabel.Checked = xyDiagram.DefaultPane.StackedBarTotalLabel.Visible
                End If
            End If
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            Select Case e.Parameter
                Case "ShowLabels"
                    WebChartControl1.SeriesTemplate.LabelsVisibility = If(chbShowLabel.Checked, DefaultBoolean.True, DefaultBoolean.False)
                    WebChartControl1.SeriesTemplate.ToolTipEnabled = If(chbShowLabel.Checked, DefaultBoolean.False, DefaultBoolean.True)
                    WebChartControl1.CrosshairEnabled = If(chbShowLabel.Checked, DefaultBoolean.False, DefaultBoolean.True)
                Case "ShowTotalLabels"
                    Dim xyDiagram As XYDiagram = TryCast(WebChartControl1.Diagram, XYDiagram)
                    If xyDiagram IsNot Nothing Then
                        xyDiagram.DefaultPane.StackedBarTotalLabel.Visible = chbShowTotalLabel.Checked
                    End If
            End Select
        End Sub
        Private Function ConstructGenderColorizer() As SeriesColorizerBase
            Dim firstKeys As New Dictionary(Of String, Integer)() From {
                {"Male", 0 },
                {"Female", 1 }
            }
            Dim secondaryKeys As New Dictionary(Of String, Integer)() From {
                {"0-14 years", 0 },
                {"15-64 years", 1 },
                {"65 years and older", 2 }
            }
            Return New TwoKeyColorizer(WebChartControl1, ":"c, firstKeys, secondaryKeys)
        End Function
        Protected Sub WebChartControl1_CustomDrawAxisLabel(ByVal sender As Object, ByVal e As CustomDrawAxisLabelEventArgs)
            Dim axisValue As Double = Nothing
            If Double.TryParse(e.Item.AxisValue.ToString(), axisValue) AndAlso axisValue < 0 Then
                e.Item.Text = (-axisValue).ToString("0,,")
            End If
        End Sub
        Protected Sub WebChartControl1_CustomDrawSeriesPoint(ByVal sender As Object, ByVal e As CustomDrawSeriesPointEventArgs)
            Dim number As Double = Nothing
            If Double.TryParse(e.LabelText, number) AndAlso number < 0 Then
                e.LabelText = (-number).ToString()
            End If
        End Sub
        Protected Sub WebChartControl1_CustomizeStackedBarTotalLabel(ByVal sender As Object, ByVal e As CustomizeStackedBarTotalLabelEventArgs)
            Dim number As Double = Nothing
            If Double.TryParse(e.Text, number) AndAlso number < 0 Then
                e.Text = (-number).ToString() & " M"
            End If
            If number >= 0 Then
                e.Text &= " M"
            End If
        End Sub
        Protected Sub WebChartControl1_BoundDataChanged(ByVal sender As Object, ByVal e As EventArgs)
            For Each series As Series In WebChartControl1.Series
                If DirectCast(series.Tag, GenderAgeInfo).Gender = "Male" Then
                    series.Legend = WebChartControl1.Legends(0)
                End If
            Next series
        End Sub
        Public Overrides Sub OnPaletteChanged()
            MyBase.OnPaletteChanged()
            WebChartControl1.RefreshData()
        End Sub
    End Class
End Namespace
