class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr          \
                                 --with-tcl=/usr/lib     \
                                 --enable-shared         \
                                 --mandir=/usr/share/man \
                                 --with-tclinclude=/usr/include",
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

        createSymlink(   target: "expect5.45.4/libexpect5.45.4.so",
                    path:   "#{stagedPath}/usr/lib",
                    type:   :symbolicLinkByOverwrite)
    end

end
