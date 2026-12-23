Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798018185;
	b=a1BnLLkgmnlEu0gowi8uD0PqzEj+rMmIT1ruASqjHEOqr3LL3q8pgX10G054LpFWM5H6
	 h8lZWFtDrsReKDuvkeiAz7JOpH0ADoz2rKhpTPhNxBQzQQ5o9XXHxeQIOD5QeZSoVBKD/
	 wNPopx4TfcTR5jzhGnTz8DF/S+0zHue8ftbhJ7xxAFpD/sLbxg1KgNgOR6Dyo5lMj1RZq
	 4EPR4PTGL9Q6JyWpIEAevVo96dfRQwsbKb7IU0UIwMOYoHQg54T+Rea/i5OCHBnitsymM
	 LUnuCUmpXk4oTPpOzu78kQ7OQcRS+7jYrwh5l+/UqMLvubBhvEkdQ8uaHGfbob+xk0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=rzUeXZC4ru/H7u4V5ulpqPYoeIMtWd2w8KN7IH+gB1M=;
	b=K+yFPEUBesfajJAJ+Hk6VJNZbohTbBONWzKY+jFbsZ1jUUWXhMDjrR8ZIBVtOBKmFQ0K
	 g/3FmYHoJYe37dOcRkZke/i3xcspVGzZ5s+hZSR2H8p3w+MI1D9IpMNHK3aKjysUFF4Uy
	 BawjRYPlWA/HMFpg+2xMwDWQ7CvNRvrtaPYa1hquGBWB2cZwG9ccWTgwSs09si2JBrB65
	 nFOAPRMgLBBH9LBEVFAu2nPOs/JAJY0XJ/j5lao34n9Fq/2u/rbbPRqNzsdne1eH+aQNF
	 yzVUSldL1ykXdxmweZOI3A5kGLpFgcF/tj6mmPYVR9PGZqJEnan6GqAJsBO4lPaop9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=medios.digiscrypt.com;
	spf=pass smtp.mailfrom=medios.digiscrypt.com;
	dkim=pass header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=HMgbebQE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98AEC606A31A
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 09:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98AEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=HMgbebQE
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso1916237a12.3
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 01:29:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798018183; cv=none;
        d=google.com; s=arc-20260327;
        b=Yi1Iv7PXuaAzYKb2yfDiOtxXt5/PZnnXEC4vNpQzJ6VbOI9aGdzpuwZkhrdlt5BhWq
         9kd2onOjnNJHCFZxDqfMzCVb9RTy7K0gYCy+ZIpYKBR8Stb1v8lTQVzXcGNrEBfu8ON4
         +Q5ZX+3/njXDQudGBxWEjgAQErRJRs85QgPAznIZqfXc5hSFB9wyeUOOwbYZPOYyo+6K
         fSihy8Pz3b7lGPI4gpqOVH+DwDK6HbqFiCfWr+8pJRY+6I/ajFwPIsJTTpSsce8ZlenL
         qRTIFK3qXtlhoQAyM2Vtp4SSmcIMon4zFj/f+DaRJE+oGzA5pMFdxzawP89G+JdMsXCR
         S6CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=rzUeXZC4ru/H7u4V5ulpqPYoeIMtWd2w8KN7IH+gB1M=;
        fh=cwK4rRt+/Js4c+3VEmbPJ1e8WzcGR27MpunX3j3EkDI=;
        b=luSY67ywhChxumqHCev7eekdWmfTIhmVJWdhZquvEpMqq2igX9vHN+zjOqRJLuMrAn
         5mDxJKsCwmbcBSkG3Grz18+ug1RkbpcRcLWet0g0tY19MMmKJ8HULHAqYzlYD1TDi4g1
         ncjjVZ0Z75i91+a/V8JrKTeWOc/NPN9JNH8A2AWQ8Bz3HXhYAFrgl5V2eQ9xxCIvwi4d
         d5m1HFhDZuy45ZyL5XUpeSMBi9q3zfqFS6Z2eGcehzcnOtspAMiCZBbIsXGA+0H6NLgk
         0PCtLvzCfssC+IBQlHtDP0vDOfiMA8dOIOh6UNT01c16hiqofjZrd7jL96xqhltmq+Hf
         +VQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=medios.digiscrypt.com; s=google; t=1798018183; x=1798622983; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rzUeXZC4ru/H7u4V5ulpqPYoeIMtWd2w8KN7IH+gB1M=;
        b=HMgbebQEFMyzJS1+k6K6mTU7SygWPsSVHjLCrchbMWMIjleCMgm/mpopFvxMRsKIbo
         t9NgBfjn4a0CaTIXsikqvI05Nfxx7Sg8GI9flmSQmWL76xJ4aPM4myfkCU92ess3mEl1
         1jaXaSW1sk4WpYDBRvXVa3F0goa3yAuv9t4s7AWjdMWBA8uTmDKEZ4cUt+t3dIrp7fc8
         GcEFyDg4uTqyALEaTz0eeJXsS1r9UZMZPJp5fMyvFbSXhcXnstJC5w3yrWtSjz4KsRKp
         tVg/P3KmtTRM3qeyW2/ArLvMh+suuPD98tUFnFe3TSfMv+G6NbR+hnO9kpKQ1dOZOvsa
         Fz3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018183; x=1798622983;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rzUeXZC4ru/H7u4V5ulpqPYoeIMtWd2w8KN7IH+gB1M=;
        b=OeCXzeujVYSpY94zXy9sVfv0eCoCUA+Jr9OpaTIyZmyl+GXYL32T6PBEWQAZufuldq
         +Cbc372uaKj2RjZKFTm5ivgS34dcQChMYpnnF7c7jo+HlOBU7klxrv5YDs/7DPW2JypS
         3ecRc+df2bkx0R4ngdbqIWIJw1nkchXjmSd9LQEsdLskXBOnbdzPrkZ3XmXz9RL6tJCU
         UL6clqX0tnzI4Dd+UFYwxK2uMFHbL2/LncAV//dPV/CoKPTOsr27dOwY/7i7MoxoKb2w
         iZpISgHJrBTSLozmw1TQ7ucoSiTaAeHA3Txv/HJLm6LbNIEL2b7ufOMnHsEALdv5oGvQ
         B2bg==
