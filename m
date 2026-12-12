Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059957;
	b=UkuObzlyoX4w9X4u15snJKK7C5clEVNsmiirWVeralTUN6Iu83TKsyom3oXHmGt4wNjK
	 VzrZ0BwM6+u0FX+sHL1bF/N+eQ8pEz0vnN+ZfnjfHiQNKnZIEpDOVc6jw15K7SjxpUEi2
	 X6oxny6IvM8mIGzm6xAVgS82iOAZquEhFQazLCsLbyxqfqsFaDsKgJU83YhRXhK0CCoq4
	 68oMLBQYcc8zxTVtHupdFZI2Mn79kU2w598xgAsFAXO6s4dxebDNp/DPpwu3B76OyPQcW
	 w67TkAoKHSRy3f3O+EOAaJkAs8TdAj3hG+34QJsFYpkIV1qHxcDysTViWLrSzbwBjxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T3F/9ePDYxzekasCUbDV11bswOkO9xM30CYU0TIgeeQ=;
	b=huW07Np2li9iDKD54bAlaRspPL9Ke3+2q/lhe3gzvBV4Ym/c5eS/KlQRy0IJ6Ffx/wZX
	 COJnvzrxkhycMOjKGlYfcbVasqCFy5VW9y4h7wfEH2GYbI6TyFeduTV+hgavvfaGix1Gg
	 15z+bFxrmtIMP2VciRODMBkILPjqPHx9bzOyhN7P970/2ym0+/U9vOYiSI6GOVJY7JG9I
	 dewi7+ghQWVKiJgenVJogSVBmPO0n46zUhMtYm/q7TvAqzgyzvTd33sQ6Agp4dR0wRUzf
	 VYAHeX6j+8ro4b7Jktmm1JNatWKT8oPsaYlAXmP2lBcF4wQBSdqCc2XqOFacDMgObpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZaQxtmrQ;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8DD606A31D
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 07:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C8DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZaQxtmrQ
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so2321193c88.0
        for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 23:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797059955; x=1797664755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T3F/9ePDYxzekasCUbDV11bswOkO9xM30CYU0TIgeeQ=;
        b=ZaQxtmrQsiTR2VSHL0iIMbgz3jEmTchM3OTmS92dS14uE+hM0QcJwUPrgyFthOByeL
         4aIDsij59+vtYUV2F58ycSx1LvxZMV77xBdZUfiQ9SS/7ej7BjgG2eWgWfgLCsbApji/
         QVGBSnm/sKnltP1uZtySrriFmhokU8MylvJzfLvl4o1aeLPfmrqUwT0Lolc+MgKgDIGS
         nOSYufQQp5wb7AVbcmIKb0mWxFdF6smSKi1/gW3dwsjWq0WNuECb4JvFDTvgAPZdPWhS
         wifLbRK/poofVYXXB2hLt+iM2QBMzeAZwMiaFaBa+15Pbvep2Km8zCm4AXdK8YDcnzej
         uouw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797059955; x=1797664755;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3F/9ePDYxzekasCUbDV11bswOkO9xM30CYU0TIgeeQ=;
        b=Km3DUQaQmwiOgRp9uouttm6d8s48i9LJ+g5kTpK6RelkcBpeYDe1TMC3ckzfKMfkq5
         5JqEjFitaUstraIKE0fi4irBf5LGXnXVsT6rOu6iXSU01Q/4fIYo2uF/W/uDDl72GJwy
         kquoOUEguGnZpltzCcpVmQTWdss9NieGRGUwNo2WF8x/r9MOF4zalypfXaSH3lsGyRMo
         1mI86FVkcOjF67LQUXo2e/qVH9Kud/558DWsxZXWMqmljtcvKz65DU5667s8ZvYYDXyl
         cP1Ph9W+kSzMw5KYhw5rrzoM6G6khRSn35CWBU0P7x+0m3TNDFIq5kKpAwfCkCE/WGwB
         K+6w==
X-Forwarded-Encrypted: i=1; AL+hErEPvLWIAOjEv4EZh7bD7HWUc8mSONw323D3Yx4J31kcAxYniu8HDKLwoTiubmr9KvhThGQFl0TxURYtoJJF51w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0nIQIVX0x28nT6O1a4S5RAf986vvHRjxFtNI4aeWvfsvU4YkA
	ev2sngjcJ40KbHXfRsu71tLF9odyBZS40FdXaXhxDxlw6KdN8KG3Y23c
