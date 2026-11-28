<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_SpellChecking" Codebehind="SpellChecking.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="SpellChecking">
        <dx:BootstrapRichEdit ID="RichEditSpellChecking" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
            <Settings>
                <SpellChecker Enabled="true" SuggestionCount="4">
                    <Dictionaries>
                        <dx:ASPxSpellCheckerISpellDictionary
                            GrammarPath="~/App_Data/Dictionaries/english.aff"
                            DictionaryPath="~/App_Data/Dictionaries/american.xlg"
                            Culture="English (United States)"
                            CacheKey="enDic">
                        </dx:ASPxSpellCheckerISpellDictionary>
                    </Dictionaries>
                </SpellChecker>
            </Settings>
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>
