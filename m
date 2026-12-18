Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601492;
	b=zvocObht4AN8P/ybwMUOYNNPO040YP0BAn2xtZdSdVIG6EQqSHCSaZ9ZRNaqjLKIzFtq
	 CcjPDzZVtSbtNl4dB1Wq55ba/vAut/qGIcYGZcsDxuQm5MnJ1xSkVYH0HCawtEVu4LlGA
	 2K36jKtELsARYq6/QuRYwwPYx08jtnlG0w9+qViM10I+4VxOA19BZLgUmRnZDxBewnA78
	 1JurpgdfjT5N2yZGXO31wn+C/bCtxzPQOIzq2BFrajZzwvFRw/uO36+GnCY12ktlUaex+
	 LytXaeq68yp/3lF2gtuxtWArxP7B7sJonnH2k+X05+ALcorJgnU57bHQuavoIXari8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=ShhSenj8wzI569Zjf/N+zI2mRYtLTuKyLkDVwfh6lhs=;
	b=YKElVvoupfhvKcR9fKeXLpY+uExVBZcdKNJE7CUm4xbT93FPwTcKGr7QuEapMZXbqMOd
	 jTXYq7GX81TvGf6gWxU9zHebedq+8dt29IeqFDW86FWuedvVrRs7WNjMNIVGoQ4oUkTId
	 AWi7m66Fl/bFfErgZI2HRp/jggYJVyHa5ku9xJlV7ghnpuqd8PqfRTiLxXFhkNeeyD2Wa
	 HNV1KwEk67guZlDNwlz6D3YkOLA8zH70+knoYgcPp/lAbR7Hq8l3mmrya/IJJaBJUSJt5
	 UA7DVcrEDhjEmBPtggzlkEzsj17LcKBohyN0U8apjxkCHwA89oxExEjqQ0RU5AgQmUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=medios.digiscrypt.com;
	spf=pass smtp.mailfrom=medios.digiscrypt.com;
	dkim=pass header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=dV84F2FO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10074606A32D
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 13:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10074606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=dV84F2FO
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2519010a12.2
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 05:44:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601490; cv=none;
        d=google.com; s=arc-20260327;
        b=Q09FOwpn+y8wDwLiAPQRxGpOepWJbz7DrD1WhOw7U9wCQnkIWI1S3moH9kVL/M8yC/
         p78tcf/tEPsscsqdqrHsOxG1w11kiHvQAmd5VSUFSGRuPtu1cmEcAcuP/4mpRugIcPsW
         4Id9IOXlgUaZwPIc1oWVP9G0bI2tHe7NMTu3hqD+SAIdSk1bMREa15xtV4QTPManeIQG
         DXp5nF4IRHDcO6jpGflEJ405yBZpBxrA5OZZ8cwhJRN+pBzb09w8szNmLnUl0JLaFnj2
         vWUu5mVEtU7hnILcvEW8h4QSgw572hWiAeCWuBGPtjl9dnZbIC2rfcDqybxgIZjCY10L
         gS8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=ShhSenj8wzI569Zjf/N+zI2mRYtLTuKyLkDVwfh6lhs=;
        fh=cwK4rRt+/Js4c+3VEmbPJ1e8WzcGR27MpunX3j3EkDI=;
        b=qz6alYU0ZBsk8DyCkcQqCTrcbYpDPQwKgFV/ZKnmhaYHhACUQ+pzlhxacwTUELGXMv
         iKbcc2IqFijQvVhN6QBgs0/FKxLEQ8lt2x4V1JM9B4uptZWTsEX2tXqfVOcTSDZITPxq
         3ne1KiEyX61Pz0voq7WqO40YqJYHumhPfRszh+4xA2WUF+mlF/QLhm7+cIaZpMbjoU1J
         GD2P4zFrb3AfsL0MjIA3xmZ3rn2m8ostL1Hx33+TeoACkVAFnjuDwLHfU+mSBfD33RmO
         TWrop2BcOUbRWBy5OZvHy8BN14TynHk2y1ZhSmuXkaFlC5boford94GuhuTa66DsUPtn
         DIgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=medios.digiscrypt.com; s=google; t=1797601490; x=1798206290; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ShhSenj8wzI569Zjf/N+zI2mRYtLTuKyLkDVwfh6lhs=;
        b=dV84F2FOGyc5ARhOEQ5nO52KAtWCsxzDujjWBrpQhflp26UoWqqiUYWp2QbVd+KXol
         Jd/kpUHpLh3Wwhv+Qyrd/7rfdDJVHcQTi2ZoDGh/lj30GHKPCXl2qM05ehcUWTu+Ll2L
         uy+nC0Slr9sSRUNaEbiB9eb1dXWOMzp2iGERo38x0nNiAcDij77ta9FXRrcD02l0DfWF
         hnMwKIjcXiX3NuimVd477gwWik5LgJNW96R8NpuTqyBcsWETkAMB67BfNzVcHSKplcLF
         H+DtFs2IFZQ8yMOA054NmUCERD/I2mYT3HMg5qD0IGDfftgXEU6b7WzpCz8NHghzw0hm
         fgOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601490; x=1798206290;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ShhSenj8wzI569Zjf/N+zI2mRYtLTuKyLkDVwfh6lhs=;
        b=ZGLow/fKHjahOocXrR+CyB8r5ncSiN1vFmc63ez9YfaKZVdPeAQBnBHEQUQzEiWt6C
         Z1eVyC3J7WB7B2ONBW7+Li8wjaM2brZGT2DCvG3DTvWjzZ2vlJlReaFzpUpDUoJO0pUq
         27l4jk0DZZniI2KSDD9H3uV5V0Izq25xQlPJdThWSmQrkDlAuVKMpyauC6wp7jTW7ZVF
         /ueWTbcC9NAdl1SbnkSYYjx9Kit7AOVWaLQtWMtb1yENMRUGZj4KSAaOKFbV/eGOQ+yx
         7sKyQy7OqCcWsDFH5TVN3fuHbs5i82Ac2d5HzXKEN7iFLgMPJ8QM1WZs8LbvEny4oW3t
         rf+Q==
