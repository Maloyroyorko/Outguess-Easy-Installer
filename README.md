# Outguess Binary Installer

![Bash](https://shields.io)
![Platform](https://shields.io)
![AIAssisted](https://shields.io)

An automated, clean, and colorized script crafted to safely deploy the **Outguess** steganography tool onto Debian-based environments without dealing with tedious legacy compilation errors.

> **Creator:** Maloy Roy Orko  
> **Development:** Co-authored with AI Assistance  
> **Target OS:** Kali Linux, Ubuntu, Debian (x86_64 / amd64 architecture)

---

## 📖 Overview

**Outguess** is a legendary command-line steganography tool that allows data to be hidden within the redundant bits of JPEG, PPM, and PNM images. It preserves global frequency statistics (histograms) to completely evade statistical steganalysis detection methods—making it an essential asset for CTFs (like the TryHackMe Cicada 3301 rooms).

This script automates the retrieval, dependency management, clean installation, and environment validation of the stable Debian package layout.

---

## ⚡ Quick Start

### 1. Clone or Download the Script
Save the installer script as `install.sh` in your workspace.

### 2. Make it Executable
Open your terminal and grant runtime execution rights:
```bash
chmod +x install.sh
```

### 3. Launch the Script
Execute the deployment routine:
```bash
./install.sh
```

---

## 🛠️ What the Script Does

1. **System Synchronization:** Updates local package listings and safely ensures `wget` infrastructure is present.
2. **Package Acquisition:** Downloads the stable, pre-compiled Outguess x86_64 `.deb` payload directly from verified Debian package archives.
3. **Seamless Integration:** Uses the native package manager (`apt`) to parse dependencies and place binaries perfectly into your system's global `$PATH`.
4. **Workspace Sanitization:** Automatically scrubs installation package remnants to prevent directory pollution.
5. **Sanity Verification:** Runs direct localized diagnostic tests and outputs version headers to guarantee a functional installation.

---

## 💡 Quick Cheat Sheet

Once installed by the script, use these standard operational syntaxes for your labs:

### Extracting Hidden Data (CTFs)
* **Without a password:**
  ```bash
  outguess -r input_image.jpg extracted_loot.txt
  ```
* **With a known password/key:**
  ```bash
  outguess -k "your_passphrase" -r input_image.jpg extracted_loot.txt
  ```

### Hiding Secret Data
* **With encryption and statistical protection:**
  ```bash
  outguess -F -k "your_passphrase" -d secret.txt original.jpg stego_output.jpg
  ```

---

## 🤝 Acknowledgments & Credits

* **Lead Concept & Design:** Maloy Roy Orko
* **Code Implementation Support:** Developed with collaborative AI engineering assistance to ensure robust error-handling, environment detection, and clean terminal color profiles.

---

## 📄 License

This installer script framework is open-source software licensed under the [MIT License](LICENSE).
