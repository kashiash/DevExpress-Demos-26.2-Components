Imports DevExpress.Web.Demos
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Shared_SideBar
        Inherits System.Web.UI.UserControl

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            FillNavigationTreeView()
            If DemoUtils.CurrentResolution <> Resolution.FullScreen Then
                navTreeView.NavigateUrlFormatString = "{0}?resolution=" & DemoUtils.CurrentResolution.ToString()
            End If
        End Sub

        Protected Sub FillNavigationTreeView()
            navTreeView.Nodes.Add("Getting Started", "GettingStarted", "icon icon-gettingstarted", "~/GettingStarted.aspx")
            For Each demoGroup In BootstrapDemosModel.Instance.DemoGroups
                Dim demoGroupNode = navTreeView.Nodes.Add(demoGroup.Title, "", demoGroup.IconCssClass, "")
                demoGroupNode.Badge.Text = GetDemoBadgeText(demoGroup)

                demoGroupNode.Nodes.Add("Overview", demoGroup.Key, "", ResolveUrl(BootstrapUtils.GenerateDemoPageUrl(demoGroup)))

                For Each demo In demoGroup.Demos
                    Dim demoNode = demoGroupNode.Nodes.Add(demo.Title, demo.Key, "", ResolveUrl(BootstrapUtils.GenerateDemoPageUrl(demo)))
                    demoNode.Badge.Text = GetDemoBadgeText(demo)
                Next demo

            Next demoGroup
            navTreeView.CollapseAll()
            navTreeView.SelectedNode = navTreeView.Nodes.FindAllRecursive(Function(n) ResolveUrl(n.NavigateUrl).Equals(Request.Url.LocalPath, StringComparison.InvariantCultureIgnoreCase)).FirstOrDefault()
            If navTreeView.SelectedNode IsNot Nothing AndAlso navTreeView.SelectedNode.Parent IsNot Nothing Then
                navTreeView.SelectedNode.Parent.CssClass = "active-parent"
                navTreeView.SelectedNode.Parent.Expanded = True
            End If
        End Sub
        Protected Function GetDemoBadgeText(ByVal demo As BootstrapDemoPageModelBase) As String
            If demo.HasPreviewStatus() Then
                Return "Preview"
            End If
            If demo.HasNewStatus() Then
                Return "New"
            End If
            If demo.HasUpdatedStatus() Then
                Return "Upd"
            End If
            Return String.Empty
        End Function
    End Class
End Namespace
