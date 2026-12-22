class Target < ISM::Software

    def configure
        super

        runConfigureCommand(arguments:      "--prefix=/usr  \
                                        -G              \
                                        -O3             \
                                        -r",
                        path:           buildPath,
                        environment:    {"CC" => "gcc -std=c99"})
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
