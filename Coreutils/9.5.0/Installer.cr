class Target < ISM::Software
    
    def configure
        super

        if option(name: "Pass1")
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr                                                  \
                                     --host=#{chrootSystemTarget}                             \
                                     --build=#{getLocalToolOutput(name: "ConfigGuess")}                               \
                                     --enable-install-program=hostname                               \
                                     --enable-no-install-program=kill,uptime                         \
                                        gl_cv_macro_MB_CUR_MAX_good=y",
                         path: buildPath)
        else
            runAutoreconfCommand(   arguments:  "-fiv",
                                    path:       buildPath)

            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr                          \
                                     --enable-no-install-program=kill,uptime",
                         path: buildPath,
                         environment: {"FORCE_UNSAFE_CONFIGURE" => "1"})
        end
    end
    
    def build
        super

        runMakeCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        if option(name: "Pass1")
            createDirectory(path: "#{stagedPath}usr/sbin")

            moveFile(   path: "#{stagedPath}usr/bin/chroot",
                        newPath: "#{stagedPath}usr/sbin/chroot")

            createDirectory(path: "#{stagedPath}usr/share/man/man8")

            moveFile(   path: "#{stagedPath}usr/share/man/man1/chroot.1",
                        newPath: "#{stagedPath}usr/share/man/man8/chroot.8")

            replaceFileText(path:       "#{stagedPath}usr/share/man/man8/chroot.8",
                            text:       "\"1\"",
                            newText:    "\"8\"")
        else
            createDirectory(path: "#{stagedPath}usr/sbin")

            moveFile(   path: "#{stagedPath}usr/bin/chroot",
                        newPath: "#{stagedPath}usr/sbin/chroot")

            createDirectory(path: "#{stagedPath}usr/share/man/man8/")

            moveFile(   path: "#{stagedPath}usr/share/man/man1/chroot.1",
                        newPath: "#{stagedPath}usr/share/man/man8/chroot.8")

            replaceFileText(path:       "#{stagedPath}usr/share/man/man8/chroot.8",
                            text:       "\"1\"",
                            newText:    "\"8\"")
        end
    end

end
