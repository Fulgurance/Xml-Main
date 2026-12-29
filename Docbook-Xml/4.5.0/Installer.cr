class Target < ISM::Software

    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}usr/share/xml/docbook/xml-dtd-4.5")
        createDirectory(path: "#{stagedPath}etc/xml")

        copyFile(   path: "#{inSourceBuildPath}/docbook.cat",
                    targetPath: "#{stagedPath}usr/share/xml/docbook/xml-dtd-4.5/docbook.cat")

        copyFile(   path: "#{inSourceBuildPath}*.dtd",
                    targetPath: "#{stagedPath}usr/share/xml/docbook/xml-dtd-4.5")

        copyDirectory(  path: "#{inSourceBuildPath}/ent",
                        targetPath: "#{stagedPath}usr/share/xml/docbook/xml-dtd-4.5/ent")

        copyFile(   path: "#{inSourceBuildPath}*.mod",
                    targetPath: "#{stagedPath}usr/share/xml/docbook/xml-dtd-4.5")
    end

end
