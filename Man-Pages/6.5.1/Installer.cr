class Target < ISM::Software

    def prepare
        super

        deleteFile(path: "#{sourcePath}/man3/crypt.3")
        deleteFile(path: "#{sourcePath}/man3/crypt_r.3")
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "prefix=/usr DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)
    end

end
