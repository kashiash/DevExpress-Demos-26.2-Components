<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_Charts_ProductsRevenueChart" Codebehind="ProductsRevenueChart.ascx.cs" %>
<dx:BootstrapPieChart ID="RevenueChart" runat="server" Type="Doughnut" Height="260px">
    <SettingsLegend VerticalAlignment="Middle" />
    <SeriesCollection>
        <dx:BootstrapPieChartSeries ArgumentField="Name" ValueField="Value" Name="Revenue" >
            <Label Visible="true" >
                <Format Type="Percent" />
            </Label>
        </dx:BootstrapPieChartSeries>
    </SeriesCollection>
</dx:BootstrapPieChart>
