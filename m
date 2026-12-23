Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798016772;
	b=x9ewtnBtDHV7qoDo5WuCffnUlYugVoaorZ0tkGPA1if7vmQCD/ZikI9xXscxusVJaOZ3
	 3XSD/Y3/aGCiU3necjbGhtOvnMc5eROZL3B07TL552GXPiM2rnhHoBtmfrKc/NpM7Sg6j
	 QuAhXzxE8rh7vvCTs3bMA8V994C5ekzOxtn+gUIy+bAW8FNOBJ2JmptXAWAz4wsZO0R5+
	 oponxMWw8sgxYaeeXUl6yG4WsQOAlEMhtQN11KEmQ2CSPWpxJp3RMytAJW5gbBBeBuZTl
	 NvpfS0rOWoL3AwkGBQGmJiSd9OLTQOMT1+aCXuwRZND6LcrY+D8XgfsPnLShvrNtBdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=rzUeXZC4ru/H7u4V5ulpqPYoeIMtWd2w8KN7IH+gB1M=;
	b=F+aUugjqhq2SGzfJ+8ULDNX51wVWux/3ypHkv4dlh9gHFIgJCkh3pRQQ96RAa3qgtzcA
	 sAv3XrkHxw8jzmRFbi2xAkxw4+ZAqbOj9XaVazFhDwJ9qlPq8hZJofZsNkxXgldQRBQqD
	 LEWI+uuyyuiF9uRarouh427xt0RxuctGdl5lKMA7CsqrEXeD54pJjkerJFT0IIF7PX06E
	 jrRehnkmFi73Bi8tTvnFBdA7Yiudm1rhUclZloLQVpsk3fIgbmWfcDPUaMznDQpNrK+L6
	 /nXKbbDvQF3rLFzjsjtIwPgovpGyjkB5WOBxsAe4Uh3igYjF+sVPggwLfPDBULRLC0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=medios.digiscrypt.com;
	spf=pass smtp.mailfrom=medios.digiscrypt.com;
	dkim=pass header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=UX850UfF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428A3606A31A
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 09:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=UX850UfF
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c59a3761303so266476166b.3
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 01:06:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798016771; cv=none;
        d=google.com; s=arc-20260327;
        b=HLTKLJAee6S901kHlQjx4ki3dthSS7n/vnbcVYgw76XwJNW4qidtKE2dcawUhxUnYq
         v3Tv9VCsCPvIU/khec18LFJjjN0br7Ua4uoqiXabim/5CgxPqcqTaaPXqt9zkpyk/tqc
         11mRu7b8Iywg0WqyUi1QcBl33hfjf0Ya3g1us7nNvZp2oIk56DSbc4PfsSDLc4q1DZ4F
         sl058ty9AT/jZ5jRI3YvlJP+mpq9VM9tPn32n16yBZDjUKEpaC1hQdPYGJA9casQaWLK
         7EIzvMJVGMXJvSeFAVvvO/2tt/5ssHb7fodhzlD/fdkE1LDumoB/X0g5duz3aN1qF80U
         smZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=rzUeXZC4ru/H7u4V5ulpqPYoeIMtWd2w8KN7IH+gB1M=;
        fh=cwK4rRt+/Js4c+3VEmbPJ1e8WzcGR27MpunX3j3EkDI=;
        b=fVaYv9KgJ6fu+f4ZmSI8stnvnMZJTUsVvHhFsUYWO4373lPw0wKO3eZuO26VeUZrG1
         wW5eanzDKkbZ/0W/JUzXsHYwMDUDMXsIaKibd27F7da5NTw74e0ihRU4+DMhpr9Tj2rS
         WnoKQVC4/eDL2fJXpK+Tpd+f9xoYSBIurPQxR8plse8lz9pZYvGIRGBaweHDLjaghg45
         v6yAp8+VD3kad2pGTck+7bi72mRybE2lcumD4TuKP2rqJ/zjM63w2IfHpc3m4UABsblg
         NpuVzCFSV79CUeg2/rOPA+LNsE6YIg3BHsJaqqRWpgWNA4592e8pGjPmE6/BK4JmkzgZ
         a5aQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=medios.digiscrypt.com; s=google; t=1798016771; x=1798621571; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rzUeXZC4ru/H7u4V5ulpqPYoeIMtWd2w8KN7IH+gB1M=;
        b=UX850UfFhy66rS3Gx3Kl1UfPEs+Knf1CyN983XQsS3mNzHwOXcIY0hZJeQHOyL4pVL
         /fBt3L/ssc8l2Qp640V51SEpc4faD25xFhr2qYp9iMUhAgXBe+GSr5o4rQ/HF2DhZPqQ
         Zg1+d/mqRPINQ1w5h2ve5TQq/cffp3BxsPj7i3Q3M2XmfZlu4xISUhBFcKRec9ub2MJJ
         vAJMzbXqD77JdQ8VCxEHkTFPwTZL49rHfKh5LnchsitoQP5omWA0YzFznqItoctYYNdl
         noi2BDr2Crc30gBaiYyP4lOS3OJ31rffqQ2ubCfBX4mY7I3OxkjUvRSdYNDtOVZr779O
         n8ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016771; x=1798621571;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rzUeXZC4ru/H7u4V5ulpqPYoeIMtWd2w8KN7IH+gB1M=;
        b=Dmmn39mcLWh0NGioeX9hnThPFlBI8i20pzVCPnqJwuz32vPW98HXJDuqQFVrZzvZmR
         4OJckYPHxztP+RSxEXXKmBgMpte6dgGlzJ1VksD2uumssVZzNev10NeKEz7s8IHaQU4q
         Rb//DZZbDEaXC3axTKVtD/8RZpdA5zk9KLkXoNr1OSMu6zSakBa1iyfKcbp1qDIzlRP2
         BSKiSwap+kamWSypoKOjplZrcaju1rUO65FLR+MjKuZVKjV/oBP/tPCqFXXzhUqnOZ9e
         qv/NXnQuSB0lwAO+hYMa4ATByPH1XxJl8yn51SbKqsSEcSlEsDXP1vlJmS6r39SVdF6L
         rZNw==
