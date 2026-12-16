Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416621;
	b=CtsTg16Mlw+43A0joDmGx1dd8bgKbTPUYkGN3uwp+mX1nQ/kiVCBQnQ/A1IhE922n3IC
	 TyIZKmDv7ibmNvCabDP7VvAgadBOv0jMZtSW2jbUC0Pi/RO+Gyk2ZzISjeoW+QVUhZfb4
	 wM7GYTJV4FjAuQ41ZIDGJ7xKGr/Pd1eW33iKNywi0xnY+hRM1h2CTODdlBuaYmLGtM2W9
	 8HlfdZhlxMUhZFhPqZFBjr83iQlSYfqCUAr+EciaUyHmSjFjcDETKmuYxmsyewk8qHuTV
	 YZrTvslLgWemhiRwGrJDmhYvczm+MNw6FWy+QYwl1Zjk6+EN+HlrzPJSmkKQhHrck/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lo1/3ll9n5tHZef6Z0mEa21MDW/1/MXJ/ahhWQzcPUE=;
	b=gvtM5f6YZLOeFBu4vel3LUu15DnlS7PsbS/DnCqMKtFoxPIp/gjkjwSSbqhcM54AFZlK
	 BNk1rh3JttTnl08Fm5Cqs0VjJXPOvEsM8fEKvNWXwJcKQshNKnfplK60phTbd8nrnp+k+
	 K8GVPW8MZQ+DO0gifWGQ6v4Gcw9J3CsGlah74EsUNr1roOmPFQV+kcebbnxq11IH4Fqcy
	 GqtnJG8CGiY6TJrLodpCkrg5+W3P0H8YLDeDziFuMxS2USb4iibYTc+iALNuyVwl9buyw
	 CnubxxPcOUGZHB7yvaifFKV54jrIvdzH789zKOiC2nuvMzwA77MdDHUkP3TSdbhYXXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UY8uPeXd;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08007606A327
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 10:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08007606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UY8uPeXd
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923c287b30eso31822146d6.1
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 02:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416620; x=1798021420; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lo1/3ll9n5tHZef6Z0mEa21MDW/1/MXJ/ahhWQzcPUE=;
        b=UY8uPeXdRm9kWVDJtYleVLklnoRlQ37oRPF4jzJG+IihfDMr8h7xV+b5v5jxjDuajP
         m9XiKGdb9s9nDQSgV7ou79qET90BaTpQ1ZGwo4xmQD8QOuvbj0OenyYGmQihEdwEki8j
         Xrm4rQ6zOpXAb56HO1wnDvmvMko67S073WC8TPXMx+9kd0xRWUNuiVReYpQKjsb7Ob09
         8wJlhX+czhrU0FpIPY528vlxwJKTFAHjxh2HUVIx36mBkaouHVrnVJAk+MerrhpJdQGM
         uBaljuLT58hKGgMjLNwW3OVMj9ldHKIsA1riEsDhuUtA8NKWWVQEcr/izQCHia+sfH2u
         RxxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416620; x=1798021420;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lo1/3ll9n5tHZef6Z0mEa21MDW/1/MXJ/ahhWQzcPUE=;
        b=NirrFSNwjD7AYPSpsA0a/svT9jbnT3hKlO8Va5KquNPF59pdYZQzCw4Jfsm48Okkrd
         KYcBu6KwS9gyYjH6f3QxCoqMp1H7oE04kRjtpUQW9047ch5WWuGtoLdEvdP7quikz1d6
         tDwh0mXiDKBf9dILsgvMnL1LOi/u4FcBWogE/B0Rv6mQ4bBiiYsc6lTz8UF9F2wZJLMR
         TlSDCpgX7Kni1jgoaWM4tn0eZhFVkyU6pOjhAWwYmd2lPI4hh+b+NtWFNnV3cH0jzD4Y
         fEjTc1AHL40x6ZyA4m1Z4apiQiAjaA1GzTKgQlFy/10wV79bFZO/GoOsQZkNQdTBQIlJ
         5BrA==
