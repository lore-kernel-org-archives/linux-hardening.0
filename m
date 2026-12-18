Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625199;
	b=fjWmt6o/2W6Iu9PSdheMPfEkfzYfBSAw3ASQZH13HqK5QUT29ulqJUwek0vMLPe/8ml2
	 iq2mjyuRjcGwOBmt9af7DdXEnka91sf2wQVsu80GiwUw3ybT/oif4UIv0jbSEVAwcDxcp
	 43Ey3BPBJJwz7IH8zLKUQyanm+tv46/+e+51EJ65bE+AdJVR9Z/4mpw30+3IwDcNMeFrV
	 BMpXuP4TvcuG1BX4UdZzpGq40/C74PfUa4SL0653FtIDbDuuWCNVJhfRoMrm4UJtr6e7m
	 LuHKkIJVASuLxF3044ifw0mcNwfJ8gQaqEunArwVTPtwpjoGSOMdsWwlLvH584SMB7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yVqgBcvxV3qUCXv5ffL/lnA3FusgxACgOmPbXtvKoiI=;
	b=P8wxcS8A8RWeT+heO26y/m1mzt/fwoaawJthGJsz1UW2BKHsPP5wBEwVnKrc9/OjDVv8
	 Vh5mw8tfWNCIKk6R9LPU29DnXjLnjn70Xi9BDQnxiEs7/oui2Iy/msJfwcM4kbKIF9OOX
	 DqqT8vyaGqH1kKbF/BhYRBdaDVCjYq4sCM3ikjPqCVwlD61jzdYR9pimnVZMco9EDA/ve
	 YueL/udTiOrAmYe9P9pZRe7xpVDEFrRrj8RVZBaoQWPYhqDKoqENIpONoT/tccmEAg4CX
	 wjOHSyee8TQVlcTxya5o2DFQ1hr5G/cun8mbQXf6MFN68C4DQqfGFIgSS8gmKXI0n5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlatO5BH;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC50B606A32F
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 20:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC50B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlatO5BH
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1640887f8f.0
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 12:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625197; x=1798229997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVqgBcvxV3qUCXv5ffL/lnA3FusgxACgOmPbXtvKoiI=;
        b=TlatO5BHT02KtHCCzEmP1NCToHVFZ3Oc87DhDMr8VVzS874qs18OkCzq/jK+U+DnoY
         osGjFrsDGLZDPbCRiUL9rNOpSP26OFlWOin/6v/8jL1ppAHMjmVfCchNsZrbyRIANSah
         wFIAlmIb15en62Psw1ITQBCedAeaDvN46/dAfispMZWGLW6sPKdKEJfLr1zvRikHJECO
         ficaz+eNzV8axTvNtr/CL6y7ke4F/OQgE+DBr9R5utR1wayFjr+Aede22U1ywzfL0ydv
         MWJ7JI+9/mUYJacO5SeQqcN2+R4RaPo1Lq6VnWZ4zh0n66PasO12aaqZe2PiWjyKpWfW
         FQPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625197; x=1798229997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yVqgBcvxV3qUCXv5ffL/lnA3FusgxACgOmPbXtvKoiI=;
        b=iydx4ZPnZbPS0Or3ME6ipDq0FFaloP5jr6xZkdrUwEyykS88xNEWQVuvZXovf5Zsq0
         iYawinu4j3BauXFbmAa3SNWik7fsN7SmOQGgGnFuvfl7nPNEueEbkAOJ/6fSzYqAcin6
         4lOcIHijPWNXH+Z84zH8LSyqDjqYPC4vfuyfkG0gCXb56NobthjDDhjpN4jBWX9Z9+8Y
         i/hptCpLRIV1YhJT3JL/RCjRUSNpNVdAczJ13lbZNz/FY82p3ox+dDN7M/TU297Nhoyc
         qyWVyfvLiD/bYQdfMsaLOisPo/0ySZOT39sqmrQguLjhMdHBn9MbiIMYOq0YBHAg3ZeO
         6SUg==
X-Forwarded-Encrypted: i=1; AL+hErFT5vsIGyUDYHpKO1fokgzKZSEkxLp8Chjh4M56fWNwDR6vhAdEw07HkDlLXR8ZpnsFXXUes61RY0LEU5jzqAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFuCPx66p4fD57tSIYbp1ijpOw811nxHwtq4AxTWZsa2QuY1FG
	3EDv/nRRI9FZlRUEtrl6ZeVIQqgfbrRB9g/Y0hmt6UBQFUVhgXy3DyQI
