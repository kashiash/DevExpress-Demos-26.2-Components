<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_Charts_ProductSalesOpportunitiesChart" Codebehind="ProductSalesOpportunitiesChart.ascx.cs" %>
<dx:BootstrapChart runat="server" ID="SalesOpportunitiesChart" Height="260px" Width="80%">
    <CssClasses Control="chart mx-auto mt-2" />
    <SettingsCommonSeries>
        <Label Visible="false"></Label>
    </SettingsCommonSeries>
    <ValueAxisCollection>
        <dx:BootstrapChartValueAxis Label-Format-Type="Currency"></dx:BootstrapChartValueAxis>
    </ValueAxisCollection>
    <SettingsLegend HorizontalAlignment="Right" VerticalAlignment="Top" Position="Outside" Orientation="Horizontal" ItemTextPosition="Left" />
    <SeriesCollection>
        <dx:BootstrapChartBarSeries Name="Opportunities" ArgumentField="Name" ValueField="Value2" />
        <dx:BootstrapChartBarSeries Name="Sales" ArgumentField="Name" ValueField="Value" />
    </SeriesCollection>
</dx:BootstrapChart>
