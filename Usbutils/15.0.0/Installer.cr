class Target < ISM::Software

    def configure
        super

        runAutoreconfCommand(arguments: "-fiv", path: inSourceBuildPath)

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr      \
                                 --datadir=/usr/share/hwdata",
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
    end

end