X-Gm-Message-State: AB4q+uEo1CLm/tNP/gPzEvjGhEQU5961m3owFzqbO6nQcNgwssqGO182
	JDw0O4YLagah8KXdPEIF2xOuIW+wxZ0MUIsWw6Jy/TEAl6Y4t1elJB9fy07g88rM183OFi/TLVg
	OiDs9ypR8rj2OiMN56/kxoyz0v++wIbbklXbKaH0epxpWH7WbW5Lzdg==
X-Gm-Gg: AZFdTZcTs6IGcXBBQIBPXn30tOmZM1kAMOam6kHrh4r0LEf4d0QjZDuYpXmFgHZ/R11
	7aoMn+/YkrP0MN3pImwcpzF1H7wHEyHd2UAZUhUlFj+8Srcl1HqtfVJJpRCLoT3ybeCFRQHSbCB
	3CPRAd53Qf91iYa5L0cn2HfLC/Wkd62JTVt7lcNe/QtO7NFZl/zcZI+5SNzIFrlKwWt3gwKy4X+
	TxeDWHl8HdlBzF7+CHxBiqTx7aWx7vaaRH0qLZNO+hP6Kro136EweTrT3FrcfA7eesH0ic89/OX
	0GnwqqSmAhSQKLidFjn+8L7LKD821BH3pxm/IRRb3UDAgFDPrp1i6LrsVSnHav2RS6w/0F3Ks+t
	99hbxG54WzQ1hS2e13iRxgxnl2v8jJgl8hLAkBlFwQ4Ba8Brfjt4v6vWSNw==
X-Received: by 2002:a05:6402:274b:b0:6bc:ab23:6fb0 with SMTP id
 4fb4d7f45d1cf-6cb344da35dmr3632499a12.11.1797601490250; Fri, 18 Dec 2026
 05:44:50 -0800 (PST)
Received: from 796743478778 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 07:44:49 -0600
From: ramsha <ramsha@medios.digiscrypt.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 07:44:49 -0600
X-Gm-Features: Aa3M54ommdnjHUn084JClJ_eSC9pnxD_PG4pliw00ptA1WwXmkd6rP5MTzQrJww
Message-ID: <CAHUbcTMHfLZ-f+EBFMQk+EWrTYJjFPf2KkOzAX4fQ0D9+y_zKA@mail.gmail.com>
Subject: [PATCH] platform/x86: thinkpad_acpi: use READ_ONCE/WRITE_ONCE for
 shared state
To: linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The debug emulation flags and debug_level are written from driver sysfs
stores while rfkill get/set callbacks and debug macros read them from other
contexts. The accesses are plain loads and stores with no lock, which is a
data race in C and lets a store go unobserved by a concurrent reader.

Use READ_ONCE()/WRITE_ONCE() for all accesses to the four emulstate flags
and to debug_level, so the driver has one consistent, intentional pattern
for its unsynchronised shared state.

