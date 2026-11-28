<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.SeriesBinding" Codebehind="SeriesBinding.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" RenderFormat="Svg"
        DataSourceID="AccessDataSource1" OnBoundDataChanged="WebChartControl1_BoundDataChanged" ClientInstanceName="chart"
        OnCustomCallback="WebChartControl1_CustomCallback" AlternateText="The Northwind Traders chart showing Products series.">
        <SeriesSerializable>
            <dx:Series Name="Products" ArgumentDataMember="ProductName" ValueDataMembersSerializable="UnitPrice" SeriesPointsSorting="Ascending" SeriesPointsSortingKey="Value_1">
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView></dx:SideBySideBarSeriesView>
                </ViewSerializable>
            </dx:Series>
        </SeriesSerializable>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Alignment="Near" Text="" DXFont="Tahoma, 10pt"></dx:ChartTitle>
            <dx:ChartTitle Text="Northwind Traders"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1">
                    <Label Angle="-30"></Label>                    
                </AxisX>
                <AxisY Title-Text="Price, Millions of Dollars" Title-Visibility="True" VisibleInPanesSerializable="-1" Interlaced="True">                    
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:AccessDataSource ID="AccessDataSource1" runat="server" DataFile="~/App_Data/nwind.mdb"
        SelectCommand="SELECT * FROM [Products]">
    </asp:AccessDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Data Settings">
                <Items>
                     <dx:LayoutItem Caption="Filter by Category">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                               <dx:ASPxComboBox ID="cbFilterByCategory" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;FilterByCategory&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Sort by">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbSortBy" runat="server" ClientInstanceName="cmbSortBy">
                            <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;SortBy&quot;); }" />
                        </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Sort Order">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbSortOrder" runat="server" ClientInstanceName="cmbSortOrder">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) {
                                        cmbSortBy.SetEnabled(cmbSortOrder.GetSelectedIndex() != 0);
                                        chart.PerformCallback(&quot;SortOrder&quot;);
                                    }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ShowLabels&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>