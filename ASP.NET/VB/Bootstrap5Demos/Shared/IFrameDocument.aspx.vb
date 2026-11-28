Imports System
Imports System.Linq
Imports System.Web.UI

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Shared_IFrameDocument
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            Dim url = DemoUrl
            If url.StartsWith("~/") Then
                Dim urlSegments = url.Split(New Char() { "/"c }, StringSplitOptions.RemoveEmptyEntries)
                If urlSegments.Length = 3 Then
                    Dim groupName = urlSegments(1)
                    Dim demoNameSegments = urlSegments(2).Split("_"c)
                    Dim group = BootstrapDemosModel.Instance.FindGroup(groupName)
                    If group IsNot Nothing AndAlso demoNameSegments.Length = 2 Then
                        Dim demoName = demoNameSegments(0)
                        Dim sectionName = demoNameSegments(1).Split("."c).FirstOrDefault()
                        Dim demo = group.FindDemo(demoName)
                        Dim section = If(demo IsNot Nothing, demo.FindSection(sectionName), Nothing)
                        If demo IsNot Nothing AndAlso section IsNot Nothing Then
'#pragma warning disable DX0025 ' uses model/const data to build path
                            Dim ctrl As Control = LoadControl(String.Format("~/{0}/{1}_{2}.ascx", group.Key, demo.Key, section.Key))
'#pragma warning restore DX0025
                            form1.Controls.Add(ctrl)
                        End If
                    End If
                End If
            End If
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            body.Attributes("class") = String.Format("theme-{0}", DemoUtils.CurrentTheme.ToLower().Replace("/", "-"))
            themeLink.Attributes("href") = String.Format("../Content/{0}bootstrap.min.css",If(DemoUtils.CurrentTheme.Equals(DemoUtils.DefaultTheme, StringComparison.InvariantCultureIgnoreCase), "", (DemoUtils.CurrentTheme & "/")))
        End Sub
        Public ReadOnly Property DemoUrl() As String
            Get
                Return Request.QueryString("demoUrl")
            End Get
        End Property
    End Class
End Namespace
