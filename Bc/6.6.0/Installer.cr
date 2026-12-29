class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                        -G              \
                                        -O3",
                     path: inSourceBuildPath,
                     environment: {"CC" => "gcc"})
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
