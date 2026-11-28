<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.HintControl_HintForGridCell" Codebehind="LoadContentOnDemand.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="CustomHeadHolder" runat="Server">
    <style>
        .paddings .dxh-content {
            padding: 8px;
        }
        .hintContent {
            display: table;
            width: 335px;
            font: 12px 'Segoe UI', Helvetica, 'Droid Sans', Tahoma, Geneva, sans-serif;
        }
        .hintContent > img {
            width: 80px;
            display: table-cell;
            margin-right: 8px;
        }
        .hintContent > div {
            vertical-align: top;
            display: table-cell;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHint ID="ASPxHint1" runat="server"></dx:ASPxHint>
    <dx:ASPxGridView ID="Grid" ClientInstanceName="Grid" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID" Width="100%">
        <Columns>
            <dx:GridViewDataColumn FieldName="FirstName" />
            <dx:GridViewDataColumn FieldName="LastName" />
            <dx:GridViewDataColumn FieldName="BirthDate" />
            <dx:GridViewDataColumn FieldName="Title" />
            <dx:GridViewDataColumn FieldName="HireDate" />
            <dx:GridViewDataColumn Caption="Details" Width="15%">
                <DataItemTemplate>
                    <a href="javascript:void(0);" data-visibleindex="<%# Container.VisibleIndex %>">More Info...</a>
                </DataItemTemplate>
            </dx:GridViewDataColumn>
            <dx:GridViewDataBinaryImageColumn FieldName="Photo" Visible="false" />
            <dx:GridViewDataColumn FieldName="Notes" Visible="false" />
        </Columns>
        <SettingsPager Mode="ShowAllRecords" />
        <%--start highlighted block--%>
        <ClientSideEvents EndCallback="function(s, e) { ASPxClientHint.Update(); }" />
        <%--end highlighted block--%>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees" Where="it.Photo IS NOT NULL" />
    <script>
        <%--start highlighted block--%>
        ASPxClientHint.Register('[data-visibleindex]', {
            onShowing: function(s, e) {
                var index = getElementAttr(e.targetElement);
                var key = Grid.GetRowKey(index);
                Grid.GetRowValues(index, 'Notes', function(content) {
                    e.contentElement.innerHTML = '<div class="hintContent">' +
                                                    '<img src="LoadContentOnDemand.aspx?photo=' + key + '" />' +
                                                    '<div>' + content + '</div>' +
                                                '</div>';
                    ASPxClientHint.UpdatePosition(e.hintElement);
                });
                return 'loading...';
            },
            position: 'left',
            triggerAction: 'click',
            className: 'paddings'
        });
        function getElementAttr(element) {
            return element.dataset ? element.dataset['visibleindex'] : element.getAttribute('data-visibleindex');
        }
        <%--end highlighted block--%>
    </script>
</asp:Content>
