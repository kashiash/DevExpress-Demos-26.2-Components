Imports System
Imports System.Collections.Generic
Imports System.Web
Imports System.Linq
Imports System.Xml.Linq
Imports DevExpress.Web.Bootstrap
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System.Web.UI

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class DemoLayout
        Inherits System.Web.UI.MasterPage

        Public Class ThemeGroupItemTemplate
            Implements ITemplate

            Private Property Text() As String
            Public Sub New(ByVal text As String)
                Me.Text = text
            End Sub
            Private Sub ITemplate_InstantiateIn(ByVal container As Control) Implements ITemplate.InstantiateIn
                container.Controls.Add(New LiteralControl(Text))
            End Sub
        End Class
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Page.Header.DataBind()

            FillSectionsMenu()
            FillThemesMenu()
            FillResolutions()

            themeLink.Attributes("href") = String.Format("../Content/{0}bootstrap.min.css",If(DemoUtils.CurrentTheme.ToLowerInvariant().Contains(DemoUtils.DefaultTheme), "", (DemoUtils.CurrentTheme & "/")))
            body.Attributes("class") = String.Format("theme-{0}{1}", DemoUtils.CurrentTheme.ToLower().Replace("/", "-"),If(DemoUtils.NeedCollapseNav, " collapse-nav", ""))
        End Sub

        Protected Sub FillSectionsMenu()
            If BootstrapUtils.CurrentDemoSections Is Nothing OrElse BootstrapUtils.CurrentDemoSections.Count() < 2 Then
                submenubar.Visible = False
            Else
                For Each section In BootstrapUtils.CurrentDemoSections
                    Dim item = subMenu.Items.Add(section.Title, section.Key)
                    If section.IsNew Then
                        item.Badge.Text = "New"
                    End If
                    If section.IsUpdated Then
                        item.Badge.Text = "Upd"
                    End If
                Next section
            End If
        End Sub
        Public Function GetBadgeMarkup(ByVal item As BootstrapMenuItem) As String
'#pragma warning disable DX0025 ' not a path (and no traversal here)
            If Not String.IsNullOrEmpty(item.Badge.Text) Then
                Return String.Format("<span class=""badge-secondary badge""><span>{0}</span></span>", item.Badge.Text)
            End If
'#pragma warning restore DX0025
            Return String.Empty
        End Function
        Protected Sub FillThemesMenu()
            Dim currentTheme = DemoUtils.CurrentTheme
            For Each theme In BootstrapThemesModel.Current.Themes4
                Dim item = themesMenu.Items.Add(theme.Title, theme.Name)
                If Not theme.IsGroup Then
                    item.IconCssClass = theme.Name.Replace("/", "-")
                    If theme.Name = currentTheme Then
                        item.Selected = True
                    End If
                Else
                    item.CssClass = "theme-group"
                    item.Template = New ThemeGroupItemTemplate(item.Text)
                End If
            Next theme
        End Sub
        Protected Sub FillResolutions()
            Dim currentResolution = DemoUtils.CurrentResolution
            screenSizeLbl.Visible = Not DemoUtils.IsMobileDevice
            screenSizeCmb.Visible = Not DemoUtils.IsMobileDevice
            For Each resolution As Resolution In System.Enum.GetValues(GetType(Resolution))
                screenSizeCmb.Items.Add(DemoUtils.GetResolutionDescription(resolution), resolution)
            Next resolution
            screenSizeCmb.Value = DemoUtils.CurrentResolution.ToString()
        End Sub
    End Class
End Namespace
