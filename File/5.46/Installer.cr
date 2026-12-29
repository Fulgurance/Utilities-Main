class Target < ISM::Software

    def prepare
        if option(name: "Pass1")
            super

            runLocalTool(name: "Configure",
                         arguments: "--disable-bzlib        \
                                     --disable-libseccomp    \
                                     --disable-xzlib         \
                                     --disable-zlib",
                         path: buildPath)

            runMakeCommand(path: buildPath)
        end
    end

    def configure
        super

        if option(name: "Pass1")
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr                      \
                                     --host=#{targetTriplet} \
                                     --build=#{getLocalToolOutput(name: "ConfigGuess")}",
                         path: inSourceBuildPath)
        else
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr",
                         path: inSourceBuildPath)
        end
    end

    def build
        super

        usingGlibc = component(name: "C-Library") == "Glibc"

        if usingGlibc && option(name: "Pass1")
            runMakeCommand( arguments:  "FILE_COMPILE=#{localToolPath(name: "File")}",
                        path:       inSourceBuildPath)
        else
            runMakeCommand(path: inSourceBuildPath)
        end
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)

        if option(name: "Pass1")
            deleteFile(path: "#{stagedPath}/usr/lib/libmagic.la")
        end
    end

end
