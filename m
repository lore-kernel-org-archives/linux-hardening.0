Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947951;
	b=wvo+YCf7mPte7aAUo/0sh2TtcExkstGbOjNywZbrau/D+4VQ6adkFcqYa1+zF36x0u0l
	 sntBO67S6NjarGPaoUuDY7ANUyifes99ORP0LBTS323RulxgIIjGSDgBYJ879JQxNCVnN
	 Uer4Qgci8HpgmBAU1FR1bTPXRx0JXHYG6rFth6W6T1uW8Q523gkyKUqhfIq5e1Bjsz4sE
	 dy2cU0Qs4E+fgo3z5f40dZ3OjuUSQ1CcKy3TuxZX7j891eK/szZYb4+m5AL+R0HJlDd9E
	 2bg0frtcNrBC6MzSzim0f7aC77UmPBu9xz7IavtjthXCgNZH3bb26kI0rLs03W6J/qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=uVYkrplv8yiYdH4whqMjozVuJO+xb/AUBLi79qFAuvk=;
	b=Jsby+RGLfshXSC0fV4swU4N/N9xRL3LThDRmjvhKVA+y2giKq7auFIgWk1DkQ/9pQeXd
	 ir+qp6IMnx1nXHUKJxNxDwWZxbWveoWP0yurQ3J33+ZZHf+QQslEuvQk1HzzqG37AgY3Z
	 OYaF83WoBKdwsGlKegGVnvzj7OISqEGsQFWzyeh4UNOef4eV8fXh2IA7bH038rQu+pmJa
	 /XAalSS10ftVZkjcIQ1coP5pORy5d6m69XAUxpgMsWCM60SycOvyy3Fzopzso5gbzuPSX
	 56/kYs4PDtWfRmzJduwy7+pV3s3WO7wCETzHajklm0qEWUuAcOPxSVC/t97n35BDn5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=medios.digiscrypt.com;
	spf=pass smtp.mailfrom=medios.digiscrypt.com;
	dkim=pass header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=ei+L1Y2W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F895606A31A
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 13:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F895606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=ei+L1Y2W
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5678b92ac1so126015466b.0
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 05:59:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947949; cv=none;
        d=google.com; s=arc-20260327;
        b=qQD10/gZICPB9ZC7VbEPgrOL+Vupb88+1bgRzRN3xvShIlalYx5+m4RmS6e4gsdasw
         9kMN/v4ezMoKZJEpqf5QL7Ts/xs/cnd1kQyWEKx304VSOe4EBM0jwZyLNC9KmK4OQ5q4
         lP46Z6h8d9RN0tnGU+XwlwGndo9O2tgHTezoqBuWgW3UAyex5M3SL8QVMzdj3KV1NwfU
         MfBId7oo210zR9g9XZIxcTiUt4phevtKqLJdnidieQ1Lf1dI+sxJzpQQU+ajWN7FOH7P
         yf3D/jPjWAWlBgWiNhI9dDRYJnQy2N9OQKxoqlPJsqT1ifWmde2itesoeT6/hjBCAe0P
         NixQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=uVYkrplv8yiYdH4whqMjozVuJO+xb/AUBLi79qFAuvk=;
        fh=cwK4rRt+/Js4c+3VEmbPJ1e8WzcGR27MpunX3j3EkDI=;
        b=Oph2/G7n4EafuKZzI47+cQDdr9m+AByTyCahqOb9V8zAcsjiRJpgBg8cxQ6B3+QTyj
         R60rEva5yXNPXHYDvZNa+YoichwQWxsUQ21RDB2mA4nkFAznNsIVO4O/e7oSsuV1KdFa
         c/XGpcFP7bOax4lSvnJZpM5w4GzM2JCJLoRI+hj7F5kd/5CW2ghojFE+4uRvSB75nffq
         Zb1UT4gA7GPbOkwvo5em6GD3k5JkctGnO/7cBvpt3g1m3/ASngkQw4xSVCTi6G76IcBL
         bR87nM341jQ+DSVxDQEDW5SWSgqGUJH//4GAI6K9zAMgKKEjhgfHBVNEwzdhUpUcnx34
         MSpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=medios.digiscrypt.com; s=google; t=1797947949; x=1798552749; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uVYkrplv8yiYdH4whqMjozVuJO+xb/AUBLi79qFAuvk=;
        b=ei+L1Y2WSoDhLHlyeBoV5cqcB/QmOfs4OGWZ3zuOIT8p8SmeQDcnGZqzcKlM5Aywji
         HNAAddwhR5NRLyT9nFgnhb0JRPUQgnqi6lQ4ajjbR+PRO3bboptpi7LBcVfciVAUMCV/
         GpjboO7XmU0A5tCNsHFpx6B08EqzLzB9OcYnnYeQMBtV9Ko+qIkrVWqvTmFmhxUztyB3
         HIIFwwy9v3ufrXLBScTz83giaBiw38eOzKOeWK7ByPcdSfsXJ7axUfC3C+ckF+uFEzBt
         HwJPSVJOLnHI5ERtxv3298ih34xrSE0ObC6Kbg1oYhSCnbBoH1zcOaqkEVkWPbd3Zr2t
         ZoGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947949; x=1798552749;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uVYkrplv8yiYdH4whqMjozVuJO+xb/AUBLi79qFAuvk=;
        b=EJQhv5B88UPNT+ClW5eSrsIR3TyJLeT4rZ+ZdS4LSjs37Niy5Jg7mvFxktXcDaNoiF
         rQidfCaqgVQax3fnXEFko66nNw9/grKsF6M8tLfmY2uFwqpPWuukF2RMF0G3GifaHOp7
         9KX0OvlFEt9EvBAJix1W4KLdmpXJQg8SZInKJ60hzlB+GvDz9Pzmf1OlyfpUhYPlPoN+
         Mp5dUjWitnB1DB69ZpIX+jJXxhSt4nDe6dVHmV9kTm9fBauvDX+804LLbDYHRE0IGEth
         J1OpTX76uPVCBJlEjlwmIfmPvApQHr9ww1rWJbcT7W1giMljRXxYqQizeHqVyoPQ7ecs
         SOYw==
