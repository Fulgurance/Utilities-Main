class Target < ISM::Software

    def prepare
        super

        replaceFileText(path:       "#{buildPath}/configure",
                        text:       "RESIZECONS_PROGS=yes",
                        newText:    "RESIZECONS_PROGS=no")

        replaceFileText(path:       "#{buildPath}/docs/man/man8/Makefile.in",
                        text:       "resizecons.8 ",
                        newText:    "")
    end

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --disable-vlock",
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
