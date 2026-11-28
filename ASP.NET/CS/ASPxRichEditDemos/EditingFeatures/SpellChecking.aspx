<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.RichEditDemoSpellChecking" Codebehind="SpellChecking.aspx.cs" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script>
        function onCustomCommandExecuted(s, e) {
            if (e.commandName == 'showSpellingDialog')
                s.commands.openSpellingDialog.execute();
        }
    </script>
    <dx:ASPxRichEdit ID="DemoRichEdit" runat="server" Width="100%" Height="700px"
        ActiveTabIndex="0" ShowConfirmOnLosingChanges="false" OnPreRender="DemoRichEdit_PreRender">
        <ClientSideEvents CustomCommandExecuted="onCustomCommandExecuted" />
        <Settings>
            <SpellChecker Enabled="true" SuggestionCount="4">
                <Dictionaries>
                    <dx:ASPxSpellCheckerISpellDictionary
                        GrammarPath="~/App_Data/Dictionaries/english.aff"
                        DictionaryPath="~/App_Data/Dictionaries/american.xlg"
                        Culture="English (United States)"
                        CacheKey="enDic"></dx:ASPxSpellCheckerISpellDictionary>
                </Dictionaries>
            </SpellChecker>
        </Settings>
    </dx:ASPxRichEdit>
</asp:Content>