X-Gm-Gg: AZFdTZfeBMiHvFgXcL1/5ymrP7Qos2MqaE0Dxx/O82BZtmnChouQBbTE68OtFIkGT11
	QAiVVbY1FnZpujOmV835IS67ugK64lkdQReoCdwd8fO1+GOwxQwJoxI04DK4/UTQi930mbHZfRL
	h1qZqED85iEadHdfmBcZTkr0fuq/tA3reo6Qqw7KsuBiA0YMPOQjMW4udhDHbXKRJdQ47ampNin
	jf2pMg3MOG257cUMS1wukRtBc4CN6WqvbtdShNMmSN3xExjwiZXmjVIsVkyRtucSUA5uxu3fChN
	5HTHQyod52Mu3Wb7DfIDdhu4Qpi12LBNcSmT1NMbQHA2pVyat1nFrrJQ9Chc+NtXH7pgdX+4GQH
	+yyc+4VrlHnG8kQRpmhbxerFZiugi1919cfgr2nZTwu+RVyfM/sWTLRZG82CBwyBslfRvPt3aDy
	RPKKcVu63QV9a2p88kDj/jv9u+xzfCx00LuMjDWsnLGLR0CQqCX1vGYddraxVdfMHNKJavbRFUt
	DackOdvylF8R7MWCSivK6DZwE48TVCaxsYDhBrtVpbsw6l2G8lwCPnf3u35SsnPX20tZHkmj5Cb
	pGDZKU3A+WOtJwZ9JsMOe7CNwO1QKeuUX6e3FbV7tNZNl/PxO/fREr9tEKI=
X-Received: by 2002:a05:7301:168c:b0:378:1191:43ca with SMTP id 5a478bee46e88-389fc9450f5mr153841eec.18.1797059955169;
        Fri, 11 Dec 2026 23:19:15 -0800 (PST)
Received: from homik.search.charter.net ([2603:8002:ad40:56f0:59e7:b804:1a96:efcc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm4586158eec.3.2026.12.11.23.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:19:14 -0800 (PST)
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
To: arend.vanspriel@broadcom.com
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-hardening@vger.kernel.org,
	morbo@google.com,
	kees@kernel.org,
	justinstitt@google.com,
	pkshih@realtek.com,
	Mariia Nikitash <nikitash.mariiaw@gmail.com>
Subject: [PATCH v2] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
Date: Fri, 11 Dec 2026 23:19:10 -0800
Message-ID: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Bill Wendling <morbo@google.com>

brcmf_fw_alloc_request() constructs firmware file paths by chaining
strscpy() and multiple strlcat() calls for the module parameter path,
separator, base name, and extension.

In preparation for removing the deprecated strlcat() API[1], format the
complete firmware path in a single snprintf() call.

Link: https://github.com/KSPP/linux/issues/370 [1]
Signed-off-by: Bill Wendling <morbo@google.com>
Signed-off-by: Mariia Nikitash <nikitash.mariiaw@gmail.com>
---
Changes in v2:
- Consolidate the two snprintf() calls into one, using mp_path_len
  to preserve the empty firmware path behavior (thanks to Kees
  and Arend).
- Drop the inherited CodeMender Cc and Assisted-by trailers.

v1: https://lore.kernel.org/all/20261014005553.71803-1-nikitash.mariiaw@gmail.com/

I am shepherding this patch from Bill Wendling's original strlcat()
removal series:
https://lore.kernel.org/all/20260915081910.4142719-1-morbo@google.com/

The initial implementation was developed with the assistance of
Google's CodeMender agent.

 .../broadcom/brcm80211/brcmfmac/firmware.c    | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
index a2ee7b43aa21..bf2330abe79d 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
@@ -850,22 +850,9 @@ brcmf_fw_alloc_request(u32 chip, u32 chiprev,
 	fwreq->n_items = n_fwnames;
 
 	for (j = 0; j < n_fwnames; j++) {
-		fwreq->items[j].path = fwnames[j].path;
-		fwnames[j].path[0] = '\0';
-		/* check if firmware path is provided by module parameter */
-		if (brcmf_mp_global.firmware_path[0] != '\0') {
-			strscpy(fwnames[j].path, mp_path,
-				BRCMF_FW_NAME_LEN);
-
-			if (end != '/') {
-				strlcat(fwnames[j].path, "/",
-					BRCMF_FW_NAME_LEN);
-			}
-		}
-		strlcat(fwnames[j].path, mapping_table[i].fw_base,
-			BRCMF_FW_NAME_LEN);
-		strlcat(fwnames[j].path, fwnames[j].extension,
-			BRCMF_FW_NAME_LEN);
+		snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%s%s%s", mp_path,
+			 (mp_path_len && end != '/') ? "/" : "",
+			 mapping_table[i].fw_base, fwnames[j].extension);
 		fwreq->items[j].path = fwnames[j].path;
 	}
 

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
-- 
2.43.0

