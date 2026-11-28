Imports System
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Navigation_Overview
        Inherits System.Web.UI.Page

        Private Const XPathBase As String = "/News/Item"
'#pragma warning disable DX0025 ' uses constants to build path
        Private Const XPathWithPosition As String = XPathBase & "[position() >= {0} and position() <= {1}]"
'#pragma warning restore DX0025

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DataBindRepeater()
            OverviewPager.ItemCount = NewsDataSource.GetXmlDocument().SelectNodes(XPathBase).Count
        End Sub

        Protected Sub Pager1_PageIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            DataBindRepeater()
        End Sub
        Protected Sub DataBindRepeater()
            NewsDataSource.XPath = String.Format(XPathWithPosition, OverviewPager.PageIndex * 2 + 1, OverviewPager.PageIndex * 2 + 2)
            NewsDataSource.DataBind()
        End Sub
    End Class
End Namespace
