Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Public Class BasePage
        Inherits Page

        Public Sub New(ByVal name As String)
            Me.Name = name
            AddHandler Init, Sub(o, s)
                State = SearchState.CreateSearchState(Request.Params, Me.Name)
                If State Is Nothing OrElse (Not State.ValidState) Then
                    Response.Redirect("Default.aspx")
                End If
            End Sub
        End Sub

        Private Property Name() As String
        Protected Property State() As SearchState
    End Class
End Namespace
