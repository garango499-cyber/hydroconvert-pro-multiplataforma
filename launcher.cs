using System;
using System.Diagnostics;
using System.IO;
using System.Windows.Forms;

namespace HydroConvertLauncher
{
    static class Program
    {
        [STAThread]
        static void Main()
        {
            string baseDir = AppDomain.CurrentDomain.BaseDirectory;
            string htmlPath = Path.Combine(baseDir, "ui", "index.html");

            if (!File.Exists(htmlPath))
            {
                htmlPath = Path.Combine(baseDir, "index.html");
            }

            if (!File.Exists(htmlPath))
            {
                MessageBox.Show(
                    "No se encontro 'ui\\index.html'.\n\nDescarga el archivo index.html de HydroConvert Pro y colocalo dentro de la carpeta 'ui'.",
                    "HydroConvert Pro",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Warning
                );
                return;
            }

            string fileUri = new Uri(htmlPath).AbsoluteUri;
            string dataDir = Path.Combine(baseDir, "HydroConvertData");

            string[] browsers = new string[]
            {
                Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFilesX86), @"Microsoft\Edge\Application\msedge.exe"),
                Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFiles), @"Microsoft\Edge\Application\msedge.exe"),
                Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFiles), @"Google\Chrome\Application\chrome.exe"),
                Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFilesX86), @"Google\Chrome\Application\chrome.exe")
            };

            string browserExe = null;
            foreach (string b in browsers)
            {
                if (File.Exists(b))
                {
                    browserExe = b;
                    break;
                }
            }

            try
            {
                if (browserExe != null)
                {
                    ProcessStartInfo psi = new ProcessStartInfo();
                    psi.FileName = browserExe;
                    psi.Arguments = string.Format(
                        "--app=\"{0}\" --user-data-dir=\"{1}\" --window-size=1160,780 --disable-features=msEdgeSidebarV2",
                        fileUri,
                        dataDir
                    );
                    psi.UseShellExecute = false;
                    Process.Start(psi);
                }
                else
                {
                    Process.Start(new ProcessStartInfo(fileUri) { UseShellExecute = true });
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show(
                    "No se pudo iniciar HydroConvert Pro:\n" + ex.Message,
                    "Error de inicio",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Error
                );
            }
        }
    }
}
