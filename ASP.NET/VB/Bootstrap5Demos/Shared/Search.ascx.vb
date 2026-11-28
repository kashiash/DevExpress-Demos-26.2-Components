Imports System
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.HtmlControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Search
        Inherits UserControl

        Public Property FocusOnLoad() As Boolean

        Public ReadOnly Property LinkFormatString() As String
            Get
                If DemoUtils.CurrentResolution <> Resolution.FullScreen Then
                    Return "{0}?resolution=" & DemoUtils.CurrentResolution.ToString()
                End If
                Return "{0}"
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If FocusOnLoad Then
                searchEditor.Focus()
            End If
        End Sub
        Public Function GetSearchItemTitle(ByVal dataItem As Object) As String
            Dim sr As BootstrapSearchResult = DirectCast(dataItem, BootstrapSearchResult)
            Return sr.Text
        End Function
        Public Function GetSearchItemUrl(ByVal dataItem As Object) As String
            Dim sr As BootstrapSearchResult = DirectCast(dataItem, BootstrapSearchResult)
            Dim url As String = If(sr.Section IsNot Nothing, BootstrapUtils.GenerateDemoSectionUrl(sr.Section), BootstrapUtils.GenerateDemoPageUrl(sr.Demo))
            Return String.Format(LinkFormatString, ResolveClientUrl(url))
        End Function
        Public Function GetSearchItemDemoTitle(ByVal dataItem As Object) As String
            Dim sr As BootstrapSearchResult = DirectCast(dataItem, BootstrapSearchResult)
            Return sr.Demo.Title
        End Function
        Public Function GetSearchItemDemoUrl(ByVal dataItem As Object) As String
            Dim sr As BootstrapSearchResult = DirectCast(dataItem, BootstrapSearchResult)
            Dim url As String = BootstrapUtils.GenerateDemoPageUrl(sr.Demo)
            Return String.Format(LinkFormatString, ResolveClientUrl(url))
        End Function
        Public Function GetSearchItemDemoGroupTitle(ByVal dataItem As Object) As String
            Dim sr As BootstrapSearchResult = DirectCast(dataItem, BootstrapSearchResult)
            Return sr.Group.Title
        End Function
        Public Function GetSearchItemDemoGroupUrl(ByVal dataItem As Object) As String
            Dim sr As BootstrapSearchResult = DirectCast(dataItem, BootstrapSearchResult)
            Dim url As String = BootstrapUtils.GenerateDemoPageUrl(sr.Group)
            Return String.Format(LinkFormatString, ResolveClientUrl(url))
        End Function
        Public Function GetSearchItemAdditionalInfoVisible(ByVal dataItem As Object) As Boolean
            Dim sr As BootstrapSearchResult = DirectCast(dataItem, BootstrapSearchResult)
            Return sr.Section IsNot Nothing
        End Function

        Protected Sub searchResults_Callback(ByVal sender As Object, ByVal e As DevExpress.Web.CallbackEventArgsBase)
            Dim text = e.Parameter
            Dim results = BootstrapSearchUtils.DoSearch(text)
            If results.Count > 0 Then
                resultsContainer.Visible = True
                noResultsContainer.Visible = False
                resultsRepeater.DataSource = results
                resultsRepeater.DataBind()
            Else
                resultsContainer.Visible = False
                noResultsContainer.Visible = True
                requestText.InnerHtml = HttpUtility.HtmlEncode(text)
            End If
        End Sub
    End Class
End Namespace
