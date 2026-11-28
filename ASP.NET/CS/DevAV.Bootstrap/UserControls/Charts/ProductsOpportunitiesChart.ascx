<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_Charts_ProductsOpportunitiesChart" Codebehind="ProductsOpportunitiesChart.ascx.cs" %>
<dx:BootstrapPieChart ID="OpportunitiesChart" runat="server" Type="Pie" Height="260px">
    <SeriesCollection>
        <dx:BootstrapPieChartSeries ArgumentField="Name" ValueField="Value" Name="Opportunities" >
            <Label Visible="true" >
                <Format Type="Currency" />
            </Label>
        </dx:BootstrapPieChartSeries>
    </SeriesCollection>
</dx:BootstrapPieChart>
