Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625183;
	b=SwnU6h6Bt3jMXjAo7WG2UEbGF3DgHlZUilH1FuS5dXHbRphx4D/7WCSPo7NhSuot2sBr
	 DGgPbf7qL0LEVcQK2dwKDNhyfA2qyvjN7vm5HFQcSMw4S5OhSMy7QEvE5hd3Q2R9ANQEN
	 dPHZ4BDOT+vlrZjEc+TcAvHYYPaWFcJDTs+RHe7pDWI4IIh/j6RvxBXJa1zTPmI+MBc9a
	 hBJFBgdQLvloGD213aKXfgxBw0++14T1F9SJy4JOMG4MMBE5G8Bwx/5+Vg6rhUXfGtRha
	 uEkCNOseGltMvR1GZPifWdrEjM/uSdWJMIP166IPvbvgagkwMJK6XXS9eQb2tdkS9fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gkNym9lgjmATcelQgpKIwz8fhsr6ghKdadWBLS3n9Nc=;
	b=OMsijBSVFHye54wZcgOxDNHF2a/Lp4bt3+TWcZrIqYnZ1yGfuXkQyEwNIjTBg+SyH5LP
	 IvWl4KUS0OlY7jidGsdQN2T7JDl0JcXHmxsO77hR0+ZL1jkdchznXKVgPPoS7Drk+st59
	 XwgjbnpegLbPL46JkXFz64VLUJ3joWEWdrhRLXgvtkE4MI5e6FPqlqza9zJXkeMX2Ajwg
	 quVB7CU3xuW517Lru1UXUFWzjpcz8Q8i9OGzQSXcOdrvAQsfiI8GEqn31jm0qVH/5sX8t
	 Ozx23cdefsLV3Lq9cLIEYO5yXs2UTBSbBeI3YPvqhDYKp3ZgvdkTIxWD9ENCPLU4Vpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKgiNCZC;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92992606A334
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 20:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92992606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKgiNCZC
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so7368765e9.1
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 12:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625182; x=1798229982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkNym9lgjmATcelQgpKIwz8fhsr6ghKdadWBLS3n9Nc=;
        b=AKgiNCZCBvTlEcG6dtEfYKhgJpSJGYJDsRvZEYJXmFyX1MK4c4sOfG5uIeNG2il10i
         DqacAJq7xaf4H7xJk8bnBRtfQMJFLgdq8Z+FfdXdOHbDMygAUza2j5KNZZI0+FJigVqf
         cF7NXEgU29qUEePrW6thNjjoPPgk4lYm/Xa3nypAtQQ7Uyr04vzijzcflSlFWFEfM0Ii
         7Bk8HBaCUYcVmgVgRnmSCcXVgus2ueI2jlXm/bZtwMkKwxQaOgIy/jhO0VweBPdz5uAb
         8tY4Q0qb1zrP37iuKyguz2NUg34yetlfqWQMZr7fbqQxnHNz8j5/3DJ5eE3H1t1VHr1X
         1ssw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625182; x=1798229982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkNym9lgjmATcelQgpKIwz8fhsr6ghKdadWBLS3n9Nc=;
        b=TTESfyuSXMy7hpnHDv5QVqBD3Ubx5nt9/acpvLQZfmS62jeDIrJPSBFaJuhRSdDbf3
         iIW5NNP5lO1i9EdOjXnLpS0RjT5ZmrBkRSqRgo8xsFFxQfZGTRwbnT/g67SdRVU0euDq
         oGi4BFGSZNy3SCGSUQHMt4C0zyCP38WgAWsg9R+o6NewiZ4vG4qa85ZO72ZBllD1bfaf
         QWz13x7nU7X5b2q4CXlsIVdTC5xhn3Q2Hv/9mh8MgYwpsgFND9ytUJLwacw/2TBqaRWG
         DBQ5BGykw2nYZQmYLsfABMmEnyZAVfGdKFLh+mdgiMY2N6TUQiHop5z/F4Mz4tYB8qLW
         aNIA==
X-Forwarded-Encrypted: i=1; AL+hErEaAq3TKeuZIRgZZt/COJgdVsB0qQfttGzrWNk5VCO+sOjFVSGKlp1SSwQLPrwqpNl1niriRvJ+MUO3Byo5tg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpXBuWxhPUsJNP7WYWjk7+HLjpjRogEYE43PMg7mAYzHC9bgHP
	B5mQsqsmzH4hcgUd5fFC15QFXTBd8xd8WSy93Knkft00Dwb/0gIaNj8d
