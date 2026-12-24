class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback                                  \
                                    --reconfigure                           \
                                    #{@buildDirectoryNames["MainBuild"]}    \
                                    --prefix=/usr                           \
                                    --buildtype=release                     \
                                    -Dgtk_doc=false                         \
                                    -Dtests=false                           \
                                    -Dsystemdsystemunitdir=no",
                        path:       sourcePath)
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

        if option(name: "Openrc")
            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Power-Profiles-Daemon-Init.d",
                                                name:   "power-profiles-daemon")
        end
    end

    def deploy
        super

        if autoDeployServices
            if option(name: "Openrc")
                runRcUpdateCommand(arguments: "add power-profiles-daemon default")
            end
        end
    end

end
