<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.TreeView_ClientSide" Codebehind="ClientSide.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function GetCurrentNode() {
            return treeView.GetNodeByName(ddNodes.GetKeyValue());
        }
        function ToggleEnabled() {
            GetCurrentNode().SetEnabled(cbEnabled.GetChecked());
        }
        function ToggleVisible() {
            GetCurrentNode().SetVisible(cbVisible.GetChecked());
        }
        function ToggleSelect() {
            var node = cbSelected.GetChecked() ? GetCurrentNode() : null;
            treeView.SetSelectedNode(node);
        }
        function ToggleCheck() {
            GetCurrentNode().SetChecked(cbChecked.GetChecked());
        }
        function ToggleExpand() {
            GetCurrentNode().SetExpanded(cbExpanded.GetChecked());
        }
        function OnExpandAllClick(s, e) {
            if(cbExpanded.GetEnabled())
                cbExpanded.SetChecked(true);
            treeView.ExpandAll();
        }
        function OnCollapseAllClick(s, e) {
            if (cbExpanded.GetEnabled())
                cbExpanded.SetChecked(false);
            treeView.CollapseAll();
        }
        function InitializePropertiesEditors() {
            var node = GetCurrentNode();
            cbVisible.SetChecked(node.GetVisible());
            cbEnabled.SetChecked(node.GetEnabled());
            cbSelected.SetChecked(treeView.GetSelectedNode() == node);
            cbChecked.SetChecked(node.GetChecked());
            cbExpanded.SetChecked(node.GetExpanded());
            cbExpanded.SetEnabled(node.GetNodeCount() > 0);
        }
        function OnTreeViewInit(s, e) {
            InitializePropertiesEditors();
        }
        function OnTreeViewNodeClick(s, e) {
            tvNodes.SetSelectedNode(tvNodes.GetNodeByName(e.node.name));
            ddNodes.SetKeyValue(e.node.name);
            ddNodes.SetText(e.node.GetText());
            InitializePropertiesEditors();
        }
        function OnTreeViewCheckedChanged(s, e) {
            InitializePropertiesEditors();
        }
        function OnTreeViewExpandedChanged(s, e) {
            InitializePropertiesEditors();
        }
        function OnNodesTreeViewNodeClick(s, e) {
            ddNodes.SetKeyValue(e.node.name);
            ddNodes.SetText(e.node.GetText());
            ddNodes.HideDropDown();
            InitializePropertiesEditors();
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Choose node">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxDropDownEdit ID="ddNodes" runat="server" ClientInstanceName="ddNodes" AllowUserInput="false" Width="100%">
                                    <DropDownWindowTemplate>
                                        <dx:ASPxTreeView ID="tvNodes" runat="server" ClientInstanceName="tvNodes" DataSourceID="XmlDataSource2"
                                            AllowSelectNode="true" ShowExpandButtons="false">
                                            <ClientSideEvents NodeClick="OnNodesTreeViewNodeClick" />
                                        </dx:ASPxTreeView>
                                    </DropDownWindowTemplate>
                                </dx:ASPxDropDownEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Enabled">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="cbEnabled" Checked="true" ClientInstanceName="cbEnabled">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ToggleEnabled(); }"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Visible">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="cbVisible" Checked="true" ClientInstanceName="cbVisible">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ToggleVisible(); }"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Selected">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="cbSelected" Checked="true" ClientInstanceName="cbSelected">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ToggleSelect(); }"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Checked">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="cbChecked" Checked="true" ClientInstanceName="cbChecked">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ToggleCheck(); }"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Expanded">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="cbExpanded" Checked="true" ClientInstanceName="cbExpanded">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ToggleExpand(); }"></ClientSideEvents>
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxButton ID="btnExpandAll" runat="server" AutoPostBack="false"
                                    EnableViewState="false" Text="Expand all">
                                    <ClientSideEvents Click="OnExpandAllClick" />
                                </dx:ASPxButton>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxButton ID="btnCollapseAll" runat="server" AutoPostBack="false"
                                    EnableViewState="false" Text="Collapse all">
                                    <ClientSideEvents Click="OnCollapseAllClick" />
                                </dx:ASPxButton>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <asp:XmlDataSource ID="XmlDataSource2" runat="server" DataFile="~/App_Data/TreeView/ChemicalElements.xml"></asp:XmlDataSource>
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeView ID="treeView" runat="server" DataSourceID="XmlDataSource1" ClientInstanceName="treeView"
        AllowSelectNode="true" AllowCheckNodes="true" CheckNodesRecursive="true">
        <ClientSideEvents NodeClick="OnTreeViewNodeClick" CheckedChanged="OnTreeViewCheckedChanged"
            ExpandedChanged="OnTreeViewExpandedChanged" />
    </dx:ASPxTreeView>
    <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/App_Data/TreeView/ChemicalElements.xml"></asp:XmlDataSource>
</asp:Content>
