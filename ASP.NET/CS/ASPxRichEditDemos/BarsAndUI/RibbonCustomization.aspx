<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.RichEditDemoRibbonCustomization" Codebehind="RibbonCustomization.aspx.cs" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRibbon ID="ExternalRibbon" runat="server" ShowFileTab="False" Visible="false">
        <tabs>
            <dx:RERHomeTab>
                <Groups>
                    <dx:RERFileCommonGroup>
                        <Items>
                            <dx:RERNewCommand Size="Small" Text="New Document" ToolTip="Ctrl + N" />
                            <dx:RERPrintCommand Size="Small" Text="Print Document" ToolTip="Ctrl + P" />
                        </Items>
                    </dx:RERFileCommonGroup>
                    <dx:RERFontGroup ShowDialogBoxLauncher="true">
                        <Items>
                            <dx:RERFontNameCommand PropertiesComboBox-Width="100px" />
                            <dx:RERFontSizeCommand PropertiesComboBox-Width="100px" />
                            <dx:RERFontBoldCommand Size="Large" Text="Bold" ToolTip="Ctrl + B" />
                            <dx:RERFontItalicCommand Size="Large" Text="Italic" ToolTip="Ctrl + I" />
                        </Items>
                    </dx:RERFontGroup>
                    <dx:RERViewGroup>
                        <Items>
                            <dx:RERToggleShowHorizontalRulerCommand />
                            <dx:RERToggleFullScreenCommand ToolTip="F11" />
                        </Items>
                    </dx:RERViewGroup>
                </Groups>
            </dx:RERHomeTab>
        </tabs>
    </dx:ASPxRibbon>
    <div style="height:20px;"></div>
    <dx:ASPxRichEdit ID="DemoRichEdit" runat="server" ClientInstanceName="DemoRichEdit"
        Width="100%" ShowConfirmOnLosingChanges="false" OnPreRender="DemoRichEdit_PreRender">
        <RibbonTabs>
            <dx:RERHomeTab>
                <Groups>
                    <dx:RERFileCommonGroup>
                        <Items>
                            <dx:RERNewCommand Size="Small" Text="New Document" ToolTip="Ctrl + N" />
                            <dx:RERPrintCommand Size="Small" Text="Print Document" ToolTip="Ctrl + P" />
                        </Items>
                    </dx:RERFileCommonGroup>
                    <dx:RERUndoGroup>
                        <Items>
                            <dx:RERUndoCommand Size="Large" Text="Undo" ToolTip="Ctrl + Z" />
                            <dx:RERRedoCommand Size="Large" Text="Redo" ToolTip="Ctrl + Y" />
                        </Items>
                    </dx:RERUndoGroup>
                    <dx:RERFontGroup ShowDialogBoxLauncher="false">
                        <Items>
                            <dx:RERFontNameCommand PropertiesComboBox-Width="100px" />
                            <dx:RERFontSizeCommand PropertiesComboBox-Width="100px" />
                            <dx:RERFontBoldCommand Size="Large" Text="Bold" ToolTip="Ctrl + B" />
                            <dx:RERFontItalicCommand Size="Large" Text="Italic" ToolTip="Ctrl + I" />
                        </Items>
                    </dx:RERFontGroup>
                    <dx:RERPagesGroup>
                        <Items>
                            <dx:RERPageMarginsCommand>
                                <Items>
                                    <dx:RERSetNormalSectionPageMarginsCommand />
                                    <dx:RERSetNarrowSectionPageMarginsCommand />
                                    <dx:RERSetModerateSectionPageMarginsCommand />
                                    <dx:RERSetWideSectionPageMarginsCommand />
                                    <dx:RERShowPageMarginsSetupFormCommand />
                                </Items>
                            </dx:RERPageMarginsCommand>
                            <dx:RERChangeSectionPageOrientationCommand>
                                <Items>
                                    <dx:RERSetPortraitPageOrientationCommand />
                                    <dx:RERSetLandscapePageOrientationCommand />
                                </Items>
                            </dx:RERChangeSectionPageOrientationCommand>
                            <dx:RERChangeSectionPaperKindCommand>
                                <Items>
                                    <dx:RERSectionLetterPaperKind />
                                    <dx:RERSectionLegalPaperKind />
                                    <dx:RERSectionFolioPaperKind />
                                    <dx:RERSectionA4PaperKind />
                                    <dx:RERSectionB5PaperKind />
                                    <dx:RERSectionExecutivePaperKind />
                                    <dx:RERSectionA5PaperKind />
                                    <dx:RERSectionA6PaperKind />
                                    <dx:RERShowPagePaperSetupFormCommand />
                                </Items>
                            </dx:RERChangeSectionPaperKindCommand>
                        </Items>
                    </dx:RERPagesGroup>
                    <dx:RERViewGroup>
                        <Items>
                            <dx:RERToggleShowHorizontalRulerCommand />
                            <dx:RERToggleFullScreenCommand ToolTip="F11" />
                        </Items>
                    </dx:RERViewGroup>
                </Groups>
            </dx:RERHomeTab>
        </RibbonTabs>
    </dx:ASPxRichEdit>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="ddlRibbonMode" runat="server" Caption="Ribbon mode" SelectedIndex="0" AutoPostBack="true">
                <Items>
                    <dx:ListEditItem Value="Auto" />
                    <dx:ListEditItem Value="Ribbon" />
                    <dx:ListEditItem Value="ExternalRibbon" Text="External Ribbon" />
                    <dx:ListEditItem Value="OneLineRibbon" Text="One Line Ribbon" />
                    <dx:ListEditItem Value="None" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbShowStatusBar" runat="server" AutoPostBack="true" Checked="true" Text="Show StatusBar" />
        </div>
    </div>
</asp:Content>
