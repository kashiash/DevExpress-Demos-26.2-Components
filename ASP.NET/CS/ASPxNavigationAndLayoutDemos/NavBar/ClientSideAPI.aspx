<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.NavBar_ClientSideAPI" Codebehind="ClientSideAPI.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function GetNavBarGroup() {
            return NavBar.GetGroupByName(cbGroups.GetValue());
        }
        function GetNavBarItem() {
            return NavBar.GetItemByName(cbItems.GetValue());
        }
        function ToggleItemEnabled() {
            var item = GetNavBarItem();
            item.SetEnabled(chbItemEnabled.GetChecked());
            ShowProperties();
        }
        function ToggleItemVisible() {
            var item = GetNavBarItem();
            item.SetVisible(chbItemVisible.GetChecked());
            ShowProperties();
        }
        function ToggleItemSelected() {
            var item = GetNavBarItem();
            if(!item.GetVisible())
                chbItemSelected.SetChecked(false);
            else {
                NavBar.SetSelectedItem(chbItemSelected.GetChecked() ? GetNavBarItem() : null);
                ShowProperties();
            }
        }
        function ToggleGroupVisible() {
            GetNavBarGroup().SetVisible(chbGroupVisible.GetChecked());
        }
        function ToggleGroupExpanded() {
            GetNavBarGroup().SetExpanded(chbGroupExpanded.GetChecked());
        }
        function ChangeActiveGroup() {
            UpdateItemsCombo(GetNavBarGroup().name);
            ShowProperties();
        }
        function ChangeSelectedItem() {
            ShowProperties();
        }
        function GroupExpandedChanged(e) {
            if(e.group.GetExpanded())
                UpdateItemsCombo(e.group.name);
            else
                ShowProperties();
        }
        function GroupExpandedChanging(e) {
            if(!e.group.GetExpanded())
                NavBar.CollapseAll();
        }
        function SelectedItemChanged(e) {
            cbItems.SetValue(e.item.name);
            ShowProperties();
        }
        function UpdateItemsCombo(groupName) {
            cbGroups.SetValue(groupName);
            cbItems.ClearItems();
            var group = GetNavBarGroup();
            for(var i = 0; i < group.GetItemCount() ; i++) {
                var item = group.GetItem(i);
                cbItems.AddItem(ASPxClientUtils.Trim(item.name), ASPxClientUtils.Trim(item.name));
            }
            cbItems.SetSelectedIndex(0);
            ShowProperties();
        }
        function ShowProperties() {
            chbGroupVisible.SetChecked(!GetNavBarGroup() ? false : GetNavBarGroup().GetVisible());
            chbGroupExpanded.SetChecked(!GetNavBarGroup() ? false : GetNavBarGroup().GetExpanded());
            chbItemEnabled.SetChecked(!GetNavBarItem() ? false : GetNavBarItem().GetEnabled());
            chbItemVisible.SetChecked(!GetNavBarItem() ? false : GetNavBarItem().GetVisible());
            chbItemSelected.SetChecked(GetNavBarItem() && GetNavBarItem() == NavBar.GetSelectedItem() ? true : false);
        }
        function ControlsInitialized() {
            UpdateItemsCombo(cbGroups.GetValue());
            ShowProperties();
        }
    </script>
    <%--end highlighted block--%>
    <style>
        .custom-nav-bar {
            width: 100%;
            padding: 0;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxNavBar ID="NavBar" runat="server" ClientInstanceName="NavBar" CssClass="custom-nav-bar" AllowSelectItem="True" EnableViewState="False">
        <ClientSideEvents ItemClick="function(s, e) { SelectedItemChanged(e); }"
            ExpandedChanged="function(s, e) { GroupExpandedChanged(e); }"
            ExpandedChanging="function(s, e) { GroupExpandedChanging(e); }" />
        <Groups>
            <dx:NavBarGroup Name="platform" Text="Platform">
                <Items>
                    <dx:NavBarItem Name="Windows" Text="Windows">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="Linux" Text="Linux">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="Mac OS" Text="Mac OS">
                    </dx:NavBarItem>
                </Items>
            </dx:NavBarGroup>
            <dx:NavBarGroup Expanded="False" Name="sql" Text="SQL Server">
                <Items>
                    <dx:NavBarItem Name="MSSQL Server" Text="MSSQL Server">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="Oracle" Text="Oracle">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="InterBase" Text="InterBase">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="MySql" Text="MySql">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="DB2" Text="DB2">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="Sybase" Text="Sybase">
                    </dx:NavBarItem>
                </Items>
            </dx:NavBarGroup>
            <dx:NavBarGroup Name="browser" Text="Browser" Expanded="False">
                <Items>
                    <dx:NavBarItem Name="Internet Explorer" Text="Internet Explorer">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="Firefox" Text="Firefox">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="Opera" Text="Opera">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="Safari" Text="Safari">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="Netscape" Text="Netscape">
                    </dx:NavBarItem>
                </Items>
            </dx:NavBarGroup>
            <dx:NavBarGroup Expanded="False" Name="language" Text="Language">
                <Items>
                    <dx:NavBarItem Name="C#" Text="C#">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="Visual Basic" Text="Visual Basic">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="Object Pascal" Text="Object Pascal">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="J#" Text="J#">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="C++" Text="C++">
                    </dx:NavBarItem>
                </Items>
            </dx:NavBarGroup>
        </Groups>
    </dx:ASPxNavBar>
    <dx:ASPxGlobalEvents ID="ASPxGlobalEvents1" runat="server">
        <ClientSideEvents ControlsInitialized="function(s, e) { ControlsInitialized(); }"></ClientSideEvents>
    </dx:ASPxGlobalEvents>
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
                                    <ClientSideEvents CheckedChanged="function(s, e) { NavBar.SetVisible(chbClientVisible.GetChecked()) }"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Group settings">
                <Items>
                    <dx:LayoutItem Caption="Choose group:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbGroups" runat="server" EnableViewState="False" ValueType="System.String" ClientInstanceName="cbGroups">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ChangeActiveGroup(); }"></ClientSideEvents>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Visible">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="chbGroupVisible" ClientInstanceName="chbGroupVisible">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ToggleGroupVisible(); }"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Expanded">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="chbGroupExpanded" ClientInstanceName="chbGroupExpanded">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ToggleGroupExpanded(); }"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Item settings">
                <Items>
                    <dx:LayoutItem Caption="Choose item:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbItems" runat="server" EnableViewState="False" ValueType="System.String"
                                    SelectedIndex="0" ClientInstanceName="cbItems">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ChangeSelectedItem(); }"></ClientSideEvents>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Enabled">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbItemEnabled" runat="server" ClientInstanceName="chbItemEnabled">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ToggleItemEnabled(); }"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Visible">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbItemVisible" runat="server" ClientInstanceName="chbItemVisible">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ToggleItemVisible(); }"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Select">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="chbItemSelected" ClientInstanceName="chbItemSelected">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ToggleItemSelected(); }"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
