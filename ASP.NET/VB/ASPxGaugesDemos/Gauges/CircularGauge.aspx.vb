Imports DevExpress.Web
Imports DevExpress.Web.ASPxGauges
Imports DevExpress.Web.ASPxGauges.Base
Imports DevExpress.Web.ASPxGauges.Gauges.Circular
Imports DevExpress.Web.Demos
Imports DevExpress.XtraGauges.Core.Model
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class CircularGaugesPage
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = 500
            cbMode.Theme = DemoHelper.Instance.Theme
            ASPxPageControl1.Theme = DemoHelper.Instance.Theme

            Dim options = New ControlOptionsSettings() With {.ColumnMinWidth = 300, .RightBlockWidth = 400}
            DemoHelper.Instance.PrepareControlOptions(ScaleOptionsFormLayout, options)
            DemoHelper.Instance.PrepareControlOptions(NeedleOptionsFormLayout, options)
            DemoHelper.Instance.PrepareControlOptions(RangebarAndMarkerOptionsFormLayout, options)
            DemoHelper.Instance.PrepareControlOptions(StateIndicatorsOptionsFormLayout, options)

            If Not IsCallback Then
                GetGaugeScale(Me.gControl_Page1, 0, 0).Value = CSng(Me.value1.Number)
                GetGaugeScale(Me.gControl_Page2, 0, 0).Value = CSng(Me.value2.Number)
                GetGaugeScale(Me.gControl_Page3, 0, 0).Value = CSng(Me.value3.Number)
                GetGaugeScale(Me.gControl_Page4, 0, 0).Value = CSng(Me.value4.Number)
            End If

            ScaleOptionsFormLayout.Visible = False
            NeedleOptionsFormLayout.Visible = False
            RangebarAndMarkerOptionsFormLayout.Visible = False
            StateIndicatorsOptionsFormLayout.Visible = False

            Dim mode As Integer = Integer.Parse(cbMode.Value.ToString())
            ASPxPageControl1.ActiveTabIndex = mode

            Select Case mode
                Case 0
                    ScaleOptionsFormLayout.Visible = True
                Case 1
                    NeedleOptionsFormLayout.Visible = True
                Case 2
                    RangebarAndMarkerOptionsFormLayout.Visible = True
                Case 3
                    StateIndicatorsOptionsFormLayout.Visible = True
            End Select
        End Sub
        Protected Sub OnGauge1CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            Dim scale As ArcScaleComponent = GetGaugeScale(Me.gControl_Page1, 0, 0)
            scale.BeginUpdate()
            scale.Logarithmic = logarithmicScale.Checked
            If scale.IsLogarithmic = True Then
                scale.MaxValue = 100
            End If
            scale.Value = CSng(value1.Number)
            scale.RadiusX = CSng(radius.Number)
            scale.RadiusY = CSng(radius.Number)
            scale.StartAngle = CSng(startAngle.Number)
            scale.EndAngle = CSng(endAngle.Number)
            scale.MajorTickmark.TextOrientation = CType(CInt((textOrientation.Value)), LabelOrientation)
            scale.MajorTickmark.TextOffset = CSng(textOffset.Number)
            scale.MajorTickCount = CInt((majorTickCountEdit.Number))
            scale.MinorTickCount = CInt((minorTickCountEdit.Number))
            scale.MajorTickmark.ShapeOffset = CSng(majorTickOffset.Number)
            scale.MinorTickmark.ShapeOffset = CSng(minorTickOffset.Number)
            scale.EndUpdate()
        End Sub
        Protected Sub OnGauge2CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            Dim scale As ArcScaleComponent = GetGaugeScale(Me.gControl_Page2, 0, 0)
            Dim range As ArcScaleRangeBarComponent = GetGaugeRangeBar(Me.gControl_Page2, 0, 0)
            Dim marker As ArcScaleMarkerComponent = GetGaugeMarker(Me.gControl_Page2, 0, 0)
            scale.Value = CSng(value2.Number)
            range.BeginUpdate()
            range.AnchorValue = CSng(anchorValue.Number)
            range.StartOffset = CSng(startOffset.Number)
            range.EndOffset = CSng(endOffset.Number)
            range.EndUpdate()
            marker.BeginUpdate()
            marker.ShapeOffset = CSng(markerOffset.Number)
            marker.ShapeType = CType(CInt((markerShape.SelectedIndex)), MarkerPointerShapeType)
            marker.EndUpdate()
        End Sub
        Protected Sub OnGauge3CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            Dim scale As ArcScaleComponent = GetGaugeScale(Me.gControl_Page3, 0, 0)
            Dim needle As ArcScaleNeedleComponent = GetGaugeNeedle(Me.gControl_Page3, 0, 0)
            scale.Value = CSng(value3.Number)
            needle.StartOffset = CSng(needleStartOffset.Number)
            needle.EndOffset = CSng(needleEndOffset.Number)
        End Sub
        Protected Sub OnGauge4CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            Dim scale As ArcScaleComponent = GetGaugeScale(Me.gControl_Page4, 0, 0)
            scale.Value = CSng(value4.Number)
        End Sub
        Private Function GetGaugeScale(ByVal gaugeControl As ASPxGaugeControl, ByVal gaugeIndex As Integer, ByVal scaleIndex As Integer) As ArcScaleComponent
            Return DirectCast(gaugeControl.Gauges(gaugeIndex), ICircularGauge).Scales(scaleIndex)
        End Function
        Private Function GetGaugeRangeBar(ByVal gaugeControl As ASPxGaugeControl, ByVal gaugeIndex As Integer, ByVal rangeBarIndex As Integer) As ArcScaleRangeBarComponent
            Return DirectCast(gaugeControl.Gauges(gaugeIndex), ICircularGauge).RangeBars(rangeBarIndex)
        End Function
        Private Function GetGaugeMarker(ByVal gaugeControl As ASPxGaugeControl, ByVal gaugeIndex As Integer, ByVal markerIndex As Integer) As ArcScaleMarkerComponent
            Return DirectCast(gaugeControl.Gauges(gaugeIndex), ICircularGauge).Markers(markerIndex)
        End Function
        Private Function GetGaugeNeedle(ByVal gaugeControl As ASPxGaugeControl, ByVal gaugeIndex As Integer, ByVal needleIndex As Integer) As ArcScaleNeedleComponent
            Return DirectCast(gaugeControl.Gauges(gaugeIndex), ICircularGauge).Needles(needleIndex)
        End Function
    End Class
End Namespace
