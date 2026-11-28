<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Accessibility_Compliance" Codebehind="Compliance.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomTopAreaHolder">
    <dx:SkipRepetitiveNavigationLinksControl ID="SkipRepetitiveNavigationLinksControl1" runat="server" />
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxCardView ID="CardView" runat="server" DataSourceID="EmployeesDataSource" Width="100%" KeyFieldName="EmployeeID" AccessibilityCompliant="true">
        <Settings ShowHeaderPanel="false"/>
        <SettingsBehavior AllowSelectByCardClick="true" />
        <SettingsPager EnableAdaptivity="true">
            <AllButton Visible="true" />
            <FirstPageButton Visible="true" />
            <LastPageButton Visible="true" />
            <SettingsTableLayout ColumnCount="2" RowsPerPage="2" />
        </SettingsPager>
        <CardLayoutProperties ColCount="2">
            <Items>
                <dx:CardViewColumnLayoutItem ColumnName="Photo" ShowCaption="False" />
                <dx:CardViewLayoutGroup ShowCaption="False" VerticalAlign="Middle" GroupBoxDecoration="None">
                    <Items>
                        <dx:CardViewCommandLayoutItem ShowSelectCheckbox="true" HorizontalAlign="Right" />
                        <dx:CardViewColumnLayoutItem ColumnName="FirstName" />
                        <dx:CardViewColumnLayoutItem ColumnName="LastName" />
                        <dx:CardViewColumnLayoutItem ColumnName="Title" />
                    </Items>
                </dx:CardViewLayoutGroup>
            </Items>
            <Styles LayoutItem-Caption-Font-Bold="true" />
        </CardLayoutProperties>
        <Columns>
            <dx:CardViewBinaryImageColumn FieldName="Photo">
                <PropertiesBinaryImage ImageWidth="150px" ImageHeight="150px" />
            </dx:CardViewBinaryImageColumn>
            <dx:CardViewColumn FieldName="FirstName" />
            <dx:CardViewColumn FieldName="LastName" />
            <dx:CardViewColumn FieldName="Title" />
        </Columns>
    </dx:ASPxCardView>
    <dx:AccessibilityValidatorLink ID="ValidatorLink" runat="server" />
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees" />
</asp:Content>
