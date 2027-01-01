Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798818939;
	b=2HmniLi8PgT7y3Auh2TuM7U30CJms9Z8WNOMTXDVz42btYTbpFEdaHMigFrAekF1vS60
	 u+UJZrS+GgEFUSo5J2owTHxj9B3XH186VmV6GZhENdTd6PndwI4oOnAJM1rv8CZV3elgm
	 a8CX/+obtZLlEMmuNWbxtFG1HapJJv/Jk6hC6hG7bln3xLJe6iDyaSrhYukHE/op/Qdg3
	 FWZNqEDkjBNIaZZmMgX6uwjadx/yEyn7kdj1lHVdMjAHYR9mMb9IHk6YB8DHCxNjYAQDC
	 oCQeeS/dyeJmLfygGwZ4cuCtuvAPfjqoRILL0xGKddzmVkK0Jbt0lkbdjdMDLFFqdpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=fZjsn7OMHV9kpriRopU09gsF6Tov5YbMtNuOp6YTNec=;
	b=4lemiHlXkddfLb+1VxTKBB/uIScp7yToyAzeXMIa8XzMiZxH2pZMeA2e6WXWyySBdQH1
	 lDjbP07K2hihSRkN6OyhK+iUZxgdHanOAuT86ZJZgwIuwlESUTnrfS33hDnBVudzx6AuT
	 O9IM+GQjvJISwI6RuAfPBLBpolfp1xxi+oTWB4ragJP/VCLTnqqm4P4NwRLtDPmOFvK7S
	 ZHXxJA+IldPtc5kMwUuqaTHnyyq25QTOzM8TW+Ppj6483Q6lgTRrxQ86mnM0dLHKYkGjF
	 Mt/S+8T+qE1w/jM7u9wKlE0J2506iSKVmuQHszy0bYw4md/5V3zil07GGPAK+VnsHVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=medios.digiscrypt.com;
	spf=pass smtp.mailfrom=medios.digiscrypt.com;
	dkim=pass header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=c9+1ywEP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0ED606A31F
	for <linux-hardening@vger.kernel.org>; Fri,  1 Jan 2027 15:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=c9+1ywEP
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55ca0025c1so1358850666b.0
        for <linux-hardening@vger.kernel.org>; Fri, 01 Jan 2027 07:55:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798818937; cv=none;
        d=google.com; s=arc-20260327;
        b=dxyrs3kUbOz/QIZ2fJUh75i2Ut1jxwT5m7+8ws9y0tKgHfrZb58+R+yac2Q37BZPAM
         B3CgUgif2yvjcQ+uvUJMc5RH56AnoirbUsuu385lYz9THwpC3CWrZA7u0EEHPAg7qWzw
         B2FFEdjahp1vvIi5cp71TuoN06pXSIDD2CNCcKjsrIxYevQCtHrfKsrc6TCCHtEbNVzX
         2jgehRIG0kQBLhr65hKxUU/6Raytr8i/0auNqIRMo1hJ3eJUHexm3n2oL9Y5j9aRWJqo
         xH9TtoOn5Qbd5/QmcUEKJm4LqmxI3nKep3iqFd0cZbXXiy8ITu2Vf7t4JbYDS9T5YC/1
         aYWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=fZjsn7OMHV9kpriRopU09gsF6Tov5YbMtNuOp6YTNec=;
        fh=cwK4rRt+/Js4c+3VEmbPJ1e8WzcGR27MpunX3j3EkDI=;
        b=D6FvwRK7eQ2UgBdWeaCSMAqK+bV0voc1JKJLpC5jrXczyQBFtej5hEw8F6xXFUf3iB
         xOpVBB6o/cZl5bfWCzhGnqGUjcsyh8av3JolKjNdpk9ghi2aWpGuD+l8I5V0gBgTCO4Q
         gtLRlw/TjWyKEVAuhyXNkIi++8n2C1gv05rUVLpatX95gZJ++QrgcW7CvY74aED6szqs
         JRxdiu0Pr5q7kmZifY3qQ/dWzdWOBJUQlGS92BrkkcZeGqcf8kR5+/TlgINu4zJvrsjW
         6gpvCEMDtV/3WBUBBNW96bv9T5yyHGnKZDaFx17f2l7qrF7aCQ1TpvWrdbe3qzEmMOnK
         cT5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=medios.digiscrypt.com; s=google; t=1798818937; x=1799423737; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fZjsn7OMHV9kpriRopU09gsF6Tov5YbMtNuOp6YTNec=;
        b=c9+1ywEPtXQBLzUwIndUGB/erkhlfrAU2nTh1Ky9lP1z065/9JXkk8tj/5qCKjwcaz
         PaphZFvFwE/mwfEPGW/GFQHVxSZtYhuVH5UBMF1oFQZuYJuUIa0HbbCKH0UiJuZsGpbo
         vLLKuhXQQPuXPDR02iodDUNE1qRKV+gZMDPTLzBm7ALOp0sWlMZiKdsM+nne2eKC5Ede
         vNEDAQ8zDMSa9VuaQamaE697OPjs9O7j8LcYdRUIcT4Tg/4BFee99ZTcaRvIX7Zuv/Nd
         /ICazWoFFthAWge5BDqZnKQ/7JRUFlfWDadBSxbSb0M4lVONoyxzmOEg8ZQjnmYJ3g+X
         Y1tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818937; x=1799423737;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fZjsn7OMHV9kpriRopU09gsF6Tov5YbMtNuOp6YTNec=;
        b=kMuM2dHxEVmd+orQgQ6ajVRl0ICaEnPljprCjKhrcMyoFBA6c1jrT/iK4dv82Ogtgi
         WD+s/2aO4TMlkZ89Q/WV0eyhLMysYJC7PvT2mEm2TZNcWl0n0AweTY1kHT6mICPdHl7h
         Iw6VSLYzJb4gcqnPulf3DqxryDBmupSKH1Eg2RNRMLOjhxMIKKYqeqiwejVXkPk6Ihkx
         ixlBJiMVmpGpt4x8UgmYL5im3D0akBinZS9Ex9OFKc/BI/eYW2UJ2t3aGMQ5VtfGnCgG
         uvRHi0wju3+Vre0vxhoUU3PyATrJnGtzJglkq21dVj/4kZzOjKO6h+vMrPvypnpY0u4C
         Rhbg==
