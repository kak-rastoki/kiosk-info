using System.Diagnostics;
using System.Threading;

namespace KioskLauncher
{
    class Program
    {
        // Путь к исполняемому файлу KioskHub.exe
        private const string KH_PATH = @"C:\KioskHub\KioskHub.exe";

        // Путь к исполняемому файлу KioskBrowser.exe
        private const string KB_PATH = @"C:\KioskHub\KioskBrowser.exe";

        static void Main(string[] args)
        {
            // Запускаем процесс Hi-TechHub.exe
            Process khProcess = StartProcess(KH_PATH);
            // Проверяем, не завершился ли процесс
            while (true)
            {
                // Если процесс завершился, запускаем его снова
                if (khProcess.HasExited)
                {
                    khProcess = StartProcess(KH_PATH);
                }
                // Ждем 1 секунду перед следующей проверкой
                Thread.Sleep(1000);
            }
        }

        // Метод для запуска процесса по заданному пути
        private static Process StartProcess(string path)
        {
            // Создаем объект ProcessStartInfo с нужными параметрами
            ProcessStartInfo psi = new ProcessStartInfo();
            psi.FileName = path;
            psi.UseShellExecute = false;
            psi.CreateNoWindow = true;
            // Запускаем процесс и возвращаем его
            return Process.Start(psi);
        }
    }
}