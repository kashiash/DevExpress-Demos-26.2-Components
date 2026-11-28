Imports System
Imports System.Web.UI
Imports DevExpress.Web.Demos
Imports DevExpress.Web
Imports DevExpress.CodeParser
Imports System.Web.UI.WebControls
Imports System.Web

Namespace DevExpress.Web.Demos
    Partial Public Class TabControl_ServerSide
        Inherits Page

        Protected Const CssCode As String = "div.SampleCSS span {" & ControlChars.Lf & "    font-size: 8pt;" & ControlChars.Lf & "    font-family: Verdana;" & ControlChars.Lf & "    font-weight: bold;" & ControlChars.Lf & "}"

        Protected Const HtmlCode As String = "<div class=""SampleCSS"">" & ControlChars.Lf & "    <span>Sample content</span>" & ControlChars.Lf & "</div>"

        Private ReadOnly Property CurrentTab() As TabPage
            Get
                Return ASPxPageControl1.TabPages.FindByName(ddlTabs.SelectedItem.Value.ToString())
            End Get
        End Property

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            CssCodeHolder.InnerHtml = HttpUtility.HtmlEncode(CssCode)
            HtmlCodeHolder.InnerHtml = HttpUtility.HtmlEncode(HtmlCode)
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(800)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 200, .RightBlockWidth = 500, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})

            Utils.RegisterCssLink(Me, "~/TabControl/CSS/ServerSide.css")
            If Not IsPostBack Then
                For Each tabPage As TabPage In ASPxPageControl1.TabPages
                    ddlTabs.Items.Add(New ListEditItem(tabPage.Text, tabPage.Name))
                Next tabPage
                ddlTabs.SelectedIndex = 0
            End If
        End Sub

        Protected Sub cbEnable_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            CurrentTab.Enabled = cbEnable.Checked
            ddlTabs_SelectedIndexChanged(sender, e)
        End Sub

        Protected Sub cbVisible_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            CurrentTab.Visible = cbVisible.Checked
            ddlTabs_SelectedIndexChanged(sender, e)
        End Sub

        Protected Sub cbActive_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            cbActive.Checked = cbEnable.Checked AndAlso cbVisible.Checked
            If cbActive.Checked Then
                ASPxPageControl1.ActiveTabPage = CurrentTab
            End If
        End Sub

        Protected Sub ASPxPageControl1_ActiveTabChanged(ByVal sender As Object, ByVal e As TabControlEventArgs)
            EventMonitor.TraceEvent(sender, e, "ActiveTabChanged")
            ddlTabs.Value = ASPxPageControl1.ActiveTabPage.Name
            ddlTabs_SelectedIndexChanged(sender, e)
        End Sub

        Protected Sub ASPxPageControl1_ActiveTabChanging(ByVal sender As Object, ByVal e As TabControlCancelEventArgs)
            EventMonitor.TraceEvent(sender, e, "ActiveTabChanging")
        End Sub

        Protected Sub ddlTabs_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            cbEnable.Checked = CurrentTab.Enabled
            cbVisible.Checked = CurrentTab.Visible
            cbActive.Checked = CurrentTab.IsActive
        End Sub
    End Class
End Namespace
