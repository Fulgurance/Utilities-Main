class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super

        replaceFileTextAtLine(path:       "#{sourcePath}/tools/meson-render-jinja2.py",
                                    text:       "#!/usr/bin/env python3",
                                    newText:    "#!#{get(variable: "PYTHON")}",
                                    lineNumber: 1)
    end

    def configure
        super

        usingGlibc = component(name: "C-Library") == "Glibc"

        runMesonCommand(arguments:  "setup                                  \
                                    --reconfigure                           \
                                    #{@buildDirectoryNames["MainBuild"]}    \
                                    --prefix=/usr                           \
                                    --buildtype=release                     \
                                    --localstatedir=/var                    \
                                    --libexecdir=\"lib/elogind\"            \
                                    -Dtests=false                           \
                                    -Dman=false                             \
                                    -Dhtml=false                            \
                                    -Ddocdir=/usr/share/doc/#{versionName}  \
                                    -Dcgroup-controller=elogind             \
                                    -Ddbuspolicydir=/etc/dbus-1/system.d    \
                                    -Dpolkit=#{option(name: "Polkit") ? "enabled" : "disabled"} \
                                    -Dutmp=#{usingGlibc ? "true" : "false"}",
                        path:       sourcePath)
    end

    def build
        super

        runNinjaCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})

        replaceFileTextAtLine(path:       "#{stagedPath}etc/elogind/logind.conf",
                                    text:       "#KillUserProcesses=yes",
                                    newText:    "KillUserProcesses=no",
                                    lineNumber: 15)

        createDirectory(path: "#{stagedPath}etc/pam.d")
        createDirectory(path: "#{stagedPath}etc/conf.d")

        if pathExists?(path: "/etc/pam.d/system-session", type: :target)
            copyFile(   path: "/etc/pam.d/system-session",
                        targetPath: "#{stagedPath}etc/pam.d/system-session")
        else
            createFile(path: "#{stagedPath}etc/pam.d/system-session")
        end

        systemSessionData = <<-CODE
        session  required    pam_loginuid.so
        session  optional    pam_elogind.so
        CODE
        addMissingFileContent(path: "#{stagedPath}etc/pam.d/system-session",data: systemSessionData)

        elogindUserData = <<-CODE
        account  required    pam_access.so
        account  include     system-account

        session  required    pam_env.so
        session  required    pam_limits.so
        session  required    pam_unix.so
        session  required    pam_loginuid.so
        session  optional    pam_keyinit.so force revoke
        session  optional    pam_elogind.so

        auth     required    pam_deny.so
        password required    pam_deny.so
        CODE
        writeFile(path: "#{stagedPath}etc/pam.d/elogind-user",data: elogindUserData)

        elogindConfData = <<-CODE
        ELOGIND_EXEC=/usr/lib/elogind/elogind
        ELOGIND_PIDFILE=/var/run/elogind.pid
        CODE
        writeFile(path: "#{stagedPath}etc/conf.d/elogind",data: elogindConfData)

        if option(name: "Openrc")
            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Elogind-Init.d",
                                                name:   "elogind")
        end

        createSymlink(   target: "libelogind.pc",
                    path:   "#{stagedPath}usr/lib64/pkgconfig/libsystemd.pc",
                    type:   :symbolicLinkByOverwrite)

        createSymlink(   target: "elogind",
                    path:   "#{stagedPath}usr/include/systemd",
                    type:   :symbolicLinkByOverwrite)
    end

    def deploy
        super

        if autoDeployServices
            if option(name: "Openrc")
                runRcUpdateCommand(arguments: "add elogind boot")
            end
        end
    end

end
