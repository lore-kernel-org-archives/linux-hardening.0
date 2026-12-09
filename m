Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827067;
	b=bf4QEwqvZi0k1g+5b3HDR4bcki3HaDj1KY06psSvuGKCEPKovU26j1hCT0qhFQI92c3+
	 YvI4+A3OpUaRVT5ynm+dKCZX5eWoe/c4fB7oxVLeYK6/FtSGUj5GI8ptZ0d0X2/d1mkFk
	 b0VFcP0AqKKtoxFLaXntoPWj5V20GciyS+ld2K7/4NK4MkN5fYFbPf4eN5sJyrUa1rhH7
	 XIPSvZdBfp7qHgnreKtoL88+c3C4hTKnelCpSj59mrKr+Ho7DUjDTZq12yLZF2bEN2Doj
	 k7vn8iGC4UHxUej4ir1tUm2z0DI/qTVZz9kFcG2Hvq5Znn2eb5we94nVc7HlW+q1pMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827067;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cUUOUmu3SIXAWvJm6qrTJwzIgxi5JtfJ0R8lw6SiuDY=;
	b=vjm/vLdx88mYevTQf0HX63QK2YRuo9TGKpuION+co24kOfYJkcdIz17aiq5EYNrLTwaf
	 EX4lawvxCaR4Y5VNZPXVvfkSo6qbVnoy41oxye9QyZ3AIM6n1iYZ6/w+Sd7DWdTjHwqHq
	 lNuHmaJ+Z/htQnDVvURdc0Mq5XXme/q9QFJPxEJQMvGq3RspJGNwCKp/0yvxJW1Y8dmQe
	 BAogIBAlbTdt3BfzwWGgl0izwVsMM4W2fGnD2Jq7MXlR/wktccDWsN20CAeNmVpkKp9jN
	 ZiZt7Y3a/4FEFHM/kJFghyfRl7VUEZn0hMUHWxWGBzuI/Unj1rNCOKHCWQ2D2JCJgww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b="IWkYB/gx";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="P/3vUC6h";
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574DF606A685
	for <linux-hardening@vger.kernel.org>; Wed,  9 Dec 2026 14:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574DF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=IWkYB/gx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P/3vUC6h
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DA73D7A012A
	for <linux-hardening@vger.kernel.org>; Wed,  9 Dec 2026 09:37:46 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Wed, 09 Dec 2026 09:37:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm2; t=1796827063; x=1796913463; bh=cU
	UOUmu3SIXAWvJm6qrTJwzIgxi5JtfJ0R8lw6SiuDY=; b=IWkYB/gxpVnay4Suos
	pBLlZuQRHnLltq3xAaI38+YaHHuUiYKvjG/qd2ffItZewUeP0lc157AUZp3KMTqk
	9GmS4UhO4bfVkgP0ixj+PBTMpJoNQknAIfFLG84hMqyXkx8S+EGGQjQlH778nbEu
	I4bNd6JA0zNRDo6eLhgWus2kQBmnfsDY78VAVdFyuTDhiewHUQyupzG6dtfhm3/v
	8HsSr5rI3wau3Fnr9ki8yCfakHO8maTPNhpBBJx8jLvP3beMErYWTfZwxSSj3IOt
	LaO21+Q6svsf1H6eDy5uezTjN9uzyaXwPhQQyCGYZV8Hc44Qwv7RT3TiFPhR69/Z
	5HBg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796827063; x=1796913463; bh=cUUOUmu3SIXAWvJm6qrTJwzIgxi5
	JtfJ0R8lw6SiuDY=; b=P/3vUC6h0SQkADIFXlLFfg4Wi/32r+QIOh36Po4259sp
	B2ecMZp5JVfWs9ZYXAtlwj96c3U8FRTAx4FLQLSdFKd7qwLco/YBB+eXEF+PY2KC
	xXS9aZVKtb8OKR/gZrQ1OF6aSimJ3mt+diSUQ2L1hcTw/XxfnbieQXg2qnyQqu7B
	qJE+VfMBugnmMdCZporCRTSDoXyHMRk359/Ub7DiJ32ikmml934iKUVksV6jviGE
	H5H5MxmkHOa9WQVuRZd7FabLADU7gXmDMx9AsgK3j6HFVT7wWLzo3WRU7qTzlG0s
	z4rAXPUBZDC5MHicwS62E4ckl7pLwidBoM4cO12l0w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796827063; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=;
	rt=PGxpbnV4LWhhcmRlbmluZ0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:2eQ/4Yz2XLwDOnPbWxGXGhJnQMJ+hsNKYaT6zqapYxttDS0
	Kkhuqx19u25kT8/HADlKSY/g45BHh1fRm51egIjxVmQkakms/PFMjd6WEorGSPLk
	0ztlgK1SVcHx96dgxH4io8yeseHVtwQJ91MNqOSawZ2T+q7LEWaD6U17jJyaPD0R
	31jq4P2XrYrKl2d9thqTiLHtr4j3aBRvA48v3EjGwScTnp3FXMAuM/LVEOdyoJOc
	3zo97TLR45MwUwSkvH4OiTVO9A5ssjUjRwqxBrpl3MxZyN5aF6Q7FXLpp1jfJfuA
	/trXiATnOaKkTZ53HMkEybK57gXu84oDt1rIMfg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:Ykk+MmijCaxNcfvLoBabXYiboD9acQKBOGxGvBu/FsA=:dI6CbqRGwhBW9HYDMSidlGa/0e+L7Kq+k8WVgcq19cE=;
