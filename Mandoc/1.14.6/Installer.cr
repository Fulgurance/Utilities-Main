class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     path: buildPath)
    end

    def build
        super

        runMakeCommand( arguments:   "mandoc",
                    path: buildPath)
    end

    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}/usr/bin")
        createDirectory(path: "#{stagedPath}/usr/share/man/man1")

        copyFile(   path: "#{buildPath}/mandoc",
                    targetPath: "#{stagedPath}/usr/bin/mandoc")

        copyFile(   path: "#{buildPath}/mandoc.1",
                    targetPath: "#{stagedPath}/usr/share/man/man1/mandoc.1")
    end

end
