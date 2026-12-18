Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625206;
	b=g9rQ+Y8mYBRlfOG9oflGIDjC2eL3zz18dpM8ZRAjjLhmbKvQ1ti2RlMtc9BvlfnKAc8h
	 OygJ+5ETlIX86lV1ckMx/Eu67axZP0ML3xUQZx+Od7GuMNN9JXyu2PO1/WIxSbs+U5PFn
	 v8MtetdEjJMLI1KOLSvoDtC1fp/6aWsbbp/60gjvDctYRiL+n1iHhH45BZQDT3PW6rPPk
	 +DiQQbs9bgw2bkwveQUP+gJVZYdXQ1pxU2xuiYfoAGAMX9UmiWsACpxwJBoO1/UcJNpa8
	 FbeQB8VDxxQpUqrbDRPOS3vO+ZZIAavt1T169JjkArMDybGOH9Y1GPNWLPcy9WahJ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nv7ZQNBK3Xm4vivkz7tbIr1WSSAKBmftSmlsTG1CuW0=;
	b=1YmwbM5As0NS25jXYurdBTYllRUj4C3dHUL9815U6UdNRf9qMaHSddNUR1p4xlINTB+I
	 DLjWwvRi/Diz6Kjd8Lx0CnDygmcbkFbMaw95J0odOqIpZtvolm91xQcm7Od5HLgWTmba5
	 roLwI/HEFAVKSbrXE/ekJRymsZOcP0CLkv0tbkE9GCAjrRSvvVqJsos/NpZR+KQ6gcCMf
	 l6uTcQ/UKvQ1zdx6sARBfw0WodL3KVkSQfABKaaCj8Wzs+JxfC3CjTY1IIRVcxZCUmx3h
	 aM5eaEavPbzL4p+xiJ5BP7QR6jcaevR6a0vPo5sLftUtaB6ppFbP2/9eR5vuZb9BcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAY6fE8c;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E28D606A331
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 20:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E28D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAY6fE8c
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so787097f8f.3
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 12:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625205; x=1798230005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nv7ZQNBK3Xm4vivkz7tbIr1WSSAKBmftSmlsTG1CuW0=;
        b=oAY6fE8cBqZE4LCF73X9WWThy0S0rB78pUiRe/esh7S6UDI6FBidzYqOFJKX2/qmBi
         QjiyCUj0GMCO1CsnShy9MM0ieu6RGUtL36PrRtV0/rw8G3FGecyJi9+KfPVVbbf1cqbx
         QkCxJJBbMMUvjlnS82YJW+dIXC8laUcyrbIWrsqrNFOZqp1Y7fP/s26VRt16d7N6MwQv
         FHzvey3YX1ZOY4DG28Pq5pIRGbGOg20YBF0kW/pbCgHfA+L5OKVJ2HJZ42o8w8u2dezV
         4brygTZLYeTDEDY11ncUHLiJ9yAXo7YWQod095fmhGETUpZ08N1b4WfVW0XoklekqTro
         bTaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625205; x=1798230005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nv7ZQNBK3Xm4vivkz7tbIr1WSSAKBmftSmlsTG1CuW0=;
        b=VkmWoGL/RCtKfUPdHdTwM1h/m/Dj52eVLuZYalrXg1IY2AnDYPJBA+h1VBS4B6dNMl
         Ib3ql7+/y6DxZ7oDVe39z3X0QB+Cpz+S5i6lTsN/hj036gPUmVceEgAHhuCETpipUH37
         CnXNTvuJTyYQKjV8IZED7kcta0Q4Y4e29qZmoIpMVfjQjhtAafwFP9yk8SNy6H9nDxqK
         7oVJiNMY8GSGl2q+zE3qLh8uiGX9aNYt6mOyDJV4kgboFzReBLsFoGW5U8mN2r+8Rf7k
         hv/v2vspzTddPippv0kD4s2Vucg9LXNEnOLFh6TjTqJiYovyTbfJATYTauHgJIk3nn4o
         ZmXw==
X-Forwarded-Encrypted: i=1; AL+hErGM/GD6tKslBCSdbiGuy3fCfR4XQDK27MQGrW8aiKCKL4eOQn/BLmM/n+i69opJ4LmDYrvBuBl7tquM2hzVzwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkgacGqA1i3ANt1/cyOu+rH01VNMRIcPlHN8demAZ24nuy7W/c
	QUEiOLJsIxrOGCNcT89B/DXo9/706YS1DgmN0pzbGYApC4sWbPzOCXjE
X-Gm-Gg: AZFdTZcIzdty7Rne23HLeXU0OvCj5pwJwJdsux01p/xdilEXYGRlU9Kj10p3Z653ox7
	9UYxTFa4E5YWgxj0QXSal+VwJ5XDwKM6JUOH5X2g0x5WpmJzX3/NuVr/ZrJbvw9o3SZ357sZpHB
	Nd8pAVHluITtZHDsBUU+3zXxftxjC3XAJIiErR1T8EmmdwvC6q9W6vCrtw47m4GKo/Vhyy5+N5C
	Wl+wFqWsTVYvpNv/mKCcE6AgPgbKQ8zdyKsFOvamHGUiFwWLWxZwMRWUwJ79SmbgX8aEwXcow1I
	IHifCst860C6HEdoVyh6mcfvpcllBZ7Ql02q8mxNVZP261nOsOhjkytDhqirUZsvqfhCIgcu0Ok
	QR4fFfTuwFF0StomLMJwDm04C9znGzPJFjbNid+O5eWQl66MuFiWyZbrviczPTwrOksSi4CvpDV
	zjVF4ALMC9fgQYM/0VBtDdTJVBvfrDJRPJnK8McN6vnJNXGjoihIvz9Hsmud4tKJaXGdGAaqBQ1
	Iy7qgeEEtC875TxMNwT+XfXuS0yYU13ej0O2INQGLfqiDndaKvVNpBV9JmGhr/x4bqTAQ0dn++N
	y0OlrYjS4Y20maysSm60Bm+grK1u4zBGT4o1Heq1AK42Omy1ys8keOjKpjade4msu+20Q1H86nP
	htCVYzNbu9NZH18gY
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr12203232f8f.30.1797625204491;
        Fri, 18 Dec 2026 12:20:04 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:20:04 -0800 (PST)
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
Subject: [RFC net-next v2 5/5] Bluetooth: hci_core: Use skb_pull_linear_obj() for data headers
Date: Fri, 18 Dec 2026 20:19:27 +0000
Message-ID: <20261218201927.1956829-6-christian.sagstetter@gmail.com>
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

The ACL, SCO and ISO receive handlers all pass sizeof(*hdr) to
skb_pull_data() and assign the result to hdr. Use the typed helper
to couple the size of the pull to the type of the returned pointer.
Keep the existing handling of short packets in each path.

OpenAI Codex selected these three Bluetooth callers and drafted the
changes and changelog.

Suggested-by: Kees Cook <kees@kernel.org>
Link: https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org/
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/bluetooth/hci_core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9a..3c5516fdd 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -4086,7 +4086,7 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_linear_obj(skb, *hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ACL packet too small");
 		kfree_skb(skb);
@@ -4118,7 +4118,7 @@ static void hci_scodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_linear_obj(skb, *hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "SCO packet too small");
 		kfree_skb(skb);
@@ -4151,7 +4151,7 @@ static void hci_isodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_linear_obj(skb, *hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ISO packet too small");
 		kfree_skb(skb);
-- 
2.53.0

