Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.Routing

Namespace DevExpress.Web.Demos
    Public Class [Global]
        Inherits HttpApplication

        Private Shared Property AppRouteNamesMap() As Dictionary(Of String, String)

        Private Sub Application_Start(ByVal sender As Object, ByVal e As EventArgs)
            ' Code that runs on application startup
            AddHandler DevExpress.Web.ASPxWebControl.CallbackError, AddressOf CallbackError

            AppRouteNamesMap = New Dictionary(Of String, String)()
            FillAppRouteNamesMap(Utils.GetAppNames())
            RegisterRoutes(RouteTable.Routes)

            SiteModeUtils.ClearSiteModeTempFolder()
            DocumentsUtils.ClearDocumentPreviews()
        End Sub

        Private Sub Application_End(ByVal sender As Object, ByVal e As EventArgs)
            '  Code that runs on application shutdown
        End Sub

        Private Sub Application_BeginRequest(ByVal sender As Object, ByVal e As EventArgs)
            Dim segments = Request.Url.Segments
            Dim lastSegment As String = segments.LastOrDefault()
            If lastSegment = "Default.aspx" Then
                Dim currentApp = String.Empty
                For i As Integer = segments.Length - 2 To 0 Step -1
                    Dim segmentName = segments(i).Replace("/", String.Empty)
                    If segmentName = "Apps" Then
                        Exit For
                    End If
                    currentApp = segmentName
                Next i

                Dim routeName As String = If(AppRouteNamesMap.ContainsKey(currentApp), AppRouteNamesMap(currentApp), "default")
                Response.RedirectToRoute(routeName)
            ElseIf lastSegment = "Viewer.aspx" Then
                Response.RedirectToRoute("tabletviewer")
            End If
        End Sub

        Private Sub CallbackError(ByVal sender As Object, ByVal e As EventArgs)

        End Sub

        Private Sub Application_Error(ByVal sender As Object, ByVal e As EventArgs)
            ' Code that runs when an unhandled error occurs
        End Sub

        Private Sub Session_Start(ByVal sender As Object, ByVal e As EventArgs)
            ' Code that runs when a new session is started
            If Utils.IsSiteMode Then
                SiteModeUtils.EnsureTempFoldersCreated()
            End If
        End Sub

        Private Sub Session_End(ByVal sender As Object, ByVal e As EventArgs)
            ' Code that runs when a session ends. 
            ' Note: The Session_End event is raised only when the sessionstate mode
            ' is set to InProc in the Web.config file. If session mode is set to StateServer 
            ' or SQLServer, the event is not raised.
            If Utils.IsSiteMode Then
                SiteModeUtils.RemoveCurrentUserTempFiles(Session)
            End If
        End Sub

        Private Sub FillAppRouteNamesMap(ByVal appNames As IEnumerable(Of String))
            For Each appName In appNames
                AppRouteNamesMap(appName) = GetRouteNameByAppName(appName)
            Next appName
        End Sub

        Private Function GetRouteNameByAppName(ByVal appName As String) As String
            Return appName.ToLower() & "-app"
        End Function

        Private Sub RegisterRoutes(ByVal routes As RouteCollection)
            routes.RouteExistingFiles = True
            routes.MapPageRoute("default", "", "~/Apps/Default.aspx")
            routes.MapPageRoute("tabletviewer", "TabletViewer", "~/TabletViewer/Viewer.aspx", True)
            For Each pair In AppRouteNamesMap
                Dim appName As String = pair.Key, routeName As String = pair.Value
                Dim appVirtualPath As String = VirtualPathUtility.AppendTrailingSlash(VirtualPathUtility.Combine("~/Apps/", appName))
                Dim pageVirtualPath As String = VirtualPathUtility.Combine(appVirtualPath, "Default.aspx")
                routes.MapPageRoute(routeName, appName, pageVirtualPath)
            Next pair
        End Sub
    End Class
End Namespace
