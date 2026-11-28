<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Templates_Preview" Codebehind="Preview.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="EmployeesDataSource" Width="100%"
        KeyFieldName="EmployeeID" PreviewFieldName="Notes" EnableRowsCache="False">
        <Columns>
            <dx:GridViewDataColumn FieldName="FirstName" VisibleIndex="1" />
            <dx:GridViewDataColumn FieldName="Title" VisibleIndex="4" />
            <dx:GridViewDataColumn FieldName="LastName" VisibleIndex="2" />
            <dx:GridViewDataColumn FieldName="BirthDate" VisibleIndex="3" />
            <dx:GridViewDataColumn FieldName="HireDate" VisibleIndex="5" />
        </Columns>
        <Templates>
            <PreviewRow>
                <table>
                    <tr>
                        <td style="padding-right: 12px">
                            <dx:ASPxBinaryImage ID="ASPxBinaryImage1" runat="server" Value='<%# Eval("Photo") %>' />
                        </td>
                        <td style="vertical-align: top">
                            <dx:ASPxLabel ID="lblNotes" runat="server" Text='<%# Eval("Notes") %>' />
                        </td>
                    </tr>
                </table>
            </PreviewRow>
        </Templates>
        <Settings ShowPreview="true" />
        <SettingsPager PageSize="3" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees" />
</asp:Content>
