.class public final Lcom/waffle/FpHaptics;
.super Ljava/lang/Object;

# true unless the user turned this kind of fingerprint vibration off. Any failure means true.
.method public static allow(Lcom/google/android/msdl/data/model/MSDLToken;)Z
    .registers 5

    const/4 v0, 0x1

    :try_start
    sget-object v1, Lcom/google/android/msdl/data/model/MSDLToken;->UNLOCK:Lcom/google/android/msdl/data/model/MSDLToken;

    if-ne p0, v1, :not_success

    const-string v2, "fingerprint_success_vib"

    goto :read

    :not_success
    sget-object v1, Lcom/google/android/msdl/data/model/MSDLToken;->FAILURE:Lcom/google/android/msdl/data/model/MSDLToken;

    if-ne p0, v1, :yes

    const-string v2, "fingerprint_error_vib"

    :read
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v1

    if-eqz v1, :yes

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v3, -0x2

    invoke-static {v1, v2, v0, v3}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v1
    :try_end
    .catchall {:try_start .. :try_end} :failed

    if-nez v1, :yes

    const/4 v0, 0x0

    return v0

    :failed
    move-exception v1

    :yes
    return v0
.end method
