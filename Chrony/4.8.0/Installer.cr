class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --enable-scfilter",
                     path: buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        createDirectory(path: "#{stagedPath}etc/conf.d")

        chronydData = <<-CODE
        CFGFILE="/etc/chrony.conf"
        ARGS=" -u ntp -F 2"
        CODE
        writeFile(path: "#{stagedPath}etc/conf.d/chronyd",data: chronydData)

        chronyconfData = <<-CODE
        pool pool.ntp.org iburst auto_offline
        makestep 1.0 3
        rtcsync
        logdir /var/log/chrony
        log measurements statistics tracking
        CODE
        writeFile(path: "#{stagedPath}etc/chrony.conf",data: chronyconfData)

        if option(name: "Openrc")
            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Chronyd-Init.d",
                                                name:   "chronyd")
        end
    end

    def deploy
        super

        if autoDeployServices
            if option(name: "Openrc")
                runRcUpdateCommand(arguments: "add chronyd default")
            end
        end
    end

end
