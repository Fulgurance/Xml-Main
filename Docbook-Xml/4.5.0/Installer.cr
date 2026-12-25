class Target < ISM::Software

    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}usr/share/xml/docbook/xml-dtd-4.5")
        createDirectory(path: "#{stagedPath}etc/xml")

        copyFile(   path: "#{buildPath}docbook.cat",
                    targetPath: "#{stagedPath}usr/share/xml/docbook/xml-dtd-4.5/docbook.cat")

        copyFile(   path: "#{buildPath}*.dtd",
                    targetPath: "#{stagedPath}usr/share/xml/docbook/xml-dtd-4.5")

        copyDirectory(  path: "#{buildPath}ent",
                        targetPath: "#{stagedPath}usr/share/xml/docbook/xml-dtd-4.5/ent")

        copyFile(   path: "#{buildPath}*.mod",
                    targetPath: "#{stagedPath}usr/share/xml/docbook/xml-dtd-4.5")
    end

end
