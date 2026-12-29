class Target < ISM::Software

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "INSTALL_ROOT=#{stagedPath}/usr install",
                    path:       inSourceBuildPath)
    end

end
