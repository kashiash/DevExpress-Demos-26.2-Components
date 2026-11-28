Imports System
Imports DevExpress.Web.ASPxRichEdit
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class RichEditDemoRibbonCustomization
        Inherits OfficeDemoPage

        Private ReadOnly Property CurrentRibbonMode() As RichEditRibbonMode
            Get
                Return DirectCast(System.Enum.Parse(GetType(RichEditRibbonMode), ddlRibbonMode.SelectedItem.Value.ToString()), RichEditRibbonMode)
            End Get
        End Property
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            cbShowStatusBar.Theme = DemoHelper.Instance.Theme
            ddlRibbonMode.Theme = DemoHelper.Instance.Theme
            If IsPostBack Then
                DemoRichEdit.RibbonMode = CurrentRibbonMode
                DemoRichEdit.ShowStatusBar = cbShowStatusBar.Checked

                If CurrentRibbonMode.Equals(RichEditRibbonMode.ExternalRibbon) Then
                    ExternalRibbon.Visible = True
                    DemoRichEdit.AssociatedRibbonID = ExternalRibbon.ID
                Else
                    ExternalRibbon.Visible = False
                End If
            End If
        End Sub
        Protected Sub DemoRichEdit_PreRender(ByVal sender As Object, ByVal e As EventArgs)
            DemoRichEdit.Focus()
        End Sub
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
    End Class
End Namespace