X-ME-Sender: <xms:t2cZay64s0zchnVkglcva6ucA3dk5NIj_DsZdywgfyCZaQ9XSkKybA>
    <xme:t2cZa9law2GVRo2E9X7r652iX9cPR9i56OFt4UvqGi_G6_EDHVqptUdRRF_4tjnfB
    GplVci0jYGWHu--j9WlyCtnvIXXO0Fk6zEcwZUPVjrAu82fLeOzLFAl>
X-ME-Received: <xmr:t2cZa05V1w4XZs9rlACd0_zY_l31dnbKMvpzFgyBP4xXUbITpRgUlX2aIlzGsh_eHcKcXxF_4v7xqMlhtvVzD0I9UzADN_eAhiC2>
X-ME-Proxy-Cause: dmFkZTEshcILIzVvU44ffYMPaWMqQUgfMfFY1x1VvfNRi94LktNKqafeKkw8CPFlby4Jiz
    DqNk8GQAsPEtvZfHJSHyCFKGKHlDoz1IOEftY9nQ06TjIbKvWNslC0eka4r62IYppTehZj
    Eu2vAiv92n7puVSZHS9wJOyP9UqE97sz3kjaDWaik8RYXmwDdLbumvRZAGInDzeYQAFZcw
    2UnQWJpCV+gGLjdD1KzwYi+ZPE9TUAL+UE/rjVgCAJAOQBAc1EZcYmm0TJIucYRD/A6M5M
    teg7cTfrbHYGXwlbFnpX5lGPIerT/w239kXfdq7JFhHd3bZe+Km2r07k2NZUB9fPTAgXEq
    uPXAIA/mhAFNrnoeJXLC0jeZoIQP2Vk2acv3XEqC9hLHKaGCjFwC7t1tAF3z0n906z8fal
    ZXoUoxl4lAyOdL2fmAa9ZQ+vkOxg7jYzK0z4R6b7kqYGXPwnHRv87TOhVFODnD8OgfvyU2
    R3s9C6d65NHoSA0aiME/UjCcE6wsrR5Pj7kEjhq2qBTsUBpP10QfYw31iq7c81lTF1F27i
    +pV2VcYdy7I8XfqVTe3z+mYuMJiVqEwtHCk9O7gJvFP9q7CPUWO9hlT7aiKqmDhi0TJVTz
    0xrCBFY3nz20K/IH0biqwU0oFQGLTrkjgWeJ4Xhay4k7NhLHaThBZCFhpqww
X-ME-Proxy: <xmx:t2cZa-9bqmkxd4PMLcdDToT8xfhBFYQyLbK7yovQp6kcNNIvI9o1mw>
    <xmx:t2cZa8g74hJfmxJy-5G_Awq-K5CSZ-TtaK2zxFK7DYU1TUikjdgCRA>
    <xmx:t2cZa06jS_lLulqfcBG-cxmyVSaVK4xNgT2yaZWxD-WEWWQZ9e2L1A>
    <xmx:t2cZaxajrKA6fc8s9QMC6LrnqA6WQFrK9ENdD1OYEqUyDwFNdQ0JUg>
    <xmx:t2cZaxxCTDU5XeI4qF22jw1iutPTCK2eptsmcxnJWgOiXPMv7Yz_52ri>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 09:37:42 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Wed, 09 Dec 2026 15:37:33 +0100
