Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625189;
	b=3Ft7jcaYcHwtj3e0tIXoL759hEpvU4jAPVsiYRhZ9PnfXGCZwql/EpMayckS84d2OrHP
	 FBzw+/xc3RZs9ghDYh4uXe/x/BpljRu6zW8sx345lNjfQCeT8CGGUG9ZjQu4B5FE9RGDD
	 nK6kzEn+mnleoGDm7wxhnbBj27bYLFb7d4jbbb39QX0mr8hNVgbZXFj1wPtemgypbtUly
	 vcWv96OG3iPTbRrp+e46n4IgArG5Wh8um2X967hvF3b4jF2pTwH4EQECyU6MLOiV6FWNR
	 OSgRMrNsPTqBrxYuLVFIv7DtWVpdHTf3LgIb8gfIWKLJjelav0ftRDukX8Du+Pk09TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nVyRsMHeb9b6lqsWdw5fvcVJOQlbARs7brTA2JLnHIo=;
	b=HCddxuOhqfR3Ie9bekGn2JkXXvnOtIVxGgRzQjx7mEDBQwdbWA6/YfIm84pyjYICKCCS
	 3W1MXof7fPUMz2KzogNJNamD7DAoOOY1lX3spm+g4sKNXr/Z6qAM06nWeuAh7pjrXSCxu
	 B2V3tOt8T0bGXd7xd/wh8/wcvIcF3GcYvC9SsKJ+QRtGORQvhvOITafRYYJB+nkvlIG9M
	 uz95AGr3btrStT5dQVzn5BR3zLO9+MwwWU3kr+h+4NYJWdsTsja3EYBXNsMDQeFYChdOP
	 Va7DxtCNiVE48tPUuBhLNLlCOpigIevvI/SWhwEL+H3LQzx/eGQy3dCLwlIXVZC6Mag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrBOIP2y;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAB6606A32F
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 20:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEAB6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrBOIP2y
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so17973325e9.1
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 12:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625187; x=1798229987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nVyRsMHeb9b6lqsWdw5fvcVJOQlbARs7brTA2JLnHIo=;
        b=YrBOIP2y5pxZ4Ag56N+Db3WP82wL4Vc1p0yh1UBPqRRsMTDyJO2v96tiudJ+jzIpEU
         el2IRpvtzeWM+zSp2kCcsG/WRYxqE8DWBmN8VuK8j5K3gdtYaPinqqxyDIaf0mjDtbOd
         lA524/Ev3aZ/U61qiNprpRv3fNjrTcUQGwUUoBsgF+L0J8drv2Sdk3xz2GFhsP+kO1Un
         P3wgDpvlbn8sZ+Sn4cVnLYFAbrKGZEntGplKnoijdPHxKnQK+/sQXirqKtS4no0lkVjm
         PctBg7ZdpQhfd/CzY6uof7Tokhfv6OPbORKkSjJ5FjSSSGe0ecbnolPrzVniCL+7ysHQ
         qbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625187; x=1798229987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVyRsMHeb9b6lqsWdw5fvcVJOQlbARs7brTA2JLnHIo=;
        b=azePLJJ6hnZbAkMPoCQbkibT0Y7U7wA07XYgLnsPkLeeeKmM2qgvLyZVZWbaE/mxMb
         fqSo4f3zjpLTEdxqwbYi1PMfabXrx+zjlzkS32OayG4APS+ugWTXmuTSZ59drLkBiXJO
         hIzoNEwk6jbEKHDfnt4Ng2EX0HytXRg8mPnT2jjiWt4n6CbshRno5dEhzJe6E8y1LqnS
         4D7ix8LSqYJRT9ug9UuZD1kf+Ox4BeOMDJehEiWedtgRT7eIFNHragZGjnQTbWFsVN/F
         su5jOPnrROw9If5YKI8gb0SkfdezW11NEGhr71QiLJ0EGtLA6e5a0WdUgyz2PgkXVJus
         gQgg==
