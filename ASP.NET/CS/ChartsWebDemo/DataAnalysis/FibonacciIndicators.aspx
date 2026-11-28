<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.FibonacciIndicators" Codebehind="FibonacciIndicators.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="420px"
        Width="700px" ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback"
        DataSourceID="chartDataSource" RenderFormat="Svg">
        <Legend Visibility="False"></Legend>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="Date" VisibleInPanesSerializable="-1" Interlaced="True">
                    <DateTimeScaleOptions GridAlignment="Month" WorkdaysOnly="True" AutoGrid="False" GridSpacing="0.5">
                    </DateTimeScaleOptions>
                    <GridLines Visible="True"></GridLines>
                </AxisX>
                <AxisY Title-Text="US Dollars" Title-Visibility="True" VisibleInPanesSerializable="-1">
                    <WholeRange AlwaysShowZeroLevel="False"  ></WholeRange>
                    <GridLines MinorVisible="True"></GridLines>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <SeriesSerializable>
            <dx:Series Name="Apple Inc." ArgumentScaleType="DateTime" LabelsVisibility="False"
                ArgumentDataMember="Date" ValueDataMembersSerializable="Low;High;Open;Close">                            
                <ViewSerializable>
                    <dx:StockSeriesView LevelLineLength="0.3">
                        <Indicators>
                            <dx:FibonacciIndicator BaseLevelColor="Green" ShowLevel0="True" ShowLevel100="True" ShowLevel23_6="False" ShowLevel76_4="False" ShowAdditionalLevels="False" Name="Fibonacci Indicator 1">
                                <Point1 ArgumentSerializable="09/13/2016 12:00:00.000" ValueLevel="Low"></Point1>
                                <Point2 ArgumentSerializable="06/10/2016 12:00:00.000" ValueLevel="High"></Point2>
                            </dx:FibonacciIndicator>
                        </Indicators>
                    </dx:StockSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:StockSeriesLabel ResolveOverlappingMode="Default"></dx:StockSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Titles>
            <dx:ChartTitle Text="Apple Inc. Stock Prices"></dx:ChartTitle>
            <dx:ChartTitle Alignment="Far" Dock="Bottom" DXFont="Tahoma, 8pt" Text="From www.quandl.com" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <BorderOptions Visibility="False" />
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.MarketPrices" SelectMethod="GetAppleStockPrices"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
     <script type="text/javascript">
<!--
         function SetComboBoxesChecked(checkLevel0, checkLevel100, checkAdditionalLevels) {
             chbLevel0.SetChecked(checkLevel0);
             chbLevel100.SetChecked(checkLevel100);
             chbAdditionalLevels.SetChecked(checkAdditionalLevels);
         }
         function SetComboBoxesEnabled(enableLevel0, enableLevel100, enableAdditionalLevels) {
             chbLevel0.SetEnabled(enableLevel0);
             chbLevel100.SetEnabled(enableLevel100);
             chbAdditionalLevels.SetEnabled(enableAdditionalLevels);
         }
         function Initialize() {
             this.showLevel0 = true;
             this.showLevel100 = true;
             this.showAdditionalLevels = false;
             this.lastKind = "Arcs";
         }
         function GetIndicatorKind() {
             var kindIndex = cmbKind.GetValue();
             if (kindIndex == 0)
                 return "Arcs";
             else if (kindIndex == 1)
                 return "Fans";
             else if (kindIndex == 2)
                 return "Retracement";
         }
         function UpdateComboBoxesState() {
             var kind = GetIndicatorKind();
             if (this.lastKind == "Arcs")
                 this.showLevel100 = chbLevel100.GetChecked();
             else if (this.lastKind == "Fans")
                 this.showLevel0 = chbLevel0.GetChecked();
             else if (this.lastKind == "Retracement")
                 this.showAdditionalLevels = chbAdditionalLevels.GetChecked();
             if (kind == "Arcs") {
                 SetComboBoxesChecked(false, this.showLevel100, false);
                 SetComboBoxesEnabled(false, true, false);
             } else if (kind == "Fans") {
                 SetComboBoxesChecked(this.showLevel0, false, false);
                 SetComboBoxesEnabled(true, false, false);
             } else if (kind == "Retracement") {
                 SetComboBoxesChecked(true, true, this.showAdditionalLevels);
                 SetComboBoxesEnabled(false, false, true);
             }
             this.lastKind = kind;
         }
    //-->
    </script>
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Indicator Settings">
                <Items>
                    <dx:LayoutItem Caption="Kind">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                 <dx:ASPxComboBox ID="cmbKind" runat="server" SelectedIndex="0" ValueType="System.String" ClientInstanceName="cmbKind">
                                    <Items>
                                        <dx:ListEditItem Value="0" Text="Fibonacci Arcs" />
                                        <dx:ListEditItem Value="1" Text="Fibonacci Fans" />
                                        <dx:ListEditItem Value="2" Text="Fibonacci Retracement" />
                                    </Items>
                                    <ClientSideEvents Init="function(s, e) { Initialize(); }"
                                        SelectedIndexChanged="function(s, e) {
                                            chart.PerformCallback(&quot;Kind&quot;);
                                            UpdateComboBoxesState();
                                        }"
                                    />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Level 0%">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                 <dx:ASPxCheckBox ID="chbLevel0" runat="server" ClientInstanceName="chbLevel0">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;0&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Level 23.6%">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                 <dx:ASPxCheckBox ID="chbLevel23_6" runat="server" ClientInstanceName="chbLevel23_6">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;23.6&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Level 76.4%">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                 <dx:ASPxCheckBox ID="chbLevel76_4" runat="server" ClientInstanceName="chbLevel76_4">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;76.4&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Level 100%">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                 <dx:ASPxCheckBox ID="chbLevel100" runat="server" ClientInstanceName="chbLevel100">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;100&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Additional Levels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                 <dx:ASPxCheckBox ID="chbAdditionalLevels" runat="server" ClientInstanceName="chbAdditionalLevels">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;Additional&quot;); }" />
                                 </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
