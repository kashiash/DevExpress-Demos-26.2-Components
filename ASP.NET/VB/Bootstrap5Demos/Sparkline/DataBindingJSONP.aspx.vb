Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports System.IO
Imports System.Text.RegularExpressions

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Sparkline_DataBindingJSONP
        Inherits System.Web.UI.Page

        Private Shared ReadOnly SafeCallbackParameter As New Regex("^jQuery[0-9_]*$", RegexOptions.Compiled)

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ProcessChartRequest()
        End Sub
        Private Sub ProcessChartRequest()
            Dim callBackSignature As String = Request.QueryString("callBack")
            If (Not String.IsNullOrEmpty(callBackSignature)) AndAlso SafeCallbackParameter.IsMatch(callBackSignature) Then
                Dim filePath As String = Server.MapPath("~\jsondata\medals.json")
                Dim jsFunction As String = String.Format("{0}({1});", callBackSignature, File.ReadAllText(filePath))
                Response.ContentType = "text/javascript; charset=utf-8"
                Response.Write(jsFunction)
                Response.End()
            End If
        End Sub
    End Class
End Namespace