X-Gm-Message-State: AB4q+uEfE9FWKZFz/ODyhKSuNxw34c5lnxqwUw0EAI0V1yM2ZZu2QSaN
	w9TAYH7fKUSNOcwXD2M/a414BBqi8tczPXyKKu91snflciIQbCT/VaHx29yzi4Dl7r3V+ibJl0H
	lHVJUnWNNSThon9k7t5v737siXMC9zpgE1g/8oR6CFOYoe3rHYntMMw==
X-Gm-Gg: AZFdTZdSOd96NX4OL74QbFuym74CwL8483p12q/PnAhE29E01rnLKEuYaXQj50j5I1O
	EnSAqV1a3JjuN0+lz4B5u6ayiytJlbsSD6vM3LZSIpzszUpKrXmKTdUZNDm0eyGbAiYhhCm8P66
	kaP6KzpJuNtVgphdi+vROPsHrUY5MLyZoOSFZTfFrrypWfc0n98l8ZFnflSJhzl6GRU+C8ZXUpv
	tGiVOXYD2t+g/zHYOiD8I4+yQg5NAnBZij6XXlXLtM8Hjt/HxZsGfashUFAGnvMcx7FSKs11K6y
	puKgusSx5qeYpLrjNr/ROpNvc86FKW+GR+0CjUX4E8yNjHIlzL8T5Ucd1nSLFe9cv8vHJh+aatX
	hc6OpCwgOCbKqAqCpOWP9iiQh07921Zw2A2FsCwuh6kv/9sm03ZuQJ+A=
X-Received: by 2002:a17:906:c141:b0:c50:79a1:2a9f with SMTP id
 a640c23a62f3a-c59ea82c134mr2004690666b.38.1798818936281; Fri, 01 Jan 2027
 07:55:36 -0800 (PST)
