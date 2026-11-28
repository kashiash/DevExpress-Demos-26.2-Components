Imports System
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Shared_CreateDatabaseControl
        Inherits System.Web.UI.UserControl

        Public Property TableKey() As String

        Public ReadOnly Property RecordCount() As Integer
            Get
                Return DatabaseGenerator.GetTable(TableKey).RecordCount
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        End Sub

        Protected Sub Callback_Callback(ByVal source As Object, ByVal e As CallbackEventArgs)
            e.Result = DevExpress.Web.Internal.HtmlConvertor.ToJSON(GetCallbackResult(e.Parameter))
        End Sub

        Private Function GetCallbackResult(ByVal parameter As String) As Object
            If parameter = "create" Then
                Return DatabaseGenerator.TryCreateDatabase(TableKey)
            End If
            If parameter = "getRecordCount" Then
                Return (CDbl(DatabaseGenerator.GetCreatingDatabaseRecordCount(TableKey)) / RecordCount) * 100
            End If
            Throw New ArgumentException()
        End Function
    End Class
End Namespace
