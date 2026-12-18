class Target < ISM::Software

    def prepareInstallation
        super

        makeSource( arguments:  "DESTDIR=#{builtSoftwareDirectoryPath}/#{rootPath} install",
                    path:       buildDirectoryPath)

        if option("Openrc")
            prepareOpenrcServiceInstallation(   path:   "#{workDirectoryPath}/Tlp-Init.d",
                                                name:   "tlp")
        end
    end

    def deploy
        if autoDeployServices
            if option("Openrc")
                runRcUpdateCommand("add tlp default")
            end
        end
    end

end
