Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Data.Filtering
Imports DevExpress.Web.ASPxPivotGrid
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Templates_FieldValueTemplates
        Inherits Page

        Shared Sub New()
            CriteriaOperator.RegisterCustomFunction(New GetChineseMonthFunction())
            CriteriaOperator.RegisterCustomFunction(New GetMoonPhaseFunction())
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(80)
            fieldShippedDate.ValueTemplate = New YearValueTemplate()
            SetUpFieldExpression()
            ASPxComboBox1.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub ASPxPivotGrid1_CustomCallback(ByVal sender As Object, ByVal e As PivotGridCustomCallbackEventArgs)
            ASPxPivotGrid1.Filter.Clear()
            SetUpFieldExpression()
        End Sub

        Private Sub SetUpFieldExpression()
            If ASPxComboBox1.SelectedItem.Text = "Moon Phase" Then
                fieldShippedDate.DataBinding = New ExpressionDataBinding("GetMoonPhase([ShippedDate])")
                fieldShippedDate.Caption = "Moon Phase"
            Else
                fieldShippedDate.DataBinding = New ExpressionDataBinding("GetChineseMonth([ShippedDate])")
                fieldShippedDate.Caption = "Chinese Calendar"
            End If
        End Sub

        Protected Sub ASPxPivotGrid1_FieldValueDisplayText(ByVal sender As Object, ByVal e As PivotFieldDisplayTextEventArgs)
            If ReferenceEquals(e.Field, fieldShippedDate) Then
                If e.IsPopulatingFilterDropdown AndAlso ASPxComboBox1.SelectedItem.Text = "Moon Phase" Then
                    e.DisplayText = If(e.Value Is Nothing, String.Empty, GetMoonPhaseFunction.MoonPhaseName(Convert.ToInt32(e.Value)))
                End If
                If e.IsPopulatingFilterDropdown AndAlso ASPxComboBox1.SelectedItem.Text = "Chinese Calendar" Then
                    e.DisplayText = If(e.Value Is Nothing, String.Empty, GetChineseMonthFunction.ChineseMonthName(Convert.ToInt32(e.Value)))
                End If
            End If
        End Sub
    End Class

    Friend Class YearValueTemplate
        Implements ITemplate

        Public Sub InstantiateIn(ByVal container As Control) Implements ITemplate.InstantiateIn
            Dim fieldValue As PivotGridFieldValueTemplateContainer = CType(container, PivotGridFieldValueTemplateContainer)
            If CStr(fieldValue.Field.Caption) = "Moon Phase" Then
                Dim moonPhase As New Image()
                moonPhase.Width = Unit.Pixel(50)
                moonPhase.Height = Unit.Pixel(50)
                moonPhase.ImageUrl = GetMoonPhaseImageName(GetMoonPhaseFunction.MoonPhaseName(CInt((fieldValue.Value))))
                moonPhase.AlternateText = "Moon phase"
                container.Controls.Add(moonPhase)
                Return
            Else
                container.Controls.Add(New LiteralControl(GetChineseMonthFunction.ChineseMonthName(CInt((fieldValue.Value)))))
                Return
            End If
        End Sub
        Private Function GetMoonPhaseImageName(ByVal phase As String) As String
'#pragma warning disable DX0025 ' uses predefined values to build path
            Return String.Format("~/Content/MoonPhase/{0}.gif", phase.Replace(" ", ""))
'#pragma warning restore DX0025
        End Function
    End Class

    Public Class GetChineseMonthFunction
        Implements ICustomFunctionOperator

        Public Shared Function ChineseMonthName(ByVal month As Integer) As String
'#pragma warning disable DX0017 'Using non-latin letters for a demo purpose
            Select Case month
                Case 0
                    Return "立春"
                Case 1
                    Return "雨水"
                Case 2
                    Return String.Format("{0}{1}", ChrW(&H5553), ChrW(&H87C4)) '"啓蟄";
                Case 3
                    Return "春分"
                Case 4
                    Return "清明"
                Case 5
                    Return "穀雨"
                Case 6
                    Return "立夏"
                Case 7
                    Return "小滿"
                Case 8
                    Return "芒種"
                Case 9
                    Return "夏至"
                Case 10
                    Return "小暑"
                Case 11
                    Return "大暑"
                Case 12
                    Return "立秋"
                Case 13
                    Return "處暑"
                Case 14
                    Return "白露"
                Case 15
                    Return "秋分"
                Case 16
                    Return "寒露"
                Case 17
                    Return "霜降"
                Case 18
                    Return "立冬"
                Case 19
                    Return "小雪"
                Case 20
                    Return "大雪"
                Case 21
                    Return "冬至"
                Case 22
                    Return "小寒"
                Case 23
                    Return "大寒"
