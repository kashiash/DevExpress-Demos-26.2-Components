<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Charts_Overview" Codebehind="Default.aspx.cs" %>
<%@ Register assembly="DevExpress.Web.Bootstrap.v26.2" namespace="DevExpress.Web.Bootstrap" tagprefix="dx" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoOverviewItem runat="server" IECompatible="false">
        <div class="card overview-chart demo-chart">
            <div class="row">
                <dx:BootstrapChart ID="RatioOfOrdersAndStockChart" runat="server" DataSourceID="RatioOfOrdersAndStockDataSource" Height="500px" Width="100%"
                    ResolveLabelOverlapping="Stack" TitleSettings-Text="The ratio of orders and stock">
                    <ArgumentAxis>
                        <Label OverlappingBehavior="Rotate" RotationAngle="30" />
                    </ArgumentAxis>
                    <SettingsCommonSeries ArgumentField="ProductName">
                        <Label Visible="true" />
                    </SettingsCommonSeries>
                    <SeriesCollection>
                        <dx:BootstrapChartBarSeries ValueField="UnitsInStock" Name="Units in stock">
                            <Label RectCssClass="d-none d-md-block" TextCssClass="d-none d-md-block" />
                        </dx:BootstrapChartBarSeries>
                        <dx:BootstrapChartBarSeries ValueField="UnitsOnOrder" Name="Units on order">
                            <Label RectCssClass="d-none d-md-block" TextCssClass="d-none d-md-block" />
                        </dx:BootstrapChartBarSeries>
                    </SeriesCollection>
                    <ValueAxisCollection>
                        <dx:BootstrapChartValueAxis>
                            <VisualRangeSettings>
                                <NumericAxis EndValue="100" />
                            </VisualRangeSettings>
                        </dx:BootstrapChartValueAxis>
                    </ValueAxisCollection>      
                    <SettingsLegend VerticalAlignment="Top" HorizontalAlignment="Right" Position="Inside" />
                    <SettingsExport Enabled="true" />
                    <CssClasses LegendRect="chart-legend d-none d-md-block" LegendMarkers="d-none d-md-block" LegendText="d-none d-md-block" />
                </dx:BootstrapChart>
            </div>
            <div class="row">
                <dx:BootstrapPieChart ID="BeveragesSalesPieChart" runat="server" DataSourceID="BeveragesSalesDataSource" Type="Doughnut" TitleSettings-Text="Beverages Sales" Diameter="0.3">
                    <CssClasses Control="col-lg-4 col-md-6 bottom-line-chart" />
                    <SeriesCollection>
                        <dx:BootstrapPieChartSeries ArgumentField="ProductName" ValueField="ProductSales" >
                            <Label Visible="true">
                                <Format Type="Currency" />
                            </Label>
                        </dx:BootstrapPieChartSeries>
                    </SeriesCollection>
                    <SettingsLegend Visible="true" Position="Outside" VerticalAlignment="Top" HorizontalAlignment="Right"/>
                </dx:BootstrapPieChart>
                <dx:BootstrapPieChart ID="SeafoodSalesPieChart" runat="server" DataSourceID="SeafoodSalesDataSource" Type="Doughnut" TitleSettings-Text="Seafood Sales" Diameter="0.3">
                    <CssClasses Control="col-lg-4 bottom-line-chart hidden-md" />
                    <SeriesCollection>
                        <dx:BootstrapPieChartSeries ArgumentField="ProductName" ValueField="ProductSales" >
                            <Label Visible="true">
                                <Format Type="Currency" />
                            </Label>
                        </dx:BootstrapPieChartSeries>
                    </SeriesCollection>
                    <SettingsLegend Visible="true" Position="Outside" VerticalAlignment="Top" HorizontalAlignment="Right"/>
                </dx:BootstrapPieChart>
                <dx:BootstrapPieChart ID="CondimentsSalesPieChart" runat="server" DataSourceID="CondimentsSalesDataSource" Type="Doughnut" TitleSettings-Text="Condiments Sales" Diameter="0.3">
                    <CssClasses Control="col-lg-4 col-md-6 bottom-line-chart" />
                    <SeriesCollection>
                        <dx:BootstrapPieChartSeries ArgumentField="ProductName" ValueField="ProductSales">
                            <Label Visible="true">
                                <Format Type="Currency" />
                            </Label>
                        </dx:BootstrapPieChartSeries>
                    </SeriesCollection>
                    <SettingsLegend Visible="true" Position="Outside" VerticalAlignment="Top" HorizontalAlignment="Right" />
                </dx:BootstrapPieChart>
            </div>
        </div>
        <ef:EntityDataSource runat="server" ID="RatioOfOrdersAndStockDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Products"
            Select="it.[ProductName], it.[UnitsInStock], it.[UnitsOnOrder]" Where="it.[UnitsOnOrder] > 0 && it.[UnitsInStock] > 0">
        </ef:EntityDataSource>
        <ef:EntityDataSource runat="server" ID="BeveragesSalesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="SalesByCategory"
            Select="top(5) it.[ProductName], it.[ProductSales]" Where="it.[CategoryName] = 'Beverages'" OrderBy="Length(it.[ProductName]) ASC">
        </ef:EntityDataSource>
        <ef:EntityDataSource runat="server" ID="SeafoodSalesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="SalesByCategory"
            Select="top(5) it.[ProductName], it.[ProductSales]" Where="it.[CategoryName] = 'Seafood'" OrderBy="Length(it.[ProductName]) ASC">
        </ef:EntityDataSource>
        <ef:EntityDataSource runat="server" ID="CondimentsSalesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="SalesByCategory"
            Select="top(5) it.[ProductName], it.[ProductSales]" Where="it.[CategoryName] = 'Condiments'" OrderBy="Length(it.[ProductName]) ASC">
        </ef:EntityDataSource>
    </demo:BootstrapDemoOverviewItem>
</asp:Content>