X-Gm-Message-State: AB4q+uFzEPR8tQDhe9NuMzY19Y2+knE7SOmFSYII0Iw8RgptEcednosg
	zcaUVz41QzLF8/6CLbHb51IbBbjGlWsgATKMt6Xk/keywWj3q+Xky+WKb4dkaNYEYWVSGERPij2
	dhPMIniL/kYamCrSQbNPp5TsCe7cTR6uWz/WU0UfHp1RlRI3q5uuOig==
X-Gm-Gg: AZFdTZfIbW0AHYpgNL89Mj0lcCfdenPDsB6KeXxnHQh4AqH7WwJjRRjzBjKJHZX7RYz
	rtev/MC+G0+GxweAToWvZXD2ljRt+zofAWbodXA7nF4QdUz0LZxvTAwMkbtmf2k3dnadkKPDmbN
	ospYkf3SdkHeXAec2FMhkAOJ9JsJJFSkIB56CJWZfstbizvA4JE2H6o7iyms4n71oIOPo49uZAH
	zO9xgJa5T8XVhhnpikz29jD8arsE8lwXqeOsVFeE3wGdFAxDurA3bCFsf7AEIiF3AuG9MgzX/rF
	eNLDhZhkRgTcBrA0TNzjfrU3ccZ6bD7m94xIhZmPYT9iTqK0PYUd1dSgLUdm23FE69fYBxKejo4
	dS/bDN8UGTaqlZyC54mszKSNuDqFlFV5Cl+aOIWi5KdBJwtncEAwx84TU
X-Received: by 2002:a05:6402:2105:b0:6d3:1e46:d8fa with SMTP id
 4fb4d7f45d1cf-6d31e46dc12mr2773124a12.13.1798018182943; Wed, 23 Dec 2026
 01:29:42 -0800 (PST)
Received: from 796743478778 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 04:29:40 -0500
From: ramsha <ramsha@medios.digiscrypt.com>
In-Reply-To: <4be76588cfa547849a6d38847b044108@medios.digiscrypt.com>
References: <4be76588cfa547849a6d38847b044108@medios.digiscrypt.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:29:40 -0500
X-Gm-Features: Aa3M54qSiCaWbIems3rfpu2CZoErl65Ai2QTG8O0mmn5xG6JIX-_Zeuf7lXf9Nc
Message-ID: <CAHUbcTMDGVr01n+Fakt6GV4S6T1Pa3ctASSCDEk_-6SuBNLcpw@mail.gmail.com>
Subject: [PATCH v2] wifi: mwifiex: debugfs: bound multicast list in info read
To: linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

