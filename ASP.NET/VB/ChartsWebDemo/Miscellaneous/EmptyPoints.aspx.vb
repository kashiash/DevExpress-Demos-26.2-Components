Imports System
Imports DevExpress.XtraCharts
Imports DevExpress.XtraCharts.Web
Imports System.Drawing

Namespace DevExpress.Web.Demos
    Partial Public Class EmptyPoints
        Inherits ChartBasePage

        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 350
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            WebChartControl1.DataSource = WeatherInWashington.Data
            WebChartControl1.DataBind()
            If Not IsPostBack Then
                WebChartControl1.PaletteName = Palettes.BlueGreen.Name
                UpdateViewTypes(GetViewTypes())
            End If
        End Sub
        Private Function GetViewTypes(Optional ByVal index As String = "") As ViewType()
            Select Case index
                Case "1"
                    Return New ViewType() { ViewType.Line, ViewType.Bar, ViewType.RangeBar }
                Case "2"
                    Return New ViewType() { ViewType.Spline, ViewType.StepArea, ViewType.RangeArea }
                Case Else
                    Return New ViewType() { ViewType.Point, ViewType.StepLine, ViewType.Area }
            End Select
        End Function
        Private Sub UpdateEmptyPointOptions()
            Dim styleEnabled As Boolean = cbCustomStyle.Checked
            Dim palette As Palette = WebChartControl1.PaletteRepository(WebChartControl1.PaletteName)
            For i As Integer = 0 To WebChartControl1.Series.Count - 1
                Dim paletteEntry As PaletteEntry = palette(i)
                Dim series As Series = WebChartControl1.Series(i)
                Dim view As XYDiagramSeriesViewBase = CType(series.View, XYDiagramSeriesViewBase)
                Dim emptyPointOptions As EmptyPointOptions = view.EmptyPointOptions
                emptyPointOptions.ProcessPoints = ProcessEmptyPointsMode.Interpolate
                If styleEnabled Then
                    emptyPointOptions.Color = Color.FromArgb(100, paletteEntry.Color)
                    If TypeOf emptyPointOptions Is LineEmptyPointOptions Then
                        Dim lineOptions As LineEmptyPointOptions = CType(emptyPointOptions, LineEmptyPointOptions)
                        lineOptions.LineStyle.DashStyle = DashStyle.Dash
                        lineOptions.LineStyle.Thickness = CType(view, LineSeriesView).LineStyle.Thickness
                    ElseIf TypeOf emptyPointOptions Is AreaEmptyPointOptions Then
                        Dim areaOptions As AreaEmptyPointOptions = CType(emptyPointOptions, AreaEmptyPointOptions)
                        areaOptions.Border.Color = paletteEntry.Color
                    End If
                Else
                    emptyPointOptions.Color = Color.Empty
                End If
            Next i
        End Sub
        Private Sub UpdateViewTypes(ByVal viewTypes() As ViewType)
            If viewTypes Is Nothing OrElse viewTypes.Length <> WebChartControl1.Series.Count Then
                Return
            End If
            For i As Integer = 0 To WebChartControl1.Series.Count - 1
                Dim series As Series = WebChartControl1.Series(i)
                Dim viewType As ViewType = viewTypes(i)
                series.ChangeView(viewType)
                If i = WebChartControl1.Series.Count - 1 Then
                    If viewType.Equals(DevExpress.XtraCharts.ViewType.RangeArea) OrElse viewType.Equals(DevExpress.XtraCharts.ViewType.RangeBar) Then
                        series.ValueDataMembers.Clear()
                        series.ValueDataMembers.AddRange("DayTemperature", "NightTemperature")
                        series.CrosshairLabelPattern = "{S}: Day {V1}°C, Night {V2}°C"
                    Else
                        series.CrosshairLabelPattern = "{S}: {V}°C"
                    End If
                End If
            Next i
            UpdateEmptyPointOptions()
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            If e.Parameter = "ViewTypes" Then
                UpdateViewTypes(GetViewTypes(rbViewTypes.SelectedItem.Value.ToString()))
            ElseIf e.Parameter = "CustomStyle" Then
                UpdateEmptyPointOptions()
            End If
        End Sub
        Public Overrides Function ShowPaletteComboBox() As Boolean
            Return False
        End Function
    End Class
End Namespace
