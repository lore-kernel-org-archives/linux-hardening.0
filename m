Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416622;
	b=k8cBG4cYiw74QB+WErQrBYi8xASod3isEIXkeTd0fj2JMlsrepbqlFx1JAuq3DcZe8R9
	 4SgYc/ymAIjW87eWPkf5wI66k7mifTwdSu2qk7aysDsCLcXSC10zBnDkK9Ov4ybcE5NFy
	 iNFx3v4pHZWJaTSsi6GjLTlLta6y8mtSVQGI1+c6zUb29wDDn2qNZuhq3h1855GBWSZBh
	 yR+T/1xHq/7P9nydPQI5LehyTnzlFqdMzs5yR4wyi4zD64ZJULbXfpMWbMyFv8+55w9Q6
	 L//m9+FITPh4hOrCtlucfSXzcJta9gflEWpHeQqXf+4+hm4R9cXaiF7V/F/VHc/CUHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
	b=YGnc9oc4Gis9xJHLIRyXDbfGGW/MLzSMc/AJlJtHFxBE4Eo0M1Ko5Rq04ekCvVO9yaG5
	 T6t5JgxDWLNSrkFi99PHt5wDohkm5yMDSJPCw4IZk+vkPIoa0Mvd/d6vRYBzMod0XwpXj
	 baY3BPbVkLiKdofpAkJacEWP5xiNthH+LvrdXaMFiU0naJC3p6dpwAcIIuFFhq3SgMjtD
	 U6kmqqXrce/B6fEQLlVXc0T178iBWZy4UiQJD7CJJl1S+zh54BqJrhh9mfp2cacg2D2gk
	 rOVQcs6D9+5yvOIUcArZlT4LndITM9TdH+OWhpiRXIAb97dEWLlwymKFGGwPyJMi9Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ZG1jz/RB";
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD16E606A338
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 10:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD16E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZG1jz/RB
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9243bd38af6so7703426d6.0
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 02:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416621; x=1798021421; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
        b=ZG1jz/RBusGXu7v2tVruse0g82EPLB6H7KFLtZ3Fc0qQ0krwTsi9YvZXBgiCNYlvRe
         iWpmJ1iNK/UzbrqHFAHxzPApwEokF+Qzvg3LrSctTFNq9OrnQrUpmjnsEvAJrn5E8fYA
         V8Z/FHX0zffR9cANc0RCk8Z99bF76AOwFw+nUkWb1ylaO3EHmJ6lIRJ6lxHD1W/JMjbo
         CzpCEQBymBPaltmcfslLI/+r4yjjvS0ZBE/OHc6AF/ShuI6MnervHoKcuQe+Ces1xnSM
         ckdVyLG/lBj3ENfNDAN6GFXOLK21LlxW59PSXJt84FILtKfHcn2Dhnhd0gIjhOb3MJb4
         AkLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416621; x=1798021421;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
        b=ldFm6w6FM1/ioW9cIDEqm+W5NCdZ+/qDqZ+u/2tShCqQonthwckhitO7f7KCES33oc
         OaODTNhzcrYwsblPzJIhGCYdWTkHfOBk8Qym6Q395LUa10HP/v8LAHA3uQu84u2gZQNH
         KdPLPM266k/dfzAaH/EbvLJPPEXmstPLep5HZJuj6zlM1pN/omrRhhRZ5knB3wNxdllm
         lqyTJ7EiGqb0A8xe3Sfjzam9xAYosayX7J4KM8YKKJOWJv/5/WaliXSmUY+d5CSXEFsG
         8gZJOymQ81D/NwoU8aFC/nUDRP/lkLOh1U3WPgurXeI7DMTDqhF65MgfSg2Rxjt6PVTl
         8frw==
X-Forwarded-Encrypted: i=1; AL+hErEkWBlVg7jdbALYe/EYZ++kfUkjYWQKcTr0mwMf8J6407fv1ZodX1Kzw6JcjSPPs4uTRKPUIE8ProKDHcpXHnc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEulyTRsSLmrZSSSXo9gYltMAl+t16/ningcc4rY5igYaydaMo7
	QjcUP1KHvcc2fuZj6DvzJwiN5Wrx8/dVuUdhRrQtLJClDglz/3wDu5a7tSU/7Zl5op/aNhLnMom
	eSg==
X-Received: from qvblr10.prod.google.com ([2002:a05:6214:5bca:b0:921:2874:e15d])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5782:b0:924:39bb:3887
 with SMTP id 6a1803df08f44-92439bb3c68mr22198876d6.27.1797416620458; Wed, 16
 Dec 2026 02:23:40 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:19 +0000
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
Message-ID: <20261216102331.1525250-3-stani@google.com>
Subject: [PATCH iwl-next v2 02/14] idpf: wipe mailbox send buffers on release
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

The mailbox messages are freed with kfree() once they were sent, or when
they couldn't be sent. Some messages hold secrets, e.g. the PSP TX keys
inserted into the SADB of the device. Free all of them with
kfree_sensitive() instead: the mailbox isn't a fast path.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index dac1d9fc4ab1..f11751d7b063 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -129,7 +129,7 @@ void idpf_recv_event_msg(struct libie_ctlq_ctx *ctx,
  */
 static void idpf_mb_clean(struct libie_ctlq_info *asq, bool deinit)
 {
-	libie_ctlq_xn_send_clean(asq, kfree, deinit);
+	libie_ctlq_xn_send_clean(asq, kfree_sensitive, deinit);
 }
 
 #if IS_ENABLED(CONFIG_PTP_1588_CLOCK)
@@ -218,7 +218,7 @@ int idpf_send_mb_msg(struct idpf_adapter *adapter,
 
 	if (err) {
 		if (!libie_cp_can_send_onstack(send_buf_size))
-			kfree(send_buf);
+			kfree_sensitive(send_buf);
 
 		return err;
 	}
@@ -230,7 +230,7 @@ int idpf_send_mb_msg(struct idpf_adapter *adapter,
 	xn_params->send_buf.iov_len = send_buf_size;
 	xn_params->xnm = adapter->xnm;
 	xn_params->ctlq = xn_params->ctlq ? xn_params->ctlq : adapter->asq;
-	xn_params->rel_tx_buf = kfree;
+	xn_params->rel_tx_buf = kfree_sensitive;
 	xn_params->timeout_ms = min_t(u64, xn_params->timeout_ms, timeout_ms);
 
 	idpf_mb_clean(xn_params->ctlq, false);
@@ -264,7 +264,7 @@ int idpf_send_mb_msg_kfree(struct idpf_adapter *adapter,
 	int err = idpf_send_mb_msg(adapter, xn_params, send_buf, send_buf_size);
 
 	if (libie_cp_can_send_onstack(send_buf_size))
-		kfree(send_buf);
+		kfree_sensitive(send_buf);
 
 	return err;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

