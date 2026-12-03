Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316635;
	b=oJLONgEXmW24Fe1+0bcQBapOWsauFNRf4l667p6ndKJSJTm8eZe5IILSu++luExLW8xl
	 I0avysXC1iPqjCWp6pHxx0SKF2C1Ibt7QKXHdEc3ymTB/WDDFF4qWFoUZG/J5ReEiemDa
	 xMuGg9WJ27HzCPD+/a7YZcEZG1qH5pOWq2dkk0+p/9BlU5TL8Na6wnc0DMV88wpvEZHfv
	 7meM8IdjyH8Gmlt8GTmRxpGgKMgkWfocm+mgAmm1/bptOcYDQS70leae9kCurydHrqsJ3
	 e5uwQAAG8apM7YTVlvY8SqdOlgYcBUHMEIgK6nVXuZZ2wasEiqPJSp5nxZK+aeWqCLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=0IdZ59wFYRB9mcoUlRvajNzadG9fCMM2egGxdDvmiFc=;
	b=CcVHX3Fiitdcu3DppcX6L3/1QA4oBGOzNefyWkNUdU7Q2F59J7VqyXIRQwYR4J3Ef6g4
	 9ygxMXhp7p9uRb+Lwl3qum/7E1q2AK5Ph+PolyHiT40HwFO3aoDncbD5zTf5hAqeN1coA
	 NuXVK1h0Wp3eqOaoxQuBMweuPYd6CtnivF/l+X4/DvgBp5cz/NXxPYtsyA9BRBdhXQ50T
	 OWm+tAMbYjFCdRo1O7XIEKFwTEI+nFSCHhwvAre+JObS35J0fwS+JeQ1cYErbbfkvYxty
	 VUopSl1IO/jOVnMPH6f1yerjnk6Nat0yWE7cHL/5G9g18SRAFaWptuTVCK/E4JrBJ0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhlGfR3C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C530606A32C
	for <linux-hardening@vger.kernel.org>; Thu,  3 Dec 2026 16:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C530606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhlGfR3C
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7d2dc1ac787so30376137.2
        for <linux-hardening@vger.kernel.org>; Thu, 03 Dec 2026 08:50:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796316634; cv=none;
        d=google.com; s=arc-20260327;
        b=JBEs1qcjimsq5jqyyKFn1fe3/5OqC7716jAsHWKyHUATT06j22thzoJmLaWPoqvqfw
         FLjLRAZLFXi+Bmxn42RtvI/qzQfYU9MTLBm4gQ1PU0ASCHQBp6KPFCyW5l3tHlN/yKum
         DqFFhwye0hSUWImoW/YCHto7DzkgEbmGsyB8TSa/2mftHt6kYw0af8OyCkzCzB34LEme
         YRpZr3fkscZwQBlKs1mT+F5d5EqRcBIOmZaFfNf2lT0HOPCTIEeJYUdKlXCoQODgRSao
         jO945T+sZBg6hL2bg7BCnI3lITxU//BBp6dfubwXmU8kcnL4b27Umq1kW0eOgyoZZyc9
         dblQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0IdZ59wFYRB9mcoUlRvajNzadG9fCMM2egGxdDvmiFc=;
        fh=e+S2hicsKXvi/7HmvTXUZuaHUt5WW3oSuBbMNfh0NCA=;
        b=c6shAm1rR3dAn6qPGMhbroln82T6GqtCBUnr1hhA7STtA1mDrzpp2O6l6MMxuhNVU6
         llXKA719RBg9KWawRbvbm/O07+JmGI+nuvJhzyw4RKQAh3KXQtuHsLPBY91MW6ZfNR/V
         YK5WX2YzSKM5P5iEfxEDp36Aww/bO0Bk10HN4f/79ycc8d1zLOJ+VRSU8+V70oWmoDVe
         XYwvlh+9zP9TMCa0ZMCYMZrBcrW14GWamYG3p/twppGDD2gNnfrweeNLaMemuyNGVhMG
         V7bHB58OoqXXEpIyJk8/CQ9jYYe0GQLtoCn2Gkq/iNDDPuHn4f4873Mg13hT2IyuxcGD
         XB2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316634; x=1796921434; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0IdZ59wFYRB9mcoUlRvajNzadG9fCMM2egGxdDvmiFc=;
        b=GhlGfR3CTzp1DvPNFQh5ZwltdY7pz2DyjPQS23hXwNq0ot7kA/Q54ro1OwzJ/iO9cO
         hU1wko0DTXKhgYpsUf5s5yYC/OrYsbg1S6mWHosJy5ZgJIiWBZD69CIBS23eIPlVexqI
         IWF1lO60R6Js0TRgoAUaf+5dT2lqTCQGa9icJ0CWspd5Bh/Jq8Ed1bONvBBjSZq4HVYo
         09nOBdYYBFa72FnuFqBYXOoZqLGKOIB8HDpjlwvSNuTAwVXcirFKH+MucHVGc8CNdI6C
         3lj0nN3r8Mr/RUGDyZIciSUG4G5AcyAhlVM3isAkWuLgeMguSEWkO1nxpWBQcgn+9duf
         /gXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316634; x=1796921434;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0IdZ59wFYRB9mcoUlRvajNzadG9fCMM2egGxdDvmiFc=;
        b=uGulfp6/x8b2hE1rDPfknGiFFKIDFFkF0uPmTMVQCDHRmN/sBW7Y9gEDtTweZ0lkGR
         Ou5/Ldz9gqYDMXdZK6UcNQb9PwJJy9Jgy+Uts9EolmtdoYC/N2Sb36JOghzOiInu5DXJ
         21BN2HWaOb4rU0VxVcDHskKoA5rQD23NEm5Cn2B1ZPlGEGdTPLv4kg7MqyKVRcoo8AmP
         1WShr3fc82ZjA3W4t2cVUVW36S2ToG3Zu8pP49oVt6DG0M5XjCxQM/DbRVX7xYK88B8P
         eK14v6cl8lFNi2JJoppvnGvyfI/5j/q5Jt2m8DIxv03JR3vBidti8W0z54NV4ncJQ0+s
         af8g==
