Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625192;
	b=38ssBm+12jfeQcHhJneYF7yVSq+BhuyjuD+VV2YD8DVhEZdtr5Y59yuSx/EwgA6Sy4Ab
	 J2PO/0vIJah1KCwhBk1d6uIGDSVZ/l5WNxgaJ1oiwBf2da/RQV0xSAUDZHvT1op+elg7q
	 3LIMuPOiU025UiDR4RgL++8lAfrQdbajVlmp7mabz+nvrUZyBIDDTQVc4DBsYF1ZoKNYT
	 x+4nkHQgVyfycc5Pqz2L5jXlhk7hQpEKj7KeEx/KO2NcQMPGW5UmdVhrhlg4U3O1d7j7M
	 J8V7WKc3xLgsJbNps3z4Hovz6zxn9AxrQvNjuc+JYWGXb3uhTKQOQsGaYZKOop5XWpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aZ/tTqnwtLLiZYsMjPBHpGE4yxbfRf8R3mLCH7jqfJg=;
	b=DsC4/uZIaFEzMLtr4qqZkocFZvJwOTwBUegF0GXSJztXNbAiCdAwAuzW2W+SmN4VyG58
	 8yqB2kmr+Pgg+xbEHSCl/hU8I0IHmdOX2e4quiJqDjw4I/qHjmiIjqWnl1advvz6YuPfx
	 HhheZVNX4kjJh6a+dfOfnHHrJyH71zhcZUycpAQfIEKdUSJU8j23pppKfqhaUtmiw7NP4
	 oQb9Trasbbt9hdKdRAGL7gNZ1BK8XIkzzziRcbbPxGzaAn8U0x28HBOemsiLKSdz1DON0
	 XcQxf6Kog5VfEp2sIR9MwlwH0E8eGWO3AOPawmnYWozfGWbOzyyDOwjr/8Kyw/cokEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1fTG5OV;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F251606A33B
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 20:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F251606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1fTG5OV
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1809040f8f.3
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 12:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625189; x=1798229989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aZ/tTqnwtLLiZYsMjPBHpGE4yxbfRf8R3mLCH7jqfJg=;
        b=l1fTG5OVZk6zr7axdH31O9W0RAen7fpsB3lD2ckHwvsO5dFYXtaDWpioJ08GhkOVfJ
         YGP+voAzh7J+9S+gvHsGoIyL1bfGNbsBLPye2q9BOjTEiB/ZXQnaCVTTc6myjB0Doqp2
         Rfyw2t/gVG2p+TYeqdWqMAWaMA9AQshvN3UAUu8lXHIOxZ6XBdSga5XuDsYKRD+RyXHM
         yXicml26CGA9P8UtdhujExpX9n53AskI1yDDZInMQCK7hIzNAAQ2cFDExyKIjhGhkYM8
         WgraRjWTaqQe+g2s7x9qx57MMMOdSf33wPc7dBK/XgCp5G5V6I8djKulx6jR2YbPm/ok
         57EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625189; x=1798229989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aZ/tTqnwtLLiZYsMjPBHpGE4yxbfRf8R3mLCH7jqfJg=;
        b=pSpCmYRPCGwDk4jMWDDO2btgfIkrqZstP7HBXEbgaoFmvVR7q1vuUysHoDaGc/JLeX
         4X63WZidvVJ/2uNaHFtO5xK6OPB93NIBJIeB+DQU+BE/EF1UL2v7wK4oexSPaXtB5Atz
         xJggWnOHJJFSlg1WknT5rRnY8DuJw9BgjNinmNIGu35rAKW2NuWdhALXFgihZPBwULYd
         s5KjcDmrJY4B5O0N7Cdp9UleK8+tV4/1vYzQWkPdclMrmJ+1zzsgYFLQCYUGfuf1geN7
         q66DiKHevNJQ4NOIxPlcoTJQCM2ortpNe2aEBuBlKapU4WcrgjMC1h5lMMlBc0iyU9LV
         OteQ==
X-Forwarded-Encrypted: i=1; AL+hErEtHNlTyj0djTpYJfwvs0oCvoq3rUfbURXTm6ee1rthjQe1fN47XnLdMtvBiusEJwAOF+PevZciMtrDJTn3g7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHYyaie0ANYdmeDV+PIH6HxhnYQg54rEMGJ73t7E6f9Eq7hOf4
	rtwlOjIY+wSKqEZwJRUkGyl7AgwMxbl/YDylLIDC+X4aconCTCed26AN
