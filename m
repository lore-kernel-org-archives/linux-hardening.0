Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527504;
	b=MhwpEVrC7wTj4oYkYB8du8rUXdxiGUp90LLU/6q1fQUs09gsxZm7yCWmRK2RzVCXgwmm
	 CsYI9mUm1ovqVaMYfGt3RD42l541zWAXFtMgk6MF0tWijZ18kB6eI4bsAItD7NtZcOb0y
	 ZX/wvC1PATXrKo0XaUvHgfJBV7JTRSlAUIpgRHJPrGW54+S+2bafxiQHffaUpnfF/ymjA
	 4BC4DKfdR97U9dQ92D1gr1Gx2vGrlyztm2OChOCSHwmFZx4Tx5Rdxa9uPzGNv63vfdCK/
	 FYy+ZkkVB0AXNNFD8lP8Mt8cRK+UY4SzZT/sqnVTPnEqW1ZjV9Li3z5VXgHte+yzCqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VgeCWe6I+gyvfrPXaJKOzteo3sjtOgODMCRWdnTKc3o=;
	b=aUnQ8uY5mTQAqU0LKiZ7lv2Lk5MiYtQptywdBCtv2KRAMhjjZYkRmxVDkbakApvr/0vk
	 zE7iaVHESSwxoQHdbKn7w8xwq8mL2rySdq/Ek5v1wWwD+JuA1aULIanynyfY78st9TKub
	 EXECr6Quomgh+xW6im8QvauYjJskqEFkLcVu5ctflmksRW8PI9FscopOzQz4SszsYI1nU
	 BOhwVd1mIrtO4A4U2cg6BZCHKvCYd12BA41Q/2xf8LuDHCXHkAkxO+nOD2JsSq0lqwGQS
	 8aiWjO6j6L7NuAwR2UIRUBErVv2xDjpt4fIKdpqYnvs4aLG/Ir8X1kRFIQUGliB6C0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JV3BAMEu;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A47A60A3823
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 17:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A47A60A3823
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JV3BAMEu
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso9735405e9.3
        for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 09:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527502; x=1798132302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgeCWe6I+gyvfrPXaJKOzteo3sjtOgODMCRWdnTKc3o=;
        b=JV3BAMEuzxkSu4x2y7t466apGZd7yb7hHQh4+1TAfmIfhQ+MvPVzOyjlgtfNLfhrvj
         DoUBdKwt25UIu1/BQOE/moN5sfVWRREckYBo30Q9xCJbsAFyOr3mIsFqi6bkVpVtfMdt
         Ns9doqr1SV0i7UPmUd9+Rds9TQWu7TREpgz6fSz4O4nOj5PIVnr9ZEyFvH1C2PTfiGIv
         6EcUx4ktMTsZhw1pkwkPH5+ghK5CNi3dmGd2B+OuG3Id0gKqNngbj6LDzOLIPYhUypPT
         kBo7mt3u1VQgPvwzE6YycuKTfA3iI1yzBMx8AGyKrUcbozEy/mlSr+UwTOp02JmEfKdB
         X+7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527502; x=1798132302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VgeCWe6I+gyvfrPXaJKOzteo3sjtOgODMCRWdnTKc3o=;
        b=gGtAJO1I/vopgh4B0OFOSc0J8boPhJQVub/LR1MTC/8PQPqo5YWMGemBFW3RK0Clq4
         qsQ8MeiiwZE3hYp7lV4/GAT20AvvXma4ovdxUVWZNculVV5fL5MEetZlkX892H6kbmoM
         Ik5rZq4/+89Z7QBPLE7EGRDWbbdXAv5AGNyRca6zZKoynze1dgGODs5ezBdj/b/IJLWW
         aRlmi/QH/UfolzTCXOLTq5iEk/UcFGmxNw/M6eCGwyecmL5BtiEp2ulzII2s9hICVgAQ
         KMclpcFiq3156p9Segq1l6KX6bb08O8zIGLCbUAB0d/qRNV3r6ynXn65Zjd7sDrD7Hkr
         Zzyg==
