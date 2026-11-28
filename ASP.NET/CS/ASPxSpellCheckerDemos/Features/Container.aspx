<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Modules_Container"
    MasterPageFile="~/Site.master" Codebehind="Container.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" ID="Content2" runat="server">
    <dx:ASPxGlobalEvents ID="ASPxGlobalEvents1" runat="server">
        <ClientSideEvents ControlsInitialized="function(s, e) { if(!e.isCallback) checkButton.SetEnabled(true); }" />
    </dx:ASPxGlobalEvents>
    <dx:ASPxSpellChecker ID="ASPxSpellChecker1" runat="server" ClientInstanceName="spellChecker"
        Culture="English (United States)">
        <Dictionaries>
            <dx:ASPxSpellCheckerISpellDictionary CacheKey="hunspellDic" Culture="English (United States)" 
                    DictionaryPath="~/App_Data/Dictionaries/american.xlg" GrammarPath="~/App_Data/Dictionaries/english.aff" />
        </Dictionaries>
        <ClientSideEvents BeforeCheck="function(s, e) {	checkButton.SetEnabled(false); }"
            AfterCheck="function(s, e) { checkButton.SetEnabled(true); }" />
    </dx:ASPxSpellChecker>
    <dx:ASPxFormLayout runat="server" ColCount="2" ID="FormContainer" ClientInstanceName="formContainer">
        <Items>
            <dx:LayoutItem Caption="Name">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxTextBox ID="txtName" runat="server" Text="Nancy Davolio" Width="100%" />
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Position">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxTextBox ID="txtPosition" runat="server" Text="Sales Reprseentative" Width="100%" />
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Birth Date">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxDateEdit ID="edtDateEdit" runat="server" Date="1948-12-08" />
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Address">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxTextBox ID="txtAddress" runat="server" Text="USA, Seattle, 507-20th Ave. E. Apt. 2A"
                            Width="100%" />
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="About">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxMemo ID="memoAbout" runat="server" Text="Education includes a BA in psyhology from Colorado State Univercity in 1970.  She also completed &quot;The Art of the Cold Call.&quot;  Nancy is a member of Toastmasters Internationa."
                            Width="100%" Rows="8" />
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxButton ID="checkButton" runat="server" ClientInstanceName="checkButton" ClientEnabled="false"
                            Text="Check Spelling ..." AutoPostBack="False" CssClass="OptionsBottomMargin">
                            <ClientSideEvents Click="function(s, e) { spellChecker.CheckElementsInContainer(formContainer.GetMainElement()) }" />
                        </dx:ASPxButton>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
