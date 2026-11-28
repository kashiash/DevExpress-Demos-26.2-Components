Imports System
Imports System.Collections.Generic
Imports DevExpress.Web
Imports DevExpress.Utils
Imports DevExpress.XtraCharts
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class BubbleSeries
        Inherits ChartBasePage

        Private ReadOnly Property View() As BubbleSeriesView
            Get
                Return CType(WebChartControl1.Series(0).View, BubbleSeriesView)
            End Get
        End Property
        Private ReadOnly Property Label() As BubbleSeriesLabel
            Get
                Return CType(WebChartControl1.Series(0).Label, BubbleSeriesLabel)
            End Get
        End Property
        Private ReadOnly Property Series() As Series
            Get
                Return WebChartControl1.Series(0)
            End Get
        End Property
        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 340
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                cbShowLabels.Checked = Series.LabelsVisibility = DefaultBoolean.True
                cbLabelPosition.SelectedIndex = CInt(Label.Position)
                ComboBoxHelper.PrepareMarkerKindComboBox(cbMarkerKind, View.BubbleMarkerOptions.Kind, View.BubbleMarkerOptions.StarPointCount)
                cbLabelPosition.ClientEnabled = False
            End If
        End Sub
        Protected Sub WebChartControl1_CustomDrawSeriesPoint(ByVal sender As Object, ByVal e As CustomDrawSeriesPointEventArgs)
            e.LegendText = DirectCast(e.SeriesPoint.Tag, BubbleDataItem).Title
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            Select Case e.Parameter
                Case "ShowLabels"
                    Series.LabelsVisibility = If(cbShowLabels.Checked, DefaultBoolean.True, DefaultBoolean.False)
                    WebChartControl1.ToolTipEnabled = If(cbShowLabels.Checked, DevExpress.Utils.DefaultBoolean.False, DevExpress.Utils.DefaultBoolean.True)
                Case "LabelPosition"
                    Label.Position = CType(cbLabelPosition.SelectedIndex, PointLabelPosition)
                Case "Transparency"
                    View.Transparency = Convert.ToByte(cbTransparency.Value)
                Case "MarkerKind"
                    Dim item As MarkerKindItem = ComboBoxHelper.GetSelectedMarkerKindItem(cbMarkerKind)
                    View.BubbleMarkerOptions.Kind = item.MarkerKind
                    Dim starItem As StarMarkerKindItem = TryCast(item, StarMarkerKindItem)
                    If starItem IsNot Nothing Then
                        View.BubbleMarkerOptions.StarPointCount = starItem.PointCount
                    End If
                Case "MaxSize"
                    Dim maxSize As Double = Convert.ToDouble(speMaxBubbleSize.Value)
                    If maxSize > View.MinSize Then
                        View.MaxSize = maxSize
                    End If
                Case "MinSize"
                    Dim minSize As Double = Convert.ToDouble(speMinBubbleSize.Value)
                    If minSize < View.MaxSize Then
                        View.MinSize = minSize
                    End If
            End Select
        End Sub
    End Class
End Namespace
