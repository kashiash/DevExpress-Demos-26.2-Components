<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Features_FullScreenModeStandardUI" Codebehind="FullScreenModeStandardUI.aspx.cs" %>
<!DOCTYPE html>
<html>
<head id="Head1" runat="server">
    <title>Html Editor Standard UI</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <link type="text/css" rel="Stylesheet" href="../Content/Demo/Css/CustomCss_Preview.css" />
    <link type="text/css" rel="stylesheet" href="../Content/Site.css" />
    <link type="text/css" rel="stylesheet" href="../Content/Demo/Css/FullScreenModes.css" />
    <script type="text/javascript">
        function onInit(s, e) {
            if (!isInIframe()) {
                document.getElementById("goToDemosWrapper").style.display = "";
                document.getElementById("demoTitle").style.display = "";
                s.ExecuteCommand(ASPxClientCommandConsts.FULLSCREEN_COMMAND);
            }
            s.SetHeight(document.getElementById("wrapper").offsetHeight);
        }
        function isInIframe() {
            try {
                return window.self !== window.top;
            } catch (e) {
                return true;
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxRoundPanel runat="server" CssClass="panel" Height="100%" CornerRadius="0px" ContentHeight="100%" Width="100%">
            <HeaderStyle Paddings-Padding="0px" />
            <ContentPaddings Padding="0px" />
            <HeaderTemplate>
                <div id="goToDemosWrapper" class="back" style="display: none;">
                    <a target="_top" href="General.aspx">Go to the technical demos to browse the complete set of ASPxHtmlEditor features</a>
                </div>
                <h1>
                    <span id="demoTitle" class="title" style="display: none;">Full-Screen Mode</span>
                    <span>Standard UI</span>
                    <a href="<%= ResolveClientUrl("~/Features/FullScreenModeRibbonUI.aspx") %>" class="switchLink">switch to Ribbon UI</a>
                </h1>
            </HeaderTemplate>
            <PanelCollection>
                <dx:PanelContent>
                    <div id="wrapper">
                        <dx:ASPxHtmlEditor runat="server" ID="DemoHtmlEditor" ClientInstanceName="demoHtmlEditor" Width="100%">
                            <SettingsAdaptivity Enabled="true" />
                            <ClientSideEvents Init="onInit" />
                            <CssFiles>
                                <dx:HtmlEditorCssFile FilePath="~/Content/Demo/Css/CustomCss.css"></dx:HtmlEditorCssFile>
                            </CssFiles>
                            <SettingsSpellChecker Culture="English (United States)">
                                <Dictionaries>
                                    <dx:ASPxSpellCheckerISpellDictionary AlphabetPath="~/App_Data/Dictionaries/EnglishAlphabet.txt"
                                        GrammarPath="~/App_Data/Dictionaries/english.aff" DictionaryPath="~/App_Data/Dictionaries/american.xlg"
                                        CacheKey="ispellDic" Culture="English (United States)" EncodingName="Western European (Windows)"></dx:ASPxSpellCheckerISpellDictionary>
                                </Dictionaries>
                            </SettingsSpellChecker>
                            <Toolbars>
                                <dx:HtmlEditorToolbar>
                                    <Items>
                                        <dx:ToolbarSelectAllButton></dx:ToolbarSelectAllButton>
                                        <dx:ToolbarCutButton AdaptivePriority="2">
                                        </dx:ToolbarCutButton>
                                        <dx:ToolbarCopyButton AdaptivePriority="2">
                                        </dx:ToolbarCopyButton>
                                        <dx:ToolbarPasteButton AdaptivePriority="2">
                                        </dx:ToolbarPasteButton>
                                        <dx:ToolbarPasteFromWordButton AdaptivePriority="3">
                                        </dx:ToolbarPasteFromWordButton>
                                        <dx:ToolbarUndoButton BeginGroup="True">
                                        </dx:ToolbarUndoButton>
                                        <dx:ToolbarRedoButton>
                                        </dx:ToolbarRedoButton>
                                        <dx:ToolbarRemoveFormatButton BeginGroup="True">
                                        </dx:ToolbarRemoveFormatButton>
                                        <dx:ToolbarBoldButton>
                                        </dx:ToolbarBoldButton>
                                        <dx:ToolbarItalicButton>
                                        </dx:ToolbarItalicButton>
                                        <dx:ToolbarUnderlineButton>
                                        </dx:ToolbarUnderlineButton>
                                        <dx:ToolbarStrikethroughButton>
                                        </dx:ToolbarStrikethroughButton>
                                        <dx:ToolbarSuperscriptButton>
                                        </dx:ToolbarSuperscriptButton>
                                        <dx:ToolbarSubscriptButton>
                                        </dx:ToolbarSubscriptButton>
                                        <dx:ToolbarPrintButton BeginGroup="True" AdaptivePriority="3">
                                        </dx:ToolbarPrintButton>
                                        <dx:ToolbarExportDropDownButton AdaptivePriority="3">
                                            <Items>
                                                <dx:ToolbarExportDropDownItem>
                                                </dx:ToolbarExportDropDownItem>
                                                <dx:ToolbarExportDropDownItem Format="Pdf">
                                                </dx:ToolbarExportDropDownItem>
                                                <dx:ToolbarExportDropDownItem Format="Txt">
                                                </dx:ToolbarExportDropDownItem>
                                                <dx:ToolbarExportDropDownItem Format="Docx">
                                                </dx:ToolbarExportDropDownItem>
                                                <dx:ToolbarExportDropDownItem Format="Odt">
                                                </dx:ToolbarExportDropDownItem>
                                                <dx:ToolbarExportDropDownItem Format="Mht">
                                                </dx:ToolbarExportDropDownItem>
                                            </Items>
                                        </dx:ToolbarExportDropDownButton>
                                        <dx:ToolbarFindAndReplaceDialogButton BeginGroup="True"  AdaptivePriority="3">
                                        </dx:ToolbarFindAndReplaceDialogButton>
                                        <dx:ToolbarCheckSpellingButton AdaptivePriority="3"></dx:ToolbarCheckSpellingButton>
                                        <dx:ToolbarFullscreenButton BeginGroup="True" Text="Full Screen Mode" ViewStyle="ImageAndText">
                                        </dx:ToolbarFullscreenButton>
                                    </Items>
                                </dx:HtmlEditorToolbar>
                                <dx:HtmlEditorToolbar>
                                    <Items>
                                        <dx:ToolbarInsertOrderedListButton>
                                        </dx:ToolbarInsertOrderedListButton>
                                        <dx:ToolbarInsertUnorderedListButton>
                                        </dx:ToolbarInsertUnorderedListButton>
                                        <dx:ToolbarIndentButton>
                                        </dx:ToolbarIndentButton>
                                        <dx:ToolbarOutdentButton>
                                        </dx:ToolbarOutdentButton>
                                        <dx:ToolbarJustifyLeftButton>
                                        </dx:ToolbarJustifyLeftButton>
                                        <dx:ToolbarJustifyCenterButton>
                                        </dx:ToolbarJustifyCenterButton>
                                        <dx:ToolbarJustifyRightButton>
                                        </dx:ToolbarJustifyRightButton>
                                        <dx:ToolbarJustifyFullButton>
                                        </dx:ToolbarJustifyFullButton>
                                        <dx:ToolbarTableOperationsDropDownButton BeginGroup="True" AdaptivePriority="2">
                                            <Items>
                                                <dx:ToolbarInsertTableDialogButton BeginGroup="True" Text="Insert Table..." ToolTip="Insert Table...">
                                                </dx:ToolbarInsertTableDialogButton>
                                                <dx:ToolbarTablePropertiesDialogButton BeginGroup="True">
                                                </dx:ToolbarTablePropertiesDialogButton>
                                                <dx:ToolbarTableRowPropertiesDialogButton>
                                                </dx:ToolbarTableRowPropertiesDialogButton>
                                                <dx:ToolbarTableColumnPropertiesDialogButton>
                                                </dx:ToolbarTableColumnPropertiesDialogButton>
                                                <dx:ToolbarTableCellPropertiesDialogButton>
                                                </dx:ToolbarTableCellPropertiesDialogButton>
                                                <dx:ToolbarInsertTableRowAboveButton BeginGroup="True">
                                                </dx:ToolbarInsertTableRowAboveButton>
                                                <dx:ToolbarInsertTableRowBelowButton>
                                                </dx:ToolbarInsertTableRowBelowButton>
                                                <dx:ToolbarInsertTableColumnToLeftButton>
                                                </dx:ToolbarInsertTableColumnToLeftButton>
                                                <dx:ToolbarInsertTableColumnToRightButton>
                                                </dx:ToolbarInsertTableColumnToRightButton>
                                                <dx:ToolbarSplitTableCellHorizontallyButton BeginGroup="True">
                                                </dx:ToolbarSplitTableCellHorizontallyButton>
                                                <dx:ToolbarSplitTableCellVerticallyButton>
                                                </dx:ToolbarSplitTableCellVerticallyButton>
                                                <dx:ToolbarMergeTableCellRightButton>
                                                </dx:ToolbarMergeTableCellRightButton>
                                                <dx:ToolbarMergeTableCellDownButton>
                                                </dx:ToolbarMergeTableCellDownButton>
                                                <dx:ToolbarDeleteTableButton BeginGroup="True">
                                                </dx:ToolbarDeleteTableButton>
                                                <dx:ToolbarDeleteTableRowButton>
                                                </dx:ToolbarDeleteTableRowButton>
                                                <dx:ToolbarDeleteTableColumnButton>
                                                </dx:ToolbarDeleteTableColumnButton>
                                            </Items>
                                        </dx:ToolbarTableOperationsDropDownButton>
                                        <dx:ToolbarInsertPlaceholderDialogButton AdaptivePriority="2">
                                        </dx:ToolbarInsertPlaceholderDialogButton>
                                        <dx:ToolbarInsertLinkDialogButton AdaptivePriority="2">
                                        </dx:ToolbarInsertLinkDialogButton>
                                        <dx:ToolbarUnlinkButton AdaptivePriority="2">
                                        </dx:ToolbarUnlinkButton>
                                        <dx:ToolbarInsertImageDialogButton AdaptivePriority="2">
                                        </dx:ToolbarInsertImageDialogButton>
                                        <dx:ToolbarInsertFlashDialogButton BeginGroup="True" AdaptivePriority="2">
                                        </dx:ToolbarInsertFlashDialogButton>
                                        <dx:ToolbarInsertAudioDialogButton AdaptivePriority="2">
                                        </dx:ToolbarInsertAudioDialogButton>
                                        <dx:ToolbarInsertVideoDialogButton AdaptivePriority="2">
                                        </dx:ToolbarInsertVideoDialogButton>
                                        <dx:ToolbarInsertYouTubeVideoDialogButton AdaptivePriority="2">
                                        </dx:ToolbarInsertYouTubeVideoDialogButton>
                                    </Items>
                                </dx:HtmlEditorToolbar>
                                <dx:HtmlEditorToolbar>
                                    <Items>
                                        <dx:ToolbarCustomCssEdit>
                                            <Items>
                                                <dx:ToolbarCustomCssListEditItem TagName="" Text="Clear Style" CssClass="" />
                                                <dx:ToolbarCustomCssListEditItem TagName="H1" Text="Title" CssClass="CommonTitle">
                                                    <PreviewStyle CssClass="CommonTitlePreview" />
                                                </dx:ToolbarCustomCssListEditItem>
                                                <dx:ToolbarCustomCssListEditItem TagName="H3" Text="Header1" CssClass="CommonHeader1">
                                                    <PreviewStyle CssClass="CommonHeader1Preview" />
                                                </dx:ToolbarCustomCssListEditItem>
                                                <dx:ToolbarCustomCssListEditItem TagName="H4" Text="Header2" CssClass="CommonHeader2">
                                                    <PreviewStyle CssClass="CommonHeader2Preview" />
                                                </dx:ToolbarCustomCssListEditItem>
                                                <dx:ToolbarCustomCssListEditItem TagName="Div" Text="Content" CssClass="CommonContent">
                                                    <PreviewStyle CssClass="CommonContentPreview" />
                                                </dx:ToolbarCustomCssListEditItem>
                                                <dx:ToolbarCustomCssListEditItem TagName="Strong" Text="Features" CssClass="CommonFeatures">
                                                    <PreviewStyle CssClass="CommonFeaturesPreview" />
                                                </dx:ToolbarCustomCssListEditItem>
                                                <dx:ToolbarCustomCssListEditItem TagName="Div" Text="Footer" CssClass="CommonFooter">
                                                    <PreviewStyle CssClass="CommonFooterPreview" />
                                                </dx:ToolbarCustomCssListEditItem>
                                                <dx:ToolbarCustomCssListEditItem TagName="" Text="Link" CssClass="Link">
                                                    <PreviewStyle CssClass="LinkPreview" />
                                                </dx:ToolbarCustomCssListEditItem>
                                                <dx:ToolbarCustomCssListEditItem TagName="EM" Text="ImageTitle" CssClass="ImageTitle">
                                                    <PreviewStyle CssClass="ImageTitlePreview" />
                                                </dx:ToolbarCustomCssListEditItem>
                                                <dx:ToolbarCustomCssListEditItem TagName="" Text="ImageMargin" CssClass="ImageMargin">
                                                    <PreviewStyle CssClass="ImageMarginPreview" />
                                                </dx:ToolbarCustomCssListEditItem>
                                            </Items>
                                        </dx:ToolbarCustomCssEdit>
                                        <dx:ToolbarParagraphFormattingEdit Width="120px">
                                            <Items>
                                                <dx:ToolbarListEditItem Text="Normal" Value="p" />
                                                <dx:ToolbarListEditItem Text="Heading  1" Value="h1" />
                                                <dx:ToolbarListEditItem Text="Heading  2" Value="h2" />
                                                <dx:ToolbarListEditItem Text="Heading  3" Value="h3" />
                                                <dx:ToolbarListEditItem Text="Heading  4" Value="h4" />
                                                <dx:ToolbarListEditItem Text="Heading  5" Value="h5" />
                                                <dx:ToolbarListEditItem Text="Heading  6" Value="h6" />
                                                <dx:ToolbarListEditItem Text="Address" Value="address" />
                                                <dx:ToolbarListEditItem Text="Normal (DIV)" Value="div" />
                                            </Items>
                                        </dx:ToolbarParagraphFormattingEdit>
                                        <dx:ToolbarFontNameEdit>
                                            <Items>
                                                <dx:ToolbarListEditItem Text="Times New Roman" Value="Times New Roman" />
                                                <dx:ToolbarListEditItem Text="Tahoma" Value="Tahoma" />
                                                <dx:ToolbarListEditItem Text="Verdana" Value="Verdana" />
                                                <dx:ToolbarListEditItem Text="Arial" Value="Arial" />
                                                <dx:ToolbarListEditItem Text="MS Sans Serif" Value="MS Sans Serif" />
                                                <dx:ToolbarListEditItem Text="Courier" Value="Courier" />
                                                <dx:ToolbarListEditItem Text="Segoe UI" Value="Segoe UI" />
                                            </Items>
                                        </dx:ToolbarFontNameEdit>
                                        <dx:ToolbarFontSizeEdit>
                                            <Items>
                                                <dx:ToolbarListEditItem Text="1 (8pt)" Value="1" />
                                                <dx:ToolbarListEditItem Text="2 (10pt)" Value="2" />
                                                <dx:ToolbarListEditItem Text="3 (12pt)" Value="3" />
                                                <dx:ToolbarListEditItem Text="4 (14pt)" Value="4" />
                                                <dx:ToolbarListEditItem Text="5 (18pt)" Value="5" />
                                                <dx:ToolbarListEditItem Text="6 (24pt)" Value="6" />
                                                <dx:ToolbarListEditItem Text="7 (36pt)" Value="7" />
                                            </Items>
                                        </dx:ToolbarFontSizeEdit>
                                        <dx:ToolbarBackColorButton BeginGroup="True">
                                        </dx:ToolbarBackColorButton>
                                        <dx:ToolbarFontColorButton>
                                        </dx:ToolbarFontColorButton>
                                    </Items>
                                </dx:HtmlEditorToolbar>
                            </Toolbars>
                            <Placeholders>
                                <dx:HtmlEditorPlaceholderItem Value="Placeholder1" />
                                <dx:HtmlEditorPlaceholderItem Value="Placeholder2" />
                                <dx:HtmlEditorPlaceholderItem Value="Placeholder3" />
                            </Placeholders>
                            <Settings AllowCustomColorsInColorPickers="True" ShowTagInspector="True">
                                <SettingsHtmlView EnableAutoCompletion="True" HighlightActiveLine="True" HighlightMatchingTags="True" ShowCollapseTagButtons="True" ShowLineNumbers="True" />
                            </Settings>
                            <SettingsHtmlEditing AllowEditFullDocument="True" AllowFormElements="True" AllowHTML5MediaElements="True" AllowIFrames="True" AllowObjectAndEmbedElements="True"
                                AllowScripts="True" AllowYouTubeVideoIFrames="True" EnablePasteOptions="True" EnterMode="BR" PasteMode="MergeFormatting" ResourcePathMode="RootRelative">
                            </SettingsHtmlEditing>
                        </dx:ASPxHtmlEditor>
                    </div>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxRoundPanel>
    </form>
</body>
</html>
