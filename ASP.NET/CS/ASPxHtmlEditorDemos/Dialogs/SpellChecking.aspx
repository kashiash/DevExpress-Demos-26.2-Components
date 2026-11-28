<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Dialogs_SpellChecking" Codebehind="SpellChecking.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor ID="DemoHtmlEditor" runat="server" ClientInstanceName="HtmlEditor"
        Height="515px" Width="100%">
        <SettingsDialogs>
            <InsertImageDialog>
                <SettingsImageUpload UploadFolder="~/UploadFiles/Images/">
                    <ValidationSettings MaxFileSize="500000">
                    </ValidationSettings>
                </SettingsImageUpload>
            </InsertImageDialog>
        </SettingsDialogs>
        <SettingsSpellChecker Culture="English (United States)">
            <Dictionaries>
                <dx:ASPxSpellCheckerISpellDictionary CacheKey="hunspellDic" Culture="English (United States)" 
                    DictionaryPath="~/App_Data/Dictionaries/american.xlg" GrammarPath="~/App_Data/Dictionaries/english.aff"
                    AlphabetPath="~/App_Data/Dictionaries/EnglishAlphabet.txt" />
            </Dictionaries>
        </SettingsSpellChecker>
        <Toolbars>
            <dx:HtmlEditorToolbar Name="Toolbar">
                <Items>
                    <dx:ToolbarUndoButton>
                    </dx:ToolbarUndoButton>
                    <dx:ToolbarRedoButton>
                    </dx:ToolbarRedoButton>
                    <dx:ToolbarBoldButton BeginGroup="True">
                    </dx:ToolbarBoldButton>
                    <dx:ToolbarItalicButton>
                    </dx:ToolbarItalicButton>
                    <dx:ToolbarUnderlineButton>
                    </dx:ToolbarUnderlineButton>
                    <dx:ToolbarStrikethroughButton>
                    </dx:ToolbarStrikethroughButton>
                    <dx:ToolbarCheckSpellingButton BeginGroup="True">
                    </dx:ToolbarCheckSpellingButton>
                </Items>
            </dx:HtmlEditorToolbar>
        </Toolbars>
    </dx:ASPxHtmlEditor>
</asp:Content>