mwifiex_info_read() formats the "info" debugfs file into a single
PAGE_SIZE buffer. For station-mode interfaces it appends one
"multicast_address[N]="xx:xx:xx:xx:xx:xx"" line (41 to 43 bytes) for
every address on the netdev multicast list, using plain sprintf() with
no limit on the remaining space.

The list is not bounded by the driver. MWIFIEX_MAX_MULTICAST_LIST_SIZE
only limits what is sent to the firmware (seemwifiex_set_multicast_list()),
not what the netdev holds, and local sockets joining multicast groups add
entries to it. The fixed part of the output ahead of the list is roughly
650 bytes, so a list of about 85 or more addresses runs past the end of
the page when the file is read.

Stop the loop with scnprintf() once the page is full. The statistics
and tx queue state printed after the list are also written with
unbounded sprintf(), so keep MWIFIEX_INFO_TAIL_SIZE (512) bytes free
for them. Their worst case is about 411 bytes: eight counter lines of
up to 43 bytes, the carrier line, and four tx queues. Four is
IEEE80211_NUM_ACS, the queue count passed to alloc_netdev_mqs().
Addresses beyond what fits are not printed. The multicast_count line
above them still shows the full number.

The file is under debugfs, which is root-only by default, so the reader
must be privileged, although the list contents are influenced by
unprivileged users.

Tested: compiled drivers/net/wireless/marvell/mwifiex/debugfs.o with
W=1 (defconfig plus MWIFIEX=m, CFG80211, DEBUG_FS), no warnings, and
checkpatch.pl --strict is clean. Not tested: the overflow was not
reproduced and the patch was not run, because no mwifiex hardware was
available.

nxpwifi/debugfs.c has the same loop and is not changed here.

Fixes: 5e6e3a92b9a4 ("wireless: mwifiex: initial commit for Marvell
mwifiex driver")
Signed-off-by: Ramsha <ramsha@medios.digiscrypt.com>
---

v2:
 - Mark the end of the usable area with a pointer instead of
   recomputing the remaining size (review from Alex).
 - Test for a full page after scnprintf() instead of before it, and
   break on p >= e - 1, since scnprintf() never writes past e - 1.
 .../net/wireless/marvell/mwifiex/debugfs.c    | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/debugfs.c
b/drivers/net/wireless/marvell/mwifiex/debugfs.c
index 573768b6ad91..10ab4ec49b2f 100644
--- a/drivers/net/wireless/marvell/mwifiex/debugfs.c
+++ b/drivers/net/wireless/marvell/mwifiex/debugfs.c
@@ -28,6 +28,12 @@ static char *bss_modes[] = {
 	"P2P_DEVICE",
 };

+/*
+ * Space kept free in the 'info' page for the fixed-size statistics and
+ * queue state printed after the multicast address list.
+ */
+#define MWIFIEX_INFO_TAIL_SIZE	512
+
 /*
  * Proc info file read handler.
  *
@@ -101,6 +107,8 @@ mwifiex_info_read(struct file *file, char __user *ubuf,
 	p += sprintf(p, "mac_address=\"%pM\"\n", netdev->dev_addr);

 	if (GET_BSS_ROLE(priv) == MWIFIEX_BSS_ROLE_STA) {
+		char *e;
+
 		p += sprintf(p, "multicast_count=\"%d\"\n",
 			     netdev_mc_count(netdev));
 		p += sprintf(p, "essid=\"%.*s\"\n", info.ssid.ssid_len,
@@ -111,9 +119,14 @@ mwifiex_info_read(struct file *file, char __user *ubuf,
 		p += sprintf(p, "region_code=\"0x%x\"\n",
 			     priv->adapter->region_code);

-		netdev_for_each_mc_addr(ha, netdev)
-			p += sprintf(p, "multicast_address[%d]=\"%pM\"\n",
-					i++, ha->addr);
+		e = page + PAGE_SIZE - MWIFIEX_INFO_TAIL_SIZE;
+		netdev_for_each_mc_addr(ha, netdev) {
+			p += scnprintf(p, e - p, "multicast_address[%d]=\"%pM\"\n",
+				       i++, ha->addr);
+			/* scnprintf() never writes past e - 1. */
+			if (p >= e - 1)
+				break;
+		}
 	}

 	p += sprintf(p, "num_tx_bytes = %lu\n", priv->stats.tx_bytes);
-- 
2.56.1