X-Gm-Gg: AZFdTZc4lOaUXCLbW1plUlRpfJeT/FaGr+S6j7oVKy7dX2MR9xCiGlInjpF3jJONL+S
	ahVFoQRKqfTHnFvAvnKEpcXFQ6Yi/RBaJrqjth+6gbGQym7UN594isC4YaP8FsLaFQDa5PmotwZ
	pxdtPHyT6O5bfKzCisYSe/iSeksNzjEDAbR0Rvu/nA6gwcXVo5vm2zQUSzoR51N1VTAEdp6/uUm
	p1NwfNxec4Xz++d9GC7iI2Xpx7TXhK95x8je+VSD8GCmDhwkgwQTgDMtskOq0aSj3LLDiW0yPTP
	qsLW6B+J7Fpozu9pq6HlC+QujQJnNR9xiNooEXlaD6j41Tzpd2s6CzGqqAiH2dQzzCNYpa6khMJ
	pwtOjTTPjs/gkUhgyz7bsKwMc089NmlnBtSt5xz84bdN4dFoxuX+dZql+vSyB+vFvKlszDagY2g
	lv6aEsy+VxstClTZeiElbYsUDNqBIpNezGEg4ppiyQ/rw+9ckiRoOCcbl9DT6amjhW2SXZv9918
	HQVF2QQmVELmbDLzcXAkL0bGU/p97tPx8k5YmexV9JRtuhRdWEu0i14MrIMfjg1THu4CX/Z7BX/
	3E49Blokfq1PyaLu0Fcmjf+dhtiL/RDPDoRNXqWZ3AMmH2UP3T6doHdOfoyLb/vvRQPm1H9oUXG
	kOn0lz3FOnMtc+Rme
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr7774191f8f.9.1797625189427;
        Fri, 18 Dec 2026 12:19:49 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:49 -0800 (PST)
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
Subject: [RFC net-next v2 2/5] net: skbuff: Add typed helpers to peek and pull linear objects
Date: Fri, 18 Dec 2026 20:19:24 +0000
Message-ID: <20261218201927.1956829-3-christian.sagstetter@gmail.com>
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

Checking the size of one type and casting skb->data to another is
easy to do when the check and the cast are separate. Derive the
size and the returned pointer type from the same expression.

Use skb_pointer_if_linear() at offset zero to peek at an object.
Use skb_pull_data() to consume it and return its original address.
Both operations return NULL without moving skb->data if the object
does not fit in the linear head.

Make the linear restriction visible at the call site. Callers that
need to accept a split header can use skb_header_pointer() to read
it or pskb_may_pull() to bring it into the head.

OpenAI Codex drafted both helpers, kernel-doc and the changelog.

Suggested-by: Kees Cook <kees@kernel.org>
Link: https://github.com/KSPP/linux/issues/140
Link: https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org/
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 include/linux/skbuff.h | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7..cd2099184 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4390,6 +4390,36 @@ skb_pointer_if_linear(const struct sk_buff *skb, int offset, int len)
 	return NULL;
 }
 
+/**
+ * skb_peek_linear_obj - access a fixed-size object at the start of an skb
+ * @skb: socket buffer to inspect
+ * @obj: object type or expression, as in ``hdr = skb_peek_linear_obj(skb, *hdr)``
+ *
+ * This does not pull or copy data. Use skb_header_pointer() or
+ * pskb_may_pull() if the object can span fragments and must be accepted.
+ * As with skb->data, callers must ensure proper alignment and reload the
+ * pointer after operations that may move the data.
+ *
+ * Return: A pointer to @obj, or %NULL if it does not fit in the linear
+ * part of @skb.
+ */
+#define skb_peek_linear_obj(skb, obj) \
+	((typeof(obj) *)skb_pointer_if_linear((skb), 0, sizeof(obj)))
+
+/**
+ * skb_pull_linear_obj - pull a fixed-size object from the start of an skb
+ * @skb: socket buffer to pull from
+ * @obj: object type or expression, as in ``hdr = skb_pull_linear_obj(skb, *hdr)``
+ *
+ * Like skb_peek_linear_obj(), but advance the data pointer past the object
+ * on success. A subsequent push may overwrite the returned object.
+ *
+ * Return: A pointer to the original object, or %NULL without changing
+ * @skb if the object does not fit in the linear data.
+ */
+#define skb_pull_linear_obj(skb, obj) \
+	((typeof(obj) *)skb_pull_data((skb), sizeof(obj)))
+
 /**
  *	skb_needs_linearize - check if we need to linearize a given skb
  *			      depending on the given device features.
-- 
2.53.0

