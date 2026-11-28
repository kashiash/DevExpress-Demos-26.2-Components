<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_ContextMenu" Codebehind="ContextMenu.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <script type="text/javascript" src="../Scripts/ContextMenu.js"></script>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="ControlOptionsHolder">
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server">
        <SettingsItemCaptions Location="Top" />
        <Items>
            <dx:LayoutGroup Caption="Context Menu Settings" GroupBoxDecoration="HeadingLine">
                <Items>
                    <dx:LayoutItem Caption="Type">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbContextMenu" runat="server" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Text="HTML Editor" Value="True" />
                                        <dx:ListEditItem Text="Browser" Value="Default" />
                                        <dx:ListEditItem Text="None" Value="False" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Items">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxListBox ID="lbContextMenuItems" runat="server" SelectionMode="CheckColumn"
                                    Height="310px" ValueType="System.String" EncodeHtml="false">
                                </dx:ASPxListBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <div class="apply-button-container">
        <dx:ASPxButton ID="btnApply" runat="server" Text="Apply">
        </dx:ASPxButton>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor ID="DemoHtmlEditor" runat="server" ClientInstanceName="DemoHtmlEditor" Width="100%" Height="480px">
        <ClientSideEvents ContextMenuShowing="OnContextMenuShowing" CustomCommand="OnCustomCommand" />
    </dx:ASPxHtmlEditor>
</asp:Content>
