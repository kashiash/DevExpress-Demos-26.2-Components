Imports System
Imports System.Collections.Generic
Imports System.ComponentModel.Design
Imports System.Drawing
Imports System.Linq
Imports DevExpress.AIIntegration.WinForms.Reporting
Imports DevExpress.AIIntegration.WinForms.Reporting.Internal
Imports DevExpress.DXperience.Demos
Imports DevExpress.Utils
Imports DevExpress.Utils.Extensions
Imports DevExpress.XtraReports.Design
Imports RibbonReportDesigner

Namespace XtraReportsDemos

    Public Class AIReportDesignerForm
        Inherits OfficeInspiredMainForm

#Region "fields"
        Private behaviorManager1 As Behaviors.BehaviorManager

        Private components As System.ComponentModel.IContainer

        Private ReadOnly guideController As GuideController

#End Region
#Region "WinForms designer auto-generated code"
        Private Overloads Sub InitializeComponent()
            components = New System.ComponentModel.Container()
            Dim aiReportPrompt11 As DevExpress.AIIntegration.Reporting.AIReportPrompt = New DevExpress.AIIntegration.Reporting.AIReportPrompt()
            Dim resources As System.ComponentModel.ComponentResourceManager = New System.ComponentModel.ComponentResourceManager(GetType(AIReportDesignerForm))
            Dim aiReportPrompt12 As DevExpress.AIIntegration.Reporting.AIReportPrompt = New DevExpress.AIIntegration.Reporting.AIReportPrompt()
            Dim aiReportPrompt13 As DevExpress.AIIntegration.Reporting.AIReportPrompt = New DevExpress.AIIntegration.Reporting.AIReportPrompt()
            Dim aiReportPrompt14 As DevExpress.AIIntegration.Reporting.AIReportPrompt = New DevExpress.AIIntegration.Reporting.AIReportPrompt()
            Dim aiReportPrompt15 As DevExpress.AIIntegration.Reporting.AIReportPrompt = New DevExpress.AIIntegration.Reporting.AIReportPrompt()
            Dim aiReportPrompt16 As DevExpress.AIIntegration.Reporting.AIReportPrompt = New DevExpress.AIIntegration.Reporting.AIReportPrompt()
            Dim aiReportPrompt17 As DevExpress.AIIntegration.Reporting.AIReportPrompt = New DevExpress.AIIntegration.Reporting.AIReportPrompt()
            Dim aiReportPrompt18 As DevExpress.AIIntegration.Reporting.AIReportPrompt = New DevExpress.AIIntegration.Reporting.AIReportPrompt()
            Dim aiReportPrompt19 As DevExpress.AIIntegration.Reporting.AIReportPrompt = New DevExpress.AIIntegration.Reporting.AIReportPrompt()
            Dim aiReportPrompt20 As DevExpress.AIIntegration.Reporting.AIReportPrompt = New DevExpress.AIIntegration.Reporting.AIReportPrompt()
            behaviorManager1 = New Behaviors.BehaviorManager(components)
            CType(reportDesigner1, System.ComponentModel.ISupportInitialize).BeginInit()
            CType(behaviorManager1, System.ComponentModel.ISupportInitialize).BeginInit()
            Me.SuspendLayout()
            '
            ' reportDesigner1
            '
            aiReportPrompt11.Text = resources.GetString("aiReportPrompt11.Text")
            aiReportPrompt11.Title = "Invoice Report"
            aiReportPrompt12.Text = resources.GetString("aiReportPrompt12.Text")
            aiReportPrompt12.Title = "Purchase Order Report"
            aiReportPrompt13.Text = resources.GetString("aiReportPrompt13.Text")
            aiReportPrompt13.Title = "Sales Order Report"
            aiReportPrompt14.Text = resources.GetString("aiReportPrompt14.Text")
            aiReportPrompt14.Title = "Payslip Report"
            aiReportPrompt15.Text = resources.GetString("aiReportPrompt15.Text")
            aiReportPrompt15.Title = "Packing Slip Report"
            aiReportPrompt16.Text = resources.GetString("aiReportPrompt16.Text")
            aiReportPrompt16.Title = "Customer Quote Report"
            aiReportPrompt17.Text = resources.GetString("aiReportPrompt17.Text")
            aiReportPrompt17.Title = "Account Statement Report"
            aiReportPrompt18.Text = resources.GetString("aiReportPrompt18.Text")
            aiReportPrompt18.Title = "Inventory Report"
            aiReportPrompt19.Text = resources.GetString("aiReportPrompt19.Text")
            aiReportPrompt19.Title = "Sales Performance"
            aiReportPrompt20.Text = resources.GetString("aiReportPrompt20.Text")
            aiReportPrompt20.Title = "Employee Directory Report"
            behaviorManager1.SetBehaviors(reportDesigner1, New Behaviors.Behavior() {CType(ReportPromptToReportBehavior.Create(GetType(XRDesignMdiControllerGenerationBehaviorSource), 3, True, 0F, New DevExpress.AIIntegration.Reporting.AIReportPrompt() {aiReportPrompt11, aiReportPrompt12, aiReportPrompt13, aiReportPrompt14, aiReportPrompt15, aiReportPrompt16, aiReportPrompt17, aiReportPrompt18, aiReportPrompt19, aiReportPrompt20}), Behaviors.Behavior), CType(CType((Behaviors.Behavior.Create(GetType(ReportLocalizationBehavior), GetType(XRDesignMdiControllerLocalizationBehaviorSource), New Object() {(CObj(3)), (CObj(False)), (CObj(0F))})), ReportLocalizationBehavior), Behaviors.Behavior), CType(ReportTestDataSourceBehavior.Create(GetType(XRDesignMdiControllerTestDataSourceBehaviorSource), 10, Nothing), Behaviors.Behavior), CType(ReportDesignTroubleshooterBehavior.Create(GetType(XRDesignMdiControllerTroubleshooterBehaviorSource)), Behaviors.Behavior), CType(ReportPromptToExpressionBehavior.Create(GetType(XRDesignMdiControllerPromptToReportExpressionBehaviorSource)), Behaviors.Behavior)})
            '
            ' AIReportDesignerForm
            '
            AutoScaleDimensions = New System.Drawing.SizeF(6F, 13F)
            ClientSize = New System.Drawing.Size(1220, 602)
            IconOptions.Icon = CType(resources.GetObject("AIReportDesignerForm.IconOptions.Icon"), System.Drawing.Icon)
            Margin = New Windows.Forms.Padding(4, 5, 4, 5)
            Name = "AIReportDesignerForm"
            CType(reportDesigner1, System.ComponentModel.ISupportInitialize).EndInit()
            CType(behaviorManager1, System.ComponentModel.ISupportInitialize).EndInit()
            Me.ResumeLayout(False)
            Me.PerformLayout()
        End Sub

