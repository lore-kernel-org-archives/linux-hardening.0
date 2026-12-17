Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527510;
	b=X61bKav4T5MoZrwN9e/Zs1QSpgJ8zUyCVc89nrKyaehhszSWJCKZRk2/FVPWiMS2J5yK
	 AN9Wngiv6YdWsyp7ogpZzDS+fB/hWwesybrHizN7z/fJmMbrYjiFrtiaKNxiVhDaupT82
	 gJ2WabN3QpkKpHqFI8a6oSj3+qAqW4bmJ1bSt0qOUqMlvplB2ITZiw1PAQstj2zlcBJHU
	 Hq1AleYr1EUH/2CNGnNqc8dCy02HKBaAEgI+RQMuzqWxLDyThI3tJFRhQnpqNMU+ovB4Y
	 RC4Z174t+EsfcU2LZzuuSZWsakiio7RXsRUKsXwDNVe3YnKF4piHNfMfaMJpZTbgLhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9oqqwXFasI3lGFxKcEut/fkWqecL1KGfX5lKvJ+Rky8=;
	b=ZNamQkKuCfhpeKIakKw+KpjTecNQQcZpgM+ZIYBxrI1gCM+FvFqAZNMoItfxFYEL/cWP
	 bDi5D0Onc4GcMM13jqq4jZjF5SnR0Q13yniLZwrkQLWv5d9D8YLevW82WjhYgquJ4a8Ak
	 XWPTfV+7o+e/UrFUZIxvGQ55gUtmT1BxLQH/o0H6Px8AHzm22SWPlWSkTwyti42qWqzt9
	 e0YUg/oTIyODd2iEOHv91XyDZLIfbVfhnPEvkTSh33xidOf4x3lYWQNGwNgF/k0O4FqnP
	 yRAcTwEIcS61Lom8a6eyTRELe5LMC/g3hGTCQCEGO4uk/J2eP7kxtej3OMw9IyY+lyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uoJj+xDg;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C815A60A6F4B
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 17:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C815A60A6F4B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uoJj+xDg
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so8775185e9.3
        for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 09:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527508; x=1798132308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oqqwXFasI3lGFxKcEut/fkWqecL1KGfX5lKvJ+Rky8=;
        b=uoJj+xDg1SXhLJfp2HJ7X9JI1X7XR6pj9WimjS5mFVczP4pwodvIawgoEO/bUkpW3q
         IpLEQh8yLqPkCfKdj5WUkVpSTXs6lDhglVnz1WwvX+P16WhIX4aLLpeBYQ1o8SffKTPG
         Dk3A72PnLsFp15d7Pl7p/P2y7zAKNNq/4Me1oATyDdDMATRtjMQbEfaIypaaBztG1O69
         0dWhy8KcqiKtsdGREH4RoeQfAvqleU+Cp5zYF6jn7FkV4ABLGov759jxCTbi/Vp9jdJH
         rt3xMUqOJkyP0j7PQXo8CvGH/Q425b8ieI5SsQKllKPdhhCBuoHd1IasTzJ45EkIzb/1
         mxSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527508; x=1798132308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9oqqwXFasI3lGFxKcEut/fkWqecL1KGfX5lKvJ+Rky8=;
        b=DPNZg+7s9rBJKCYf9/FnE2nxAUyBCnw0fvSZdBVaK2egHNF9/L+PrYJb/m9OOloUKP
         SQaDPRv4WvPdkxMQ/j3xUcd+1Jm3lX6Lx9DM/6EVGEmtjfw32UfJnwCovmYmBXT3gBJs
         CuBopy3Og2B6KT4U9QVf3Yirkc8hM5r38S6VOa4GR+XRA0gDjRRqtUvEIu3Em+pcJLPm
         PZQ/Xg2Xt6ItlBrbTSp9GLKZN8gOS4e4oI/2jRwy4WBe/W1LA9ftBm6ppFqCiEI7Rwwj
         LScz+Jeejl4oQ85mz2fxe+YLAFq6UvbjzKZA2livitCR/2X+4jhueqBdumvy607w916q
         cJfA==
