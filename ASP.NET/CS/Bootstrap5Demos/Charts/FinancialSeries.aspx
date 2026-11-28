<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Charts_FinancialSeries" Codebehind="FinancialSeries.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Stock" IECompatible="false">
        <script type="text/javascript">
            function onClientCustomizeTooltip(pointInfo) {
                return {
                    text: 'Open: $' + pointInfo.openValue + '<br/>' +
                        'Close: $' + pointInfo.closeValue + '<br/>' +
                        'High: $' + pointInfo.highValue + '<br/>' +
                        'Low: $' + pointInfo.lowValue
                };
            }
        </script>
        <dx:BootstrapChart ID="ChartStock" runat="server" DataSourceUrl="~/jsondata/ChartTypes/financial.json" TitleSettings-Text="Stock Price" EncodeHtml="false">
            <SeriesCollection>
                <dx:BootstrapChartStockSeries Name="Dell" ArgumentField="date" OpenValueField="o" HighValueField="h" LowValueField="l" CloseValueField="c"/>
            </SeriesCollection>
            <ArgumentAxis ArgumentType="System.DateTime">
                <Label>
                    <Format Type="ShortDate"/>
                </Label>
            </ArgumentAxis>            
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis TitleSettings-Text="US dollars" TickInterval="1">
                    <Label>
                        <Format Type="Currency" Precision="0"/>
                    </Label>
                </dx:BootstrapChartValueAxis>
            </ValueAxisCollection>
            <%--BeginCollapse--%>
            <SettingsToolTip Enabled="true" OnClientCustomizeTooltip="onClientCustomizeTooltip" />
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Candlestick" IECompatible="false">
        <dx:BootstrapChart ID="ChartCandlestick" runat="server" DataSourceUrl="~/jsondata/ChartTypes/financial.json" TitleSettings-Text="Stock Price" EncodeHtml="false">
            <SeriesCollection>
                <dx:BootstrapChartCandleStickSeries Name="Dell" ArgumentField="date" OpenValueField="o" HighValueField="h" LowValueField="l" CloseValueField="c"/>
            </SeriesCollection>
            <ArgumentAxis ArgumentType="System.DateTime">
                <Label>
                    <Format Type="ShortDate"/>
                </Label>
            </ArgumentAxis>            
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis TitleSettings-Text="US dollars" TickInterval="1">
                    <Label>
                        <Format Type="Currency" Precision="0"/>
                    </Label>
                </dx:BootstrapChartValueAxis>
            </ValueAxisCollection>
            <%--BeginCollapse--%>
            <SettingsToolTip Enabled="true" OnClientCustomizeTooltip="onClientCustomizeTooltip" />
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
</asp:Content>
