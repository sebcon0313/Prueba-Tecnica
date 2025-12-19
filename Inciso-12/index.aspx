<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="WebApp.Validar" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Inciso 12</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="lblUsuario" runat="server" Text="Usuario:" />
            <asp:TextBox ID="txtUsuario" runat="server" />
            <asp:RequiredFieldValidator 
                ID="rfvUsuario" 
                runat="server"
                ControlToValidate="txtUsuario"
                ErrorMessage="El usuario es obligatorio"
                ForeColor="Red" />
        </div>
        <br />
        <div>
            <asp:Label ID="lblPassword" runat="server" Text="Contraseña:" />
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" />
            <asp:RequiredFieldValidator 
                ID="rfvPassword" 
                runat="server"
                ControlToValidate="txtPassword"
                ErrorMessage="La contraseña es obligatoria"
                ForeColor="Red" />
        </div>
        <br />
        <asp:Button 
            ID="btnValidar" 
            runat="server" 
            Text="Validar Campos" 
            OnClick="btnValidar_Click" />
        <br /><br />
        <asp:Label ID="lblMensaje" runat="server" ForeColor="Red" />
    </form>
</body>
</html>