X-Gm-Message-State: AB4q+uG9rLem4UxMGpAGr7r2FeQR+josncDER2hYi2SRu8xCt1ys2mxJ
	5Kfs6QXDcWwI8ILNbBJMXCCgPbHOTenKGQkDUuMCXPhbH9XGPulE5FqwYBWIF+DPQ5YZdFlptA3
	5GPcK8+8TCqmLLvWdjku6oVtra4c2pv8loeZWM/fxFv/P1wp62BQ8pg==
X-Gm-Gg: AZFdTZf5Jn0O+41syaMPbsou1iDCyZ9mxMzhjtB6864HEGvoGvo9xBeVQHRxbXpnVvQ
	OSRVPCNu57JPjGPtLMqGxUonjjzikL6uY9ndP+SSF8QDJLK8guWi/sOJU4UsvfSNTguHr646PvZ
	90uglFsU1eSyFxp28vN8asSXOrrAbu1lHXJ6WCAbCGTwLIl2yIz9s/xCe61yk0XrmPOe+GjvgyD
	nSSez2BsdX08BaNjbhg4uea7KfsvzMSsa1M0yNB19SSo1971Ok99i8DkGUqkuPdbylyHnDopwfO
	HNEwSr3Phz83EFmL8dobWEXYwul2mrY4fDOyAtK41aOqKmPqW+s/7OmaUpZYEZvsKAkoq/LdVYR
	lh/4s/PTGSOaO+NRh73putOWjt5M8B0dXZjwH8jUjCbCGw0tXmPeWOQ==
X-Received: by 2002:a17:907:180a:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c59ea81c3camr363011466b.37.1798016770634; Wed, 23 Dec 2026
 01:06:10 -0800 (PST)
Received: from 796743478778 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 04:06:10 -0500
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
Date: Wed, 23 Dec 2026 04:06:10 -0500
X-Gm-Features: Aa3M54owW7ccvN4sf-oXnkaABqekq5JvfeQoGx_DSMVT38BbWe75SZlzt4ugSZ8
Message-ID: <CAHUbcTOL7FTM1McjcqSLPhnQgCvvJ1h9QbTUU7Lxw7X6qNAkEQ@mail.gmail.com>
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
