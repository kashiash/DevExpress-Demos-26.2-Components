<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.MapsIntegration" Codebehind="MapsIntegration.aspx.cs" %>
<asp:Content ID="CssContent" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <script src="../Scripts/jquery.min.js"></script>
    <script src="../Scripts/dx.all.js"></script>
    <script src="../Scripts/world.js"></script>
    <script type="text/javascript">
        function onActiveTabChanged(s, e) {
            if (e.tab.name === 'tabMap') {
                AddMap();
            }
            else {
                $("#mapContainer").dxVectorMap("dispose");
            }
        }
        function AddMap() {
            $("#mapContainer").dxVectorMap({
                size: { height: 600 },
                center: [-45, 30],
                zoomFactor: 2,
                layers: [{
                    type: "area",
                    name: "countries",
                    dataSource: DevExpress.viz.map.sources.world,                    
                    color: "#d2d2d2",
                    colorGroups: [1, 1000, 2000, 4000, 6000, 8000, 10000],
                    palette: "GreenMist",
                    colorGroupingField: "quantity",
                    label: {
                        enabled: true,
                        dataField: 'name'
                    },
                    customize: function (elements) {
                        $.each(pivotGrid.cpCountrySales, function (_, cs) {
                            var element = elements.filter(function (el) {
                                return el.attribute("name") === cs.Country || el.attribute("iso_a3") === cs.Country;
                            })[0];
                            element.attribute("quantity", cs.Quantity);
                        });
                    }
                }],
                legends: [{
                    source: { layer: "countries", grouping: "color" },
                    customizeText: function (arg) {
                        return arg.start + " to " + arg.end;
                    }
                }],
                tooltip: {
                    enabled: true,
                    customizeTooltip: function (arg) {
                        if (arg.attribute("quantity")) {
                            return { text: arg.attribute("name") + ": " + arg.attribute("quantity") };
                        }
                        else {
                            return { text: arg.attribute("name") };
                        }
                    }
                }
            });
        }
    </script>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPageControl ID="ASPxPageControl1" runat="server" ActiveTabIndex="0" Width="100%">
        <TabPages>
            <dx:TabPage Name="tabPivotGrid" Text="PivotGrid">
                <ContentCollection>
                    <dx:ContentControl runat="server">
                        <dx:ASPxPivotGrid ID="pivotGrid" runat="server" DataSourceID="InvoicesDataSource" OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter"
                            Width="100%" ClientInstanceName="pivotGrid" OnCustomJsProperties="pivotGrid_CustomJsProperties">
                            <Fields>
                                <dx:PivotGridField ID="fieldCountry" Area="ColumnArea" AreaIndex="0">
                                    <DataBindingSerializable>
                                        <dx:DataSourceColumnBinding ColumnName="Country" />
                                    </DataBindingSerializable>
                                </dx:PivotGridField>
                                <dx:PivotGridField ID="fieldProductName" Area="RowArea" AreaIndex="0">
                                    <DataBindingSerializable>
                                        <dx:DataSourceColumnBinding ColumnName="ProductName" />
                                    </DataBindingSerializable>
                                </dx:PivotGridField>
                                <dx:PivotGridField ID="fieldQuantity" Area="DataArea" AreaIndex="0">
                                    <DataBindingSerializable>
                                        <dx:DataSourceColumnBinding ColumnName="Quantity" />
                                    </DataBindingSerializable>
                                </dx:PivotGridField>
                            </Fields>
                            <OptionsView HorizontalScrollBarMode="Auto" />
                            <OptionsCustomization AllowDrag="False" />
                        </dx:ASPxPivotGrid>
                        <ef:EntityDataSource runat="server" ID="InvoicesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Invoices" />
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Name="tabMap" Text="Map">
                <ContentCollection>
                    <dx:ContentControl runat="server">
                        <div id="mapContainer"></div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
        <ClientSideEvents ActiveTabChanged="onActiveTabChanged"  />
    </dx:ASPxPageControl>
</asp:Content>
