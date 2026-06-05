<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="P6_19795362.WebForm1" UnobtrusiveValidationMode="None" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Mantenimiento de Empleados</title>
    <%-- Aplicamos Bootstrap tal como pide la guía --%>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <div class="container mt-5">
            <div class="row">
                <div class="col-md-12">
                    <div class="card shadow-sm">
                        <div class="card-header bg-primary text-white">
                            <h3 class="card-title mb-0">Gestión de Empleados</h3>
                        </div>
                        <div class="card-body">

                            <%-- Tu SqlDataSource original de la guía --%>
                            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                                ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
                                SelectCommand="SELECT * FROM Empleados"
                                InsertCommand="INSERT INTO Empleados (Nombre, Cargo, Sueldo) VALUES (@Nombre, @Cargo, @Sueldo)"
                                UpdateCommand="UPDATE Empleados SET Nombre=@Nombre, Cargo=@Cargo, Sueldo=@Sueldo WHERE Id=@Id"
                                DeleteCommand="DELETE FROM Empleados WHERE Id=@Id">
                                <InsertParameters>
                                    <asp:Parameter Name="Nombre" Type="String" />
                                    <asp:Parameter Name="Cargo" Type="String" />
                                    <asp:Parameter Name="Sueldo" Type="Decimal" />
                                </InsertParameters>
                                <UpdateParameters>
                                    <asp:Parameter Name="Nombre" Type="String" />
                                    <asp:Parameter Name="Cargo" Type="String" />
                                    <asp:Parameter Name="Sueldo" Type="Decimal" />
                                    <asp:Parameter Name="Id" Type="Int32" />
                                </UpdateParameters>
                                <DeleteParameters>
                                    <asp:Parameter Name="Id" Type="Int32" />
                                </DeleteParameters>
                            </asp:SqlDataSource>

                            <%-- Tu ListView estructurado según la guía con estilos Bootstrap --%>
                            <asp:ListView ID="ListView1" runat="server" DataSourceID="SqlDataSource1"
                                DataKeyNames="Id" InsertItemPosition="LastItem">
                                
                                <LayoutTemplate>
                                    <div class="table-responsive">
                                        <table class="table table-bordered table-striped table-hover align-middle mb-0">
                                            <thead class="table-dark">
                                                <tr>
                                                    <th>Nombre</th>
                                                    <th>Cargo</th>
                                                    <th>Sueldo</th>
                                                    <th style="width: 200px;">Acciones</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr runat="server" id="itemPlaceholder" />
                                            </tbody>
                                        </table>
                                    </div>
                                </LayoutTemplate>

                                <ItemTemplate>
                                    <tr>
                                        <td><%# Eval("Nombre") %></td>
                                        <td><%# Eval("Cargo") %></td>
                                        <td>$<%# Eval("Sueldo", "{0:F2}") %></td>
                                        <td>
                                            <%-- Con CausesValidation="false" el botón eliminar funciona libre sin pedir campos de inserción --%>
                                            <asp:Button ID="btnEditar" runat="server" CommandName="Edit" Text="Editar" CssClass="btn btn-warning btn-sm me-1" CausesValidation="false" />
                                            <asp:Button ID="btnEliminar" runat="server" CommandName="Delete" Text="Eliminar" CssClass="btn btn-danger btn-sm" OnClientClick="return confirm('¿Estás seguro de que quieres eliminar a este empleado?');" CausesValidation="false" />
                                        </td>
                                    </tr>
                                </ItemTemplate>

                                <EditItemTemplate>
                                    <tr class="table-info">
                                        <td>
                                            <asp:TextBox ID="txtNombre" runat="server" Text='<%# Bind("Nombre") %>' CssClass="form-control form-control-sm" />
                                            <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre" ErrorMessage="Obligatorio" ForeColor="Red" Display="Dynamic" Font-Size="Small" />
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtCargo" runat="server" Text='<%# Bind("Cargo") %>' CssClass="form-control form-control-sm" />
                                            <asp:RequiredFieldValidator ID="rfvCargo" runat="server" ControlToValidate="txtCargo" ErrorMessage="Obligatorio" ForeColor="Red" Display="Dynamic" Font-Size="Small" />
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSueldo" runat="server" Text='<%# Bind("Sueldo") %>' CssClass="form-control form-control-sm" />
                                            <asp:RequiredFieldValidator ID="rfvSueldo" runat="server" ControlToValidate="txtSueldo" ErrorMessage="Obligatorio" ForeColor="Red" Display="Dynamic" Font-Size="Small" />
                                        </td>
                                        <td>
                                            <asp:Button ID="btnActualizar" runat="server" CommandName="Update" Text="Guardar" CssClass="btn btn-success btn-sm me-1" />
                                            <asp:Button ID="btnCancelar" runat="server" CommandName="Cancel" Text="Cancelar" CssClass="btn btn-secondary btn-sm" CausesValidation="false" />
                                        </td>
                                    </tr>
                                </EditItemTemplate>

                                <InsertItemTemplate>
                                    <tr class="table-light border-primary">
                                        <td>
                                            <asp:TextBox ID="txtNombreInsert" runat="server" Text='<%# Bind("Nombre") %>' CssClass="form-control form-control-sm" placeholder="Nombre" />
                                            <asp:RequiredFieldValidator ID="rfvNombreIns" runat="server" ControlToValidate="txtNombreInsert" ErrorMessage="Campo requerido" ForeColor="Red" Display="Dynamic" Font-Size="Small" />
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtCargoInsert" runat="server" Text='<%# Bind("Cargo") %>' CssClass="form-control form-control-sm" placeholder="Cargo" />
                                            <asp:RequiredFieldValidator ID="rfvCargoIns" runat="server" ControlToValidate="txtCargoInsert" ErrorMessage="Campo requerido" ForeColor="Red" Display="Dynamic" Font-Size="Small" />
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSueldoInsert" runat="server" Text='<%# Bind("Sueldo") %>' CssClass="form-control form-control-sm" placeholder="0" />
                                            <asp:RequiredFieldValidator ID="rfvSueldoIns" runat="server" ControlToValidate="txtSueldoInsert" ErrorMessage="Campo requerido" ForeColor="Red" Display="Dynamic" Font-Size="Small" />
                                        </td>
                                        <td>
                                            <asp:Button ID="btnInsertar" runat="server" CommandName="Insert" Text="Agregar" CssClass="btn btn-primary btn-sm me-1" />
                                            <asp:Button ID="btnCancelarInsert" runat="server" CommandName="Cancel" Text="Limpiar" CssClass="btn btn-outline-secondary btn-sm" CausesValidation="false" />
                                        </td>
                                    </tr>
                                </InsertItemTemplate>

                            </asp:ListView>

                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>