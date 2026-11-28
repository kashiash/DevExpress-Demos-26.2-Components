<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.BubbleSeries" Codebehind="BubbleSeries.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="550px" 
        Width="700px"  ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback"
        OnCustomDrawSeriesPoint="WebChartControl1_CustomDrawSeriesPoint" RenderFormat="Svg" 
        ToolTipEnabled="True" CrosshairEnabled ="False" DataSourceID="chartDataSource">
        <BorderOptions Visibility="False"></BorderOptions>
        <DiagramSerializable>
            <dx:XYDiagram >
                <AxisX Interlaced="True" Title-Text="Year" VisibleInPanesSerializable="-1">
                    <DateTimeScaleOptions  GridAlignment="Year" MeasureUnit="Year" AggregateFunction="None" />
                    <Tickmarks MinorVisible="False"></Tickmarks>
                    <GridLines Visible="True"></GridLines>
                     
                    <Label TextPattern="{A:yyyy}">
                    </Label>
                </AxisX>
                <AxisY Title-Text="Production Budget" Title-Visibility="True" VisibleInPanesSerializable="-1">
                    <Label TextPattern="${V}M"></Label>
                    <WholeRange Auto="False" MinValueSerializable="0" MaxValueSerializable="370"  ></WholeRange>
                    <VisualRange  Auto="False" MinValueSerializable="130" MaxValueSerializable="310"></VisualRange>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <Legend AlignmentHorizontal="Center" AlignmentVertical="BottomOutside" Direction="LeftToRight"></Legend>
        <SeriesSerializable>
            <dx:Series Name="Top 10 Films by Worldwide Grosses " ArgumentScaleType="DateTime"
                ArgumentDataMember="Year" ValueDataMembersSerializable="Budget;Grosses"
                ToolTipHintDataMember="Title"
                ToolTipPointPattern = "Production budget: ${V}M<br/>Worldwide grosses: ${W}B">
                <ViewSerializable>
                    <dx:BubbleSeriesView MaxSize="3.5" MinSize="1" Transparency="90" ColorEach="True" AutoSize="False"></dx:BubbleSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:BubbleSeriesLabel textPattern="${W}B">
                    </dx:BubbleSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Titles>
            <dx:ChartTitle Text="Highest-Grossing Films by Year"></dx:ChartTitle>
            <dx:ChartTitle Alignment="Far" Dock="Bottom" DXFont="Tahoma, 8pt" Text="From www.boxofficemojo.com"
                                TextColor="Gray">
            </dx:ChartTitle>
        </Titles>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.BubbleData" SelectMethod="GetData"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                    <dx:LayoutItem Caption="Min Bubble Size">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="speMinBubbleSize" runat="server" Number="1.5" Increment="0.1" MaxValue="5" MinValue="0.1" ClientInstanceName="speMinBubbleSize" >
                                    <ClientSideEvents Init="function(s, e) { speMinBubbleSize.SetMaxValue(3.4); }"
                                        ValueChanged="function(s, e) {
                                            chart.PerformCallback(&quot;MinSize&quot;);
                                            speMaxBubbleSize.SetMinValue(speMinBubbleSize.GetNumber() + 0.1);
                                        }"
                                    />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Max Bubble Size">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="speMaxBubbleSize" runat="server" Number="3.5" Increment="0.1" MaxValue="5" MinValue="1.6" ClientInstanceName="speMaxBubbleSize" >
                                    <ClientSideEvents Init="function(s, e) { speMaxBubbleSize.SetMinValue(1.6); }" ValueChanged="function(s, e) { 
                                        chart.PerformCallback(&quot;MaxSize&quot;);
                                        speMinBubbleSize.SetMaxValue(speMaxBubbleSize.GetNumber() - 0.1);
                                    }" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Marker Kind">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMarkerKind" runat="server" ValueType="System.String" ClientInstanceName="cbMarkerKind">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;MarkerKind&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Transparency">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbTransparency" runat="server" ValueType="System.String" ClientInstanceName="cbTransparency" SelectedIndex="2">
                                    <Items>
                                        <dx:ListEditItem Text="0" Value="0" />
                                        <dx:ListEditItem Text="45" Value="45" />
                                        <dx:ListEditItem Text="90" Value="90" />
                                        <dx:ListEditItem Text="135" Value="135" />
                                        <dx:ListEditItem Text="180" Value="180" />
                                        <dx:ListEditItem Text="225" Value="225" />
                                        <dx:ListEditItem Text="255" Value="255" />
                                    </Items>
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;Transparency&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server" ClientInstanceName="chbShowLabels">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        chart.PerformCallback(&quot;ShowLabels&quot;);
                                        cbLabelPosition.SetEnabled(chbShowLabels.GetChecked());
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Label Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbLabelPosition" runat="server" ValueType="System.String" ClientInstanceName="cbLabelPosition">
                                    <Items>
                                        <dx:ListEditItem Text="Center" Value="Center" />
                                        <dx:ListEditItem Text="Outside" Value="Outside" />
                                    </Items>
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;LabelPosition&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
