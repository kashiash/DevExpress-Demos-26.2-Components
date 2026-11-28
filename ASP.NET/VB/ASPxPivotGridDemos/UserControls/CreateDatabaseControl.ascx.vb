Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class UserControls_CreateDatabaseControl
        Inherits CodeViewerControl

        Public Property TableKey() As String

        Public ReadOnly Property RecordCount() As Integer
            Get
                Return DatabaseGenerator.GetTable(TableKey).RecordCount
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                Progress.Maximum = RecordCount
            End If
        End Sub

        Protected Sub Callback_Callback(ByVal source As Object, ByVal e As CallbackEventArgs)
            e.Result = DevExpress.Web.Internal.HtmlConvertor.ToJSON(GetCallbackResult(e.Parameter))
        End Sub

        Private Function GetCallbackResult(ByVal parameter As String) As Object
            If parameter = "create" Then
                Return DatabaseGenerator.TryCreateDatabase(TableKey)
            End If

            If parameter = "getRecordCount" Then
                Return DatabaseGenerator.GetCreatingDatabaseRecordCount(TableKey)
            End If

            Throw New ArgumentException()
        End Function
    End Class
End Namespace
