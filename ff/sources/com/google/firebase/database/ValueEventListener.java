package com.google.firebase.database;

import androidx.annotation.NonNull;

/* JADX INFO: loaded from: classes59.dex */
public interface ValueEventListener {
    void onCancelled(@NonNull DatabaseError databaseError);

    void onDataChange(@NonNull DataSnapshot dataSnapshot);
}
