package com.jato.adb;

import java.io.IOException;

/* JADX INFO: loaded from: classes84.dex */
final class Probe {
    final String androidVersion;
    final String model;
    final String uid;

    Probe(String str, String str2, String str3) {
        this.uid = str;
        this.model = str2;
        this.androidVersion = str3;
    }

    static String command(String str) {
        if (!str.matches("[a-f0-9]{32}")) {
            throw new IllegalArgumentException("Nonce inválido");
        }
        return "shell:printf 'JATO_BEGIN_" + str + "\\n'; id -u; getprop ro.product.model; getprop ro.build.version.release; printf 'JATO_END_" + str + "\\n'";
    }

    static Probe parse(String str, String str2) throws IOException {
        String[] strArrSplit = str.replace("\r", "").trim().split("\n", -1);
        if (strArrSplit.length == 5) {
            if (strArrSplit[0].equals("JATO_BEGIN_" + str2)) {
                if (strArrSplit[4].equals("JATO_END_" + str2)) {
                    if (!strArrSplit[1].equals("2000") && !strArrSplit[1].equals("0")) {
                        throw new IOException("A resposta não veio de uma sessão ADB shell/root: UID " + strArrSplit[1]);
                    }
                    if (strArrSplit[2].trim().isEmpty() || strArrSplit[3].trim().isEmpty()) {
                        throw new IOException("O Android não retornou o modelo ou a versão.");
                    }
                    return new Probe(strArrSplit[1], strArrSplit[2], strArrSplit[3]);
                }
            }
        }
        throw new IOException("O ADB não devolveu a resposta completa desta verificação.");
    }
}
