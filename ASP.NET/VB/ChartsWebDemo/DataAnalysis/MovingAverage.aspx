<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.MovingAveragePage" Codebehind="MovingAverage.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="True"
        DataSourceID="chartDataSource" RenderFormat="Svg">
        <Titles>
            <dx:ChartTitle Text="Stock Prices"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From www.quandl.com" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <Legend AlignmentHorizontal="Left" AlignmentVertical="Top"></Legend>
        <SeriesSerializable>
            <dx:Series Name="Google Inc." ArgumentScaleType="DateTime" LabelsVisibility="False"
                ArgumentDataMember="Date" ValueDataMembersSerializable="Low;High;Open;Close">
                <ViewSerializable>
                    <dx:StockSeriesView Color="Black">
                        <Indicators>
                            <dx:SimpleMovingAverage EnvelopeColor="Green" ValueLevel="Close" Name="Simple Moving Average"></dx:SimpleMovingAverage>
                            <dx:ExponentialMovingAverage EnvelopeColor="Green" ValueLevel="Close" Name="Exponential Moving Average"></dx:ExponentialMovingAverage>
                            <dx:WeightedMovingAverage EnvelopeColor="Green" ValueLevel="Close" Name="Weighted Moving Average"></dx:WeightedMovingAverage>
                            <dx:TriangularMovingAverage EnvelopeColor="Green" ValueLevel="Close" Name="Triangular Moving Average"></dx:TriangularMovingAverage>
                        <dx:TripleExponentialMovingAverageTema Name="TripleExponentialMovingAverageTema" ValueLevel="Close"></dx:TripleExponentialMovingAverageTema></Indicators>
                    </dx:StockSeriesView>
                </ViewSerializable>
            </dx:Series>
        </SeriesSerializable>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="Date" VisibleInPanesSerializable="-1" Interlaced="True">
                    <DateTimeScaleOptions  WorkdaysOnly="True" GridAlignment="Month"/>
                    <Label Staggered="True"></Label>                    
                    <GridLines Visible="True"></GridLines>
                </AxisX>
                <AxisY Title-Text="US Dollars" Title-Visibility="True" VisibleInPanesSerializable="-1">
                    <WholeRange AlwaysShowZeroLevel="False"></WholeRange>
                    <GridLines MinorVisible="True"></GridLines>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <BorderOptions Visibility="False" />
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.MarketPrices" SelectMethod="GetGoogleStockPrices"></asp:ObjectDataSource>    
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Indicator Settings">
                <Items>
                    <dx:LayoutItem Caption="Type">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                 <dx:ASPxComboBox ID="cmbType" runat="server" ValueType="System.String">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;Type&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Kind">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                 <dx:ASPxComboBox ID="cmbKind" runat="server" ValueType="System.String" ClientInstanceName="cmbbKind">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) {
                                        if (cmbbKind.GetValue() == &quot;Envelope&quot; || cmbbKind.GetValue() == &quot;Moving Average And Envelope&quot;)
                                            spinEnvelopePercent.SetEnabled(true);
                                        else
                                            spinEnvelopePercent.SetEnabled(false);
                                        chart.PerformCallback(&quot;Kind&quot;);
                                    }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Envelope Percent">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                 <dx:ASPxSpinEdit ID="spnEnvelopePercent" runat="server" Number="0" ClientInstanceName="spinEnvelopePercent" MaxValue="100" MinValue="1">
                                    <ClientSideEvents NumberChanged="function(s, e) { chart.PerformCallback(&quot;EnvelopePercent&quot;); }" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Days Count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                 <dx:ASPxSpinEdit ID="spnPointsCount" runat="server" Number="0" MaxValue="15" MinValue="2" >
                                    <ClientSideEvents NumberChanged="function(s, e) { chart.PerformCallback(&quot;PointsCount&quot;); }" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>