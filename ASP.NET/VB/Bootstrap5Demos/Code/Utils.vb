Imports System
Imports System.ComponentModel
Imports System.Reflection
Imports System.Text
Imports System.Web
Imports DevExpress.Web.Bootstrap
Imports DevExpress.Web.Bootstrap.Internal
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Public Enum Resolution
        <Description("Full Screen")>
        FullScreen
        <Description("Large")>
        Large
        <Description("Medium")>
        Medium
        <Description("Small")>
        Small
        <Description("Xtra Small")>
        XtraSmall
    End Enum

    Public NotInheritable Class DemoUtils

        Private Sub New()
        End Sub

        Public Const DefaultTheme As String = "default"
        Private Shared Function GetCurrentThemeCookieKey() As String
            Return If(BootstrapRenderUtils.BootstrapMode = BootstrapMode.Bootstrap5, "DXBS5CurrentTheme", "DXBS41CurrentTheme")
        End Function
        Public Const ReadOnlyMessage As String = "Data modifications are not allowed in the online demo." & ControlChars.Lf & "If you need to test data editing functionality, please install " & ControlChars.Lf & "DevExpress Bootstrap controls on your machine and run the demo locally."

        Public Shared ReadOnly Property CurrentTheme() As String
            Get
                Dim currentThemeCookieKey As String = GetCurrentThemeCookieKey()
                If HttpContext.Current.Request.Cookies(currentThemeCookieKey) IsNot Nothing Then
                    Return HttpContext.Current.Request.Cookies(currentThemeCookieKey).Value
                End If
                Return DefaultTheme
            End Get
        End Property

        Public Shared ReadOnly Property NeedCollapseNav() As Boolean
            Get
                Return HttpContext.Current.Request.Cookies("collapse-nav") IsNot Nothing
            End Get
        End Property

        Public Shared ReadOnly Property CurrentResolution() As Resolution
            Get
                Dim res = HttpContext.Current.Request.QueryString("resolution")
                If String.IsNullOrEmpty(res) Then
                    Return Resolution.FullScreen
                End If
                Return DirectCast(System.Enum.Parse(GetType(Resolution), res), Resolution)
            End Get
        End Property

        Public Shared ReadOnly Property BuyUrl() As String
            Get
                Return "https://www.devexpress.com/buy"
            End Get
        End Property

        Public Shared ReadOnly Property TryUrl() As String
            Get
                Return "https://go.devexpress.com/DevExpressDownload_UniversalTrial.aspx"
            End Get
        End Property

        Public Shared Function GetResolutionDescription(ByVal res As Resolution) As String
            Dim fi As FieldInfo = GetType(Resolution).GetField(res.ToString())
            Dim attributes() As DescriptionAttribute = DirectCast(fi.GetCustomAttributes(GetType(DescriptionAttribute), False), DescriptionAttribute())
            If attributes IsNot Nothing AndAlso attributes.Length > 0 Then
                Return attributes(0).Description
            End If
            Return res.ToString()
        End Function

        Public Shared ReadOnly Property IsMobileDevice() As Boolean
            Get
                Return HttpContext.Current.Request.Browser("IsMobileDevice") = "true"
            End Get
        End Property

        Public Shared ReadOnly Property IsFrame() As Boolean
            Get
                Return Not String.IsNullOrEmpty(HttpContext.Current.Request.QueryString("frame"))
            End Get
        End Property
        Public Shared ReadOnly Property IsFrameContainer() As Boolean
            Get
                Return Not String.IsNullOrEmpty(HttpContext.Current.Request.QueryString("url"))
            End Get
        End Property

        Public Shared ReadOnly Property StartDemoUrl() As String
            Get
                Return "GridView"
            End Get
        End Property

        Public Shared ReadOnly Property FrameUrl() As String
            Get
                Dim url = AddQuery(HttpContext.Current.Request.QueryString("url"), "frame=true&resolution=" & CurrentResolution.ToString())
                If HttpContext.Current.Request.QueryString("hash") IsNot Nothing Then
                    url &= "#" & HttpContext.Current.Request.QueryString("hash")
                End If
                Return url
            End Get
        End Property

        Public Shared Sub ShowToast(ByVal demoItem As BootstrapDemoItem, ByVal message As String)
            Dim sb As New StringBuilder()
            sb.AppendLine("<script type=""text/javascript"">")
            sb.AppendLine("    ASPxClientControl.GetControlCollection().ControlsInitialized.AddHandler(function() {")
            sb.AppendLine("        window.location.hash = '" & demoItem.HeaderID & "';")
            sb.AppendLine("        dxbsDemo.showToast(""" & message.Replace("""", "\""") & """)")
            sb.AppendLine("    });")
            sb.AppendLine("</script>")
            demoItem.Page.ClientScript.RegisterStartupScript(demoItem.GetType(), demoItem.HeaderID, sb.ToString())
        End Sub

        Private Shared Function AddQuery(ByVal url As String, ByVal query As String) As String
            Return url + (If(url.Contains("?"), "&", "?")) & query
        End Function
    End Class
End Namespace