X-Forwarded-Encrypted: i=1; AL+hErESekK7VlF5vNUomsfSjTN2pQYZ2yRU7wmjoJitXH6p+pL/PU7a7bjfzsYYedegudNp021j6soXQDM7gzFHJqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO/aXbKz7WKxUEf2UKF0ncL6fzFATmNqZnf/dIWJCNeuJ3B3Ni
	6EpgXBArvFIhED+h7FdB++BMISy6kbEH6pecFe0VvGXiEBI2vhJDsRfc
X-Gm-Gg: AZFdTZecWC3LoCuk6uXzZ53MC6sv+dVb+3uEJged/bwTTRGsSsYR8jPUSNoDciHPDx+
	ppvfARIO2/aP4/HW9TNjDg0gW8rsI9XnKiXrvLICFm32DkmF7dVTMLb+Hq09Z1SoBN3nCbTA8AT
	JRuJe/pB7NAmew/sga69xKbsXnb49eanwSWd7rwVUSpzvWIfzLxFta7pfvXqX2IbVNcznS3rXM7
	oX7gVsoQ2DRuevUE6IeI/1Acw1N6WE8U7j4V+yWSOg2pnmPJIkDR2X+so8Qb1F4cB0XjVoU6302
	80TWgqmzFw/xTqHCtrO5DqNR63Qf4kOzz04VbQtJRnufr5/DOMMyo5h0c8erKQDWVK9F/YqwXob
	Z6fmTpm7t7lJ0yTAKzCUJ8vAPXmXd7bTs+czlLM7apkBzjdQLzyk+DDqxaWkepNkCMSDXqEJCYD
	zb6Rlu6iX9J5ItDlkEZjneH62ec6DVAwn0B5utAypfct+4hh565anzlD168lzNOf9xlVhddfgWN
	nJLYchg8l13yJCSBAfSKg3hXcCzQhCcxKFSxmQzZHJPLDndwFc0fdh4nY2xB0nGHj3OXpoEecMM
	MKwNPq+up3cw88Yz9v51Tx90IY9CKAtuwC3l3IwSNVWTb28f1o1cpQyRbCCNGHrloVbnavK/n5h
	96fz3TzanXbXGzUoU
X-Received: by 2002:a05:600c:4ecb:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bd9e0bf36amr47913965e9.13.1797527508173;
        Thu, 17 Dec 2026 09:11:48 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm2896567f8f.50.2026.12.17.09.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:47 -0800 (PST)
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
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next 3/3] NFC: nci: Use skb_peek_data() for notification headers
Date: Thu, 17 Dec 2026 17:11:14 +0000
Message-ID: <20261217171114.1457818-4-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
References: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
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
check skb->len and cast skb->data to the same type named in the size
check. Use skb_peek_data() to derive the size from the destination
and require the entire structure to be in the linear head.

Keep the existing -EINVAL path for short payloads. Leave the credit
notification alone because its size depends on the number of entries.

All eight NCI selftests passed with the virtual NCI driver under
User-Mode Linux, covering NCI 1.0 and 2.0.

OpenAI Codex identified these callers and drafted the changes and
commit message. No device failure was observed.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/nfc/nci/ntf.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/net/nfc/nci/ntf.c b/net/nfc/nci/ntf.c
index f5c9a8ab7..70b1d00a9 100644
--- a/net/nfc/nci/ntf.c
+++ b/net/nfc/nci/ntf.c
@@ -33,11 +33,10 @@ static int nci_core_reset_ntf_packet(struct nci_dev *ndev,
 	/* Handle NCI 2.x core reset notification */
 	const struct nci_core_reset_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_core_reset_ntf))
+	ntf = skb_peek_data(skb, *ntf);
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
+	ntf = skb_peek_data(skb, *ntf);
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
+	ntf = skb_peek_data(skb, *ntf);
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
+	nfcee_ntf = skb_peek_data(skb, *nfcee_ntf);
+	if (!nfcee_ntf)
 		return -EINVAL;
 
-	nfcee_ntf = (struct nci_nfcee_discover_ntf *)skb->data;
-
 	/* NFCForum NCI 9.2.1 HCI Network Specific Handling
 	 * If the NFCC supports the HCI Network, it SHALL return one,
 	 * and only one, NFCEE_DISCOVER_NTF with a Protocol type of
