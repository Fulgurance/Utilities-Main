class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                      \
                                 --docdir=/usr/share/doc/flex-2.6.4  \
                                 --disable-static",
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

        createSymlink(   target: "flex",
                    path:   "#{stagedPath}/usr/bin/lex",
                    type:   :symbolicLink)
    end

end
