<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RangeSelector_Scale" Codebehind="Scale.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Numeric" IECompatible="false">
        <dx:BootstrapRangeSelector ID="NumericRangeScale" runat="server" DataSourceUrl="~/jsondata/RangeSelector/productweight.json" SelectionStart="1" SelectionEnd="2" TitleSettings-Text="Select a Product Weight">
            <SettingsScale Type="Continuous" ValueType="System.Decimal" TickInterval="1" />
            <Chart>
                <SettingsCommonSeries ArgumentField="weight" />
                <SeriesCollection>
                    <dx:BootstrapChartSplineSeries ValueField="appleCost" CssClass="apple-series" />
                    <dx:BootstrapChartSplineSeries ValueField="orangeCost" CssClass="orange-series" />
                </SeriesCollection>
            </Chart>
            <%--BeginHide--%>
            <CssClasses Control="range-chart" />
            <%--EndHide--%>
        </dx:BootstrapRangeSelector>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DateTime" IECompatible="false">
        <dx:BootstrapRangeSelector ID="DateTimeRangeScale" runat="server" SelectionStart="2017/1/5" SelectionEnd="2017/2/1" TitleSettings-Text="Select a Vacation Period">
            <SettingsScale Type="Continuous" ValueType="System.DateTime" StartValue="2017/1/1" EndValue="2017/6/30"
                RangeIntervalUnit="Day" MinRange="7" MaxRange="31"
                TickIntervalUnit="Week" TickInterval="1"
                MinorTickIntervalUnit="Day" MinorTickInterval="1" MinorTickVisible="false" />
            <SettingsSliderMarker>
                <Format Type="MonthAndDay" />
            </SettingsSliderMarker>
        </dx:BootstrapRangeSelector>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Logarithmic" IECompatible="false">
        <script runat="server">
            Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
                Dim randNumber = DevExpress.Data.Utils.NonCryptographicRandom.Default
                Dim data = Enumerable.Range(0, 100).Select(Function(i) New With {Key .arg = Math.Pow(10, i * 0.1), Key .val = Math.Log10(i + 1) / Math.Log10(0.5) + (randNumber.NextDouble() - 0.5) * (100 / (i + 1)) + 10}).ToArray()
                LogarithmicRangeScale.DataSource = data
            End Sub
        </script>
        <dx:BootstrapRangeSelector ID="LogarithmicRangeScale" runat="server">
            <SettingsScale Type="Logarithmic" MinRange="1" MinorTickCount="10">
                <Label>
                    <Format Type="Exponential" />
                </Label>
            </SettingsScale>
            <SettingsSliderMarker>
                <Format Type="Exponential" />
            </SettingsSliderMarker>            
            <Chart>
                <SeriesCollection>
                    <dx:BootstrapChartAreaSeries />
                </SeriesCollection>
            </Chart>
            <%--BeginHide--%>
            <CssClasses Control="range-chart" />
            <%--EndHide--%>
        </dx:BootstrapRangeSelector>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Discrete" IECompatible="false">
        <%--BeginHide--%>
        <script runat="server">
            Protected Sub Page_PreRender(ByVal sender As Object, ByVal e As EventArgs)
                lblTotal.Attributes.Add("class", "bg-secondary badge")
            End Sub
        </script>
        <%--EndHide--%>
        <script type="text/javascript">
            function onDiscreteValueChanged(s, e) {
                var data = s.GetDataSource().items(),
                    total = 0,
                    startIndex,
                    endIndex;
                $.each(data, function(i, item){
                    if (item.ProductName == e.value[0] )
                        startIndex = i;
                    else if (item.ProductName == e.value[1])
                        endIndex = i;
                });

                if(endIndex) {
                    data.slice(startIndex, endIndex + 1).forEach(
                        function(item) {
                            total += item.ProductSales;
                    });
                } else {
                    total = data[startIndex].ProductSales;
                }

                $("#total").text(Globalize.formatCurrency(total, "USD", { maximumFractionDigits: 0 }));
            }
        </script>
        <%--BeginHide--%>
        <span id="lblTotal" runat="server">Total: <span id="total">$111,558</span></span>
        <%--EndHide--%>
        <dx:BootstrapRangeSelector ID="DiscreteRangeScale" runat="server" DataSourceID="SeafoodSalesDataSource" TitleSettings-Text="Seafood Sales">
            <SettingsScale Type="Discrete">
                <Label OverlappingBehavior="None" />
            </SettingsScale>
            <ClientSideEvents ValueChanged="onDiscreteValueChanged" />            
            <Chart>
                <SeriesCollection>
                    <dx:BootstrapChartBarSeries ArgumentField="ProductName" ValueField="ProductSales" Name="Seafood">
                        <Label Visible="true" Position="Outside" RectCssClass="discrete-label">
                            <Format Type="Currency" />
                        </Label>
                    </dx:BootstrapChartBarSeries>
                </SeriesCollection>
            </Chart>
            <%--BeginHide--%>
            <CssClasses Control="range-chart" />
            <%--EndHide--%>
        </dx:BootstrapRangeSelector>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Semidiscrete" IECompatible="false">
        <dx:BootstrapRangeSelector ID="SemidiscreteRangeScale" runat="server" DataSourceUrl="~/jsondata/RangeSelector/semidiscrete.json">
            <SettingsScale Type="Semidiscrete" ValueType="System.Decimal" StartValue="0" EndValue="100" MinRange="5"/>
            <Chart>
                <SeriesCollection>
                    <dx:BootstrapChartBarSeries />
                </SeriesCollection>
            </Chart>
        </dx:BootstrapRangeSelector>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="SeafoodSalesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="SalesByCategory"
        Select="top(8) it.[ProductName], it.[ProductSales]" Where="it.[CategoryName] = 'Seafood' AND Length(it.[ProductName]) < 25" OrderBy="it.[ProductSales] DESC">
    </ef:EntityDataSource>
</asp:Content>