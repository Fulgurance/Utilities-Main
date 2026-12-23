class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                      \
                                 --docdir=/usr/share/doc/flex-2.6.4  \
                                 --disable-static",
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

        createSymlink(   target: "flex",
                    path:   "#{stagedPath}/usr/bin/lex",
                    type:   :symbolicLink)
    end

end
