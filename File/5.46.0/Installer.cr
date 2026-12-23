class Target < ISM::Software

    def prepare
        if option(name: "Pass1")
            @buildDirectory = true
            super

            runLocalTool(name: "Configure",
                         arguments: "--disable-bzlib        \
                                     --disable-libseccomp    \
                                     --disable-xzlib         \
                                     --disable-zlib",
                         path: buildPath)

            runMakeCommand(path: buildPath)

            @buildDirectory = false
        end
    end

    def configure
        super

        if option(name: "Pass1")
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr                      \
                                     --host=#{chrootSystemTarget} \
                                     --build=#{getLocalToolOutput(name: "ConfigGuess")}",
                         path: buildPath)
        else
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr",
                         path: buildPath)
        end
    end

    def build
        super

        usingGlibc = component(name: "C-Library") == "Glibc"

        if usingGlibc && option(name: "Pass1")
            runMakeCommand( arguments:  "FILE_COMPILE=#{localToolPath(name: "File")}",
                        path:       buildPath)
        else
            runMakeCommand(path: buildPath)
        end
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        if option(name: "Pass1")
            deleteFile(path: "#{stagedPath}/usr/lib/libmagic.la")
        end
    end

end
