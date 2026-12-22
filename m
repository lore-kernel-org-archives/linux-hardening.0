Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920268;
	b=Qbd/6vsQMnbxiM9C/F2ArGVUKK0jSFzbPSg79W8UaSh6ABO0X63SQM6fweTR2fEw5qlP
	 VgVCHh7M5qil3f4zDBncwQUnRZeXP5Zmh0Dre9VHXzdBEQqXy/HC2m5zkW2PUM/hdgrh2
	 7l3sAWNOs2cpnmAJSg3X6NwoTFBpEAYeu4uwCwMEQexqC0dDWCfJnETAjdqYxBf9Qo0t8
	 4uj5xyujfBSRoFgMsR1ernTQbCTzOX8lxBsVV+DqcxiAF02DPRqGYcBF0IbG1nx+RJ2Ps
	 ceWWYsu+vE5MDmyYTLJNNT4688qBLX/y4Cxj9Hdcd3KxTW2PVHvr0OlZDm3KU4fg8eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=168IDNDW9GjVRgQbyJ9hWlFgn22i1ZU6OfYqNVDuJDI=;
	b=jF8zXYF7LM0BTPz/rwxEcFj4GmaB6HmA6G9jOSEyNjxGLLgf7eEGV0GJKlmmAoS/QkKH
	 Jh3eSytpiCIDgPErIt8FxC21fLm8sRmF8VdeSVoZq+ttyH4EnK8j4H75G4VHFhB5dv1x8
	 iy0SUTHLHYUAqOiz9Larj41Tbq88q4+H8hHXPOcO8B0I3+C/M7pYg8G3Di23GBAae6R0i
	 N1rr0Po1brLl1SmDIFXo6OlzP0Gn7fkUZn8PDriWUqHT46kcGbJ63LUWhq4fhMtbNM27N
	 hQhi+tRGLLmkIQnjyCIGUNkNvLriqoZlmheopiyRwjjzSmBSOEdlGOS+zxBW9EQ7wbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D+HGLb/o";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5490A606A33D
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 06:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5490A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+HGLb/o
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso879278c88.0
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 22:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920267; x=1798525067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=168IDNDW9GjVRgQbyJ9hWlFgn22i1ZU6OfYqNVDuJDI=;
        b=D+HGLb/oiFRwGYXReCH9Ra9SeTumkI21kqUtDVorOULpoaUBQoKIYU1aX733V/kSgz
         zYJw0XH7WDwfAGlm6OTNQcTW9NtFme0HhQkjk0ULQRDWPqFHvhdHpTIhEJ8Dz6bQ1KNX
         4YjmJkIFAm5R14tWf4zxobBiQ8UImIYHS8M0B+PuCrRVMSt3NFtB4wBgCBDLuBiXpn5K
         RLDvw8GJPwEoIuF92mwwX1PBPmjfEldasraVhblF9LY7pZJlq3aDx5DLQCWQA48ilRV5
         XROdafCiKwHCfeDW3OuwDfwoYLL2DQxQSv4R2LDG/f7JVBYq+P+ntn4Djn/8qNIUklC7
         6fgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920267; x=1798525067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=168IDNDW9GjVRgQbyJ9hWlFgn22i1ZU6OfYqNVDuJDI=;
        b=pVtjXCG7RvC93S8eIeRDzTq6hs+NN0CoWyPSqes+1Gq+8LxyukdTyeNfiqwCYzkzjX
         qTbKols2o3QVs6sQzeyPD8X/POKmkLgl5f2PAswweOIMOPAqzEqjEVJd6iTu912uRHXc
         3f1Ex8u7QmFRywIBl6KpbvUUf9Gcw+Nkp7iU4IEKiGr9/CCd1gAsAmMTw3DbCJ5SdOvt
         Dft919l3YCY2GvbTqsAGjANTy/V0zR+Z0qlcv4U0UK/DAavLWGZ4PY7Wiurk5c9ni9yE
         JbHMtBwfgIF5TYNPJLy+MRXeIniud40QvwZrzCE6sdwv0Rk7AGPq1J0G+vz1CwB/KCal
         mm3w==