X-Gm-Gg: AZFdTZdRMYPQhZFcD/pbqdorP8kbuMRM5EaBUnf13R1mIfGV1pcZzUUejcpX5wgegaf
	RxlVvVFdw0IJ+oBPbhCpcgJgSvpW2iL1wooQJHhs3aojgwevd1qObd8WimvJRgaVrTsMS2jYY1J
	e7JYSzCIerdzhntzM1rwy5bR7osoSlOezyiKHPkAKbXqrknQxLq/jtQu6IhdL3p0W4TF7/bI8ot
	NHZ+/LVxu4eBbQUk/rWN5ZNbuLsVKrSZ0tibVH6Rfdni+kjh8zTTQvB2KGvdUD51fGj/OXsOLxy
	2LA9+1LR0myrqpurPl7IlsS0zjdBgEuPPDTP9VDQKbREOo/w6MmW/iRTepo93lDG37TFF4XhsDa
	7WjD1vceM97rJ9JkwIxe55JbMgKUpV+w+XrUj2+9q84PuPJkMkENKesA9CoP2gqX+vvhXxOxWWJ
	qoj/LrdcjJhFtZL6YssAU/jUzaNnmmTdaEqblka7vuQ1M6hJYWsCQxRTbrDHRaF2Iy0+tLtUad0
	bpd6MuTN+lOyKsXtciKkgprI8cOJ+GHEln12xItsT1hw9fT3bE3ezMqdmWEZkYpSVKaWzWC2VOn
	qMITaNzQ+cVNte6vX//Fbf4s+Ru+IMETnZwd95iWM5T8zCwQKV+/5XV/rF428lTTuc5gXQ75bH1
	bUYNJr0yC1EbCpM/Z
X-Received: by 2002:a05:600c:46ca:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdade629femr26057535e9.14.1797625181955;
        Fri, 18 Dec 2026 12:19:41 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:41 -0800 (PST)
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
Subject: [RFC net-next v2 0/5] net: Typed peek and pull of linear skb headers
Date: Fri, 18 Dec 2026 20:19:22 +0000
Message-ID: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Kees suggested adding a typed pull alongside the peek, with Bluetooth
as the first user [1]. Both helpers derive the size and pointer type
from one expression, as proposed in KSPP #140 [2].

The NCI receive path can inspect a notification header with

	ntf = skb_peek_linear_obj(skb, *ntf);

and the Bluetooth HCI receive path can consume a data header with

	hdr = skb_pull_linear_obj(skb, *hdr);

Both return NULL and leave the skb unchanged if the complete object
is unavailable in the linear head. A successful pull returns the
original address and advances skb->data by sizeof(*hdr).

The existing skb_pull_data() takes a byte count and checks skb->len.
Patch 1 checks skb_headlen() there so that both the byte-count and
typed interfaces enforce the same bound. Is that the right place for
the check, and should that change go through net separately?

Changes since v1 [4]

- Add skb_pull_linear_obj() and use it for Bluetooth ACL, SCO and ISO
  headers, as suggested by Kees.
- Rename skb_peek_data() to skb_peek_linear_obj() to make the linear
  restriction explicit after feedback from Sashiko [3]. Document how
  callers can handle split headers.
- Check the linear length in skb_pull_data() and extend the KUnit case
  to cover the return value and skb state after a pull.
- Rebase on net-next db491aea7cb9.

All 32 net_core KUnit tests and all eight virtual NCI selftests passed
on x86-64 User-Mode Linux. A virtual HCI controller exercised each
receive handler with a one-byte-short and an exact-size header. Each
handler rejected the short packet and decoded the expected handle
from the complete header.

With GCC 16.2 on UML, the .text of hci_core.o matched the explicit
skb_pull_data(skb, sizeof(*hdr)) calls byte for byte. The same held
for ntf.o compared with explicit skb_pointer_if_linear() calls. The
comparison covers only the wrappers.

The four affected objects built with W=1 on x86-64 under both
allmodconfig and allyesconfig.

I asked OpenAI Codex to extend the KSPP #140 RFC following Kees's
review. It drafted the code, tests, documentation, changelogs and
cover letter and ran the checks above.

[1] https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org/
[2] https://github.com/KSPP/linux/issues/140
[3] https://sashiko.dev/#/patchset/20261217171114.1457818-1-christian.sagstetter%40gmail.com
[4] https://lore.kernel.org/netdev/20261217171114.1457818-1-christian.sagstetter@gmail.com/

Christian Sagstetter (5):
  net: skbuff: Check the linear length in skb_pull_data()
  net: skbuff: Add typed helpers to peek and pull linear objects
  net: test: Check typed skb access at the linear data boundary
  NFC: nci: Use skb_peek_linear_obj() for notification headers
  Bluetooth: hci_core: Use skb_pull_linear_obj() for data headers

 include/linux/skbuff.h   | 30 +++++++++++++++++++++++++
 net/bluetooth/hci_core.c |  6 ++---
 net/core/net_test.c      | 47 ++++++++++++++++++++++++++++++++++++++++
 net/core/skbuff.c        | 12 +++++-----
 net/nfc/nci/ntf.c        | 20 +++++++----------
 5 files changed, 94 insertions(+), 21 deletions(-)

base-commit: db491aea7cb921dce7a66e8442d50840eca041c9
-- 
2.53.0

