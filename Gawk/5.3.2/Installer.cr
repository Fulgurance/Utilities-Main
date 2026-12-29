class Target < ISM::Software
    
    def prepare
        super

        if !option(name: "Pass1")
            replaceFileText(path:       "#{sourcePath}/Makefile.in",
                            text:       "extras",
                            newText:    "")
        end
    end

    def configure
        super

        if option(name: "Pass1")
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr                      \
                                     --host=#{targetTriplet} \
                                     --build=#{getLocalToolOutput(name: "ConfigGuess")}",
                         path: inSourceBuildPath)
        else
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr                          \
                                     --docdir=/usr/share/doc/#{versionName}  \
                                     --disable-static",
                         path: inSourceBuildPath)
        end
    end
    
    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)

        createSymlink(   target: "flex",
                    path:   "#{stagedPath}/usr/bin/lex",
                    type:   :symbolicLink)

        createSymlink(   target: "flex.1",
                    path:   "#{stagedPath}/usr/share/man/man1/lex.1",
                    type:   :symbolicLink)
    end

end
