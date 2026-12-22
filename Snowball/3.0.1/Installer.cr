class Target < ISM::Software

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}usr/bin")
        createDirectory(path: "#{stagedPath}usr/include")
        createDirectory(path: "#{stagedPath}usr/lib")

        moveFile(   path: "#{sourcePath}/snowball",
                    newPath: "#{stagedPath}usr/bin/snowball")

        moveFile(   path: "#{sourcePath}/stemwords",
                    newPath: "#{stagedPath}usr/bin/stemwords")

        copyFile(   path: "#{sourcePath}/include/libstemmer.h",
                    targetPath: "#{stagedPath}usr/include/libstemmer.h")

        moveFile(   path: "#{sourcePath}/libstemmer.so",
                    newPath: "#{stagedPath}usr/lib/libstemmer.so")

        moveFile(   path: "#{sourcePath}/libstemmer.so.#{majorVersion}",
                    newPath: "#{stagedPath}usr/lib/libstemmer.so.#{majorVersion}")

        version = "#{majorVersion}.#{minorVersion}.#{patchVersion}"

        moveFile(   path: "#{sourcePath}/libstemmer.so.#{version}",
                    newPath: "#{stagedPath}usr/lib/libstemmer.so.#{version}")
    end

end
