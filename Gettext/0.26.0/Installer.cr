class Target < ISM::Software
    
    def configure
        super

        if option(name: "Pass1")
            runLocalTool(name: "Configure",
                         arguments: "--disable-shared",
                         path: buildPath)
        else
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr                          \
                                     --disable-static    \
                                     --disable-doc",
                         path: buildPath)
        end
    end
    
    def build
        super

        runMakeCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        if option(name: "Pass1")
            createDirectory(path: "#{stagedPath}usr/bin/")

            copyDirectory(  path: "#{buildPath}gettext-tools/src/msgfmt",
                            targetPath: "#{stagedPath}usr/bin/msgfmt")

            copyDirectory(  path: "#{buildPath}gettext-tools/src/msgmerge",
                            targetPath: "#{stagedPath}usr/bin/msgmerge")

            copyDirectory(  path: "#{buildPath}gettext-tools/src/xgettext",
                            targetPath: "#{stagedPath}usr/bin/xgettext")
        else
            runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                        path:       buildPath)
        end
    end

end
