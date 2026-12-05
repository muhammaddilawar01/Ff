package com.jato.adb;

/* JADX INFO: loaded from: classes84.dex */
final class AssetTarget {
    private AssetTarget() {
    }

    static String join(String str, String str2) {
        if (str == null || str.isEmpty()) {
            throw new IllegalArgumentException("Informe a pasta de destino.");
        }
        if (str2 == null || str2.trim().isEmpty() || str2.equals(".") || str2.equals("..") || str2.indexOf(47) >= 0 || str2.indexOf(92) >= 0 || str2.indexOf(0) >= 0 || str2.indexOf(10) >= 0 || str2.indexOf(13) >= 0) {
            throw new IllegalArgumentException("Informe apenas o nome do arquivo, sem pastas. Exemplo: LocalConfig.json");
        }
        while (str.endsWith("/")) {
            str = str.substring(0, str.length() - 1);
        }
        String str3 = String.valueOf(str) + "/" + str2;
        AdbFiles.validateDestination(str3);
        return str3;
    }
}
