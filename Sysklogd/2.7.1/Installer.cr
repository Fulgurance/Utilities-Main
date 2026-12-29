class Target < ISM::Software

    def prepare
        super

        runAutoreconfCommand(   arguments: "-fiv",
                                path: sourcePath)
    end

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr          \
                                 --sysconfdir=/etc       \
                                 --runstatedir=/run      \
                                 --without-logger        \
                                 --disable-static        \
                                 --disable-doc",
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

        createDirectory(path: "#{stagedPath}etc/conf.d")

        syslogData = <<-CODE
        auth,authpriv.* -/var/log/auth.log
        *.*;auth,authpriv.none -/var/log/sys.log
        daemon.* -/var/log/daemon.log
        kern.* -/var/log/kern.log
        mail.* -/var/log/mail.log
        user.* -/var/log/user.log
        *.emerg *
        secure_mode 2
        CODE
        writeFile(path: "#{stagedPath}etc/syslog.conf",data: syslogData)

        if option(name: "Openrc")
            sysklogdData = <<-CODE
            # Config file for /etc/init.d/sysklogd
            SYSLOGD="-m 0 -s -s -r 10M:10"
            CODE
            writeFile(path: "#{stagedPath}etc/conf.d/sysklogd",data: sysklogdData)

        end
    end

end
