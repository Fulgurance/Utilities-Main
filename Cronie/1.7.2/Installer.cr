class Target < ISM::Software

    def configure
        super

        usingGlibc = component(name: "C-Library") == "Glibc"

        runLocalTool(name: "Autogen",
                path: buildPath)

        runConfigureCommand(arguments:      "--prefix=/usr                  \
                                        --localstatedir=/var            \
                                        --with-daemon_username=cronie   \
                                        --with-daemon_groupname=cronie  \
                                        #{option(name: "Linux-Pam") ? "--with-pam" : "--without-pam"}",
                        path:           buildPath,
                        environment:    {"CFLAGS" => "#{usingGlibc ? "" : "-lobstack"}"})
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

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

        if option(name: "Openrc")
            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Cronie-Init.d",
                                                name:   "cronie")
        end
    end

    def deploy
        super

        if autoDeployServices
            if option(name: "Openrc")
                runRcUpdateCommand(arguments: "add cronie default")
            end
        end
    end

end
