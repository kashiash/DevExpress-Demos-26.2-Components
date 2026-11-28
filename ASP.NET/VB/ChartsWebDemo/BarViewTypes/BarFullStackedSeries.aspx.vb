Imports System
Imports DevExpress.Utils
Imports DevExpress.Web.Demos
Imports DevExpress.XtraCharts
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class BarFullStackedSeries
        Inherits ChartBasePage

        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 340
            End Get
        End Property

        Private Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim label As StackedBarSeriesLabel = CType(WebChartControl1.SeriesTemplate.Label, StackedBarSeriesLabel)
            If Not IsPostBack Then
                ComboBoxHelper.PrepareComboBox(cbTextOrientation, TextOrientation.Horizontal)
                ComboBoxHelper.PrepareComboBox(cbLabelPosition, New String() { "Top Inside", "Center", "Bottom Inside" })
                Dim series As SeriesBase = WebChartControl1.SeriesTemplate
                chbShowLabels.Checked = series.LabelsVisibility = DefaultBoolean.True
                Dim xyDiagram As XYDiagram2D = TryCast(WebChartControl1.Diagram, XYDiagram2D)
                If xyDiagram IsNot Nothing Then
                    chbShowTotalLabels.Checked = xyDiagram.DefaultPane.StackedBarTotalLabel.Visible
                End If
                If series IsNot Nothing AndAlso series.Label IsNot Nothing AndAlso (Not String.IsNullOrEmpty(series.Label.TextPattern)) Then
                    cbValueAsPercent.Checked = series.Label.TextPattern.Contains("VP")
                End If
                spnLabelIndent.Value = label.Indent
                cbTextOrientation.SelectedIndex = CInt(label.TextOrientation)
                Select Case label.Position
                    Case BarSeriesLabelPosition.TopInside
                        cbLabelPosition.Value = "Top Inside"
                    Case BarSeriesLabelPosition.Center
                        cbLabelPosition.Value = "Center"
                    Case BarSeriesLabelPosition.BottomInside
                        cbLabelPosition.Value = "Bottom Inside"
                    Case Else
                        cbLabelPosition.Value = "Center"
                End Select
            End If
            cbLabelPosition.ClientEnabled = chbShowLabels.Checked
            cbTextOrientation.ClientEnabled = chbShowLabels.Checked
            Dim indentEnabled As Boolean = chbShowLabels.Checked AndAlso (label.Position = BarSeriesLabelPosition.TopInside OrElse label.Position = BarSeriesLabelPosition.BottomInside)
            cbValueAsPercent.ClientEnabled = chbShowLabels.Checked
            spnLabelIndent.ClientEnabled = indentEnabled
        End Sub
        Private Sub PerformLabelPositionAction()
            Dim position As BarSeriesLabelPosition
            Select Case CStr(cbLabelPosition.Value)
                Case "Top Inside"
                    position = BarSeriesLabelPosition.TopInside
                Case "Center"
                    position = BarSeriesLabelPosition.Center
                Case "Bottom Inside"
                    position = BarSeriesLabelPosition.BottomInside
                Case Else
                    position = BarSeriesLabelPosition.Center
            End Select
            CType(WebChartControl1.SeriesTemplate.Label, StackedBarSeriesLabel).Position = position
        End Sub
        Private Sub PerformShowLabelsAction()
            WebChartControl1.SeriesTemplate.LabelsVisibility = If(chbShowLabels.Checked, DefaultBoolean.True, DefaultBoolean.False)
            WebChartControl1.CrosshairEnabled = If(chbShowLabels.Checked, DefaultBoolean.False, DefaultBoolean.True)
        End Sub
        Private Sub PerformShowTotalLabelsAction()
            Dim xyDiagram As XYDiagram2D = TryCast(WebChartControl1.Diagram, XYDiagram2D)
            If xyDiagram IsNot Nothing Then
                xyDiagram.DefaultPane.StackedBarTotalLabel.Visible = chbShowTotalLabels.Checked
            End If
        End Sub
        Private Sub PerformTextOrientationAction()
            WebChartControl1.SeriesTemplate.Label.TextOrientation = CType(cbTextOrientation.SelectedIndex, TextOrientation)
        End Sub
        Private Sub PerformValueAsPercentAction()
            Dim labelTextPattern As String = If(cbValueAsPercent.Checked, "{VP:P0}", "{V}K")
            WebChartControl1.SeriesTemplate.Label.TextPattern = labelTextPattern
        End Sub
        Private Sub PerformLabelIndentAction()
            CType(WebChartControl1.SeriesTemplate.Label, BarSeriesLabel).Indent = Convert.ToInt32(spnLabelIndent.Value)
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            If e.Parameter = "ShowLabels" Then
                PerformShowLabelsAction()
            ElseIf e.Parameter = "ShowTotalLabels" Then
                PerformShowTotalLabelsAction()
            ElseIf e.Parameter = "LabelPosition" Then
                PerformLabelPositionAction()
            ElseIf e.Parameter = "TextOrientation" Then
                PerformTextOrientationAction()
            ElseIf e.Parameter = "ValueAsPercent" Then
                PerformValueAsPercentAction()
            ElseIf e.Parameter = "LabelIndent" Then
                PerformLabelIndentAction()
            End If
        End Sub
    End Class
End Namespace
