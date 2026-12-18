class Target < ISM::Software

    def configure
        super

        configureSource(path: buildDirectoryPath)
    end

    def build
        super

        makeSource( arguments:   "mandoc",
                    path: buildDirectoryPath)
    end

    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/bin")
        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/share/man/man1")

        copyFile(   "#{buildDirectoryPath}/mandoc",
                    "#{builtSoftwareDirectoryPath}#{rootPath}/usr/bin/mandoc")

        copyFile(   "#{buildDirectoryPath}/mandoc.1",
                    "#{builtSoftwareDirectoryPath}#{rootPath}/usr/share/man/man1/mandoc.1")
    end

end
