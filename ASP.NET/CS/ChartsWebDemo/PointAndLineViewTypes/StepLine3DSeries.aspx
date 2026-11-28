<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.StepLine3DSeries" Codebehind="StepLine3DSeries.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="True"
        DataSourceID="chartDataSource">
        <Titles>
            <dx:ChartTitle Text="US Gasoline in 2015"></dx:ChartTitle>
            <dx:ChartTitle Text="Dollars per Gallon" DXFont="Tahoma, 12pt"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From www.eia.gov" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <SeriesSerializable>
            <dx:Series Name="Gasoline Prices" ArgumentScaleType="DateTime" LabelsVisibility="False"
                ArgumentDataMember="Date" ValueDataMembersSerializable="Price">
                <ViewSerializable>
                    <dx:StepLine3DSeriesView LineWidth="1.2"></dx:StepLine3DSeriesView>
                </ViewSerializable>
            </dx:Series>
        </SeriesSerializable>
        <DiagramSerializable>
            <dx:XYDiagram3D RotationMatrixSerializable="0.766044443118978;-0.219846310392954;0.604022773555054;0;0;0.939692620785908;0.342020143325669;0;-0.642787609686539;-0.262002630229385;0.719846310392954;0;0;0;0;1" ZoomPercent="140" VerticalScrollPercent="5">
                <AxisX>
                    <DateTimeScaleOptions MeasureUnit="Month" GridAlignment="Month" GridSpacing="2" AutoGrid="False" />
                     
                    <Label TextPattern="{A:MMMM}">
                    </Label>
                </AxisX>
                <AxisY>
                    <WholeRange AlwaysShowZeroLevel="False" ></WholeRange>
                    <Label TextPattern="{V:N1}">
                    </Label>
                </AxisY>
            </dx:XYDiagram3D>
        </DiagramSerializable>
        <BorderOptions Visibility="False" />
        <Legend Visibility="False"></Legend>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.SourceOfEnergy" SelectMethod="GetGasolinePrices"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                    <dx:LayoutItem Caption="Inverted Step">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbInvertStep" runat="server">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;InvertStep&quot;); }" />
                                </dx:ASPxCheckBox>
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
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ShowLabels&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Diagram Settings">
                <Items>
                     <dx:LayoutItem Caption="Perspective Angle">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbPerspectiveAngle" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;PerspectiveAngle&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Zoom Percent">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbZoomPercent" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;ZoomPercent&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
