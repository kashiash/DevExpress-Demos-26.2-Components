<%@ Page Language="C#" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Modules_Standard_Editors" MasterPageFile="~/Site.master" Codebehind="Standard_Editors.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" ID="Content1" runat="server">
    <style>
        .dxTheme-Office365Dark .textBoxClass {
            color: white;
            background-color: #444444;
            border-color: black;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" ID="Content2" runat="server">
    <dx:ASPxGlobalEvents ID="ASPxGlobalEvents1" runat="server">
        <ClientSideEvents ControlsInitialized="function(s, e) { if (!e.isCallback) checkButton.SetEnabled(true); }" />
    </dx:ASPxGlobalEvents>
    <dx:ASPxSpellChecker ID="ASPxSpellChecker1" runat="server" ClientInstanceName="spellChecker"
        CheckedElementID="TextBox1" OnCheckedElementResolve="ASPxSpellChecker1_CheckedElementResolve"
        Culture="English (United States)">
        <Dictionaries>
            <dx:ASPxSpellCheckerISpellDictionary CacheKey="hunspellDic" Culture="English (United States)" 
                    DictionaryPath="~/App_Data/Dictionaries/american.xlg" GrammarPath="~/App_Data/Dictionaries/english.aff" />
        </Dictionaries>
        <ClientSideEvents BeforeCheck="function(s, e) {	checkButton.SetEnabled(false); }"
            AfterCheck="function(s, e) { checkButton.SetEnabled(true); }" />
    </dx:ASPxSpellChecker>
    <dx:ASPxButton ID="checkButton" runat="server" ClientInstanceName="checkButton" ClientEnabled="false" 
        Text="Check Spelling ..." AutoPostBack="False"  CssClass="OptionsBottomMargin">
        <ClientSideEvents Click="function(s, e) { spellChecker.Check(); }" />
    </dx:ASPxButton>
    <asp:TextBox runat="server" CssClass="textBoxClass" TextMode="MultiLine" Height="100px" Width="100%"  ID="TextBox1">Accordnig to an englnsih unviersitry sutdy the oredr of letetrs in a word dosen't mttaer, the olny thnig thta's imporantt is that 
the frsit and last ltteer of eevry word is in the crrecot psoition. The rset can be jmbueld and one is stlil able to read the txet withuot dificultfiy.</asp:TextBox>
</asp:Content>
