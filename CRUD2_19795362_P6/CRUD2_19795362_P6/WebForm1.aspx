<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="CRUD2_19795362_P6.WebForm1" %>

<!DOCTYPE html>
<html lang="es">
<head runat="server">
    <meta charset="utf-8" />
    <title>CRUD 2 - Gestión de Alumnos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <div class="container mt-4">
            
            <h2 class="text-primary mb-4 fw-bold">Mantenimiento de Alumnos</h2>
            
            <div class="row g-3 bg-white p-4 rounded border shadow-sm mb-5">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Código Alumno (*)</label>
                    <asp:TextBox ID="txtCodigo" runat="server" class="form-control"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="txtCodigo" ErrorMessage="Código requerido" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Primer Nombre</label>
                    <asp:TextBox ID="txtNom1" runat="server" class="form-control"></asp:TextBox>
                </div>
                
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Segundo Nombre (*)</label>
                    <asp:TextBox ID="txtNom2" runat="server" class="form-control"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfv2" runat="server" ControlToValidate="txtNom2" ErrorMessage="Segundo nombre requerido" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Primer Apellido</label>
                    <asp:TextBox ID="txtApe1" runat="server" class="form-control"></asp:TextBox>
                </div>
                
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Segundo Apellido (*)</label>
                    <asp:TextBox ID="txtApe2" runat="server" class="form-control"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfv3" runat="server" ControlToValidate="txtApe2" ErrorMessage="Segundo apellido requerido" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Edad</label>
                    <asp:TextBox ID="txtEdad" runat="server" class="form-control" TextMode="Number"></asp:TextBox>
                </div>
                
                <div class="col-md-12">
                    <label class="form-label fw-semibold">Dirección</label>
                    <asp:TextBox ID="txtDireccion" runat="server" class="form-control"></asp:TextBox>
                </div>

                <div class="col-12 mt-4">
                    <asp:Button ID="btnAgregar" runat="server" text="Agregar" class="btn btn-primary px-4 fw-semibold" OnClick="btnAgregar_Click" />
                    <asp:Button ID="btnModificar" runat="server" text="Modificar" class="btn btn-warning text-white px-4 fw-semibold" OnClick="btnModificar_Click" />
                    <asp:Button ID="btnLimpiar" runat="server" text="Limpiar" class="btn btn-secondary px-4 fw-semibold" OnClick="btnLimpiar_Click" CausesValidation="false" />
                </div>
            </div>

            <h4 class="text-primary mb-3 fw-bold">Lista de Alumnos Registrados</h4>
            <div class="table-responsive bg-white rounded border shadow-sm p-2">
                <asp:GridView ID="gridAlumnos" runat="server" 
                    class="table table-hover table-striped table-bordered border-light align-middle mb-0" 
                    AutoGenerateColumns="true" 
                    OnSelectedIndexChanged="gridAlumnos_SelectedIndexChanged" 
                    OnRowDeleting="gridAlumnos_RowDeleting">
                    
                    <HeaderStyle CssClass="table-primary text-dark fw-bold" />
                    
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" SelectText="Editar" ControlStyle-CssClass="btn btn-sm btn-primary text-white fw-semibold me-1" />
                        <asp:CommandField ShowDeleteButton="True" DeleteText="Eliminar" ControlStyle-CssClass="btn btn-sm btn-danger fw-semibold" />
                    </Columns>
                </asp:GridView>
            </div>

        </div>
<hr class="my-5" />

<h2 class="text-success mb-4 fw-bold">Mantenimiento de Materias</h2>

<div class="row g-3 bg-white p-4 rounded border shadow-sm mb-5">
    <div class="col-md-3">
        <label class="form-label fw-semibold">Código Materia (*)</label>
        <asp:TextBox ID="txtCodMateria" runat="server" class="form-control"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvMat1" runat="server" ControlToValidate="txtCodMateria" ErrorMessage="Código requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="valMaterias"></asp:RequiredFieldValidator>
    </div>
    
    <div class="col-md-5">
        <label class="form-label fw-semibold">Nombre de la Materia (*)</label>
        <asp:TextBox ID="txtNomMateria" runat="server" class="form-control"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvMat2" runat="server" ControlToValidate="txtNomMateria" ErrorMessage="Nombre requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="valMaterias"></asp:RequiredFieldValidator>
    </div>

    <div class="col-md-2">
        <label class="form-label fw-semibold">UV (*)</label>
        <asp:TextBox ID="txtUV" runat="server" class="form-control" TextMode="Number"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvMat3" runat="server" ControlToValidate="txtUV" ErrorMessage="UV requerida" ForeColor="Red" Display="Dynamic" ValidationGroup="valMaterias"></asp:RequiredFieldValidator>
    </div>

    <div class="col-md-2">
        <label class="form-label fw-semibold">Prerrequisito</label>
        <asp:TextBox ID="txtPrereq" runat="server" class="form-control"></asp:TextBox>
    </div>

    <div class="col-12 mt-4">
        <asp:Button ID="btnAgregarMateria" runat="server" text="Agregar Materia" class="btn btn-success px-4 fw-semibold" OnClick="btnAgregarMateria_Click" ValidationGroup="valMaterias" />
        <asp:Button ID="btnLimpiarMateria" runat="server" text="Limpiar" class="btn btn-secondary px-4 fw-semibold" OnClick="btnLimpiarMateria_Click" CausesValidation="false" />
    </div>
</div>

<h4 class="text-success mb-3 fw-bold">Lista de Materias Registradas</h4>
<div class="table-responsive bg-white rounded border shadow-sm p-2 mb-5">
    <asp:GridView ID="gridMaterias" runat="server" 
        class="table table-hover table-striped table-bordered border-light align-middle mb-0" 
        AutoGenerateColumns="true"
        OnRowDeleting="gridMaterias_RowDeleting">
        
        <HeaderStyle CssClass="table-success text-dark fw-bold" />
        
        <Columns>
            <asp:CommandField ShowDeleteButton="True" DeleteText="Eliminar" ControlStyle-CssClass="btn btn-sm btn-danger fw-semibold" />
        </Columns>
    </asp:GridView>
</div>
    </form>
</body>
</html>