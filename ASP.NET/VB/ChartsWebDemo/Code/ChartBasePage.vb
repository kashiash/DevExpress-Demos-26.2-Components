Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class ChartBasePage
        Inherits Page

        Private Const ContentPlaceholderID As String = "ContentHolder"
        Private Const TopOptionsPlaceholderID As String = "ControlOptionsTopHolder"

        Private Function GetContentHolder(ByVal placeholderID As String) As Control
            Return Form.FindControl(placeholderID)
        End Function
        Protected Overridable ReadOnly Property OptionsColumnMinWidth() As Integer
            Get
                Return OptionsRightBlockWidth - 20
            End Get
        End Property
        Protected Overridable ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 300
            End Get
        End Property
        Protected Overridable ReadOnly Property OptionsControlAreaMaxWidth() As Integer
            Get
                Return 764
            End Get
        End Property
        Protected Overridable ReadOnly Property SupportsTopOptions() As Boolean
            Get
                Return False
            End Get
        End Property

        Protected Overridable Function GetOptionsColumnCountMode(ByVal optionsLayout As ASPxFormLayout) As RecalculateColumnCountMode
            Return If(optionsLayout.Items.Count > 1, RecalculateColumnCountMode.RootGroup, RecalculateColumnCountMode.ChildGroups)
        End Function
        Protected Overrides Sub OnInit(ByVal e As EventArgs)
            MyBase.OnInit(e)
            If FindWebChartControl() IsNot Nothing Then
                Dim demoToolbar As Control = LoadControl("~/UserControls/ChartDemoToolbar.ascx")
                If demoToolbar IsNot Nothing Then
                    Dim placeholderID As String = If(SupportsTopOptions, TopOptionsPlaceholderID, ContentPlaceholderID)
                    Dim phContent As Control = GetContentHolder(placeholderID)
                    If phContent IsNot Nothing Then
                        phContent.Controls.AddAt(0, demoToolbar)
                    End If
                End If
            End If
        End Sub
        Protected Overrides Sub OnLoad(ByVal e As EventArgs)
            MyBase.OnLoad(e)
            If Not IsPostBack Then
                DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(OptionsControlAreaMaxWidth)
                Dim optionsHolder As Control = Form.FindControl("ControlOptionsHolder")
                If optionsHolder IsNot Nothing Then
                    Dim optionsLayout As ASPxFormLayout = TryCast(optionsHolder.FindControl("OptionsFormLayout"), ASPxFormLayout)
                    If optionsLayout IsNot Nothing Then
                        DemoHelper.Instance.PrepareControlOptions(optionsLayout, New ControlOptionsSettings With {.ColumnMinWidth = OptionsColumnMinWidth, .RightBlockWidth = OptionsRightBlockWidth, .ColumnCountMode = GetOptionsColumnCountMode(optionsLayout)})
                    End If
                End If
            End If
        End Sub
        Public Overridable Function FindWebChartControl() As WebChartControl
            Dim phContent As Control = GetContentHolder(ContentPlaceholderID)
            If phContent Is Nothing Then
                Return Nothing
            End If
            Return TryCast(phContent.FindControl("WebChartControl1"), WebChartControl)
        End Function
        Public Overridable Function ShowPaletteComboBox() As Boolean
            Return True
        End Function
        Public Overridable Sub OnPaletteChanged()
            'do nothing;
        End Sub
    End Class
End Namespace
