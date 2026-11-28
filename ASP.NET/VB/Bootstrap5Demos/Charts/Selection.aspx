<%@Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Charts_Selection" Codebehind="Selection.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="SingleSelection" IECompatible="false">
        <%--BeginHide--%>
        <script runat="server">
            Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
                Dim labelClass As String = "bg-secondary badge"
                info1.ClientIDMode = System.Web.UI.ClientIDMode.Static
                info2.ClientIDMode = System.Web.UI.ClientIDMode.Static
                info3.ClientIDMode = System.Web.UI.ClientIDMode.Static
                info1.Attributes.Add("class", labelClass)
                info2.Attributes.Add("class", labelClass)
                info3.Attributes.Add("class", labelClass)
            End Sub
        </script>
        <span id="info1" runat="server">Country: <span id="lblCountry"></span></span>
        <br/>
        <span id="info2" runat="server">Selected value: <span id="lblSelectedValue"></span></span>
        <br /><br />
        <%--EndHide--%>
        <script type="text/javascript">
            function onPointClick(s, e) {
                e.target.select();
            }
            function onChartPointAction(s, e) {
                var country = e.target && e.target.originalArgument;
                var value = e.target && Globalize.formatCurrency(e.target.originalValue, "USD");
                $("#lblCountry").html(country ? country : "not selected");
                $("#lblSelectedValue").html(value ? value : "");
            }
        </script>
        <dx:BootstrapChart ID="ChartSingleSelection" runat="server" TitleSettings-Text="Economy - Statistics leaders of the European Union export" DataSourceUrl="~/jsondata/export.json"
            PointSelectionMode="Single">
            <ClientSideEvents PointClick="onPointClick" Init="onChartPointAction" PointSelectionChanged="onChartPointAction" />
            <SettingsCommonSeries ArgumentField="country" />
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis TickInterval="2000">
                    <Label>
                        <Format Type="Currency" Precision="1" />
                    </Label>
                </dx:BootstrapChartValueAxis>
            </ValueAxisCollection>
            <SeriesCollection>
                <dx:BootstrapChartBarSeries ValueField="year2013" Name="2013" />
                <dx:BootstrapChartBarSeries ValueField="year2014" Name="2014" />
                <dx:BootstrapChartBarSeries ValueField="year2015" Name="2015" />
                <dx:BootstrapChartBarSeries ValueField="year2016" Name="2016" />
            </SeriesCollection>
            <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
            <SettingsToolTip Enabled="true">
                <Format Type="Currency" Precision="1" />
            </SettingsToolTip>
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MultipleSelection" IECompatible="false">
        <%--BeginHide--%>
        <span id="info3" runat="server">Total series selected: <span id="lblTotalSeries"></span></span>
        <br /><br />
        <%--EndHide--%>
        <script type="text/javascript">
            function onSeriesClick(s, e) {
                var series = e.target;
                if(series.isSelected())
                    series.clearSelection();
                else
                    series.select();
            }
            function onChartSeriesAction(s, e) {
                var count = e.component
                    .getAllSeries()
                    .filter(function(series) { return series.isSelected(); })
                    .length;
                $("#lblTotalSeries").html(count);
            }
        </script>
        <dx:BootstrapChart ID="ChartMultipleSelection" runat="server" TitleSettings-Text="Internet Explorer Statistics" DataSourceUrl="~/jsondata/ie.json" 
            SeriesSelectionMode="Multiple">
            <ClientSideEvents SeriesClick="onSeriesClick" Done="onChartSeriesAction" SeriesSelectionChanged="onChartSeriesAction" />
            <ArgumentAxis Type="Discrete" />
            <SettingsCommonSeries ArgumentField="year" />
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis TickInterval="0.04">
                    <Label>
                        <Format Type="Percent" Precision="1" />
                    </Label>
                </dx:BootstrapChartValueAxis>
            </ValueAxisCollection>
            <SeriesCollection>
                <dx:BootstrapChartStackedAreaSeries ValueField="IE7" Name="Internet Explorer 7" />
                <dx:BootstrapChartStackedAreaSeries ValueField="IE8" Name="Internet Explorer 8" />
                <dx:BootstrapChartStackedAreaSeries ValueField="IE9" Name="Internet Explorer 9" />
                <dx:BootstrapChartStackedAreaSeries ValueField="IE10" Name="Internet Explorer 10" />
                <dx:BootstrapChartStackedAreaSeries ValueField="IE11" Name="Internet Explorer 11" />
                <dx:BootstrapChartStackedAreaSeries ValueField="Edge" Name="Edge" />
            </SeriesCollection>
            <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
</asp:Content>