X-Forwarded-Encrypted: i=1; AL+hErHT8hJrtnzaGYgRTSA7yUbZDlrjbk348xK9g2qKLuVTiIP98NYaljhmHZN8mthms54m+orLQ1IW2YD1BLnMhzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaFgPKPRakXGWK2tWJ0V3tHCO4gvs30C97sApUGBgVkaYnjv5k
	tVyblMDqZx9U8cexefJVAw9qXGOFYdFP/iGp17pSbt9j1yr7/yA/l8ngDpmKyT4YVXKxnm41LNW
	2TA==
X-Received: from qvbbp16.prod.google.com ([2002:a05:6214:7f0:b0:924:260d:e30d])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:19c3:b0:921:db29:ff0a
 with SMTP id 6a1803df08f44-92436682401mr34722676d6.13.1797416619683; Wed, 16
 Dec 2026 02:23:39 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:18 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-2-stani@google.com>
Subject: [PATCH iwl-next v2 01/14] libie: wipe copied small send buffers on release
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Daniel Zahka <daniel.zahka@gmail.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

libie_ctlq_xn_send() copies the messages that fit in LIBIE_CP_TX_COPYBREAK
bytes into a DMA buffer of their transaction, which is reused for later
messages but never cleared. The messages can hold secrets, e.g. the PSP
TX keys that idpf inserts into the SADB of the device.

Wipe the copy once the message was sent, when its send queue entry is
cleaned, and when it couldn't be sent. The transaction can be reused as
soon as that entry is cleared, see libie_ctlq_xn_pop_free(): order the
wipe before it with smp_wmb(), paired with smp_acquire__after_ctrl_dep()
after the check of the entry, so that the wipe can't overwrite the next
message on weakly ordered architectures.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/libie/controlq.c | 28 ++++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/libie/controlq.c b/drivers/net/ethernet/intel/libie/controlq.c
index 6214fc036ce5..c31d3c9e792a 100644
--- a/drivers/net/ethernet/intel/libie/controlq.c
+++ b/drivers/net/ethernet/intel/libie/controlq.c
@@ -694,9 +694,16 @@ libie_ctlq_xn_pop_free(struct libie_ctlq_xn_manager *xnm)
 		 * address is dirty in any way, reuse is already safe.
 		 */
 		if (xn->tx_msg &&
-		    data_race(xn->tx_msg->send_mem.pa) == xn->small_dma_mem.pa)
+		    /* READ_ONCE() for the control dependency below */
+		    data_race(READ_ONCE(xn->tx_msg->send_mem.pa)) ==
+		    xn->small_dma_mem.pa)
 			continue;
 
+		/* The small buffer is wiped before the message is cleared,
+		 * pairs with the smp_wmb() of libie_ctlq_xn_rel_tx_buf()
+		 */
+		smp_acquire__after_ctrl_dep();
+
 		clear_bit(free_idx, xnm->free_xns_bm);
 
 		return xn;
@@ -998,6 +1005,8 @@ int libie_ctlq_xn_process_send(struct libie_ctlq_xn_send_params *params,
 		if (!libie_ctlq_send_desc_avail(ctlq)) {
 			if (!libie_cp_can_send_onstack(buf_len))
 				libie_cp_unmap_dma_mem(dev, dma_mem);
+			else
+				memzero_explicit(dma_mem->va, buf_len);
 
 			return -EBUSY;
 		}
@@ -1132,10 +1141,21 @@ static void libie_ctlq_xn_rel_tx_buf(const void *ctx,
 {
 	const struct libie_ctlq_xn_rel_tx_ctx *rel_ctx = ctx;
 
-	if (!libie_cp_can_send_onstack(dma_mem->size)) {
-		libie_cp_unmap_dma_mem(rel_ctx->dev, dma_mem);
-		rel_ctx->rel_tx_buf(dma_mem->va);
+	/* Small messages are copied into the buffer of their transaction,
+	 * which is reused: wipe the copy, the message may hold secrets, e.g.
+	 * crypto keys
+	 */
+	if (libie_cp_can_send_onstack(dma_mem->size)) {
+		memzero_explicit(dma_mem->va, dma_mem->size);
+		/* libie_ctlq_send_clean() clears the message next, which lets
+		 * libie_ctlq_xn_pop_free() reuse the buffer
+		 */
+		smp_wmb();
+		return;
 	}
+
+	libie_cp_unmap_dma_mem(rel_ctx->dev, dma_mem);
+	rel_ctx->rel_tx_buf(dma_mem->va);
 }
 
 /**
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