Signed-off-by: Ramsha <ramsha@medios.digiscrypt.com>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 42 ++++++++++-----------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c
b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 4f81855ad721..bd5aa4123c4f 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -452,7 +452,7 @@ static bool tpacpi_uwb_emulstate;

 #define dbg_printk(a_dbg_level, format, arg...)				\
 do {									\
-	if (dbg_level & (a_dbg_level))					\
+	if (READ_ONCE(dbg_level) & (a_dbg_level))			\
 		printk(KERN_DEBUG pr_fmt("%s: " format),		\
 		       __func__, ##arg);				\
 } while (0)
@@ -472,7 +472,7 @@ static void tpacpi_log_usertask(const char * const what)

 #define tpacpi_disclose_usertask(what, format, arg...)			\
 do {									\
-	if (unlikely((dbg_level & TPACPI_DBG_DISCLOSETASK) &&		\
+	if (unlikely(READ_ONCE(dbg_level) & TPACPI_DBG_DISCLOSETASK &&	\
 		     (tpacpi_lifecycle == TPACPI_LIFE_RUNNING))) {	\
 		printk(KERN_DEBUG pr_fmt("%s: PID %d: " format),	\
 		       what, task_tgid_vnr(current), ## arg);		\
@@ -1344,7 +1344,7 @@ static DRIVER_ATTR_RO(interface_version);
 /* debug_level --------------------------------------------------------- */
 static ssize_t debug_level_show(struct device_driver *drv, char *buf)
 {
-	return sysfs_emit(buf, "0x%04x\n", dbg_level);
+	return sysfs_emit(buf, "0x%04x\n", READ_ONCE(dbg_level));
 }

 static ssize_t debug_level_store(struct device_driver *drv, const char *buf,
@@ -1355,7 +1355,7 @@ static ssize_t debug_level_store(struct
device_driver *drv, const char *buf,
 	if (parse_strtoul(buf, 0xffff, &t))
 		return -EINVAL;

-	dbg_level = t;
+	WRITE_ONCE(dbg_level, t);

 	return count;
 }
@@ -1376,7 +1376,7 @@ static DRIVER_ATTR_RO(version);
 /* wlsw_emulstate ------------------------------------------------------ */
 static ssize_t wlsw_emulstate_show(struct device_driver *drv, char *buf)
 {
-	return sysfs_emit(buf, "%d\n", !!tpacpi_wlsw_emulstate);
+	return sysfs_emit(buf, "%d\n", !!READ_ONCE(tpacpi_wlsw_emulstate));
 }

 static ssize_t wlsw_emulstate_store(struct device_driver *drv, const char *buf,
@@ -1387,8 +1387,8 @@ static ssize_t wlsw_emulstate_store(struct
device_driver *drv, const char *buf,
 	if (parse_strtoul(buf, 1, &t))
 		return -EINVAL;

-	if (tpacpi_wlsw_emulstate != !!t) {
-		tpacpi_wlsw_emulstate = !!t;
+	if (READ_ONCE(tpacpi_wlsw_emulstate) != !!t) {
+		WRITE_ONCE(tpacpi_wlsw_emulstate, !!t);
 		tpacpi_rfk_update_hwblock_state(!t);	/* negative logic */
 	}

@@ -1399,7 +1399,7 @@ static DRIVER_ATTR_RW(wlsw_emulstate);
 /* bluetooth_emulstate ------------------------------------------------- */
 static ssize_t bluetooth_emulstate_show(struct device_driver *drv, char *buf)
 {
-	return sysfs_emit(buf, "%d\n", !!tpacpi_bluetooth_emulstate);
+	return sysfs_emit(buf, "%d\n", !!READ_ONCE(tpacpi_bluetooth_emulstate));
 }

 static ssize_t bluetooth_emulstate_store(struct device_driver *drv,
@@ -1410,7 +1410,7 @@ static ssize_t bluetooth_emulstate_store(struct
device_driver *drv,
 	if (parse_strtoul(buf, 1, &t))
 		return -EINVAL;

-	tpacpi_bluetooth_emulstate = !!t;
+	WRITE_ONCE(tpacpi_bluetooth_emulstate, !!t);

 	return count;
 }
@@ -1419,7 +1419,7 @@ static DRIVER_ATTR_RW(bluetooth_emulstate);
 /* wwan_emulstate ------------------------------------------------- */
 static ssize_t wwan_emulstate_show(struct device_driver *drv, char *buf)
 {
-	return sysfs_emit(buf, "%d\n", !!tpacpi_wwan_emulstate);
+	return sysfs_emit(buf, "%d\n", !!READ_ONCE(tpacpi_wwan_emulstate));
 }

 static ssize_t wwan_emulstate_store(struct device_driver *drv, const char *buf,
@@ -1430,7 +1430,7 @@ static ssize_t wwan_emulstate_store(struct
device_driver *drv, const char *buf,
 	if (parse_strtoul(buf, 1, &t))
 		return -EINVAL;

-	tpacpi_wwan_emulstate = !!t;
+	WRITE_ONCE(tpacpi_wwan_emulstate, !!t);

 	return count;
 }
@@ -1439,7 +1439,7 @@ static DRIVER_ATTR_RW(wwan_emulstate);
 /* uwb_emulstate ------------------------------------------------- */
 static ssize_t uwb_emulstate_show(struct device_driver *drv, char *buf)
 {
-	return sysfs_emit(buf, "%d\n", !!tpacpi_uwb_emulstate);
+	return sysfs_emit(buf, "%d\n", !!READ_ONCE(tpacpi_uwb_emulstate));
 }

 static ssize_t uwb_emulstate_store(struct device_driver *drv, const char *buf,
@@ -1450,7 +1450,7 @@ static ssize_t uwb_emulstate_store(struct
device_driver *drv, const char *buf,
 	if (parse_strtoul(buf, 1, &t))
 		return -EINVAL;

-	tpacpi_uwb_emulstate = !!t;
+	WRITE_ONCE(tpacpi_uwb_emulstate, !!t);

 	return count;
 }
@@ -1924,7 +1924,7 @@ static int hotkey_get_wlsw(void)

 #ifdef CONFIG_THINKPAD_ACPI_DEBUGFACILITIES
 	if (dbg_wlswemul)
-		return (tpacpi_wlsw_emulstate) ?
+		return (READ_ONCE(tpacpi_wlsw_emulstate)) ?
 				TPACPI_RFK_RADIO_ON : TPACPI_RFK_RADIO_OFF;
 #endif

@@ -3495,7 +3495,7 @@ static int __init hotkey_init(struct
ibm_init_struct *iibm)
 #ifdef CONFIG_THINKPAD_ACPI_DEBUGFACILITIES
 	if (dbg_wlswemul) {
 		tp_features.hotkey_wlsw = 1;
-		radiosw_state = !!tpacpi_wlsw_emulstate;
+		radiosw_state = !!READ_ONCE(tpacpi_wlsw_emulstate);
 		pr_info("radio switch emulation enabled\n");
 	} else
 #endif
@@ -4198,7 +4198,7 @@ static int bluetooth_get_status(void)

 #ifdef CONFIG_THINKPAD_ACPI_DEBUGFACILITIES
 	if (dbg_bluetoothemul)
-		return (tpacpi_bluetooth_emulstate) ?
+		return (READ_ONCE(tpacpi_bluetooth_emulstate)) ?
 		       TPACPI_RFK_RADIO_ON : TPACPI_RFK_RADIO_OFF;
 #endif

@@ -4218,7 +4218,7 @@ static int bluetooth_set_status(enum
tpacpi_rfkill_state state)

 #ifdef CONFIG_THINKPAD_ACPI_DEBUGFACILITIES
 	if (dbg_bluetoothemul) {
-		tpacpi_bluetooth_emulstate = (state == TPACPI_RFK_RADIO_ON);
+		WRITE_ONCE(tpacpi_bluetooth_emulstate, state == TPACPI_RFK_RADIO_ON);
 		return 0;
 	}
 #endif
@@ -4464,7 +4464,7 @@ static int wan_get_status(void)

 #ifdef CONFIG_THINKPAD_ACPI_DEBUGFACILITIES
 	if (dbg_wwanemul)
-		return (tpacpi_wwan_emulstate) ?
+		return (READ_ONCE(tpacpi_wwan_emulstate)) ?
 		       TPACPI_RFK_RADIO_ON : TPACPI_RFK_RADIO_OFF;
 #endif

@@ -4484,7 +4484,7 @@ static int wan_set_status(enum tpacpi_rfkill_state state)

 #ifdef CONFIG_THINKPAD_ACPI_DEBUGFACILITIES
 	if (dbg_wwanemul) {
-		tpacpi_wwan_emulstate = (state == TPACPI_RFK_RADIO_ON);
+		WRITE_ONCE(tpacpi_wwan_emulstate, state == TPACPI_RFK_RADIO_ON);
 		return 0;
 	}
 #endif
@@ -4641,7 +4641,7 @@ static int uwb_get_status(void)

 #ifdef CONFIG_THINKPAD_ACPI_DEBUGFACILITIES
 	if (dbg_uwbemul)
-		return (tpacpi_uwb_emulstate) ?
+		return (READ_ONCE(tpacpi_uwb_emulstate)) ?
 		       TPACPI_RFK_RADIO_ON : TPACPI_RFK_RADIO_OFF;
 #endif

@@ -4661,7 +4661,7 @@ static int uwb_set_status(enum tpacpi_rfkill_state state)

 #ifdef CONFIG_THINKPAD_ACPI_DEBUGFACILITIES
 	if (dbg_uwbemul) {
-		tpacpi_uwb_emulstate = (state == TPACPI_RFK_RADIO_ON);
+		WRITE_ONCE(tpacpi_uwb_emulstate, state == TPACPI_RFK_RADIO_ON);
 		return 0;
 	}
 #endif
-- 
2.56.1
