using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace CRUD2_19795362_P6
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        SqlConnection cn = new SqlConnection("Data Source=localhost;Initial Catalog=P6_19795362_CRUD2;Integrated Security=True;TrustServerCertificate=True;");

        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                listar();
                listarMaterias();
            }
        }
        void listar()
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM dbo.Alumno", cn);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gridAlumnos.DataSource = dt;
            gridAlumnos.DataBind();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO dbo.Alumno VALUES(@cod, @n1, @n2, @a1, @a2, @edad, @dir)", cn);
            cmd.Parameters.AddWithValue("@cod", txtCodigo.Text);
            cmd.Parameters.AddWithValue("@n1", txtNom1.Text);
            cmd.Parameters.AddWithValue("@n2", txtNom2.Text);
            cmd.Parameters.AddWithValue("@a1", txtApe1.Text);
            cmd.Parameters.AddWithValue("@a2", txtApe2.Text);
            cmd.Parameters.AddWithValue("@edad", string.IsNullOrEmpty(txtEdad.Text) ? (object)DBNull.Value : txtEdad.Text);
            cmd.Parameters.AddWithValue("@dir", txtDireccion.Text);

            cn.Open();
            cmd.ExecuteNonQuery();
            cn.Close();

            listar();
            limpiar();
        }

        protected void btnModificar_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("UPDATE dbo.Alumno SET PrimerNombre=@n1, SegundoNombre=@n2, PrimerApellido=@a1, SegundoApellido=@a2, Edad=@edad, Direccion=@dir WHERE CodigoAlumno=@cod", cn);
            cmd.Parameters.AddWithValue("@cod", txtCodigo.Text);
            cmd.Parameters.AddWithValue("@n1", txtNom1.Text);
            cmd.Parameters.AddWithValue("@n2", txtNom2.Text);
            cmd.Parameters.AddWithValue("@a1", txtApe1.Text);
            cmd.Parameters.AddWithValue("@a2", txtApe2.Text);
            cmd.Parameters.AddWithValue("@edad", string.IsNullOrEmpty(txtEdad.Text) ? (object)DBNull.Value : txtEdad.Text);
            cmd.Parameters.AddWithValue("@dir", txtDireccion.Text);

            cn.Open();
            cmd.ExecuteNonQuery();
            cn.Close();

            listar();
            limpiar();
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            limpiar();
        }

        protected void gridAlumnos_SelectedIndexChanged(object sender, EventArgs e)
        {
            txtCodigo.Text = gridAlumnos.SelectedRow.Cells[2].Text;
            txtNom1.Text = gridAlumnos.SelectedRow.Cells[3].Text.Replace("&nbsp;", "");
            txtNom2.Text = gridAlumnos.SelectedRow.Cells[4].Text;
            txtApe1.Text = gridAlumnos.SelectedRow.Cells[5].Text.Replace("&nbsp;", "");
            txtApe2.Text = gridAlumnos.SelectedRow.Cells[6].Text;
            txtEdad.Text = gridAlumnos.SelectedRow.Cells[7].Text.Replace("&nbsp;", "");
            txtDireccion.Text = gridAlumnos.SelectedRow.Cells[8].Text.Replace("&nbsp;", "");

            txtCodigo.Enabled = false;
        }

        protected void gridAlumnos_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            string codigo = gridAlumnos.Rows[e.RowIndex].Cells[2].Text;

            SqlCommand cmd = new SqlCommand("DELETE FROM dbo.Alumno WHERE CodigoAlumno = @cod", cn);
            cmd.Parameters.AddWithValue("@cod", codigo);

            cn.Open();
            cmd.ExecuteNonQuery();
            cn.Close();

            listar();
        }

        void limpiar()
        {
            txtCodigo.Text = "";
            txtNom1.Text = "";
            txtNom2.Text = "";
            txtApe1.Text = "";
            txtApe2.Text = "";
            txtEdad.Text = "";
            txtDireccion.Text = "";
            txtCodigo.Enabled = true;
        }
        void listarMaterias()
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM dbo.Materia", cn);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gridMaterias.DataSource = dt;
            gridMaterias.DataBind();
        }

        protected void btnAgregarMateria_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO dbo.Materia VALUES(@cod, @nom, @uv, @pre)", cn);
            cmd.Parameters.AddWithValue("@cod", txtCodMateria.Text);
            cmd.Parameters.AddWithValue("@nom", txtNomMateria.Text);
            cmd.Parameters.AddWithValue("@uv", txtUV.Text);
            cmd.Parameters.AddWithValue("@pre", string.IsNullOrEmpty(txtPrereq.Text) ? (object)DBNull.Value : txtPrereq.Text);

            cn.Open();
            cmd.ExecuteNonQuery();
            cn.Close();

            listarMaterias();
            limpiarMateria();
        }

        protected void btnLimpiarMateria_Click(object sender, EventArgs e)
        {
            limpiarMateria();
        }

        protected void gridMaterias_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            string codigo = gridMaterias.Rows[e.RowIndex].Cells[1].Text;

            SqlCommand cmd = new SqlCommand("DELETE FROM dbo.Materia WHERE CodigoMateria = @cod", cn);
            cmd.Parameters.AddWithValue("@cod", codigo);

            cn.Open();
            cmd.ExecuteNonQuery();
            cn.Close();

            listarMaterias();
        }

        void limpiarMateria()
        {
            txtCodMateria.Text = "";
            txtNomMateria.Text = "";
            txtUV.Text = "";
            txtPrereq.Text = "";
        }
    }
}