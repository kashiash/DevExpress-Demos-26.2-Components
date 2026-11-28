Imports System
Imports System.IO
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls
Imports DevExpress.Web.ASPxRichEdit
Imports DevExpress.Web
Imports DevExpress.Web.ASPxRichEdit.Localization
Imports DevExpress.XtraRichEdit.Localization

Namespace DevExpress.Web.Demos
    Partial Public Class RichEditDemoSpellChecking
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "SpellChecking.docx"))
            End If
        End Sub
        Protected Sub DemoRichEdit_PreRender(ByVal sender As Object, ByVal e As EventArgs)
            DemoRichEdit.Focus()
        End Sub
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(DemoRichEdit)

            CreateRibbonReviewTab(DemoRichEdit)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub

        Private Sub CreateRibbonReviewTab(ByVal demoRichEdit As ASPxRichEdit.ASPxRichEdit)
            Dim reviewTab As New RERReviewTab()
            Dim proofingGroup As New RibbonGroup()
            proofingGroup.Text = ASPxRichEditLocalizer.GetString(ASPxRichEditStringId.GroupDocumentProofing)

            Dim spellingButtonItem As New RibbonButtonItem()
            spellingButtonItem.Name = "showSpellingDialog"
            spellingButtonItem.LargeImage.Url = "../Content/SpellCheck.svg"
            spellingButtonItem.Size = RibbonItemSize.Large
            spellingButtonItem.Text = XtraRichEditLocalizer.GetString(XtraRichEditStringId.MenuCmd_CheckSpelling)

            proofingGroup.Items.Add(spellingButtonItem)
            reviewTab.Groups.Add(proofingGroup)
            demoRichEdit.RibbonTabs.Add(reviewTab)
        End Sub
    End Class
End Namespace
