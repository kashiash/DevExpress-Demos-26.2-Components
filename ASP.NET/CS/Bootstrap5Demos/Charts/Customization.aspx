<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Charts_Customization" Codebehind="Customization.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Points" IECompatible="false">
        <script>
            function customizePoint(pointInfo) {
                if(pointInfo.argument > 22)
                    return { color: '#ff1c1c', hoverStyle: { color: '#ff7c7c' } };
                else if(pointInfo.argument > 18)
                    return { color: 'orange', hoverStyle: { color: '#ffcc1c' } };
                else if(pointInfo.argument > 15)
                    return { color: '#8833ff', hoverStyle: { color: '#aa77aa' } };
                else
                    return { color: 'blue', hoverStyle: { color: '#4c4cff' } };
            }
        </script>
        <dx:BootstrapPolarChart ID="ChartPoints" runat="server" DataSourceUrl="~/jsondata/icecreamsales.json" TitleSettings-Text="Ice Cream Sales vs Temperature" Height="500px"
            OnClientCustomizePoint="customizePoint">
            <SeriesCollection>
                <dx:BootstrapPolarChartLineSeries ArgumentField="temperature" ValueField="sales" Closed="false">
                    <Label Visible="true" />
                </dx:BootstrapPolarChartLineSeries>
            </SeriesCollection>
            <SettingsLegend Visible="false" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapPolarChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Series" IECompatible="false">
        <script>
            function customizeSeries(valueFromNameField) {
                return valueFromNameField === 2009 ? { type: "line", label: { visible: true }, color: "#ff3f7a" } : {};
            }
        </script>
        <dx:BootstrapChart ID="ChartSeries" runat="server" DataSourceUrl="~/jsondata/oil.json" TitleSettings-Text="Oil Production" TitleSettings-SubTitleSettings-Text="(in millions tonnes)">
            <SettingsSeriesTemplate NameField="year" OnClientCustomizeSeries="customizeSeries" />
            <SettingsCommonSeries Type="Bar" ArgumentField="country" ValueField="oil" />
            <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Axes" IECompatible="false">
        <script>
            function customizeText(args) {
                return Globalize.formatDate(args.value, { date: "short" });
            }
            function customizeHint(args) {
                return Globalize.formatDate(args.value, { date: "full" });
            }
        </script>
        <dx:BootstrapChart ID="ChartAxes" runat="server" TitleSettings-Text="Stock Price" DataSourceUrl="~/jsondata/stockprice.json">
            <ArgumentAxis ArgumentType="System.DateTime" Visible="true" TickSettings-Visible="true">
                <Label OnClientCustomizeHint="customizeHint" OnClientCustomizeText="customizeText" />
            </ArgumentAxis>
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis TitleSettings-Text="US dollars" TickInterval="1" Label-Format-Type="Currency" />
            </ValueAxisCollection>
            <SeriesCollection>
                <dx:BootstrapChartStockSeries ArgumentField="date" OpenValueField="o" HighValueField="h" LowValueField="l" CloseValueField="c" />
            </SeriesCollection>
            <SettingsLegend Visible="false" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Tooltip" IECompatible="false">
        <script>
            function customizeTooltip(args) {
                return {
                    html: "<div class='state-tooltip'>" +
                        "<img src='../images/flags/" + args.point.tag.flag + ".gif' />" +
                        "<h4>" + args.argument + "</h4>" +
                        "<b>Capital</b>: " + args.point.tag.capital + "<br/>" +
                        "<b>Population</b>: " + Globalize.formatNumber(args.value, { maximumFractionDigits: 0 }) + " people<br/>" +
                        "<b>Area</b>: " + Globalize.formatNumber(args.point.tag.area, { maximumFractionDigits: 0 }) + " km<sup>2</sup>" +
                    "</div>"
                };
            }
        </script>
        <dx:BootstrapPieChart ID="ChartTooltip" runat="server" DataSourceUrl="~/jsondata/states.json" TitleSettings-Text="Top 10 Most Populated States in US">
            <SettingsToolTip Enabled="true" OnClientCustomizeTooltip="customizeTooltip" />
            <SeriesCollection>
                <dx:BootstrapPieChartSeries ArgumentField="name" ValueField="population" TagField="data" />
            </SeriesCollection>
            <%--BeginHide--%>
            <CssClasses Control="demo-chart pie-chart" />
            <%--EndHide--%>
        </dx:BootstrapPieChart>
    </demo:BootstrapDemoItem>
</asp:Content>
