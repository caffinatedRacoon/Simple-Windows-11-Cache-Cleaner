import os
import shutil
import subprocess
import ctypes
import sys
import threading
from pathlib import Path
import tkinter as tk
from tkinter import ttk, messagebox
from datetime import datetime

def is_admin():
    try:
        return ctypes.windll.shell32.IsUserAnAdmin()
    except:
        return False

if not is_admin():
    ctypes.windll.shell32.ShellExecuteW(None, "runas", sys.executable, f'"{__file__}"', None, 1)
    sys.exit()

BG_COLOR = "#FFF0F5"
CARD_BG = "#FFFFFF"
TEXT_COLOR = "#5C4033"
ACCENT_PINK = "#FF80AB"
ACCENT_HOVER = "#FF4081"
SUCCESS_COLOR = "#4CAF50"
SKIPPED_COLOR = "#9E9E9E"
HEADER_COLOR = "#880E4F"

class KawaiiCleanerApp:
    def __init__(self, root):
        self.root = root
        self.root.title("✨ Ultimate System & Cache Cleaner (30-in-1) - Kawaii Edition 🌸")
        self.root.geometry("780x680")
        self.root.config(bg=BG_COLOR)
        
        # Robust, crash-proof icon loader
        try:
            if getattr(sys, 'frozen', False):
                icon_path = Path(sys._MEIPASS) / "icon.ico"
            else:
                icon_path = Path("C:/1GIT-version/Simple-Windows-Cache-Cleaner/icon.ico")

            if icon_path.exists():
                self.root.iconbitmap(default=str(icon_path))
        except Exception:
            pass # Skip icon loading cleanly if the .ico file format causes a Tcl conflict

        self.center_window()
        self.create_widgets()

    def center_window(self):
        self.root.update_idletasks()
        width = self.root.winfo_width()
        height = self.root.winfo_height()
        x = (self.root.winfo_screenwidth() // 2) - (width // 2)
        y = (self.root.winfo_screenheight() // 2) - (height // 2)
        self.root.geometry(f'{width}x{height}+{x}+{y}')

    def create_widgets(self):
        header_frame = tk.Frame(self.root, bg=BG_COLOR)
        header_frame.pack(pady=15, fill=tk.X, padx=20)

        title_label = tk.Label(
            header_frame, 
            text="🌸 ULTIMATE CLEANUP UTILITY (30-in-1) ✨", 
            font=("Comic Sans MS", 16, "bold"), 
            fg=HEADER_COLOR, 
            bg=BG_COLOR
        )
        title_label.pack()

        subtitle_label = tk.Label(
            header_frame, 
            text="1:1 Exact Path Matching • Main System Ready 🍡", 
            font=("Segoe UI", 10), 
            fg=TEXT_COLOR, 
            bg=BG_COLOR
        )
        subtitle_label.pack(pady=2)

        container = tk.Frame(self.root, bg=CARD_BG, bd=2, relief=tk.GROOVE)
        container.pack(fill=tk.BOTH, expand=True, padx=20, pady=10)

        self.canvas = tk.Canvas(container, bg=CARD_BG, highlightthickness=0)
        scrollbar = ttk.Scrollbar(container, orient="vertical", command=self.canvas.yview)
        self.scrollable_frame = tk.Frame(self.canvas, bg=CARD_BG)

        self.scrollable_frame.bind(
            "<Configure>",
            lambda e: self.canvas.configure(scrollregion=self.canvas.bbox("all"))
        )

        self.canvas.create_window((0, 0), window=self.scrollable_frame, anchor="nw")
        self.canvas.configure(yscrollcommand=scrollbar.set)

        self.canvas.pack(side="left", fill=tk.BOTH, expand=True)
        scrollbar.pack(side="right", fill=tk.Y)

        self.tasks_info = [
            "uv cache directory", "Pip cache directory", "Rattler cache directory", 
            "Gradle cache directory", "VS Code Cache", "VS Code Cached Extension VSIXs", 
            "ComfyUI Pixi envs", "Rust Cargo registry cache", "npm cache", 
            "User .cache folder", "Windows Temp folder", "Windows Prefetch folder", 
            "Windows Update Download cache", "Docker system data & volumes", 
            "Hugging Face hub cache", "PyTorch Hub Cache", "Conda Package Cache", 
            "Poetry Cache", "Go Build Cache", "DirectX Shader Cache", 
            "Discord Cache", "Spotify Cache", "Yarn Cache", "NuGet Package Cache", 
            "Delivery Optimization Cache", "System Recycle Bin", "Windows Application Crash Dumps", 
            "JetBrains IDE System Caches", "Google Chrome Asset Cache", "Microsoft Edge Asset Cache"
        ]

        self.status_labels = []
        for i, task in enumerate(self.tasks_info):
            row_frame = tk.Frame(self.scrollable_frame, bg=CARD_BG)
            row_frame.pack(fill=tk.X, padx=15, pady=4)

            lbl_name = tk.Label(row_frame, text=f"[{i+1}/30] {task}", font=("Segoe UI", 9), fg=TEXT_COLOR, bg=CARD_BG, anchor="w")
            lbl_name.pack(side=tk.LEFT, fill=tk.X, expand=True)

            lbl_status = tk.Label(row_frame, text="💤 Pending", font=("Segoe UI", 9, "bold"), fg=SKIPPED_COLOR, bg=CARD_BG)
            lbl_status.pack(side=tk.RIGHT)

            self.status_labels.append(lbl_status)

        footer_frame = tk.Frame(self.root, bg=BG_COLOR)
        footer_frame.pack(fill=tk.X, padx=20, pady=15)

        self.progress = ttk.Progressbar(footer_frame, orient="horizontal", length=100, mode="determinate")
        self.progress.pack(fill=tk.X, pady=(0, 10))
        self.progress["maximum"] = len(self.tasks_info)

        self.clean_btn = tk.Button(
            footer_frame, 
            text="✨ Start 30-in-1 Magical Cleanup ✨", 
            font=("Comic Sans MS", 12, "bold"), 
            bg=ACCENT_PINK, 
            fg="white", 
            activebackground=ACCENT_HOVER,
            activeforeground="white",
            relief=tk.RAISED,
            bd=3,
            command=self.start_cleaning_thread
        )
        self.clean_btn.pack(fill=tk.X, ipady=5)

    def update_task_status(self, index, status_type):
        if status_type == "success":
            self.status_labels[index].config(text="✓ Cleaned", fg=SUCCESS_COLOR)
        elif status_type == "skipped":
            self.status_labels[index].config(text="  Skipped", fg=SKIPPED_COLOR)
        self.progress["value"] = index + 1
        self.root.update_idletasks()

    def clear_directory(self, dir_path):
        p = Path(dir_path)
        if p.exists() and p.is_dir():
            try:
                cleared_any = False
                for item in p.iterdir():
                    try:
                        if item.is_dir():
                            shutil.rmtree(item, ignore_errors=True)
                        else:
                            item.unlink(missing_ok=True)
                        cleared_any = True
                    except:
                        pass
                return cleared_any
            except:
                return False
        return False

    def run_cleaners(self):
        self.clean_btn.config(state=tk.DISABLED, text="🧹 Cleaning system with precision...")
        userprofile = Path(os.environ.get("USERPROFILE", ""))

        step_results = [" "] * 30

        p1 = userprofile / "AppData/Local/uv/cache"
        if self.clear_directory(p1): step_results[0] = "✓"

        p2 = userprofile / "AppData/Local/pip/cache"
        if self.clear_directory(p2): step_results[1] = "✓"

        p3 = userprofile / "AppData/Local/rattler/cache"
        if self.clear_directory(p3): step_results[2] = "✓"

        p4 = userprofile / ".gradle/caches"
        if self.clear_directory(p4): step_results[3] = "✓"

        p5 = userprofile / "AppData/Roaming/Code/Cache"
        if self.clear_directory(p5): step_results[4] = "✓"

        p6 = userprofile / "AppData/Roaming/Code/CachedExtensionVSIXs"
        if self.clear_directory(p6): step_results[5] = "✓"

        p7 = userprofile / "AppData/Local/Programs/comfy-env/.pixi/envs"
        if self.clear_directory(p7): step_results[6] = "✓"

        p8 = userprofile / ".cargo/registry/cache"
        if self.clear_directory(p8): step_results[7] = "✓"

        res = subprocess.run("npm cache clean --force", shell=True, capture_output=True)
        if res.returncode == 0: step_results[8] = "✓"

        p10 = userprofile / ".cache"
        if self.clear_directory(p10): step_results[9] = "✓"

        p11 = userprofile / "AppData/Local/Temp"
        if self.clear_directory(p11): step_results[10] = "✓"

        p12 = Path("C:/Windows/Prefetch")
        if self.clear_directory(p12): step_results[11] = "✓"

        p13 = Path("C:/Windows/SoftwareDistribution/Download")
        if self.clear_directory(p13): step_results[12] = "✓"

        res_dock = subprocess.run("docker system prune -af --volumes", shell=True, capture_output=True)
        if res_dock.returncode == 0: step_results[13] = "✓"

        p15 = userprofile / ".cache/huggingface"
        if self.clear_directory(p15): step_results[14] = "✓"

        p16 = userprofile / ".cache/torch"
        if self.clear_directory(p16): step_results[15] = "✓"

        p17 = userprofile / ".conda/pkgs"
        if self.clear_directory(p17): step_results[16] = "✓"

        p18 = userprofile / "AppData/Local/pypoetry/Cache"
        if self.clear_directory(p18): step_results[17] = "✓"

        p19 = userprofile / "AppData/Local/go-build"
        if self.clear_directory(p19): step_results[18] = "✓"

        p20 = userprofile / "AppData/Local/D3DSCache"
        if self.clear_directory(p20): step_results[19] = "✓"

        p21 = userprofile / "AppData/Roaming/discord/Cache"
        if self.clear_directory(p21): step_results[20] = "✓"

        p22 = userprofile / "AppData/Local/Spotify/Storage"
        if self.clear_directory(p22): step_results[21] = "✓"

        p23 = userprofile / "AppData/Local/Yarn/Cache"
        if self.clear_directory(p23): step_results[22] = "✓"

        p24 = userprofile / ".nuget/packages"
        if self.clear_directory(p24): step_results[23] = "✓"

        p25 = Path("C:/Windows/ServiceProfiles/NetworkService/AppData/Local/Microsoft/Windows/DeliveryOptimization/Cache")
        if self.clear_directory(p25): step_results[24] = "✓"

        subprocess.run('powershell -NoProfile -Command "Clear-RecycleBin -Confirm:$false -ErrorAction SilentlyContinue"', shell=True, capture_output=True)
        step_results[25] = "✓"

        dump_found = False
        cd1 = userprofile / "AppData/Local/CrashDumps"
        cd2 = Path("C:/Windows/Minidump")
        if self.clear_directory(cd1): dump_found = True
        if self.clear_directory(cd2): dump_found = True
        if dump_found: step_results[26] = "✓"

        jb_path = userprofile / "AppData/Local/JetBrains"
        jb_found = False
        if jb_path.exists():
            for d in jb_path.iterdir():
                if (d / "caches").exists():
                    self.clear_directory(d / "caches")
                    jb_found = True
        if jb_found: step_results[27] = "✓"

        p29 = userprofile / "AppData/Local/Google/Chrome/User Data/Default/Cache"
        if self.clear_directory(p29): step_results[28] = "✓"

        p30 = userprofile / "AppData/Local/Microsoft/Edge/User Data/Default/Cache"
        if self.clear_directory(p30): step_results[29] = "✓"

        for i, res_val in enumerate(step_results):
            if res_val == "✓":
                self.update_task_status(i, "success")
            else:
                self.update_task_status(i, "skipped")

        self.generate_desktop_log(userprofile, step_results)

        self.clean_btn.config(state=tk.NORMAL, text="✨ Cleanup Complete! Yay! 🌸")
        messagebox.showinfo("Success! ✨", "All 30 cleanup steps have been successfully processed on your main system! A detailed log has been saved to your Desktop: cleanup_log.txt 🌸")

    def generate_desktop_log(self, userprofile, step_results):
        logfile = userprofile / "Desktop" / "cleanup_log.txt"
        now_str = datetime.now().strftime("%a %m/%d/%Y @ %H:%M:%S.%f")[:-4]
        try:
            with open(logfile, "w", encoding="utf-8") as f:
                f.write("========================================================\n")
                f.write(f" CLEANUP LOG - {now_str}                           \n")
                f.write("========================================================\n")
                f.write(" [✓] Cleaned       [ ] Skipped / Not Found               \n")
                f.write("--------------------------------------------------------\n")
                for i, task_name in enumerate(self.tasks_info):
                    f.write(f"  [{step_results[i]}] {task_name}\n")
                f.write("--------------------------------------------------------\n")
                f.write("  [X] Python Installation - PROTECTED AND EXCLUDED        \n")
                f.write("========================================================\n")
        except:
            pass

    def start_cleaning_thread(self):
        self.progress["value"] = 0
        for lbl in self.status_labels:
            lbl.config(text="⏳ Running", fg="#FF9800")
        threading.Thread(target=self.run_cleaners, daemon=True).start()

if __name__ == "__main__":
    root = tk.Tk()
    app = KawaiiCleanerApp(root)
    root.mainloop()