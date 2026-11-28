Imports DevExpress.Data.Filtering
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web

Namespace DevExpress.Web.Demos
    ''' <summary>
    ''' Summary description for CustomFunctions
    ''' </summary>
    Public Class IsSalesDiscountFunction
        Implements ICustomFunctionDisplayAttributes

        Public Const FunctionName As String = "IsSalesDiscount"
        Private Shared ReadOnly Instance As New IsSalesDiscountFunction()
        Private Sub New()
        End Sub
        Public Shared Sub Register()
            CriteriaOperator.RegisterCustomFunction(Instance)
        End Sub
        Public Shared Function Unregister() As Boolean
            Return CriteriaOperator.UnregisterCustomFunction(Instance)
        End Function
        #Region "ICustomFunctionOperatorBrowsable Members"
        Private ReadOnly Property ICustomFunctionOperatorBrowsable_Category() As FunctionCategory Implements ICustomFunctionOperatorBrowsable.Category
            Get
                Return FunctionCategory.Math
            End Get
        End Property
        Private ReadOnly Property ICustomFunctionOperatorBrowsable_Description() As String Implements ICustomFunctionOperatorBrowsable.Description
            Get
                Return "The discount amount is 15% or more."
            End Get
        End Property
        Private Function ICustomFunctionOperatorBrowsable_IsValidOperandCount(ByVal count As Integer) As Boolean Implements ICustomFunctionOperatorBrowsable.IsValidOperandCount
            Return count = 1
        End Function
        Private Function ICustomFunctionOperatorBrowsable_IsValidOperandType(ByVal operandIndex As Integer, ByVal operandCount As Integer, ByVal type As Type) As Boolean Implements ICustomFunctionOperatorBrowsable.IsValidOperandType
            Return DevExpress.Data.Summary.SummaryItemTypeHelper.IsNumericalType(type)
        End Function
        Private ReadOnly Property ICustomFunctionOperatorBrowsable_MaxOperandCount() As Integer Implements ICustomFunctionOperatorBrowsable.MaxOperandCount
            Get
                Return 1
            End Get
        End Property
        Private ReadOnly Property ICustomFunctionOperatorBrowsable_MinOperandCount() As Integer Implements ICustomFunctionOperatorBrowsable.MinOperandCount
            Get
                Return 1
            End Get
        End Property
        #End Region
        #Region "ICustomFunctionDisplayAttributes"
        Private ReadOnly Property ICustomFunctionDisplayAttributes_DisplayName() As String Implements ICustomFunctionDisplayAttributes.DisplayName
            Get
                Return "Is sales discount"
            End Get
        End Property
        Private ReadOnly Property ICustomFunctionDisplayAttributes_Image() As Object Implements ICustomFunctionDisplayAttributes.Image
            Get
                Return "~/Content/CustomFunctions/discount.svg"
            End Get
        End Property
        #End Region
        #Region "ICustomFunctionOperator Members"
        'The single opearand (operands[0]) is the field value being processed.
        Private Function ICustomFunctionOperator_Evaluate(ParamArray ByVal operands() As Object) As Object Implements ICustomFunctionOperator.Evaluate
            Dim discount As Double = Convert.ToDouble(operands(0))
            Return discount >= 0.15
        End Function
        Private ReadOnly Property ICustomFunctionOperator_Name() As String Implements ICustomFunctionOperator.Name
            Get
                Return FunctionName
            End Get
        End Property
        Private Function ICustomFunctionOperator_ResultType(ParamArray ByVal operands() As Type) As Type Implements ICustomFunctionOperator.ResultType
            Return GetType(Boolean)
        End Function
        #End Region
    End Class

    Public Class DoesNotBeginWithFunction
        Implements ICustomFunctionDisplayAttributes

        Public Const FunctionName As String = "DoesNotBeginWith"
        Private Shared ReadOnly Instance As New DoesNotBeginWithFunction()
        Private Sub New()
        End Sub
        '
        Public Shared Sub Register()
            CriteriaOperator.RegisterCustomFunction(Instance)
        End Sub
        Public Shared Function Unregister() As Boolean
            Return CriteriaOperator.UnregisterCustomFunction(Instance)
        End Function
        #Region "ICustomFunctionOperatorBrowsable Members"
        Private ReadOnly Property ICustomFunctionOperatorBrowsable_Category() As FunctionCategory Implements ICustomFunctionOperatorBrowsable.Category
            Get
                Return FunctionCategory.Text
            End Get
        End Property
        Private ReadOnly Property ICustomFunctionOperatorBrowsable_Description() As String Implements ICustomFunctionOperatorBrowsable.Description
            Get
                Return "Selects items that do not start with the specified string."
            End Get
        End Property
        Private Function ICustomFunctionOperatorBrowsable_IsValidOperandCount(ByVal count As Integer) As Boolean Implements ICustomFunctionOperatorBrowsable.IsValidOperandCount
            Return count = 2
        End Function
        Private Function ICustomFunctionOperatorBrowsable_IsValidOperandType(ByVal operandIndex As Integer, ByVal operandCount As Integer, ByVal type As Type) As Boolean Implements ICustomFunctionOperatorBrowsable.IsValidOperandType
            Return type Is GetType(String)
        End Function
        Private ReadOnly Property ICustomFunctionOperatorBrowsable_MaxOperandCount() As Integer Implements ICustomFunctionOperatorBrowsable.MaxOperandCount
            Get
                Return 2
            End Get
        End Property
        Private ReadOnly Property ICustomFunctionOperatorBrowsable_MinOperandCount() As Integer Implements ICustomFunctionOperatorBrowsable.MinOperandCount
            Get
                Return 2
            End Get
        End Property
        #End Region
        #Region "ICustomFunctionDisplayAttributes"
        Private ReadOnly Property ICustomFunctionDisplayAttributes_DisplayName() As String Implements ICustomFunctionDisplayAttributes.DisplayName
            Get
                Return "Does not begin with"
            End Get
        End Property
        Private ReadOnly Property ICustomFunctionDisplayAttributes_Image() As Object Implements ICustomFunctionDisplayAttributes.Image
            Get
                Return "~/Content/CustomFunctions/notbeginwith.svg"
            End Get
        End Property
        #End Region
        #Region "ICustomFunctionOperator Members"
        'The first operand (operands[0]) is the field value being processed.
        'The second operand (operands[1]) is the value specified in the filter editor.
        Private Function ICustomFunctionOperator_Evaluate(ParamArray ByVal operands() As Object) As Object Implements ICustomFunctionOperator.Evaluate
            If operands(0) IsNot Nothing AndAlso operands(1) IsNot Nothing Then
                Dim str1 As String = operands(0).ToString()
                Dim str2 As String = operands(1).ToString()
                Return Not str1.StartsWith(str2, StringComparison.InvariantCultureIgnoreCase)
            End If
            Return False
        End Function
        Private ReadOnly Property ICustomFunctionOperator_Name() As String Implements ICustomFunctionOperator.Name
            Get
                Return FunctionName
            End Get
        End Property
        Private Function ICustomFunctionOperator_ResultType(ParamArray ByVal operands() As Type) As Type Implements ICustomFunctionOperator.ResultType
            Return GetType(Boolean)
        End Function
        #End Region
    End Class

    Public Class IsWeekendFunction
        Implements ICustomFunctionDisplayAttributes

        Public Const FunctionName As String = "IsWeekend"
        Private Shared ReadOnly Instance As New IsWeekendFunction()
        Private Sub New()
        End Sub
        '
        Public Shared Sub Register()
            CriteriaOperator.RegisterCustomFunction(Instance)
        End Sub
        Public Shared Function Unregister() As Boolean
            Return CriteriaOperator.UnregisterCustomFunction(Instance)
        End Function
        #Region "ICustomFunctionOperatorBrowsable Members"
        Private ReadOnly Property ICustomFunctionOperatorBrowsable_Category() As FunctionCategory Implements ICustomFunctionOperatorBrowsable.Category
            Get
                Return FunctionCategory.DateTime
            End Get
        End Property
        Private ReadOnly Property ICustomFunctionOperatorBrowsable_Description() As String Implements ICustomFunctionOperatorBrowsable.Description
            Get
                Return "Determines if a day falls on a weekend."
            End Get
        End Property
        Private Function ICustomFunctionOperatorBrowsable_IsValidOperandCount(ByVal count As Integer) As Boolean Implements ICustomFunctionOperatorBrowsable.IsValidOperandCount
            Return count = 1
        End Function
        Private Function ICustomFunctionOperatorBrowsable_IsValidOperandType(ByVal operandIndex As Integer, ByVal operandCount As Integer, ByVal type As Type) As Boolean Implements ICustomFunctionOperatorBrowsable.IsValidOperandType
            Return type Is GetType(Date) OrElse type Is GetType(Date?)
        End Function
        Private ReadOnly Property ICustomFunctionOperatorBrowsable_MaxOperandCount() As Integer Implements ICustomFunctionOperatorBrowsable.MaxOperandCount
            Get
                Return 1
            End Get
        End Property
        Private ReadOnly Property ICustomFunctionOperatorBrowsable_MinOperandCount() As Integer Implements ICustomFunctionOperatorBrowsable.MinOperandCount
            Get
                Return 1
            End Get
        End Property
        #End Region
        #Region "ICustomFunctionDisplayAttributes"
        Private ReadOnly Property ICustomFunctionDisplayAttributes_DisplayName() As String Implements ICustomFunctionDisplayAttributes.DisplayName
            Get
                Return "Is weekend"
            End Get
        End Property
        Private ReadOnly Property ICustomFunctionDisplayAttributes_Image() As Object Implements ICustomFunctionDisplayAttributes.Image
            Get
                Return "~/Content/CustomFunctions/isweekend.svg"
            End Get
        End Property
        #End Region
        #Region "ICustomFunctionOperator Members"
        Private Function ICustomFunctionOperator_Evaluate(ParamArray ByVal operands() As Object) As Object Implements ICustomFunctionOperator.Evaluate
            Dim [date] As Date = Convert.ToDateTime(operands(0))
            Return [date].DayOfWeek = DayOfWeek.Sunday OrElse [date].DayOfWeek = DayOfWeek.Saturday
        End Function
        Private ReadOnly Property ICustomFunctionOperator_Name() As String Implements ICustomFunctionOperator.Name
            Get
                Return FunctionName
            End Get
        End Property
        Private Function ICustomFunctionOperator_ResultType(ParamArray ByVal operands() As Type) As Type Implements ICustomFunctionOperator.ResultType
            Return GetType(Boolean)
        End Function
        #End Region
    End Class
End Namespace