X-Forwarded-Encrypted: i=1; AL+hErGNQPB5PXk9ABucMMIVuhXI8WEqgBKJBGSAfsAaW1C/eROnzoH9wPfuej2RlGUzQm5/aAyWmeAj0SYfY+GhD8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuczs80r+9297fbaLd+h22IePpPoWFg5NYPL6dnUO/vrPJGIE1
	fn4GBUjVQWPjQTshFEDnuys5Mz00/3kB/VvSxbevSbPWsATC+PLr+t9m
X-Gm-Gg: AZFdTZcNWpB9Ipwp19MT/zIpAMkZQe3FD5idOQJUUSCYka66U9jfu5V56Ny3Fc8RewF
	+D7qLGxGcfSzOuDF3LAwWidkCEe7hWVh6M9Na+3my7E8yNDBnGurF66ZMpgwyjT0rNojelr6Vpu
	V2Df9f7tdFxPz3FKQ/8yjcYpJj23kUA4DCC/LRDXkLCinPe11+e1zhnz/hT/8Rz/tj9zNYti7JS
	l7HuQGNMLamQZrdHx5asO59NGGoDPVMV8NcZYWv8Q3pWjCrEbynUnNGBU55cdo0FngyVh5JCuxu
	dB2RpwplC6P1kWmTuyxfl8J/eIh0PhMxNiPTIN1DZXvB5X/v6m/0/BCCB5r+6+eCgi7twigciG0
	7lfPdG8Ap7RQB4DmbzFWbqN465QnwoA7qx9frJFDFsYve95G1MU/Ji3sBqPyeJyJMXYrAvH4d+m
	yv7uLytM97AJ1yWNpClAKyeddkqOMpwA4OAimATBzrxqZfsI073iQbuKiBek5LwvOau1XSe/zLY
	LUS5EvauDRyLT2Ysr0fY8TEwXGTSsOamHhI6z35gjFkzex5hQ8zqjVbuWwab+pUlwdd6oeS8enC
	OxMT5Xjo477HANMlGSTtuOHaGm5mFZAUS0c7mR22gpkHizlS68IPMg/msWVKVXa3fLTQt7JeLqG
	mU/CpAQ==
X-Received: by 2002:a05:701a:6958:20b0:1c3:b66d:e147 with SMTP id a92af1059eb24-1c9b7db1eb8mr1027977c88.23.1797920266690;
        Mon, 21 Dec 2026 22:17:46 -0800 (PST)
Received: from localhost.localdomain ([133.10.152.21])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm33416595c88.8.2026.12.21.22.17.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 22:17:46 -0800 (PST)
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
Subject: [PATCH wireless-next v2] wifi: nxpwifi: Mark region code mapping as nonstring
Date: Tue, 22 Dec 2026 15:17:33 +0900
Message-ID: <20261222061733.96580-1-mahaerukakiwa@gmail.com>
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

Annotate the field with __nonstring, as was done for the same structure
in mwifiex by commit c04d96913c88 ("wifi: mwifiex: Add __nonstring
annotations for unterminated strings"). No functional change.

This addresses one of the remaining warnings tracked by KSPP #385 ahead
of enabling -Wunterminated-string-initialization kernel-wide.

Link: https://github.com/KSPP/linux/issues/378
Link: https://github.com/KSPP/linux/issues/385
Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
Reviewed-by: Nathan Chancellor <nathan@kernel.org>
---

Notes:
    Changes in v2:
    - Move the AI usage and build testing notes below the '---' line, as
      suggested by Nathan, and clarify their wording.
    - Mention the mwifiex commit that added the same annotation, as pointed
      out by Nathan.
    - Add Nathan's Reviewed-by.
    - No code changes.
    
    v1: https://lore.kernel.org/all/20261220093657.31143-1-mahaerukakiwa@gmail.com/
    
    AI disclosure: this patch was developed with AI coding tools (Claude
    Code, Codex); I reviewed it and take responsibility for it.
    
    Build-tested: the affected object was compiled with GCC 16.2 using
    allmodconfig for arm64, x86_64 and arm on next-20261218 with the
    warning enabled. No Clang kernel build was performed.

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
2.54.0 (Apple Git-157)

