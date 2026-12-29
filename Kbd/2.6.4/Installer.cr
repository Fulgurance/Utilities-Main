class Target < ISM::Software

    def prepare
        super

        replaceFileText(path:       "#{sourcePath}/configure",
                        text:       "RESIZECONS_PROGS=yes",
                        newText:    "RESIZECONS_PROGS=no")

        replaceFileText(path:       "#{sourcePath}/docs/man/man8/Makefile.in",
                        text:       "resizecons.8 ",
                        newText:    "")
    end

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --disable-vlock",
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
