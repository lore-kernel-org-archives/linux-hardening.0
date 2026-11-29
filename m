Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942597;
	b=tpdqgYzG0maJYQEbuhqJs23pglDRL1RX3BBdgQoH9OFerju+ejIG4m8oQdDL9XsJj/Qp
	 5Db+e+xMbsZZv+2RvhPNe3+DfRG+FvtTAiJF+HCZ941aWdr2gtOc5CT4+a1aJ9tzjxKXM
	 hIdd1dYolWerfoBHxCrrYCK7odTc6kTMXZlXgL608B/v2SYc2+P/+KAS0+H/cBenWNyoz
	 GZoksJuYCYDyHlCFHn5qE/t1c/23gSLCHsdbqlZWlmF0cXiyb5u3GT5tTgyE+b9KSBcdx
	 d8uzQrvI8aNeuT097czW2t6RbwJ7IlqPD6zymXcxj8fGiENEfoIspbjtBn+JjmHsF3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Po2TcY++VHKT6FW0gPaPV/6YNnTfbX+nFHcfXzSD4pg=;
	b=m7IMEGjhriwe9niR46DK+NElc80afOW7UAymJI29bWkw0V+fc2vWDmM9CYY8YTpQgP8S
	 9SlrCf147TzURSrF1t/OtgN9Cknt83DamULmyrFk5eAFkzPNiaQxMQS1ngTP3IHcAWKbr
	 A+shkOsJNOhfaekikQUUfZSOXsiwCpBnTlBFZaThvuarvnbsOvX6K4c6tllnr3/QeEoeW
	 dA0YFNzqNa4+1My/Gdl8FW9QdtpJPzS8YfPFx/ABiBgiXrdXb6Vk2XpWQXlSwlMz+WFUf
	 Upi8eQLs865Jd/a32Cml+38IntMe0v8Ms52QCepF/BQGdgBby5lbMcSiWPEgbPMgnRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFBfmKDn;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AF5606A69B
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 08:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42AF5606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFBfmKDn
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2e9ae391a05so64012565ad.1
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 00:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942596; x=1796547396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Po2TcY++VHKT6FW0gPaPV/6YNnTfbX+nFHcfXzSD4pg=;
        b=nFBfmKDn9oyz4kJQvQYTYjKvlpiS1ClytshG6ccn7oHC0m5g7YDJ85G6sPWicVOZPZ
         nDN2+xl+Ez+GGVU7lK/RO++3plDT+Z2wrtxbmgwlxlNf9NUIr22Wira91xnoH8QbFKMV
         61AjxCiHOHORErE3VgMbIAjx6JmVD19gyI+i2uQicNlQwJNQV3Rz7yNwe8MylZlsY+z+
         PVKGZ7BoFowo/cx2lHGu6IdS9wCIcCPbWj16xqcTV1gXHT8ichaV3+Ko6cKMkxdzuwkJ
         rJTDMUzssoo7H6YGdMnqHATtM5YBJziTVMFkrSURVE57wyfBPCq+YwTslDA7sNt3RtFP
         Ivbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942596; x=1796547396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Po2TcY++VHKT6FW0gPaPV/6YNnTfbX+nFHcfXzSD4pg=;
        b=Th0ScNra0xU6pBbYDmKCXuKZNg1LBwsGUahEFQilEeKe+F3Q5D8PjUPIIfZHzU8lSu
         IrCWrfPf98+/ufw722sotISnx1tS0R7d2GZFvo8u3ZNuiAHOXtmUt1CYoARyg9QSeY2m
         e0qwD1v7pDV8y2OPzWg/iuy8xZq67HOCcOc1plr1wOqg8VnH+1RXn2iIEMLArDXeNN5X
         7MYbSpUhHON0vZGAskseBFHK+uYoQawNGx6QQeZKDJ0CLmPbW7oe3kEfFaznt5cTb6vG
         3nANO52k/lg56v8cIpbjeD8V1Q5ZBJFzzcCB8E3pF1JEt+89GYFJd9OZ8QFds8VSEeVB
         PL0w==
X-Gm-Message-State: APuU4Z+MYs7ZHKAlRvRkGSxYC3/mlFfPLOTv1hL3sVZVJRaMcl++f7IM
	+QPve6o7ZnZbbQqxNw+Md/yBixift9ZBfNF3vU7AfMAUpohsNtABEPrP
