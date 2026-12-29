class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --docdir=/usr/share/doc/acpid-2.0.34",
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

        createDirectory(path: "#{stagedPath}etc/acpi/events")

        eventsLidData = <<-CODE
        event=button/lid
        action=/etc/acpi/lid.sh
        CODE
        writeFile(path: "#{stagedPath}etc/acpi/events/lid",data: eventsLidData)

        lidData = <<-CODE
        #!/bin/sh
        /bin/grep -q open /proc/acpi/button/lid/LID/state && exit 0
        /usr/sbin/pm-suspend
        CODE
        writeFile(path: "#{stagedPath}etc/acpi/lid.sh",data: lidData)

        if option(name: "Openrc")
            createDirectory(path: "#{stagedPath}etc/conf.d")

            acpidData = <<-CODE
            # /etc/conf.d/acpid: config file for /etc/init.d/acpid
            ACPID_ARGS=""
            CODE
            writeFile(path: "#{stagedPath}etc/conf.d/acpid",data: acpidData)

        end
    end

end
