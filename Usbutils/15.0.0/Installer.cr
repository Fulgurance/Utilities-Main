class Target < ISM::Software

    def configure
        super

        runAutoreconfCommand(arguments: "-fiv", path: buildPath)

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr      \
                                 --datadir=/usr/share/hwdata",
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
    end

end
