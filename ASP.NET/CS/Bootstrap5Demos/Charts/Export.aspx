<%@Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Charts_Export" Codebehind="Export.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ExportingPrintingMenu" IECompatible="false">
        <dx:BootstrapPieChart ID="ChartExportingPrintingMenu" runat="server" DataSourceID="ConfectionsSalesDataSource" Type="Doughnut" TitleSettings-Text="Confections Sales" InnerRadius="0.3">
            <SettingsExport Enabled="true" Formats="JPEG, PNG, SVG, GIF, PDF" FileName="confections_sales" />
            <SeriesCollection>
                <dx:BootstrapPieChartSeries ArgumentField="ProductName" ValueField="ProductSales">
                    <Label Visible="true">
                        <Format Type="Currency" />
                    </Label>
                </dx:BootstrapPieChartSeries>
            </SeriesCollection>
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapPieChart>
        <%--BeginHide--%>
        <ef:EntityDataSource runat="server" ID="ConfectionsSalesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="SalesByCategory"
            Select="top(5) it.[ProductName], it.[ProductSales]" Where="it.[CategoryName] = 'Confections'" OrderBy="it.[ProductSales] ASC">
        </ef:EntityDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ExportAndPrintingAPI" IECompatible="false">
        <script>
            function customizePoint() {
                var color, hoverStyle;
                switch (this.tag) {
                    case "Star":
                        color = "red";
                        hoverStyle = { border: { color: "red" } };
                        break;
                    case "Satellite":
                        color = "gray";
                        hoverStyle = { border: { color: "gray" } };
                        break;
                }
                return { color: color, hoverStyle: hoverStyle };
            }
            function onExportClick() {
                massChart.ExportTo("png", "mass_chart");
            }
            function onPritClick() {
                 massChart.Print();
            }
        </script>
        <%--BeginCollapse--%>
        <div>
            <div class="btn-group" role="group" aria-label="Printing and Export">
                <dx:BootstrapButton runat="server" Text="Print" ID="ButtonPrint" AutoPostBack="false">
                    <CssClasses Icon="fa fa-print" />
                    <ClientSideEvents Click="onPritClick" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="Export" ID="ButtonExport" AutoPostBack="false">
                    <CssClasses Icon="far fa-file-image" />
                    <ClientSideEvents Click="onExportClick" />
                </dx:BootstrapButton>
            </div>
        </div>
        <br />
        <%--EndCollapse--%>
        <dx:BootstrapChart ID="ChartExportPrintingAPI" runat="server" ClientInstanceName="massChart" DataSourceUrl="~/jsondata/solarsystem.json" 
        TitleSettings-Text="Relative Masses of the Heaviest Solar System Objects" OnClientCustomizePoint="customizePoint">
            <SeriesCollection>
                <dx:BootstrapChartScatterSeries ArgumentField="name" ValueField="mass" TagField="type">
                    <Point Size="20" />
                </dx:BootstrapChartScatterSeries>
            </SeriesCollection>
            <ArgumentAxis Visible="true">
                <Label OverlappingBehavior="Rotate" RotationAngle="30" />
            </ArgumentAxis>
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis Type="Logarithmic" TitleSettings-Text="Mass Relative to the Earth" Visible="true" />
            </ValueAxisCollection>
            <SettingsCommonAxis GridVisible="true" />
            <SettingsLegend Visible="false" />
            <SettingsToolTip Enabled="true" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
</asp:Content>
