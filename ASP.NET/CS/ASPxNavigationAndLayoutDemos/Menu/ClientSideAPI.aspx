<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Menu_ClientSideAPI" Codebehind="ClientSideAPI.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script>
        function GetMenuItem() {
            return menu.GetItemByName(cbItems.GetValue());
        }
        function ShowProperties() {
            var item = GetMenuItem();
            chbVisible.SetChecked(item.GetVisible());
            chbEnabled.SetChecked(item.GetEnabled());
            chbSelect.SetChecked(menu.GetSelectedItem() == item);
        }
        function cbChangeSelection() {
            ShowProperties();
        }
        function ToggleEnabled() {
            GetMenuItem().SetEnabled(chbEnabled.GetChecked());
            ShowProperties();
        }
        function ToggleVisible() {
            GetMenuItem().SetVisible(chbVisible.GetChecked());
            ShowProperties();
        }
        function ToggleSelect() {
            var item = chbSelect.GetChecked() ? GetMenuItem() : null;
            menu.SetSelectedItem(item);
        }
        function InitMenu() {
            menu.SetSelectedItem(GetMenuItem());
            ShowProperties();
        }
        function MenuItemClick(s, e) {
            cbItems.SetValue(e.item.name);
            ShowProperties();
        }
    </script>
    <%--end highlighted block--%>
    <style>
        .custom-menu {
            padding-top: 13px;
            width: 100%;
            max-width: 180px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxMenu ID="menu" ClientInstanceName="menu" runat="server" AllowSelectItem="True" Orientation="Vertical" EnableViewState="False" CssClass="custom-menu">
        <ItemStyle HorizontalAlign="Left" />
        <ClientSideEvents Init="InitMenu" ItemClick="MenuItemClick"></ClientSideEvents>
        <Items>
            <dx:MenuItem Name="visa" Text="Visa" Image-Url="~/Menu/Images/visa.png" />
            <dx:MenuItem Name="master" Text="MasterCard" Image-Url="~/Menu/Images/master.png" />
            <dx:MenuItem Name="union" Text="Union" Image-Url="~/Menu/Images/union.png" />
            <dx:MenuItem Name="amex" Text="American Express" Image-Url="~/Menu/Images/amex.png" />
            <dx:MenuItem Name="maestro" Text="Maestro" Image-Url="~/Menu/Images/maestro.png" />
        </Items>
    </dx:ASPxMenu>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Client Visible">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbClientVisible" runat="server" Checked="true" ClientInstanceName="chbClientVisible">
                                    <ClientSideEvents CheckedChanged="function(s, e) { menu.SetVisible(chbClientVisible.GetChecked()) }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Item options">
                <Items>
                    <dx:LayoutItem Caption="Choose item:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox Caption="" runat="server" ID="cbItems" ClientInstanceName="cbItems">
                                    <ClientSideEvents SelectedIndexChanged="cbChangeSelection" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Enabled">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="chbEnabled" Checked="true" ClientInstanceName="chbEnabled">
                                    <ClientSideEvents CheckedChanged="ToggleEnabled"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Visible">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="chbVisible" Checked="true" ClientInstanceName="chbVisible">
                                    <ClientSideEvents CheckedChanged="ToggleVisible"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Select">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="chbSelect" Checked="true" ClientInstanceName="chbSelect">
                                    <ClientSideEvents CheckedChanged="ToggleSelect"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
