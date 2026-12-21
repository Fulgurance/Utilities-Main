class Target < ISM::Software

    module Default
        Feature = "X11"
        Enabled = "-Dx11_autolaunch=enabled"
        Disabled = "-Dx11_autolaunch=disabled"
    end

    def prepare
        @buildDirectory = true
        super
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def configure
        super

        platformOptions = Default::Disabled

        if option(Default::Feature)
            platformOptions = Default::Enabled
        end

        runMesonCommand(arguments:  "setup                                                  \
                                    --reconfigure                                           \
                                    #{@buildDirectoryNames["MainBuild"]}                    \
                                    --prefix=/usr                                           \
                                    #{platformOptions}                                      \
                                    --localstatedir=/var                                    \
                                    -Dxml_docs=disabled                                     \
                                    -Ddoxygen_docs=disabled                                 \
                                    -Dducktype_docs=disabled                                \
                                    -Ddbus_user=messagebus                                  \
                                    -Dembedded_tests=false                                  \
                                    -Dinstalled_tests=false                                 \
                                    -Dsystem_pid_file=/run/dbus/dbus.pid                    \
                                    -Dsystem_socket=/run/dbus/system_bus_socket",
                        path:       mainWorkDirectoryPath)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def build
        super

        runNinjaCommand(path: buildDirectoryPath)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildDirectoryPath,
                        environment:    {"DESTDIR" => "#{builtSoftwareDirectoryPath}#{rootPath}"})

        if option("Openrc")
            prepareOpenrcServiceInstallation(   path:   "#{workDirectoryPath}/Dbus-Init.d",
                                                name:   "dbus")
        end

        makeLink(   target: "/var/lib/dbus/machine-id",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}etc/machine-id",
                    type:   :symbolicLink)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def install
        super

        runDbusUuidgenCommand("--ensure")
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def deploy
        super


        if autoDeployServices
            if option("Openrc")
                runRcUpdateCommand("add dbus default")
            end
        end
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

end
