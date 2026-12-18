class Target < ISM::Software

    def build
        super

        makeSource(path: buildDirectoryPath)
    end

    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}usr/bin")
        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}usr/include")
        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}usr/lib")

        moveFile(   "#{mainWorkDirectoryPath}/snowball",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/bin/snowball")

        moveFile(   "#{mainWorkDirectoryPath}/stemwords",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/bin/stemwords")

        copyFile(   "#{mainWorkDirectoryPath}/include/libstemmer.h",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/include/libstemmer.h")

        moveFile(   "#{mainWorkDirectoryPath}/libstemmer.so",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/lib/libstemmer.so")

        moveFile(   "#{mainWorkDirectoryPath}/libstemmer.so.#{majorVersion}",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/lib/libstemmer.so.#{majorVersion}")

        version = "#{majorVersion}.#{minorVersion}.#{patchVersion}"

        moveFile(   "#{mainWorkDirectoryPath}/libstemmer.so.#{version}",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/lib/libstemmer.so.#{version}")
    end

end
