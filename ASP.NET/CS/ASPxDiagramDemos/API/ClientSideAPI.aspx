<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.API_ClientSideAPI" Codebehind="ClientSideAPI.aspx.cs" %>
<%@ Register Namespace="DevExpress.Web.Demos" TagPrefix="demo" Assembly="ASPxDiagramDemos" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script>
        <%--start highlighted block--%>
        function onInit(s, e) {
            var items = diagram.GetItems().filter(function (item) {
                return (item instanceof DiagramShape) && (item.text === "Greta Sims");
            });
            if(items.length > 0) {
                diagram.SetSelectedItems(items);
                diagram.ScrollToItem(items[0]);
                diagram.Focus();
            }
        }
        function onSelectionChanged(s, e) {
            selectedItemsListBox.ClearItems();
            var items = diagram.GetSelectedItems();
            items.forEach(
                function (item) {
                    if(item instanceof DiagramShape)
                        selectedItemsListBox.AddItem(item.text ? item.text : "Untitled");
                }
            );
            var totalShapeCount = diagram.GetItems().filter(function (item) {
                return (item instanceof DiagramShape);
            }).length;
            totalShapeCountLabel.SetText("Total number of shapes: " + totalShapeCount);
        }
        <%--end highlighted block--%>
</script>
    <dx:ASPxDiagram ID="Diagram" runat="server" Width="100%" Height="600px" ClientInstanceName="diagram">
        <ClientSideEvents Init="onInit" SelectionChanged="onSelectionChanged" />
    </dx:ASPxDiagram>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="ControlOptionsHolder">
    <dx:ASPxFormLayout runat="server" ID="FormLayout">
        <SettingsItemCaptions Location="Top" />
        <Items>
            <dx:LayoutGroup ShowCaption="False">
                <Items>
                    <dx:LayoutItem Caption="Selected Shapes">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxListBox ID="ListBox" ClientInstanceName="selectedItemsListBox" runat="server" Height="316px">
                                </dx:ASPxListBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel runat="server" ClientInstanceName="totalShapeCountLabel"></dx:ASPxLabel>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
