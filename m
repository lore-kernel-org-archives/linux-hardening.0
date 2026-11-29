Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942601;
	b=lhjiU3Oiad1pH4A7KSuz74Yc553WjifEJ0ive3PyJ9icUPjbPzUcyexoJu2YdrO5J7Tr
	 bCOFdONSmX+PmEqkUaxsRLHWjcWo3K4acJ2rkSyzejFzZK1IAjaFm5mYRrbNBDhFABt56
	 ym3Mj86yYFNOn6Ce4x2NF8v8nQQYIOlsiK8P/+/jKZYMtJUCV6yonBNFkXeqplBOHlPdt
	 J2Mvn6mpMdzP5xyCeQZU6gbF+C+6Tqx805gfTqXoHl6YXaKJ/ChJSirP9AbV6+NWGN2ok
	 cq36RxMq5UX/dVvaRUFdCOjOTERg2F3kSADz9Poev85hzV+tSLETSAgorGykoo5pTew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r189/xtudAnPcCf1aQrsjXgBOLwpJxmS0KHEPXUpSI4=;
	b=2Au/+JzwMH3EDm1THqlS8zbY3xobokblh4jdRs+Zi8a/yl+LajZT2Jb6PrpXhAIeyNAY
	 kH/ZpEnQNdE5lBOQCdle45FcAR/clNAtuFTEcR6ndZ8oKrP2c8/1eqGm6U5aUEnDaiuiG
	 nBucajl2KYbyAjJMLEtooWsLhR0mA/F5sqkzkT+b9TYhZOTIC3Igk4tcFBQ+wDzRcWfYd
	 xFDSh5XaFumNj+7L88sXgv5LXLoatGHKYadlo7CWYwF15yyS3SCEweb9T+AejLOn3fyo7
	 GHKoEiKfn2xD0QS3HeCMi4RSuAXtRH1N6owbmfl51+isrcnPU2oQVru0IeJ/xx/jvhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cODvGYgN;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25CD606A6A9
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 08:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E25CD606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cODvGYgN
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f037bc348dso74440355ad.0
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 00:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942600; x=1796547400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r189/xtudAnPcCf1aQrsjXgBOLwpJxmS0KHEPXUpSI4=;
        b=cODvGYgNj6wFqBY3Dy/ol6jmQ9KoLXgwOsxjgWU3xbmsJDVBAe/Jeicn/XdNx7tMvu
         pwn6iRWD4jXV1/GaMo4NvivAbGgvoPt7RdtUEWr6jEInWSePlTpePjL7NuXc8bsi9SKq
         uzIrHdh9ybP88RQKUQgSoLULARL0nQ7LzdESEn9Vkyp8wKGTrYZfsnLPTmcpCpThyopL
         HYdY1aBsn0no6d8hdSVoN0RGCabEQp+z7NyeULVYR6uSkI1D65QEdsocwBLL9eSAo4c4
         5jFqZsryiCVcO83GLL9or60KVvZ8e5604sfgCRwcneuoH2ciwYRh8o8/WOEsNATzBb+H
         z1FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942600; x=1796547400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r189/xtudAnPcCf1aQrsjXgBOLwpJxmS0KHEPXUpSI4=;
        b=zQ9G4wci54YGuFyOru6eEdiGO9L451kBg2WavEmwkLc2WRK0q8zBsOjklgiEGvFBz4
         0Cf6GRX9f2LZ3KCCVQlj1lnnUpuUP0i+4Q/7rpC7/SkVTCbcjbN5+//XgI/LQnNKqoiK
         1gyLzjInkIez76MnKj0lY3vvLMUk6hxqEOiSbdzvbfFtQftCxzgxDGtDvOCXMI86Aytf
         iVvcQ6SPgjD9hAFScC2+MNvnWU0ALo8vfKD74XD1JjuMBL5+j4EhBEwTzE3CsHIIskWs
         qSCQQVgXedKQP8BasZVUuUJBypuUPi1aE5xSc1ok0fqFrojHgusYFuXhYkxm7QvkiXVu
         Gx9w==
