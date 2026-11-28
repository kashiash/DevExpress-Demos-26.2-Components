Imports System
Imports DevExpress.Utils
Imports DevExpress.Web.Demos
Imports DevExpress.XtraCharts
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class BarStackedSeries
        Inherits ChartBasePage

        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 340
            End Get
        End Property

        Private Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim label As StackedBarSeriesLabel = CType(WebChartControl1.SeriesTemplate.Label, StackedBarSeriesLabel)
            WebChartControl1.DataSource = AgeStructure.GetDataByMaleAge()
            WebChartControl1.DataBind()
            If Not IsPostBack Then
                ComboBoxHelper.PrepareComboBox(cbTextOrientation, TextOrientation.Horizontal)
                ComboBoxHelper.PrepareComboBox(cbLabelPosition, New String() { "Top Inside", "Center", "Bottom Inside" })
                chbShowLabels.Checked = WebChartControl1.SeriesTemplate.LabelsVisibility = DefaultBoolean.True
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
                Dim xyDiagram As XYDiagram = TryCast(WebChartControl1.Diagram, XYDiagram)
                If xyDiagram IsNot Nothing Then
                    chbShowTotalLabels.Checked = xyDiagram.DefaultPane.StackedBarTotalLabel.Visible
                End If
            End If
            cbLabelPosition.ClientEnabled = chbShowLabels.Checked
            cbTextOrientation.ClientEnabled = chbShowLabels.Checked
            Dim indentEnabled As Boolean = chbShowLabels.Checked AndAlso (label.Position = BarSeriesLabelPosition.TopInside OrElse label.Position = BarSeriesLabelPosition.BottomInside)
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
            Dim diagram As XYDiagram = TryCast(WebChartControl1.Diagram, XYDiagram)
            If diagram IsNot Nothing Then
                diagram.DefaultPane.StackedBarTotalLabel.Visible = chbShowTotalLabels.Checked
            End If
        End Sub
        Private Sub PerformTextOrientationAction()
            WebChartControl1.SeriesTemplate.Label.TextOrientation = CType(cbTextOrientation.SelectedIndex, TextOrientation)
        End Sub
        Private Sub PerformLabelIndentAction()
            CType(WebChartControl1.SeriesTemplate.Label, BarSeriesLabel).Indent = Convert.ToInt32(spnLabelIndent.Value)
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            Select Case e.Parameter
                Case "ShowLabels"
                    PerformShowLabelsAction()
                Case "ShowTotalLabels"
                    PerformShowTotalLabelsAction()
                Case "LabelPosition"
                    PerformLabelPositionAction()
                Case "TextOrientation"
                    PerformTextOrientationAction()
                Case "LabelIndent"
                    PerformLabelIndentAction()
            End Select
        End Sub
    End Class
End Namespace
