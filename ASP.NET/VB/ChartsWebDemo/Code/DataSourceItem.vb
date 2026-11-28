Imports System.Collections.Generic

Namespace DevExpress.Web.Demos
    Public Class DataSourceItem
        Public Shared Function GetDataSource() As List(Of DataSourceItem)
            Dim list = New List(Of DataSourceItem)()
            list.Add(New DataSourceItem("A", 20, 5, 8))
            list.Add(New DataSourceItem("B", 50, 3, 5))
            list.Add(New DataSourceItem("C", 40, 20, 10))
            list.Add(New DataSourceItem("D", 22, 15, 5))
            list.Add(New DataSourceItem("E", 30, 5, 8))
            list.Add(New DataSourceItem("F", 45, 5, 4))
            list.Add(New DataSourceItem("G", 35, 5, 3))
            list.Add(New DataSourceItem("H", 28, 4, 2))
            list.Add(New DataSourceItem("I", 46, 6, 4))
            list.Add(New DataSourceItem("J", 27, 8, 20))
            list.Add(New DataSourceItem("K", 20, 5, 8))
            list.Add(New DataSourceItem("L", 50, 3, 5))
            list.Add(New DataSourceItem("M", 40, 20, 10))
            list.Add(New DataSourceItem("N", 22, 15, 5))
            list.Add(New DataSourceItem("O", 30, 5, 8))
            list.Add(New DataSourceItem("P", 45, 5, 2))
            list.Add(New DataSourceItem("Q", 35, 5, 5))
            list.Add(New DataSourceItem("R", 28, 4, 4))
            list.Add(New DataSourceItem("S", 46, 6, 5))
            list.Add(New DataSourceItem("T", 27, 8, 8))
            Return list
        End Function

        Private privateArgument As String
        Public Property Argument() As String
            Get
                Return privateArgument
            End Get
            Private Set(ByVal value As String)
                privateArgument = value
            End Set
        End Property
        Private privateValue As Double
        Public Property Value() As Double
            Get
                Return privateValue
            End Get
            Private Set(ByVal value As Double)
                privateValue = value
            End Set
        End Property
        Private privatePositiveError As Double
        Public Property PositiveError() As Double
            Get
                Return privatePositiveError
            End Get
            Private Set(ByVal value As Double)
                privatePositiveError = value
            End Set
        End Property
        Private privateNegativeError As Double
        Public Property NegativeError() As Double
            Get
                Return privateNegativeError
            End Get
            Private Set(ByVal value As Double)
                privateNegativeError = value
            End Set
        End Property

        Public Sub New(ByVal argument As String, ByVal value As Double, ByVal positiveError As Double, ByVal negativeError As Double)
            Me.Argument = argument
            Me.Value = value
            Me.PositiveError = positiveError
            Me.NegativeError = negativeError
        End Sub
    End Class
End Namespace