X-Forwarded-Encrypted: i=1; AL+hErFWgCX3loZNOrvvq/YVOkoJBFQAUQZeWK0D4VjDmXHtT/iSSuEYKJ88eQ4O1MCB5SdrnMPmmIWsHWE3L8pgBAU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOjpCIl7upEmSHVblMo/dDUbsUGv3uM0YLPfoABLXONJysjkDJ
	T83B+ZOaSX/y/QHhujfJkayp56fzI685VkuwqapjwLcg4F62k6THoMzg7FgiL5FQ
X-Gm-Gg: AZFdTZdaGuyErCliBjHLRqoqyTJ1lYD9SVyNI6eSJp/0kaY0y4vNaYI+Kre894bcSZ8
	xfZKR6w2Z23DzVpgXUBqOHdYmdvo0TapBil5s4kz5JcT4Uh5OW9gnqDn3mlC7mDzhvoF4A6p1AH
	H6tzItviEGVxs7TR20dKH2M97u1IJTGL+XTXM066e0s3vxqV8CldtBnYJWZFj8P1kFYrKz7Coqs
	eRjikcMrK3vlEHTk0p+RqCjgjUDZpAz39tG/B6VNNWkc3Unt3w+ZDLbjRnmUpSj5yI6AOtQG/h+
	bfDY6pMjgTIWA+R4Tjr8WfpODRpi0KzJzgx1ftcjQjHpzFYe3fZYwWX4JZUvEb3QQNq58jvaMgD
	hM1xOPyv8cHfrSjPnoJtr3392wUjcy4mYphuzTT8CaX31+WINky3pSG5xlHX4kPboAPgljXdTLB
	HMm2OcW3EDer9qOhCk0CiMZHc0rjb9vimfhF/kbmTI1AnUc/6A4OaVsuBKOkwREWCi7u64A23Zo
	sFe/qTsZsCnwnbZ/IB8wIUh3QCp7l2prvhpskI4Y1Snv4ORDRzhC/49WAmHEWGlbYxT//3NZtui
	Rml4NgTT62Xq8W/z/E9VC1jlCqyWlDxDjLQFF7c/9zxHJ/Han0FfDUqqr9/lfhOMg1LopriinY0
	Y7pER45R0CFY91QK9q3l479cIcijrgHuL50aeCg==
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bd9e0db92bmr122518595e9.26.1797625186625;
        Fri, 18 Dec 2026 12:19:46 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:46 -0800 (PST)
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
Subject: [RFC net-next v2 1/5] net: skbuff: Check the linear length in skb_pull_data()
Date: Fri, 18 Dec 2026 20:19:23 +0000
Message-ID: <20261218201927.1956829-2-christian.sagstetter@gmail.com>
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

skb_pull_data() returns a pointer to the bytes it removes. The check
against skb->len counts bytes in fragments, but skb_pull() can only
advance the data pointer within the linear head.

Check skb_headlen() before pulling so a request that spans fragments
returns NULL and leaves the skb intact. With that check in place,
use __skb_pull() directly. The linear length is bounded by skb->len,
so there is no need to test the total length again.

This gives the typed pull in the next patch the same linear bound as
the typed peek. No failure in an existing driver has been observed.

OpenAI Codex drafted the length check, kernel-doc and changelog while
working on typed skb access for KSPP #140.

Fixes: 13244cccc2b6 ("skbuff: introduce skb_pull_data")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/core/skbuff.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 074058636..2a7576b05 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2790,19 +2790,19 @@ EXPORT_SYMBOL(skb_pull);
  *	@skb: buffer to use
  *	@len: amount of data to remove
  *
- *	This function removes data from the start of a buffer, returning
- *	the memory to the headroom. A pointer to the original data in the buffer
- *	is returned after checking if there is enough data to pull. Once the
- *	data has been pulled future pushes will overwrite the old data.
+ *	Return a pointer to the original data and move @len bytes into the
+ *	headroom. A subsequent push may overwrite the returned data.
+ *	If @len exceeds the linear data length, return %NULL without
+ *	modifying @skb.
  */
 void *skb_pull_data(struct sk_buff *skb, size_t len)
 {
 	void *data = skb->data;
 
-	if (skb->len < len)
+	if (skb_headlen(skb) < len)
 		return NULL;
 
-	skb_pull(skb, len);
+	__skb_pull(skb, len);
 
 	return data;
 }
-- 
2.53.0

