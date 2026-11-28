<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_RevenueAnalisysChart" Codebehind="ProductsRevenueAnalysisChart.ascx.cs" %>
<dx:BootstrapChart runat="server" ID="RevenueAnalysisChart" Height="260px">
    <SettingsLegend Visible="false" />
    <SeriesCollection>
        <dx:BootstrapChartBarSeries ArgumentField="Name" ValueField="Value" Name="Sales" />
    </SeriesCollection>
</dx:BootstrapChart>
