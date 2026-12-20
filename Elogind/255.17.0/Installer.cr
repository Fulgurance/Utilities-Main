class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super

        fileReplaceTextAtLineNumber(path:       "#{mainWorkDirectoryPath}/tools/meson-render-jinja2.py",
                                    text:       "#!/usr/bin/env python3",
                                    newText:    "#!#{use(variable: "PYTHON")}",
                                    lineNumber: 1)
    end

    def configure
        super

        usingGlibc = component("C-Library").uniqueDependencyIsEnabled("@ProgrammingTools-Main:Glibc")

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
                                    -Dpolkit=#{option("Polkit") ? "enabled" : "disabled"} \
                                    -Dutmp=#{usingGlibc ? "true" : "false"}",
                        path:       mainWorkDirectoryPath)
    end

    def build
        super

        runNinjaCommand(path: buildDirectoryPath)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildDirectoryPath,
                        environment:    {"DESTDIR" => "#{builtSoftwareDirectoryPath}#{rootPath}"})

        fileReplaceTextAtLineNumber(path:       "#{builtSoftwareDirectoryPath}#{rootPath}etc/elogind/logind.conf",
                                    text:       "#KillUserProcesses=yes",
                                    newText:    "KillUserProcesses=no",
                                    lineNumber: 15)

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}etc/pam.d")
        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}etc/conf.d")

        if File.exists?("#{rootPath}etc/pam.d/system-session")
            copyFile(   "/etc/pam.d/system-session",
                        "#{builtSoftwareDirectoryPath}#{rootPath}etc/pam.d/system-session")
        else
            generateEmptyFile("#{builtSoftwareDirectoryPath}#{rootPath}etc/pam.d/system-session")
        end

        systemSessionData = <<-CODE
        session  required    pam_loginuid.so
        session  optional    pam_elogind.so
        CODE
        fileUpdateContent("#{builtSoftwareDirectoryPath}#{rootPath}etc/pam.d/system-session",systemSessionData)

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
        fileWriteData("#{builtSoftwareDirectoryPath}#{rootPath}etc/pam.d/elogind-user",elogindUserData)

        elogindConfData = <<-CODE
        ELOGIND_EXEC=/usr/lib/elogind/elogind
        ELOGIND_PIDFILE=/var/run/elogind.pid
        CODE
        fileWriteData("#{builtSoftwareDirectoryPath}#{rootPath}etc/conf.d/elogind",elogindConfData)

        if option("Openrc")
            prepareOpenrcServiceInstallation(   path:   "#{workDirectoryPath}/Elogind-Init.d",
                                                name:   "elogind")
        end

        makeLink(   target: "libelogind.pc",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}usr/lib64/pkgconfig/libsystemd.pc",
                    type:   :symbolicLinkByOverwrite)

        makeLink(   target: "elogind",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}usr/include/systemd",
                    type:   :symbolicLinkByOverwrite)
    end

    def deploy
        super

        if autoDeployServices
            if option("Openrc")
                runRcUpdateCommand("add elogind boot")
            end
        end
    end

end
