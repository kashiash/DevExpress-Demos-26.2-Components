<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.RichEditDemoDocumentProtection" Codebehind="DocumentProtection.aspx.cs" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRichEdit ID="DemoRichEdit" runat="server" Width="100%" Height="600px" ActiveTabIndex="0"
        ShowConfirmOnLosingChanges="false" OnPreRender="DemoRichEdit_PreRender" RibbonMode="OneLineRibbon">
    </dx:ASPxRichEdit>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Authentication">
                <Items>
                    <dx:LayoutItem Caption="User">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxComboBox ID="cmbUser" runat="server" ValueType="System.String"
                                    SelectedIndex="0" AutoPostBack="true" OnValueChanged="cmbUser_ValueChanged">
                                    <Items>
                                        <dx:ListEditItem Value="lawyer@somecompany.com" />
                                        <dx:ListEditItem Value="projectmanager@somecompany.com"  />
                                        <dx:ListEditItem Value="senior@somecompany.com" />
                                        <dx:ListEditItem Value="novice@somecompany.com" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Range Permissions">
                <Items>
                    <dx:LayoutItem Caption="Color">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxColorEdit ID="ceHighlightColor" runat="server" AutoPostBack="true" Color="#FFFED5">
                                </dx:ASPxColorEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Brackets Color">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxColorEdit ID="ceHighlightBracketsColor" runat="server" AutoPostBack="true" Color="#A4A000">
                                </dx:ASPxColorEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Visibility">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="chbVisibility" runat ="server" AutoPostBack="true" Checked="true">
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
