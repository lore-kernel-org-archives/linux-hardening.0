Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759427;
	b=mkur3cZmr+HEUqAN8RiAH0Wb3H2hileszN58jzMSW2JNoKt+aM9O/YHsMmy2fU20vUou
	 hsby0rBvx+oKjvfGhsdhe8P8fYAnAFGdomlsFyeOuYinmnk29AWG0fares2BexrxFH5Jn
	 cBMs8jXBttrvNI22A8w4HsNFO1TjHoCaw1t3cqVf89lbeVAisxnlnFEI2yeFEW/6z04PK
	 NdjuEkhABfzchpkrgpaV8D2rOOzxLHv/E/TDB/uL24FVIQP3XlZPhwLNZggxgrvpUNsmR
	 QrI5Kl35r2rqrmjnWz8e2QHMUamMuNLVXeA9/d+SD2srksfDDBoE9qvsvcctIGKPACQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NvEzbyqt/yMiRFNGDP+TcoQSmMfYfGkRYEGGEV3AVSc=;
	b=wMF6cngc6UMhLOPmKcf1H2xeq3ZGP3lYfKviWrd3xnEXnLfg5MMnL3xHGRMtWYIxy40n
	 DaYZ/jll1V/CoJU9MgToYoSFNP+8Jpg7Ho6ssprVU92W8Lcs6dc3iKbqwoVgRkilEvCWm
	 w3AXVFU6gEUenwqMH+w7/VqnPpYOWTAK7X60LezRhd0j2LZvPP8HAPKrO/XzNIbpcIHNF
	 8qxo9YrM27x+NYQoZuv7uhXyv5JsM0qqqTjBmyUeNjD78DdglRdinERBKUZOHHka4heao
	 BSi8/+W1TKyXJYwTqZ45z0rcoaLjhtHhtF0HDdSDcRzo2cKijKOCOWSY9KXW+cEGf/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3RLk552;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEE1606A336
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 09:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEE1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3RLk552
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso1820287a91.2
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 01:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759426; x=1798364226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NvEzbyqt/yMiRFNGDP+TcoQSmMfYfGkRYEGGEV3AVSc=;
        b=S3RLk552qtA8ntbI6u4Ba6m42b7xYJyasSupxYe48bjlajNQJ728bWCmJCSwsUrhly
         szFtpMc9gfuGL17d0hXcPp3cU3k1FOlvey9RxYNIqpQJiNvzP0fojkq/lAF6iB/7ERmN
         9jlQ0bb1r8Uxy9izjtalthU1t82tC8wLb7Mlzr3OJTViLDagVjSdJ+dw3+vWv05yAphP
         S3jWnyJywe8omz2Xl9M7US+ipsEw+UrndmTjMB670T1fbxWSIwjtWQwM6YJNOec8lYO4
         a8voK2R+KhPSCOBMpo6SPBuPuPglMYNJtvCbjnNEOABCE1KBFnNOHq/Uy9WmWnPv4tVW
         V5JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759426; x=1798364226;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NvEzbyqt/yMiRFNGDP+TcoQSmMfYfGkRYEGGEV3AVSc=;
        b=1UmbECknahKRW4ken/eRqpViKC6T86jtd1/uszAg0KLgyQa8cHX+NKCEhevKpDE+dV
         NiZmcbIU66KmVjFP9NIyYovjTwQJcXwZPfhNIRHLjgIwg3VyXRrfHNOD9efyo5kWkzDu
         H/fFhCJETD1B1VW78dIHNehC+0LRffUFOfysVfede3x6U1EIk+kJt6tNqUGUQ9bFL9Qy
         NxlRo/g0iBHzd/XwtZjv/9ijuMT7fC7bEcGWUGV/fF4b4YfGm73VOYQSQBOihRc7ULBK
         XCzOfFJQLnhg/9/ja14bAhSMWSPYDS0WQkOvLlzQoHs5v21Y4Rw2AxDAy1BQ3XNoIK0b
         D00w==
X-Forwarded-Encrypted: i=1; AL+hErFK0C1oNeGu3n7CUkRSCrYogMDHrGvtJFPyTqXJ2Tl9zR3z2Dh2jyuoxYERQW7KQkn37+/EQUCjTqFIBfpW0G8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZKX7Yc3B6pq3Dfk0eXbXx7bwcz7m5lR8V8U+7pqsGDnMosjVQ
	rdLWE1XE2L2Onmk6lZKM2PUcN6l5ECfEx53PeSWFsfFkwZa3E+6f2MqG