#End Region
        Public Sub New()
            InitializeComponent()
            guideController = New GuideController(Me, GetGuides())
#If NET
            behaviorManager1.Attach<ReportModifyBehavior>(reportDesigner1);
#End If
        End Sub

        Protected Overrides Sub OnLoad(ByVal e As EventArgs)
            MyBase.OnLoad(e)
            ShowGuides()
        End Sub

        Private Sub ShowGuides()
            guideController.ShowGuides()
        End Sub

        Private Function FindTestDataItem() As Object
            Return Ribbon.PageHeaderItemLinks.FirstOrDefault(Function(a) TypeOf a.Item Is TestDataSourceBarButtonItem)
        End Function

        Private Function GetGuides() As GuideInfo()
            Dim guides As List(Of GuideInfo) = New List(Of GuideInfo) From {New GuideInfo() With {.Image = GetImage("LocalizationGuide"), .Location = VisualEffects.GuideFlyoutLocation.Right, .GetTarget = AddressOf FindSmartTagControl}, New GuideInfo() With {.Image = GetImage("WizardGuide"), .Location = VisualEffects.GuideFlyoutLocation.Right, .GetTarget = Function() commandBarItem6}, New GuideInfo() With {.Image = GetImage("AIExpressionGuide"), .Location = VisualEffects.GuideFlyoutLocation.Right, .GetTarget = AddressOf FindSmartTagControl}, New GuideInfo() With {.Image = GetImage("TestDataGuide"), .Location = VisualEffects.GuideFlyoutLocation.Right, .GetTarget = AddressOf FindTestDataItem}, New GuideInfo() With {.Image = GetImage("AITroubleshooterGuide"), .Location = VisualEffects.GuideFlyoutLocation.Right, .GetTargetScreenBounds = AddressOf FindAISmartTagBounds}}
#If NET
            guides.Add(new GuideInfo() {
                Image = GetImage("ChatGuide"),
                Location = DevExpress.Utils.VisualEffects.GuideFlyoutLocation.Left,
                GetTarget = FindAIAssistantPanel
            });
#End If
            Return guides.ToArray()
        End Function

        Private Function FindAISmartTagBounds() As Rectangle
            Dim panel = reportDesigner1.ActiveDesignPanel
            If panel Is Nothing OrElse panel.IsDisposed Then Return Rectangle.Empty
            Dim host = panel.GetService(Of IDesignerHost)()
            Dim selection = CType(host.GetService(GetType(ISelectionService)), ISelectionService)
            If selection.PrimarySelection IsNot panel.Report Then selection.SetSelectedComponents({panel.Report})
            Dim selectionUI = CType(host.GetService(GetType(FrameSelectionUIService)), FrameSelectionUIService)
            Dim smartTag = selectionUI.SelectionItems.OfType(Of SmartTagSelectionItem)().FirstOrDefault(Function(x) x.Control Is panel.Report)
            Return If(smartTag?.GetItemScreenBounds("AISmartTagButton"), Rectangle.Empty)
        End Function

        Private Function FindSmartTagControl() As Object
            Dim designer = TryCast(reportDesigner1.ActiveDesignPanel.GetService(Of IDesignerHost)().GetDesigner(reportDesigner1.ActiveDesignPanel.Report), ReportDesignerBase)
            Return designer.ReportFrame.CollectControls(Function(x) x.GetType().Name.Contains("CornerPanel")).FirstOrDefault()
        End Function

#If NET
        object FindAIAssistantPanel() {
            var aiAssistant = xrDesignDockManager1.Panels.Union(xrDesignDockManager1.RootPanels).FirstOrDefault(x => x.Text == "AI Assistant");
            xrDesignDockManager1.ActivePanel = aiAssistant;
            return aiAssistant;
        }
#End If
        Private Shared Function GetImage(ByVal name As String) As Image
            Return ResourceImageHelperCore.CreateImageFromResources(String.Format("XtraReportsDemos.Resources.AI.{0}.png", name), GetType(AIReportDesignerForm).Assembly)
        End Function
    End Class
End Namespace
