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
                                    -Dgtk-doc=false                         \
                                    -Dman=false                             \
                                    -Dsystemdsystemunitdir=no               \
                                    -Dintrospection=#{option(name: "Gobject-Introspection") ? "enabled" : "disabled"}   \
                                    -Dudevrulesdir=/usr/lib/udev/rules.d",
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
    end

end
