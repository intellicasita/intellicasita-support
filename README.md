# IntelliCasita Support

Lets IntelliCasita help you with your computer, only when you ask for it.
For **Debian 13** on a 64-bit PC.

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

Ayuda: support@intellicasita.com