X-Forwarded-Encrypted: i=1; AL+hErFVgTljDUL1xrGwzutMtRlPINbk2bQvqlXxTKV6mjtgAK6TA62hozWOzplfve1Rug/Zkn2EyIw5kHHgjpnGXNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxsJGEwl5zmujmGxVyLFzZONdTrKuOFlaM7nIRx70S9yr0RMZd
	lsdhObS8SFwD7GKa1t4bVPm+adKRJJHXdbQDflJLUSGgO8C3GEM6rQBv
X-Gm-Gg: AZFdTZex38ggMk2ctwL2Gcq4wNUQw1rZa1hTitk+i9R1Nviu0mrJ6T0vxVWU5UAlYTl
	ODn48IH/i+fBRwSwqehBzFEbua66gcXX8qp+2L4KgrPgwDnueQuRyMnqgG/ebLQLFzfx80rWcJ2
	chYvXcDRvUxIpxJltwCMFycETKLcr2wjyoOj+0VDv4+Jw/vYJ5oSW4XFsWCkRI4zKAi3o6bAicg
	NLHKN+uPV2wNaZn9AhKfxjeWBvDfRbTyo+XzTsygTYzX+vW+tSW1ltyyuYxwMKcPjxR9DRK/+73
	8dHvjzjEofm1pFb6zO8n8nrPSDAky5TiY4UoIgUOxhSMGXAz4gYqGp/xA1fz1FvWe47QgutEfsY
	o5we5NH5tLfkFppILgXmw6w/1stGeFMCDWjT5wKou6DaqFD1q5TvkvBpj9+XRVJ2lnpn3/v06rp
	SL874fE5m4b++4Cd8gid6CoIiH+GtpKUiFm3KJnNaNmYTigszei9JgM8NeXEMDjyatkGapd5WHl
	Cm5wUg2Vy/iVBI2oVpIobxoRDWEsVO8AxhkzySxDdu5x1wH4bHj3amND1mOKvPFdUZ1JbDIxP4v
	rB8Sv2LWI5XiCoQKX5MoWpyibVmjPsu03iGcsgkujiJS1e2wJVHJA0pAuTluaNpjCT/F40CsVxX
	FGDoJvnvN1nrzRtAKQF4XNYfWvPoJeWgqV4LJcQ==
X-Received: by 2002:a05:600c:8283:b0:4bd:867b:6955 with SMTP id 5b1f17b1804b1-4bd9e0cc2b5mr48694765e9.24.1797527502172;
        Thu, 17 Dec 2026 09:11:42 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm2896567f8f.50.2026.12.17.09.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:41 -0800 (PST)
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
Subject: [RFC net-next 1/3] net: skbuff: Add skb_peek_data() for typed access to linear data
Date: Thu, 17 Dec 2026 17:11:12 +0000
Message-ID: <20261217171114.1457818-2-christian.sagstetter@gmail.com>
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

Casting skb->data to a header pointer leaves callers to check the
length separately. A check against skb->len includes fragments, even
though the pointer only gives direct access to the linear data.

Wrap skb_pointer_if_linear() at offset zero. With
hdr = skb_peek_data(skb, *hdr), the size and return type both follow
the declaration of hdr. Callers can reject a short or split header
without copying data or changing the skb.

OpenAI Codex drafted the helper, kernel-doc and commit message.

Suggested-by: Kees Cook <kees@kernel.org>
Link: https://github.com/KSPP/linux/issues/140
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 include/linux/skbuff.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7..704f62a72 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4390,6 +4390,21 @@ skb_pointer_if_linear(const struct sk_buff *skb, int offset, int len)
 	return NULL;
 }
 
+/**
+ * skb_peek_data - access a fixed-size object at the start of packet data
+ * @skb: socket buffer to inspect
+ * @obj: object type or expression, as in ``hdr = skb_peek_data(skb, *hdr)``
+ *
+ * This does not pull or copy data. As with skb->data, callers must ensure
+ * proper alignment and reload the pointer after operations that may move
+ * the data.
+ *
+ * Return: A pointer to @obj, or %NULL if it does not fit in the linear
+ * part of @skb.
+ */
+#define skb_peek_data(skb, obj) \
+	((typeof(obj) *)skb_pointer_if_linear((skb), 0, sizeof(obj)))
+
 /**
  *	skb_needs_linearize - check if we need to linearize a given skb
  *			      depending on the given device features.
