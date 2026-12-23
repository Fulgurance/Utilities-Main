class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback                                                          \
                                    --reconfigure                                                   \
                                    #{@buildDirectoryNames["MainBuild"]}                            \
                                    --prefix=/usr                                                   \
                                    --buildtype=release                                             \
                                    -Dadmin_group=wheel                                             \
                                    -Dsystemdsystemunitdir=no                                       \
                                    -Delogind=#{option(name: "Elogind") ? "true" : "false"}               \
                                    -Dintrospection=#{option(name: "Introspection") ? "true" : "false"}   \
                                    -Dtests=false                                                   \
                                    -Dvapi=false",
                            path: sourcePath)
    end

    def build
        super

        runNinjaCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    end

end
