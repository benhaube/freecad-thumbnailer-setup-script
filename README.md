# FreeCAD Thumbnailer Setup Script

If you have installed the Flatpak version of FreeCAD from Flathub, then chances are good that you cannot see the thumbnails for your `.FCStd` files in your file manager. The Flatpak version of the application does not ship with the `freecad-thumbnailer` python script or the `freecad.thumbnailer` announcer file required to extract the thumbnail saved in the `.FCStd` project file. 

Fortunately, it is easy to download the required files to get your FreeCAD thumbnails showing in your file manager. Since a `.FCStd` file is basically just a zip archive, the Python script can run independently from the FreeCAD software. This means the FreeCAD application does not need any additional permissions. This script automates the setup process, making it super easy to enable the FreeCAD thumbnail feature. 

<img width="985" height="295" alt="freecad-thumbnailer-setup" src=".assets/freecad-thumbnailer-setup.png" />

### Download & Run Script

1. Download the latest version of the script from "Releases" in the web browser or with the command below:

    ``` bash
    # Using the 'curl' command:
    curl -fsSLO https://github.com/benhaube/freecad-thumbnailer-setup-script/releases/latest/download/freecad-thumbnailer-setup.sh
    
    # Using the 'wget' command:
    wget https://github.com/benhaube/freecad-thumbnailer-setup-script/releases/latest/download/freecad-thumbnailer-setup.sh
    ```
    
2. Make the script executable: 

    ``` bash
    chmod +x freecad-thumbnailer-setup.sh
    ```
    
3. Run the script as the superuser:

    ``` bash
    sudo ./freecad-thumbnailer-setup.sh
    ```