'#pragma warning restore DX0017
            End Select
            Throw New Exception("Invalid date")
        End Function

        Public Function ChineseMonth(ByVal [date] As Date) As Integer
            If [date].Month = 2 AndAlso [date].Day >= 4 AndAlso [date].Day < 19 Then
                Return 0
            End If
            If ([date].Month = 2 AndAlso [date].Day >= 19) OrElse ([date].Month = 3 AndAlso [date].Day < 5) Then
                Return 1
            End If
            If [date].Month = 3 AndAlso [date].Day >= 5 AndAlso [date].Day < 21 Then
                Return 2
            End If
            If ([date].Month = 3 AndAlso [date].Day >= 21) OrElse ([date].Month = 4 AndAlso [date].Day < 5) Then
                Return 3
            End If
            If [date].Month = 4 AndAlso [date].Day >= 5 AndAlso [date].Day < 20 Then
                Return 4
            End If
            If ([date].Month = 4 AndAlso [date].Day >= 20) OrElse ([date].Month = 5 AndAlso [date].Day < 6) Then
                Return 5
            End If
            If [date].Month = 5 AndAlso [date].Day >= 6 AndAlso [date].Day < 21 Then
                Return 6
            End If
            If ([date].Month = 5 AndAlso [date].Day >= 21) OrElse ([date].Month = 6 AndAlso [date].Day < 6) Then
                Return 7
            End If
            If [date].Month = 6 AndAlso [date].Day >= 6 AndAlso [date].Day < 21 Then
                Return 8
            End If
            If ([date].Month = 6 AndAlso [date].Day >= 21) OrElse ([date].Month = 7 AndAlso [date].Day < 7) Then
                Return 9
            End If
            If [date].Month = 7 AndAlso [date].Day >= 7 AndAlso [date].Day < 23 Then
                Return 10
            End If
            If ([date].Month = 7 AndAlso [date].Day >= 23) OrElse ([date].Month = 8 AndAlso [date].Day < 7) Then
                Return 11
            End If
            If [date].Month = 8 AndAlso [date].Day >= 7 AndAlso [date].Day < 23 Then
                Return 12
            End If
            If ([date].Month = 8 AndAlso [date].Day >= 23) OrElse ([date].Month = 9 AndAlso [date].Day < 8) Then
                Return 13
            End If
            If [date].Month = 9 AndAlso [date].Day >= 8 AndAlso [date].Day < 23 Then
                Return 14
            End If
            If ([date].Month = 9 AndAlso [date].Day >= 23) OrElse ([date].Month = 10 AndAlso [date].Day < 8) Then
                Return 15
            End If
            If [date].Month = 10 AndAlso [date].Day >= 8 AndAlso [date].Day < 23 Then
                Return 16
            End If
            If ([date].Month = 10 AndAlso [date].Day >= 23) OrElse ([date].Month = 11 AndAlso [date].Day < 7) Then
                Return 17
            End If
            If [date].Month = 11 AndAlso [date].Day >= 7 AndAlso [date].Day < 22 Then
                Return 18
            End If
            If ([date].Month = 11 AndAlso [date].Day >= 22) OrElse ([date].Month = 12 AndAlso [date].Day < 7) Then
                Return 19
            End If
            If [date].Month = 12 AndAlso [date].Day >= 7 AndAlso [date].Day < 22 Then
                Return 20
            End If
            If ([date].Month = 12 AndAlso [date].Day >= 22) OrElse ([date].Month = 1 AndAlso [date].Day < 6) Then
                Return 21
            End If
            If [date].Month = 1 AndAlso [date].Day >= 6 AndAlso [date].Day < 20 Then
                Return 22
            End If
            If ([date].Month = 1 AndAlso [date].Day >= 20) OrElse ([date].Month = 2 AndAlso [date].Day < 4) Then
                Return 23
            End If
            Throw New Exception("Invalid date")
        End Function

        Private ReadOnly Property ICustomFunctionOperator_Name() As String Implements ICustomFunctionOperator.Name
            Get
                Return "GetChineseMonth"
            End Get
        End Property

        Private Function ICustomFunctionOperator_Evaluate(ParamArray ByVal operands() As Object) As Object Implements ICustomFunctionOperator.Evaluate
            Dim [date] As Date = DirectCast(operands(0), Date)
            Return ChineseMonth([date])
        End Function

        Private Function ICustomFunctionOperator_ResultType(ParamArray ByVal operands() As Type) As Type Implements ICustomFunctionOperator.ResultType
            Return GetType(Integer)
        End Function
    End Class

    Public Class GetMoonPhaseFunction
        Implements ICustomFunctionOperator

        Public Shared Function MoonPhaseName(ByVal phase As Integer) As String
            Select Case phase
                Case 0
                    Return "New Moon"
                Case 1
                    Return "Waxing Crescent"
                Case 2
                    Return "First Quarter"
                Case 3
                    Return "Waxing Gibbous"
                Case 4
                    Return "Full Moon"
                Case 5
                    Return "Waning Gibbous"
                Case 6
                    Return "Last Quarter"
                Case 7
                    Return "Waning Crescent"
            End Select
            Throw New ArgumentException("Invalid moon phase", "phase")
        End Function

        Private Shared Function GetFracPart(ByVal value As Double) As Double
            Return value - Math.Truncate(value)
        End Function

        Private ReadOnly Property ICustomFunctionOperator_Name() As String Implements ICustomFunctionOperator.Name
            Get
                Return "GetMoonPhase"
            End Get
        End Property

        Private Function ICustomFunctionOperator_Evaluate(ParamArray ByVal operands() As Object) As Object Implements ICustomFunctionOperator.Evaluate
            Dim [date] As Date = DirectCast(operands(0), Date)
            Return CalculateMoonPhase([date].Year, [date].Month, [date].Day)
        End Function

        Private Function ICustomFunctionOperator_ResultType(ParamArray ByVal operands() As Type) As Type Implements ICustomFunctionOperator.ResultType
            Return GetType(Integer)
        End Function

        Private Function CalculateMoonPhase(ByVal year As Integer, ByVal month As Integer, ByVal day As Integer) As Integer
            Dim moonCycle As Double = 29.53
            Dim daysInMonth As Double = 30.6
            Dim daysInYear As Double = 365.25
            Dim phasesCount As Integer = 8

            If month < 3 Then
                year -= 1
                month += 12
            End If
            month += 1
            Dim totalDaysElapsed As Double = daysInYear * year + daysInMonth * month + day - 694039.09
            Dim phase As Double = totalDaysElapsed / moonCycle
            Dim result As Integer = CInt((Math.Round(GetFracPart(phase) * phasesCount)))
            Return If(result = phasesCount, 0, result)
        End Function
    End Class
End Namespace
