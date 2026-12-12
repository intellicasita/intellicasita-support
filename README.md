# IntelliCasita Support

Lets IntelliCasita help you with your computer, only when you ask for it.
For **Debian 13** or **Windows 11** on a 64-bit PC.

- [Debian 13](#install-one-step)
- [Windows 11](#windows-11)

## Install (one step)

1. Open **Terminal** (from the applications menu).
2. Copy this line, paste it into Terminal, and press **Enter**:

   ```
   wget -qO- https://intellicasita.github.io/intellicasita-support/install.sh | sudo sh
   ```

3. Type **your computer password** when asked (nothing shows while you type), and press **Enter**.

That's it. When it says **Done**, IntelliCasita Support opens in your web browser.
Later you can open it any time from the applications menu: **IntelliCasita Support**.

---

<details>
<summary>It says I am not allowed to use "sudo"</summary>

Use this line instead, and type the **root** (administrator) password when asked:

```
su -c "wget -qO- https://intellicasita.github.io/intellicasita-support/install.sh | sh"
```
</details>

<details>
<summary>Updates</summary>

Updates arrive automatically with your normal Debian updates. Every package is
signed by IntelliCasita, and your computer checks the signature before installing.
Signing key fingerprint: `69E4 14A6 F710 6B1E 534F  4280 0002 4BC0 5F91 6924`
</details>

<details>
<summary>Remove the app</summary>

```
sudo apt remove intellicasita-support
```
</details>

<details>
<summary>Let another person on this computer open the app</summary>

```
sudo intellicasita-support-admin grant THEIR-USER-NAME
```
</details>

## Windows 11

1. Download the installer:
   **[IntelliCasita-Support-Setup.msi](https://github.com/intellicasita/intellicasita-support/releases/download/v1.1.0-w1.5/IntelliCasita-Support-Setup.msi)**
2. Open the downloaded file. If Windows says **"Windows protected your PC"**, click
   **More info**, then **Run anyway**. (The app is not signed yet, so Windows does not
   know the publisher.) Click **Yes** when Windows asks to allow changes.
3. IntelliCasita Support opens in your web browser. Read what it does and click
   **I agree**, then fill in your name and email and click **Request IntelliCasita Support**.
   The page shows **Waiting for approval** until IntelliCasita confirms your request.

Later you can open it any time from the Start menu: **IntelliCasita Support**.

**You stay in control:** every time a technician wants to connect, Windows asks you
first. Nothing happens until you click **Allow**, and you can turn Support off in the app.

<details>
<summary>Check the download (optional)</summary>

In PowerShell, in your Downloads folder, run:

```
Get-FileHash .\IntelliCasita-Support-Setup.msi
```

The result must be `C093EA765D2A033A3E0AEEDD4A347AAA5B73268BC5C33A76564B3D459C76F444`
(also listed in the release's `SHA256SUMS` file).
</details>

<details>
<summary>Remove the app (Windows)</summary>

**Settings → Apps → Installed apps → IntelliCasita Support → Uninstall.**
This also removes the remote-help program.
</details>

Help: support@intellicasita.com

---

## Instalación (en español)

1. Abra **Terminal** (desde el menú de aplicaciones).
2. Copie esta línea, péguela en Terminal y presione **Enter**:

   ```
   wget -qO- https://intellicasita.github.io/intellicasita-support/install.sh | sudo sh
   ```

3. Escriba **la contraseña de su computadora** cuando se la pida (no se ve nada mientras escribe) y presione **Enter**.

Listo. Cuando diga **Done**, Soporte IntelliCasita se abre en su navegador.
Después puede abrirlo desde el menú de aplicaciones: **Soporte IntelliCasita**.

Si dice que no tiene permiso para usar "sudo", use esta línea y escriba la contraseña de **root** (administrador):

```
su -c "wget -qO- https://intellicasita.github.io/intellicasita-support/install.sh | sh"
```

### Windows 11 (en español)

1. Descargue el instalador:
   **[IntelliCasita-Support-Setup.msi](https://github.com/intellicasita/intellicasita-support/releases/download/v1.1.0-w1.5/IntelliCasita-Support-Setup.msi)**
2. Abra el archivo descargado. Si Windows dice **"Windows protegió su PC"**, haga clic en
   **Más información** y luego en **Ejecutar de todas formas**. (La aplicación aún no está
   firmada, por eso Windows no reconoce al editor.) Haga clic en **Sí** cuando Windows pida permiso.
3. Soporte IntelliCasita se abre en su navegador. Lea lo que hace y haga clic en
   **I agree**; luego escriba su nombre y correo y haga clic en **Request IntelliCasita Support**.
   La página muestra **Waiting for approval** hasta que IntelliCasita confirme su solicitud.

Después puede abrirlo desde el menú Inicio: **IntelliCasita Support**.

**Usted tiene el control:** cada vez que un técnico quiera conectarse, Windows le pregunta
primero. No pasa nada hasta que usted haga clic en **Permitir** (Allow), y puede apagar el
Soporte desde la aplicación.

Para quitarla: **Configuración → Aplicaciones → Aplicaciones instaladas → IntelliCasita Support → Desinstalar.**

Ayuda: support@intellicasita.com
