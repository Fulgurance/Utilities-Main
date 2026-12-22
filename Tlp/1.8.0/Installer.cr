class Target < ISM::Software

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        if option(name: "Openrc")
            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Tlp-Init.d",
                                                name:   "tlp")
        end
    end

    def deploy
        if autoDeployServices
            if option(name: "Openrc")
                runRcUpdateCommand(arguments: "add tlp default")
            end
        end
    end

end
