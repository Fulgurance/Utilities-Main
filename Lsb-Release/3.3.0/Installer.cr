class Target < ISM::Software

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "INSTALL_ROOT=#{stagedPath}/usr install",
                    path:       buildPath)
    end

end
