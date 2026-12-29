class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--libdir=/usr/lib              \
                                 --disable-systemd               \
                                 --with-rcdir=/tmp/cupsinit      \
                                 --with-rundir=/run/cups         \
                                 --with-system-groups=lpadmin    \
                                 --with-docdir=/usr/share/cups/doc-2.4.6",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)

        deleteDirectory(path: "#{stagedPath}tmp")

        deleteFile(path: "#{stagedPath}usr/share/applications/cups.desktop")

        clientConfData = <<-CODE
        ServerName /run/cups/cups.sock
        CODE
        writeFile(path: "#{stagedPath}etc/cups/client.conf",data: clientConfData)

        if option(name: "Linux-Pam")
            cupsData = <<-CODE
            auth    include system-auth
            account include system-account
            session include system-session
            CODE
            writeFile(path: "#{stagedPath}etc/pam.d/cups",data: cupsData)
        end

        createDirectory(path: "#{stagedPath}usr/share/doc")

        createSymlink(   target: "../cups/doc-2.4.6",
                    path:   "#{stagedPath}usr/share/doc/cups-2.4.6",
                    type:   :symbolicLinkByOverwrite)
    end

end