X-Gm-Message-State: AB4q+uHJMxGYAH0aYxkr3dc+MmXaJZ/AF7/7az5IMdZI1E9NhvgRMqzt
	p2t7LVvWw2+Ri8mLxngbgBawh+PCcdEAJFDsJCUWXaJMJrbHcAKHD5+7/sOvf0hRAVqnOBR7eYA
	NxmStgxNbTNIzEilXa6kjh0aqJHA06L+uQUYFZJmwIogVkZRsAnWMNw==
X-Gm-Gg: AZFdTZe9gCfMgMhSWyxUNAbKE+xMgJNEh/feaWHaEb8PTWxbZdTsS0L+h91M57uHm2B
	HU/LZYXBkh+eQtNfPKZxcSKiwmd6u6Sh5c0PeXE+inf+6zk8mK8z7yahr8qQCDDCEiWYa3Irn80
	pRfINa1hOP1McdZhaNrZHgsSE83r8qnrnNx/ke11ISlEWWXJExOdTPTxbdFD9kBl3r2aIEfH73v
	p3AoSWtvHb8oSUK4urM21eDDJK4VPhqLKThrJ5gK2xGzVSg2JdFGmrbQQaFpsZ8mX/bFGQX299U
	oYvkCqDl5L1e42q01AQmeqn3BcK/gBV2DC33wJWo/r5SniMEsCh9k1Jg72wqeAQtxnhhBbW3QZ1
	q/aIfu1Rv0cOaM50VpX8+hZ8mk+glrIEipSER2AwpG/O6suyBWk06unA=
X-Received: by 2002:a17:906:c141:b0:c52:55ed:709f with SMTP id
 a640c23a62f3a-c59ea5fd546mr146059666b.5.1797947948717; Tue, 22 Dec 2026
 05:59:08 -0800 (PST)
Received: from 796743478778 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:59:08 -0500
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
Date: Tue, 22 Dec 2026 08:59:08 -0500
X-Gm-Features: Aa3M54oBwGzmRlj6fVZx6XwiAYvhjx4vCkT3lXV94NXeYpK1SeiGtGqhvZ3yCGw
Message-ID: <CAHUbcTO6dWLADduEoAf_huGV8FZBPnqLYhfdFjGVZn54FDBRZw@mail.gmail.com>
Subject: [PATCH] wifi: mwifiex: debugfs: bound multicast list in info read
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
 drivers/net/wireless/marvell/mwifiex/debugfs.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/debugfs.c
b/drivers/net/wireless/marvell/mwifiex/debugfs.c
index 573768b6ad91..5914680bb858 100644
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
@@ -111,9 +117,14 @@ mwifiex_info_read(struct file *file, char __user *ubuf,
 		p += sprintf(p, "region_code=\"0x%x\"\n",
 			     priv->adapter->region_code);

-		netdev_for_each_mc_addr(ha, netdev)
-			p += sprintf(p, "multicast_address[%d]=\"%pM\"\n",
-					i++, ha->addr);
+		netdev_for_each_mc_addr(ha, netdev) {
+			if (page + PAGE_SIZE - p <= MWIFIEX_INFO_TAIL_SIZE)
+				break;
+			p += scnprintf(p, page + PAGE_SIZE - p -
+				       MWIFIEX_INFO_TAIL_SIZE,
+				       "multicast_address[%d]=\"%pM\"\n",
+				       i++, ha->addr);
+		}
 	}

 	p += sprintf(p, "num_tx_bytes = %lu\n", priv->stats.tx_bytes);
-- 
2.56.1
