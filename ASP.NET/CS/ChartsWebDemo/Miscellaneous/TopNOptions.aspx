<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.TopNOptions" Codebehind="TopNOptions.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" OnCustomCallback="WebChartControl1_CustomCallback"
        DataSourceID="AccessDataSource1" ClientInstanceName="chart">
        <Titles>
            <dx:ChartTitle Text="Area of Countries"></dx:ChartTitle>
            <dx:ChartTitle Alignment="Far" Dock="Bottom" DXFont="Tahoma, 8pt" Text="From www.nationmaster.com" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <SeriesSerializable>
            <dx:Series Name="Area of Countries" ArgumentDataMember="Country" ValueDataMembersSerializable="Area" SeriesPointsSorting="Descending" SeriesPointsSortingKey="Value_1" LegendTextPattern="{A}">
                <ViewSerializable>
                    <dx:Doughnut3DSeriesView></dx:Doughnut3DSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:Doughnut3DSeriesLabel Position="Tangent" TextPattern="{VP:P2}">
                    </dx:Doughnut3DSeriesLabel>
                </LabelSerializable>
                <TopNOptions Enabled="True" ThresholdValue="7000" ThresholdPercent="2.3"></TopNOptions>
            </dx:Series>
        </SeriesSerializable>
        <DiagramSerializable>
            <dx:SimpleDiagram3D RotationMatrixSerializable="0.990157351881877;-0.0243454369756547;0.13782495497091;0;0.10562840212504;0.776043051453063;-0.621771519897728;0;-0.0918207992710787;0.630209871384037;0.77097630237987;0;0;0;0;1" RuntimeRotation="True" RuntimeScrolling="True" RuntimeZooming="True">
            </dx:SimpleDiagram3D>
        </DiagramSerializable>
        <BorderOptions Visibility="False" />
    </dx:WebChartControl>
    <asp:AccessDataSource ID="AccessDataSource1" runat="server" DataFile="~/App_Data/countriesDB.mdb"
        SelectCommand="SELECT [Country], [OfficialName], [Area] FROM [Countries]">
    </asp:AccessDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout" ClientInstanceName="optionsLayout">
        <Items>
            <dx:LayoutGroup Caption="Top N Settings">
                <Items>
                     <dx:LayoutItem Caption="Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMode" runat="server" ClientInstanceName="cbMode">
                                    <Items>
                                        <dx:ListEditItem Text="Count" Value="Count" />
                                        <dx:ListEditItem Text="Threshold Value" Value="ThresholdValue" />
                                        <dx:ListEditItem Text="Threshold Percent" Value="ThresholdPercent" />
                                    </Items>
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) {
                                        chart.PerformCallback(&quot;Mode&quot;);
                                        seEditCount.SetVisible(cbMode.GetSelectedIndex() == 0);
                                        seEditValue.SetVisible(cbMode.GetSelectedIndex() == 1);
                                        seEditPercent.SetVisible(cbMode.GetSelectedIndex() == 2);
                                        optionsLayout.rootItem.items[0].items[1].SetCaption(cbMode.GetText() + ':');
                                    }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="editCount" runat="server" Number="0" Width="100%" ClientInstanceName="seEditCount" MinValue="1" MaxValue="20" Increment="1" NumberType="Integer">
                                    <ClientSideEvents ValueChanged="function(s, e) { chart.PerformCallback(&quot;Count&quot;);  }" />
                                </dx:ASPxSpinEdit>
                                <dx:ASPxSpinEdit ID="editValue" runat="server" Number="0" Width="100%" ClientInstanceName="seEditValue" MinValue="2000" MaxValue="20000" Increment="500" NumberType="Float">
                                    <ClientSideEvents ValueChanged="function(s, e) { chart.PerformCallback(&quot;Value&quot;);  }" />
                                </dx:ASPxSpinEdit>
                                <dx:ASPxSpinEdit ID="editPercent" runat="server" Number="0" Width="100%" ClientInstanceName="seEditPercent" MinValue="1.5" MaxValue="100" Increment="0.1" NumberType="Float">
                                    <ClientSideEvents ValueChanged="function(s, e) { chart.PerformCallback(&quot;Percent&quot;);  }" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show &quot;Others&quot;">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowOthers" runat="server" Wrap="False" ClientInstanceName="cbShowOthers">
                                    <ClientSideEvents ValueChanged="function(s, e) {
                                        chart.PerformCallback(&quot;ShowOthers&quot;);
                                        txtOthersArgument.SetEnabled(cbShowOthers.GetChecked());
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="&quot;Others&quot; Argument">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="txtOthersArgument" runat="server"  ClientInstanceName="txtOthersArgument">
                                    <ClientSideEvents ValueChanged="function(s, e) { chart.PerformCallback(&quot;OthersArgument&quot;); }" />
                                </dx:ASPxTextBox>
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
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server" Wrap="False">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;Label&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