Subject: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuUfFtoMhDWq4wRrIkuP1FaNxTx7
 gPfAd4JTatpgxxOqPqzZotDDtgFGD+DzxpNIAegRD1SesZiLrM687h8fVPhcvC6VZ5sj0iSBnw
 UJRToAqxVJ9vv/fW+rj8/sTM2bQAAAA==
X-Change-ID: 20261209-bindgen__counted_by_ptr_fix-12d0a13be21d
To: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, llvm@lists.linux.dev, 
 stable@vger.kernel.org, Janne Grunau <j@jannau.net>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2595; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=dI6CbqRGwhBW9HYDMSidlGa/0e+L7Kq+k8WVgcq19cE=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmzJ9C1yxS2Lror6hjV7zzH9tUxm472nTnHqhTvrrcz2i
 mu2TbzRUcrCIMbFICumyJKk/bKDYXWNYkztgzCYOaxMIEMYuDgFYCL/jzIytPQenqy65nfiNXbx
 Xx3rJZdv6zkdo9B9ZKny0ZInWeVbvRj+cB/d75xmaSjOtNYsyPL3sTvS2kesv069tf/Sm/UfbX9
 6cAIA
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

rust-bindgen fails with "use of undeclared identifier" if the counter
field is declared after the field annotated with "__counted_by_ptr". This
became apparent after commit a1b818879100 ("iio: add __counted_by_ptr
attribute to channels in struct iio_dev") added
__counted_by_ptr(num_channels). The num_channels declaration follows
channels and results in following error:
```
include/linux/iio/iio.h:663:56: error: use of undeclared identifier 'num_channels'
Unable to generate bindings: clang diagnosed error: include/linux/iio/iio.h:663:56:
    error: use of undeclared identifier 'num_channels'
```

This is not the only occurrence of __counted_by_ptr annotations followed
by the counter field declaration in include/linux/. Work around this by
expanding __counted_by_ptr only when __BINDGEN__ is not defined. Bindgen
does not seem to make use the attribute.

Reported as bindgen issue in [1].

Link: https://github.com/rust-lang/rust-bindgen/issues/3570 [1]
Fixes: 150a04d817d8 ("compiler_types.h: Attributes: Add __counted_by_ptr macro")
Cc: stable@vger.kernel.org
Signed-off-by: Janne Grunau <j@jannau.net>
---
This seems to be the least obtrusive workaround for the bindgen issue.
If __counted_by_ptr had a #ifndef guard it would be possible to override
it without source code modifications with `-D'__counted_by_ptr(x)='` in
bindgen's CFLAGS.

This currently not a problem since the problematic pattern is not used
in any of the headers bindings are generated for. There are downstream
drivers which use bindings from linux/iio/iio.h and there have been iio
related changes submitted to rust-for-linux recently.
---
 include/linux/compiler_types.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/compiler_types.h b/include/linux/compiler_types.h
index c5921f139007..99c1c24e03b2 100644
--- a/include/linux/compiler_types.h
+++ b/include/linux/compiler_types.h
@@ -388,7 +388,7 @@ struct ftrace_likely_data {
  *   gcc: https://gcc.gnu.org/pipermail/gcc-patches/2025-April/681727.html
  * clang: https://clang.llvm.org/docs/AttributeReference.html#counted-by-counted-by-or-null-sized-by-sized-by-or-null
  */
-#ifdef CONFIG_CC_HAS_COUNTED_BY_PTR
+#if defined(CONFIG_CC_HAS_COUNTED_BY_PTR) && !defined(__BINDGEN__)
 #define __counted_by_ptr(member)	__attribute__((__counted_by__(member)))
 #else
 #define __counted_by_ptr(member)

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261209-bindgen__counted_by_ptr_fix-12d0a13be21d

Best regards,
-- 
Janne Grunau <j@jannau.net>