Received: from 796743478778 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 10:55:34 -0500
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
Date: Fri, 1 Jan 2027 10:55:34 -0500
X-Gm-Features: Aa3M54qVVecqedjOYp-Kd7ZrCRDLxmea0aH0WQ9-usBSJYBRUkemcGJkFGFt2q8
Message-ID: <CAHUbcTMTUOH2SrEXyuDY6wiPJ7O6M97Bakdu4_T14M=33J3LWQ@mail.gmail.com>
Subject: [PATCH] wifi: nxpwifi: debugfs: bound multicast list in info read
To: linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

nxpwifi_info_read() formats the "info" debugfs file into a single
page from get_zeroed_page(). For station-mode interfaces it appends
one "multicast_address[N]="xx:xx:xx:xx:xx:xx"" line (41 to 43 bytes)
for every address on the netdev multicast list, using plain sprintf()
with no limit on the remaining space.

The driver does not bound that list, and local sockets joining
multicast groups add entries to it. The fixed part of the output
ahead of the list is well under 1 KB, and 100 addresses on their own
take more than the whole page, so a list of that size runs past the
end of the page when the file is read.

Stop the loop with scnprintf() once the page is full. The statistics
and tx queue state printed after the list are also written with
unbounded sprintf(), so keep NXPWIFI_INFO_TAIL_SIZE (512) bytes free
for them. Their worst case is about 411 bytes: eight counter lines of
up to 43 bytes, the carrier line, and four tx queues. Four is
IEEE80211_NUM_ACS, the queue count passed to alloc_netdev_mqs().
Addresses beyond what fits are not printed. The multicast_count line
above them still shows the full number.

The file is under debugfs, which is root-only by default, so the
reader must be privileged, although the list contents are influenced
by unprivileged users.

Tested: compiled drivers/net/wireless/nxp/nxpwifi/debugfs.o with W=1
(defconfig plus COMPILE_TEST, NXPWIFI=m, NXPWIFI_SDIO=m, CFG80211,
DEBUG_FS), no warnings, and checkpatch.pl --strict is clean. Not
tested: the overflow was not reproduced and the patch was not run,
because no nxpwifi hardware was available.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Signed-off-by: Ramsha <ramsha@medios.digiscrypt.com>
---
 drivers/net/wireless/nxp/nxpwifi/debugfs.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/debugfs.c
b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
index 13a537f51409..49c90f0c7985 100644
--- a/drivers/net/wireless/nxp/nxpwifi/debugfs.c
+++ b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
@@ -30,6 +30,12 @@ static char *bss_modes[] = {
 	"P2P_DEVICE",
 };

+/*
+ * Space kept free in the 'info' page for the fixed-size statistics and
+ * queue state printed after the multicast address list.
+ */
+#define NXPWIFI_INFO_TAIL_SIZE	512
+
 /*
  * debugfs "info" read handler: dump driver name/version, interface, BSS mode,
  * link state, MAC, counters; STA adds SSID/BSSID/channel/country/region and
@@ -78,6 +84,8 @@ nxpwifi_info_read(struct file *file, char __user *ubuf,
 	p += sprintf(p, "mac_address=\"%pM\"\n", netdev->dev_addr);

 	if (GET_BSS_ROLE(priv) == NXPWIFI_BSS_ROLE_STA) {
+		char *e;
+
 		p += sprintf(p, "multicast_count=\"%d\"\n",
 			     netdev_mc_count(netdev));
 		p += sprintf(p, "essid=\"%.*s\"\n", info.ssid.ssid_len,
@@ -88,9 +96,14 @@ nxpwifi_info_read(struct file *file, char __user *ubuf,
 		p += sprintf(p, "region_code=\"0x%x\"\n",
 			     priv->adapter->region_code);

-		netdev_for_each_mc_addr(ha, netdev)
-			p += sprintf(p, "multicast_address[%d]=\"%pM\"\n",
-					i++, ha->addr);
+		e = (char *)page + PAGE_SIZE - NXPWIFI_INFO_TAIL_SIZE;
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