X-Gm-Gg: AZFdTZcXJ0R44HslBN2bNJXk/zVl6kg3NExzI5KOJFP8tUoTqBrEtZtU02gg3ur8jxm
	zjN1qyky/UY/f1dnqah0newb81VVyJfAOtJAM/Zsve06DzFf5WyC86l8ltckqaEQB14drQnfgSX
	09f3MYaUoMmFQkzIeodGV5Ni5ggh2dSFAlKcGnO2UXCGzJdN4HgR2yAp65QyuZ7+IG3jPCJchVY
	7IXfrQY3UVucqsN743adtRK/EjVYKWBIACjjd6lU7aroPm8eB1zOd/NLzwB3Rt5Zvozg7Lw769d
	ecWt3XfcOee4ntTeVkCC5Ny3wbA2XcPo3FYvQ0dEAvAYuyLnHS4qO2bIyebLmSVsmOom2WXWKZd
	vCAu5dmAVnaE2NHIavvAtbDZmvKp6ULq+qJxJrNST2A7bWn8l8MrqKbPaHd8wwPyxZkd4+fREda
	dq/ukKYsWLR/sehnHCDXHI8JjSzE/9t45PzyCDNki72I72z365xweDgTmbPNUm7Qst8s7QBqFaX
	TJzmiHS6U/kavijClh1U2nSLKD4QKVv4avgUt5uJk0P/eeZFfIE1rvDtMiAxHqy/E0V2/paL0CW
	bdvvkHqaMyitQJhZ2/wBB0LX39IbcNtDt/Sqz6TXkKgsvDsvIy/4bPK7KKAR6lP+raXZ/jZUQMx
	VMsccwbdnTyxmcPKSJlXvuJ+lbN3HeNoN+BFy2apsWzmAirbWas+NXVA7qFUE3jBNWISmogxfXW
	vAXnPE
X-Received: by 2002:a17:902:ce8f:b0:2f0:ea79:1280 with SMTP id d9443c01a7336-2f0ea791333mr85865305ad.41.1795942596421;
        Sun, 29 Nov 2026 00:56:36 -0800 (PST)
Received: from localhost.localdomain ([2601:1c2:4100:453:29cf:2f71:51d4:4a57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2091sm144767735ad.20.2026.11.29.00.56.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:56:36 -0800 (PST)
From: Jack Wallner <jackwallner@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Sriharsha Basavapatna <sriharsha.basavapatna@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH 4/8] be2net: Use ALIGN() on a DMA address
Date: Sun, 29 Nov 2026 00:56:06 -0800
Message-ID: <20261129085612.22266-5-jackwallner@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129085612.22266-1-jackwallner@gmail.com>
References: <20261129085612.22266-1-jackwallner@gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

PTR_ALIGN() is meant for pointers. be_drv_init() passes it the DMA
address of the mailbox, a dma_addr_t. That compiles because PTR_ALIGN()
casts its argument to unsigned long and back.

A later patch in this series makes PTR_ALIGN() do pointer arithmetic on
its argument so that the compiler can keep track of the object size.
With that change this line gets -Wint-to-pointer-cast and
-Wpointer-to-int-cast warnings on 32-bit kernels with a 64-bit
dma_addr_t (x86 with PAE, for example). I confirmed that with an i386
allmodconfig build.

Use ALIGN(), which works in the type of its argument. There is no change
on 64-bit kernels. On a 32-bit kernel with a 64-bit dma_addr_t the old
form would drop the upper 32 bits of the address. I have not seen that
happen and did not try to trigger it: this is a cleanup and a
prerequisite for the PTR_ALIGN() change, not a fix for a reported
problem.

Compile tested only, including i386 allmodconfig, which has a 64-bit
dma_addr_t.

The change and this changelog were written by an AI coding assistant
(Claude, run in Claude Code) at my direction. See the cover letter for
how it was used and tested.

Signed-off-by: Jack Wallner <jackwallner@gmail.com>
---
 drivers/net/ethernet/emulex/benet/be_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/emulex/benet/be_main.c b/drivers/net/ethernet/emulex/benet/be_main.c
index ac09fd3a4..b2544de63 100644
--- a/drivers/net/ethernet/emulex/benet/be_main.c
+++ b/drivers/net/ethernet/emulex/benet/be_main.c
@@ -5639,7 +5639,7 @@ static int be_drv_init(struct be_adapter *adapter)
 
 	mbox_mem_align->size = sizeof(struct be_mcc_mailbox);
 	mbox_mem_align->va = PTR_ALIGN(mbox_mem_alloc->va, 16);
-	mbox_mem_align->dma = PTR_ALIGN(mbox_mem_alloc->dma, 16);
+	mbox_mem_align->dma = ALIGN(mbox_mem_alloc->dma, 16);
 
 	rx_filter->size = sizeof(struct be_cmd_req_rx_filter);
 	rx_filter->va = dma_alloc_coherent(dev, rx_filter->size,
-- 
2.43.0