X-Gm-Message-State: APuU4Z8IPH3SugXCllbS6+CHi36iCO6vDGTI1qKlHZhF4biay+Sa4NEH
	aFD3jum6pJ5/ynvocL9/NWiquc6rBxVQki2Th+4uOu1LNmFD36+STbzZ
X-Gm-Gg: AZFdTZerwsjKow65aEQksPrXWbJR7+rqVhl4doxDoRmayt30F0esfSzYX6gaX1bqNNm
	S48OZhFBBgaZwbsxGZvPqKJVwakIqYszJHDSUm4dKoBPdkKdV97C10M3Zr1IGqyAYZfnH3N5rye
	Uk6nKcJigNZEDgdulFCqmKO7XBZbXQrImlgjf8Kfv6dcluCCXyxxWgV4ss6yUMGSYr8RxCA4LuX
	siQWFpBomrBEPSpEUVjSFVJfIYijtV2yfwXbHXPYkceyogDkBvv3WZi8WD7Yj0U3g+TD2NdP9oQ
	KLneAqF91WqDuESD5RLy15CJNH1Uli2oFfg1oru8emCLRtaz81GtYmkyn66aaOn+C/MD+vblgMf
	tWnJnoBSnAS/f3TV/aobVpPT1LUNMgMS0a1MaBx8LASin24pXh8lFz7UYbeJB2gQTr0t9jVV1Oj
	Qbcvc32f4wRj78xr2Sr3JClE/UZftdfplJjW9LHS+prOcCAcOqAk3P6FWp2pAgEduQEEMHxNBQW
	+Y6y5LTWnbrr9SF2KaJRrtcXruzi50bh7GpM0eTcgofp6HNwGSFMCmA5iMkOgyBWnaBiZbs6dUH
	JsZy6NeVNQaffOW6aKymlwVorqcxyyBKbiAAL5ksDKxu/GlWy4yRfbV/Sqo9SQhafdNgDGl8oAi
	eeyygixoJId6uWstCLjgROoR6u1zn+AqbnLtHJf1bBDz2tw3yRE/oX0FMgd+SUvrZgf7yCGSGhI
	fd7gkb
X-Received: by 2002:a17:902:d4c2:b0:2f0:8799:415f with SMTP id d9443c01a7336-2f087995606mr250011155ad.44.1795942600273;
        Sun, 29 Nov 2026 00:56:40 -0800 (PST)
Received: from localhost.localdomain ([2601:1c2:4100:453:29cf:2f71:51d4:4a57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2091sm144767735ad.20.2026.11.29.00.56.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:56:39 -0800 (PST)
From: Jack Wallner <jackwallner@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ketan Mukadam <ketan.mukadam@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 6/8] scsi: be2iscsi: Use ALIGN() on a DMA address
Date: Sun, 29 Nov 2026 00:56:08 -0800
Message-ID: <20261129085612.22266-7-jackwallner@gmail.com>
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

PTR_ALIGN() is meant for pointers. be_ctrl_init() passes it the DMA
address of the mailbox, a dma_addr_t. That compiles because PTR_ALIGN()
casts its argument to unsigned long and back.

A later patch in this series makes PTR_ALIGN() do pointer arithmetic on
its argument so that the compiler can keep track of the object size.
With that change this line gets -Wint-to-pointer-cast and
-Wpointer-to-int-cast warnings on 32-bit kernels with a 64-bit
dma_addr_t (x86 with PAE, for example).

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
 drivers/scsi/be2iscsi/be_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
index cadcaefaa..4e1387a39 100644
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -561,7 +561,7 @@ static int be_ctrl_init(struct beiscsi_hba *phba, struct pci_dev *pdev)
 
 	mbox_mem_align->size = sizeof(struct be_mcc_mailbox);
 	mbox_mem_align->va = PTR_ALIGN(mbox_mem_alloc->va, 16);
-	mbox_mem_align->dma = PTR_ALIGN(mbox_mem_alloc->dma, 16);
+	mbox_mem_align->dma = ALIGN(mbox_mem_alloc->dma, 16);
 	memset(mbox_mem_align->va, 0, sizeof(struct be_mcc_mailbox));
 	mutex_init(&ctrl->mbox_lock);
 	spin_lock_init(&phba->ctrl.mcc_lock);
-- 
2.43.0

