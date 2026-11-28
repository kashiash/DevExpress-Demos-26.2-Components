Imports DevExpress.Web
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports System.Text.RegularExpressions

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Shared_EventMonitor
        Inherits UserControl

        Public Property EventNames() As String
        Public Property ShowEventList() As Boolean
        Public Property ControlID() As String

        Public Sub New()
            ShowEventList = True
        End Sub

        Protected Function GetEventNameList() As IEnumerable(Of String)
            Return Regex.Split(EventNames, "[^A-Za-z_]+")
        End Function

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            EventRepeater.DataSource = GetEventNameList()
            EventRepeater.DataBind()
            DataBind()
        End Sub
    End Class
End Namespace