X-Forwarded-Encrypted: i=1; AL+hErHLSuwBfPOzf7hRt2ycBHUakWvS9poEdwa43UzmraCK2QGBCPBGrD/m9C+9q0mBiGVG8QIC/Rxr86HlpSOtSg0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dUNDPomQDJRuxz34fVKiLZu9CQ069QdaJ5rzFeqYemBpuirAn
	fM8/h02Fw7iKR+rgTqOTRzsl5QRYHdM1q3Ec64MExjnGumuMpQfJQUV/cGKwIXyLcRuQEf0CQ0N
	rg0ruAjY6PBfEPLB4WhqUl1YfaufX974=
X-Gm-Gg: AZFdTZdiRMuNtScXDVsd+FeopJ/GvZAiyBObFSYFhcvlY0p9aNnkhklC4Mavl4e3E9C
	aG7Cyot/jlJltC5DHbwkBqc6Zbtguby9rlk17lvpJK1lZzPbJnR84eHBkvXs88eliuZ5FqpKa4t
	msph5dbDDouUjGsB0jaYFhadjWw+2Lcadx4cW+reoI7WZ8+sMlU1RAUrke/A6AgPu0UVY7qn23g
	50x0rfC4Oqo+lEyYvpbM8jQQPcZxlBl3zfvxNtg9fq1Lzj+Ks8cPJK6kKmPo6qn0JMmwAkuS1aX
	JRep+HCNwCk7MBmzL5mU1mXF0JXoXDK6f1x1DTmo2f8T4e7wIfcvKiDGOFe3zlj5GV1Pfq58Zrq
	ZA+6hmAq5mqDOlePukoGlYJb8VmHSLqqECvJuNbjTTyzesnjb9HtYGbwpCk8=
X-Received: by 2002:a05:6102:83d9:b0:7ce:6288:eb0a with SMTP id
 ada2fe7eead31-7d7394054c2mr22165714137.18.1796316633768; Thu, 03 Dec 2026
 08:50:33 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 11:50:32 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 08:29:50 -0800
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Anggara Putra <anggaraputra87.ap@gmail.com>
Date: Thu, 3 Dec 2026 11:50:32 -0500
X-Gm-Features: Aa3M54olAzMkGZ3st7ApCJ1Oy2djxUllkNoHITjAfdBniem7AoQdNXEhAhYM8rk
Message-ID: <CALo22m26czjy-wANZ7eWuuOjuDH1P98QRE6obLuuzNxyOg8iyA@mail.gmail.com>
Subject: [PATCH net-next RESEND] net: tcp: Mark TCP-AO key derivation labels
 as nonstrings
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, 
	davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The TCP-AO key derivation input contains the six bytes of the
RFC 5926 label. Mark both fixed-width fields as __nonstring so GCC
can distinguish them from unterminated C strings. The serialized
input and its length stay the same for both address families.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Fixes: 068f5a009556 ("net/tcp-ao: Use crypto library API instead of
crypto_ahash")
Link: https://github.com/KSPP/linux/issues/382
Link: https://github.com/KSPP/linux/issues/383
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
The IPv4 and IPv6 TCP-AO objects matched their pre-patch x86-64 builds
byte for byte. The connect, self-connect and key-management kselftests
passed for both address families in QEMU.

 net/ipv4/tcp_ao.c | 2 +-
 net/ipv6/tcp_ao.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_ao.c b/net/ipv4/tcp_ao.c
index 857b868..ecf397f 100644
--- a/net/ipv4/tcp_ao.c
+++ b/net/ipv4/tcp_ao.c
@@ -445,7 +445,7 @@ static void tcp_v4_ao_calc_key(struct tcp_ao_key
*mkt, u8 *key,
 	/* See RFC5926 3.1.1 */
 	struct kdf_input_block {
 		u8                      counter;
-		u8                      label[6];
+		u8			label[6] __nonstring;
 		struct tcp4_ao_context	ctx;
 		__be16                  outlen;
 	} __packed input = {
diff --git a/net/ipv6/tcp_ao.c b/net/ipv6/tcp_ao.c
index 01a8472..e448ea3 100644
--- a/net/ipv6/tcp_ao.c
+++ b/net/ipv6/tcp_ao.c
@@ -20,7 +20,7 @@ static void tcp_v6_ao_calc_key(struct tcp_ao_key
*mkt, u8 *key,
 {
 	struct kdf_input_block {
 		u8			counter;
-		u8			label[6];
+		u8			label[6] __nonstring;
 		struct tcp6_ao_context	ctx;
 		__be16			outlen;
 	} __packed input = {
