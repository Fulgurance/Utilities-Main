class Target < ISM::Software

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}usr/bin")
        createDirectory(path: "#{stagedPath}usr/include")
        createDirectory(path: "#{stagedPath}usr/lib")

        moveFile(   path: "#{inSourceBuildPath}/snowball",
                    newPath: "#{stagedPath}usr/bin/snowball")

        moveFile(   path: "#{inSourceBuildPath}/stemwords",
                    newPath: "#{stagedPath}usr/bin/stemwords")

        copyFile(   path: "#{inSourceBuildPath}/include/libstemmer.h",
                    targetPath: "#{stagedPath}usr/include/libstemmer.h")

        moveFile(   path: "#{inSourceBuildPath}/libstemmer.so",
                    newPath: "#{stagedPath}usr/lib/libstemmer.so")

        moveFile(   path: "#{inSourceBuildPath}/libstemmer.so.#{majorVersion}",
                    newPath: "#{stagedPath}usr/lib/libstemmer.so.#{majorVersion}")

        version = "#{majorVersion}.#{minorVersion}.#{patchVersion}"

        moveFile(   path: "#{inSourceBuildPath}/libstemmer.so.#{version}",
                    newPath: "#{stagedPath}usr/lib/libstemmer.so.#{version}")
    end

end