X-Gm-Gg: AZFdTZd6YwGn7FhXKFS18MyUB9wv4ZPPHl3SZ8a2I1eLuDb/Z72dcJgCoobCl+Tvsa5
	kqAk+6zK5SYIv2dVbgQYlT7ZCrC1jyMnaYTClVtdI0u83jDMKm5NeiZKFCe2xj255rNHZHTbiZl
	Q4AUoOX3psdfHcEfO8bd1tBQf+a73FyNQkLBcGLqiMVrINIra0Mb2N5drHSobKA71Qn+6/VVleC
	LJhWwtSKWzHldgK6avajkk9d9pap/0ndhx54Y0DBR2j+ttaHA2pt5pBXyrHpWUUU8LPdnAFT+3a
	0VFelMHnr2dYoAPhVwa72brgSEL+CJ5l4/Lk+OsmpMfKkX0f7SZp280xFq7+TbtFQQ8DHw/zoky
	3b/FW7gPlb9yDMhtU1gWcTBhZphOr1lpvr7FeOKV5BGmu+W1uMtosDZ2mrJlswK2kEKNw3QylbO
	8QOnbvthE9X+Mb7bM1U1yxwCCQ7m1gXifxtKrK0Du2s53EkJN5p6MThqzhsZAm4QXEAvN+mb4nP
	uHAHOlTE3C/sFiSTl/uZJSXvPbF0mYz7Z8DpjQwobNS5XPIXK3KwsMVtatDAv9ObbOGIx+QPLzm
	XBIR6vbGM6pPJcnBmcsh9oCa2YHD5Mtd9mtBgK4yvN5uR5EvqIbeJnJEdPmmO/fPZUp86DJJdMV
	DhuYamat0kqcsXMVwZl8G4fT9CcaFEcq13p3sOoLh
X-Received: by 2002:a17:90b:3810:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b9b35f1864mr2968635a91.5.1797759425565;
        Sun, 20 Dec 2026 01:37:05 -0800 (PST)
Received: from localhost.localdomain ([2405:1202:e10d:a400:c9d5:6084:9df9:1183])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b22abesm7757662a91.8.2026.12.20.01.37.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 01:37:05 -0800 (PST)
From: Haruki Maekawa <mahaerukakiwa@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jeff Chen <jeff.chen_1@nxp.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	Johannes Berg <johannes@sipsolutions.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev
Subject: [PATCH wireless-next] wifi: nxpwifi: Mark region code mapping as nonstring
Date: Sun, 20 Dec 2026 18:36:57 +0900
Message-ID: <20261220093657.31143-1-mahaerukakiwa@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The region field of struct region_code_mapping holds a three-byte
country string (IEEE80211_COUNTRY_STRING_LEN) such as "US ", which is
not NUL-terminated and is only passed to regulatory_hint(), which reads
the first two characters as an alpha2 code. With
-Wunterminated-string-initialization enabled (GCC 15+, Clang 21+), GCC
reports for every entry of region_code_mapping_t[]:

  drivers/net/wireless/nxp/nxpwifi/cfp.c:138:17: warning: initializer-string for array of 'unsigned char' truncates NUL terminator but destination lacks 'nonstring' attribute (4 chars into 3 available) [-Wunterminated-string-initialization]

Annotate the field with __nonstring, as is already done for the same
structure in mwifiex. No functional change.

This addresses one of the remaining warnings tracked by KSPP #385 ahead
of enabling -Wunterminated-string-initialization kernel-wide.

The change and this changelog were drafted with an AI coding assistant
(Claude Opus 5.5) and reviewed by the submitter. Compiled the affected
object with GCC 16.2 using allmodconfig for arm64, x86_64 and arm; no
Clang kernel build was performed.

Link: https://github.com/KSPP/linux/issues/378
Link: https://github.com/KSPP/linux/issues/385
Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
---
 drivers/net/wireless/nxp/nxpwifi/cfp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cfp.c b/drivers/net/wireless/nxp/nxpwifi/cfp.c
index 9d18bde01..cdacdc0c7 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cfp.c
+++ b/drivers/net/wireless/nxp/nxpwifi/cfp.c
@@ -131,7 +131,7 @@ static const u16 ac_mcs_rate_nss2[8][10] = {
 
 struct region_code_mapping {
 	u8 code;
-	u8 region[IEEE80211_COUNTRY_STRING_LEN];
+	u8 region[IEEE80211_COUNTRY_STRING_LEN] __nonstring;
 };
 
 static struct region_code_mapping region_code_mapping_t[] = {
-- 
2.55.0

