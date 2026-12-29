class Target < ISM::Software

    def configure
        super

        usingGlibc = component(name: "C-Library") == "Glibc"

        runLocalTool(name: "Autogen",
                     path: inSourceBuildPath)

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                  \
                                 --localstatedir=/var            \
                                 --with-daemon_username=cronie   \
                                 --with-daemon_groupname=cronie  \
                                 #{option(name: "Linux-Pam") ? "--with-pam" : "--without-pam"}",
                     path: inSourceBuildPath,
                     environment: {"CFLAGS" => "#{usingGlibc ? "" : "-lobstack"}"})
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)

        if option(name: "Linux-Pam")
            createDirectory(path: "#{stagedPath}etc/pam.d")

            croniePamData = <<-CODE
            auth       include    system-auth
            account    required   pam_access.so
            account    include    system-auth
            session    required   pam_loginuid.so
            session    include    system-auth
            CODE
            writeFile(path: "#{stagedPath}etc/pam.d/cronie",data: croniePamData)
        end

        crontabData = <<-CODE
        SHELL=/bin/bash
        PATH=/sbin:/bin:/usr/sbin:/usr/bin
        MAILTO=root
        HOME=/

        # .---------------- minute (0 - 59)
        # |  .------------- hour (0 - 23)
        # |  |  .---------- day of month (1 - 31)
        # |  |  |  .------- month (1 - 12) OR jan,feb,mar,apr ...
        # |  |  |  |  .---- day of week (0 - 6) (Sunday=0 or 7) OR sun,mon,tue,wed,thu,fri,sat
        # |  |  |  |  |
        # *  *  *  *  * user-name  command to be executed
        CODE
        writeFile(path: "#{stagedPath}etc/crontab",data: crontabData)

    end

end
