using System.Data;
using System.Data.SqlClient;

public class ConexionBD
{
    private string cadenaConexion;

    public ConexionBD(string connectionString)
    {
        cadenaConexion = connectionString;
    }

    // SELECT normal
    public DataSet EjecutarSelect(string query)
    {
        using (SqlConnection cn = new SqlConnection(cadenaConexion))
        {
            SqlDataAdapter da = new SqlDataAdapter(query, cn);
            DataSet ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
    }

    // INSERT / UPDATE / DELETE
    public int EjecutarNonQuery(string query)
    {
        using (SqlConnection cn = new SqlConnection(cadenaConexion))
        {
            SqlCommand cmd = new SqlCommand(query, cn);
            cn.Open();
            return cmd.ExecuteNonQuery();
        }
    }

    // Contar filas de un SELECT
    public int ContarRegistros(string query)
    {
        using (SqlConnection cn = new SqlConnection(cadenaConexion))
        {
            SqlCommand cmd = new SqlCommand(query, cn);
            cn.Open();

            using (SqlDataReader dr = cmd.ExecuteReader())
            {
                int total = 0;
                while (dr.Read())
                {
                    total++;
                }
                return total;
            }
        }
    }

    // PROCEDIMIENTO ALMACENADO - Buenas ptacticas.
    // Evitamos dejar los script de SQL en el codigo.
    public DataSet EjecutarProcedimiento(
        string nombreProcedimiento,
        SqlParameter[] parametros)
    {
        using (SqlConnection cn = new SqlConnection(cadenaConexion))
        {
            SqlCommand cmd = new SqlCommand(nombreProcedimiento, cn);
            cmd.CommandType = CommandType.StoredProcedure;

            if (parametros != null)
            {
                cmd.Parameters.AddRange(parametros);
            }

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);

            return ds;
        }
    }
}


// Forma de uso:
/*
string cs = "Data Source=.;Initial Catalog=BD;Integrated Security=True";
ConexionBD db = new ConexionBD(cs);

// SELECT
DataSet ds = db.EjecutarSelect("SELECT * FROM CLIENTE");

// INSERT / UPDATE / DELETE
int filas = db.EjecutarNonQuery("DELETE FROM CLIENTE WHERE ID = 5");

// Conteo de filas
int total = db.ContarRegistros("SELECT * FROM CLIENTE");

// Procedimiento almacenado con parámetros
SqlParameter[] parametros =
{
    new SqlParameter("@IdCliente", 10),
    new SqlParameter("@Estado", "ACTIVO")
};

DataSet ds = db.EjecutarProcedimiento("SP_ObtenerClientes", parametros);

*/