X-Gm-Gg: AZFdTZdEnnX6NmERvSrlIkQcIYaKQGSO7EDtFVrbImyqQbqvU49O6fe4T+j5iEK2ECk
	i/qUpaTDFBnT4FMlv8yFx42WyXTySv7l7NitIl2EeRVvtpjg39aE/1FHIropZaL2hIyKiUojsgx
	lDdJlaGhiQR2MOOcMOkdu8fO9XGQsVAyDIIaUw/52gAg1hcQNPwQJoSxhHfpfkN56eXgeGAHTby
	Yd5JWwhcaApCR+Ihasp+tcMjk/S2tgykMyy0bQ4IhEixmSnYxhN3iwqUZSVutt9Tp73a09fzgl4
	JZOewGZKeuccQ5V4Qv3tz2VuKtLK3MSvSIkrQ+9pjTQ3vHvyV5JsX/OH2cTU+mlD8GiK0k1TUbt
	GhoSZd/EvFyUEwLXU8Uc+VSytujrKu5hUj/OdewbyNDQjSNw0c/2E/l1Hv4lX8nEfvTZ+SR3HSn
	nllZBFjdGLHTkzv0naktyqwNDflHY6NWoN0gOhYDST2O7TeXKIVKG7Nw2q6G1BDg1el2saULdPJ
	AG0EgqIzIXxJE7TxfsUXc3UWVY8rIWUJj6DLYe0jWV6T/xjqInwWI/nA/nkBBqETOVEFHY8qOrv
	L4dVMWSneNVj2clFJL4HWcPzQZkfzY5GZsUOm1grXKm0X8i0ND1e4mYjay+n5yrr++xQ1MLXoHv
	/Dxo36JVm+y1XB/bz
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr121096855e9.9.1797625197260;
        Fri, 18 Dec 2026 12:19:57 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:56 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next v2 4/5] NFC: nci: Use skb_peek_linear_obj() for notification headers
Date: Fri, 18 Dec 2026 20:19:26 +0000
Message-ID: <20261218201927.1956829-5-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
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

After stripping the NCI control header, four notification handlers
check skb->len and cast skb->data to the type named in the check.
Use skb_peek_linear_obj() to derive the size from the destination
and require the entire structure to be in the linear head.

Keep the existing -EINVAL path for short payloads. Leave the credit
notification alone because its size depends on the number of entries.

OpenAI Codex identified these callers and drafted the changes and
changelog for KSPP #140.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/nfc/nci/ntf.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/net/nfc/nci/ntf.c b/net/nfc/nci/ntf.c
index f5c9a8ab7..c16eb7907 100644
--- a/net/nfc/nci/ntf.c
+++ b/net/nfc/nci/ntf.c
@@ -33,11 +33,10 @@ static int nci_core_reset_ntf_packet(struct nci_dev *ndev,
 	/* Handle NCI 2.x core reset notification */
 	const struct nci_core_reset_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_core_reset_ntf))
+	ntf = skb_peek_linear_obj(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_core_reset_ntf *)skb->data;
-
 	ndev->nci_ver = ntf->nci_ver;
 	pr_debug("nci_ver 0x%x, config_status 0x%x\n",
 		 ntf->nci_ver, ntf->config_status);
@@ -123,11 +122,10 @@ static int nci_core_conn_intf_error_ntf_packet(struct nci_dev *ndev,
 {
 	struct nci_core_intf_error_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_core_intf_error_ntf))
+	ntf = skb_peek_linear_obj(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_core_intf_error_ntf *)skb->data;
-
 	ntf->conn_id = nci_conn_id(&ntf->conn_id);
 
 	pr_debug("status 0x%x, conn_id %d\n", ntf->status, ntf->conn_id);
@@ -918,11 +916,10 @@ static int nci_rf_deactivate_ntf_packet(struct nci_dev *ndev,
 	const struct nci_conn_info *conn_info;
 	const struct nci_rf_deactivate_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_rf_deactivate_ntf))
+	ntf = skb_peek_linear_obj(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_rf_deactivate_ntf *)skb->data;
-
 	pr_debug("entry, type 0x%x, reason 0x%x\n", ntf->type, ntf->reason);
 
 	conn_info = ndev->rf_conn_info;
@@ -969,11 +966,10 @@ static int nci_nfcee_discover_ntf_packet(struct nci_dev *ndev,
 	u8 status = NCI_STATUS_OK;
 	const struct nci_nfcee_discover_ntf *nfcee_ntf;
 
-	if (skb->len < sizeof(struct nci_nfcee_discover_ntf))
+	nfcee_ntf = skb_peek_linear_obj(skb, *nfcee_ntf);
+	if (!nfcee_ntf)
 		return -EINVAL;
 
-	nfcee_ntf = (struct nci_nfcee_discover_ntf *)skb->data;
-
 	/* NFCForum NCI 9.2.1 HCI Network Specific Handling
 	 * If the NFCC supports the HCI Network, it SHALL return one,
 	 * and only one, NFCEE_DISCOVER_NTF with a Protocol type of
-- 
2.53.0

