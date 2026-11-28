<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.WaterfallSeries" Codebehind="WaterfallSeries.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" OnCustomCallback="WebChartControl1_CustomCallback" EnableClientSideAPI="True"
        Width="700px" ClientInstanceName="chart" ToolTipEnabled="False" CrosshairEnabled="True" SeriesDataMember="Factor" RenderFormat="Svg">
        <SeriesTemplate  ArgumentDataMember="Year" ValueDataMembersSerializable="Contribution" argumentscaletype="Qualitative">
            <ViewSerializable>
                <dx:WaterfallSeriesView>
                    <ValueOptionsSerializable>
                        <dx:WaterfallRelativeValueOptions TotalLabel="2018" StartBarValue="2766" StartBarLabel="1989">
                            <Subtotals>
                                <dx:Subtotal PointIndex="8" Label="Kyoto Protocol" />
                                <dx:Subtotal PointIndex="17" Label="Clean Development Mechanism Opens" />
                            </Subtotals>
                        </dx:WaterfallRelativeValueOptions>
                    </ValueOptionsSerializable>
                    <FillStyle FillMode="Solid">
                        <OptionsSerializable>
                            <dx:SolidFillOptions></dx:SolidFillOptions>
                        </OptionsSerializable>
                    </FillStyle>
                </dx:WaterfallSeriesView>
            </ViewSerializable>
        </SeriesTemplate>
        <Legend Direction="LeftToRight" alignmenthorizontal="Center" alignmentvertical="TopOutside" />
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Global Carbon Balance" />
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From globalcarbonproject.org" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram DependentAxesYRange = "false">
                <AxisX VisibleInPanesSerializable="-1" >
                    <CustomLabels>
                        <dx:CustomAxisLabel AxisValueSerializable = "1989" Name = "1989" />
                        <dx:CustomAxisLabel AxisValueSerializable = "Kyoto Protocol" Name = "1997
Kyoto Protocol"/>
                        <dx:CustomAxisLabel AxisValueSerializable = "Clean Development Mechanism Opens" Name = "2006
Clean Development Mechanism Opens"/>
                        <dx:CustomAxisLabel AxisValueSerializable = "2018" Name = "2018" />
                    </CustomLabels>
                </AxisX>
                <AxisY Title-Text="Emissions and Sinks, BtC" Title-Visibility="True" VisibleInPanesSerializable="-1" Interlaced="True">
                    <WholeRange AlwaysShowZeroLevel="false" />
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Generals">
                <Items>
                    <dx:LayoutItem ShowCaption="false">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButtonList SelectedIndex="0" ID="rgDataAggregation" runat="server">
                                    <Paddings Padding="0"/>
                                    <Border BorderWidth="0"/>
                                    <Items>
                                        <dx:ListEditItem Text="Aggregated Data" Value="0" />
                                        <dx:ListEditItem Text="Detailed Data" Value="1" />
                                    </Items>
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;&quot;); }" />
                                </dx:ASPxRadioButtonList>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
