class Target < ISM::Software
    
    def configure
        super

        configureSource(arguments:      "--prefix=/usr",
                        path:           buildDirectoryPath,
                        environment:    {"FORCE_UNSAFE_CONFIGURE" => "1"})
    end
    
    def build
        super

        makeSource(path: buildDirectoryPath)
    end
    
    def prepareInstallation
        super

        makeSource( arguments:  "DESTDIR=#{builtSoftwareDirectoryPath}#{rootPath} install",
                    path:       buildDirectoryPath)
    end

end
