Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796356071;
	b=yUSQRJn3IvlWNH1zor+IEeLvGTsgXA2V8Xs8hqAJTjxOCK2Ejdl3JLXiV8nPkpTombQM
	 Q1kuQSTWENfGYtj5UxDfJF4Dic8tChi4VZ93gWCQAa4z5XMm31pn0OulzkI8Ttxy9zKSr
	 LayDUBkQ8o9V/Am9H4fUS0MzQH203KHX0S+pKOQa7tXKwRskbgVboNCVZqKLmKZZ1MMBU
	 HxCAi7wluvKrCTXWaRD5Y6X1+p0gff5ahNpnj1+3fEkKZUsP5uc+OBGdb/NUUCuCY9nuT
	 l+Asmc/7mJczCiJD0Ul9pF1Ygqj1S/GG9X8ISjLNQV1H0paoJLTwXWJ5k7+BoBg2GYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Fttxto5gHFtIkDWVXjYOqk6V832WzjPS3c8R7kiGOIo=;
	b=ywJZ5pkWjx2nLID3/xRq25CLiqFC4go38h4Ocp5a8EPOQrf38mT0OiQ+7/2uw9T4kFN5
	 tBxIJf0awnj/WqaixAb0hXUB17B0kYj4wsgyZGSMAlD+Ef34NbO86zw4qQddc23Hz4sRF
	 BCd4yxSpLuKiV27zXIwNurHFYd53M7024AFXEfMwElUWG0TpGDJCKeKKlob00ElNoC9eO
	 mDbsdfaSLnN75ZACFxvT4hVFmdz27CBT2aaWL0ZQdrGyX+1hOXvRIX6JVXUUol9osUs0i
	 cJNOPzpQ2siI/Stq/jk2wgjvS+0tfKPeRfDxWhmZ59TLXCBqjQ6nKN/+2zwr3jl08Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhKDXRgJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BD4606A32C
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 03:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BD4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhKDXRgJ
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-74ab99038afso399102137.3
        for <linux-hardening@vger.kernel.org>; Thu, 03 Dec 2026 19:47:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796356070; cv=none;
        d=google.com; s=arc-20260327;
        b=W90520b93F8JW2dSXC1nqZCwhrPOApjvFTVjunmUWwmFMzafXmwQyZXZJAllkHXRj6
         sJi/LnSo76B6BrEtUGEvZXGENzSIUxd/VL4jO+NtRiYeko1v54FB8HgcEt8yUN/rlOEs
         Zuz4pDfXEPvh+E2Nja1D/pqnEWbdQpfzXNg9D/IUQ8NP7N710YCQtqlB0ZUhqVBdTUxh
         HJcOnVphUc47dKLOBsMAFpk3X/0z5mgvJ19o5+eYIA6rgm6a2tnw3CiRDyAkq935958b
         Xt78uppboqAXBmI9oHEtnhQh2NMInZ9V0uCjZ0tnLSa+6xPQqlejB3Ogn9wcd47qa4jO
         AhKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Fttxto5gHFtIkDWVXjYOqk6V832WzjPS3c8R7kiGOIo=;
        fh=9yom74QWhKJ0ztSunXDKGw81fXlmnNKWILtZmb7+opc=;
        b=eakIB/0oGC403vIdg4/gVOg4qrGsrzkNEXva7oUbl8DRN161exM4WuJeekkBMwnZmI
         nuzjzOgKxKI0J0zzZfHyvN9QD1aEhkOjzcWteoKLuwB7ZnkFo8mz6QFur1tnt+LCi8LL
         mw9hk+tlBQLzWvqvMUCBfJi69++vbGOq38kZ1cmFjSS0W8PxBfHcc8PWJNGHUViYmKnY
         lWZJ0w23W10n6P18uU6oSi0693yTlPcRXWFtXch/z8WOvkjids6qdwG81uUpkflEm20Z
         nSuTKU8VS1ZUxQX5zIElSXlX+f+jBfDfQIXFv/7MK+NX5JEDQpM3sM0tbY/d+S//ugOi
         0dFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356070; x=1796960870; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fttxto5gHFtIkDWVXjYOqk6V832WzjPS3c8R7kiGOIo=;
        b=PhKDXRgJleGqZ1+gGCpQ7JoxaGWs+XgTMlnFtB3ng4RwXuNEm3f8Swi4QYhJatbNqm
         Ko5wOAZvxC4jxN26byeMXfZF7tHQgJZhipP8UVCuEp1k0GDcH3SPbv3a2G2BKNw/uUX2
         GaTj+CRJUGAgS7a5Wr3DNV2Ert4K+hw73Ow/iQsv23Bz3GVzVom6CsS7h0HlrUaiJ82Z
         CJbuX8CEU77ufTzV++za1Wa3jUcNPgJVYXznf+CTA7OtyQmwfm4ybdTD2eVuLl5cGqp+
         DLhBjgQ5S1HRpkCqkNa2qCN74mCDu6nHwfP7t3DTysCKbhKTT2q2c3M5LbAv87zp5XDo
         f2fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356070; x=1796960870;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fttxto5gHFtIkDWVXjYOqk6V832WzjPS3c8R7kiGOIo=;
        b=hcDqej/PPa9AjpLu2PE88Y402NEyN0Pxj2k48jvDko/m9mA5PCiL93j4hmzWPexY6R
         cQI9zJhH4ua8aYlPgp3PxlQ7r2F8lxGyS+uRwHF/V2Iam6wfsLWugbyWfr8RYXMtEAJT
         lLJtaCCwBmbhq+MxMd2z4SjkEusUUGYwYSu7L0f8H+CoQ+o1muVe1Zs7iK7AHPi3lnmU
         grUHa5cGQ3f6KDTtHq6+46SBkpy4Ro5elHuZMVl2LZbNAkkE8enzNh6q7WdTQ1O70QFw
         G/isDnG9E9Qoo/KJAJ+q+4A7YVkMk5Tl8PNismllzb/dEZusDe/zVL/JhPmAU70CK+g8
         kmtg==
X-Forwarded-Encrypted: i=1; AL+hErEIPEtHzh2Z8WBYzO57Dv1ZipNSeDL/hR9bUWHOq2AZpg6q03B5po3g2U5jB2fO8S9br0msET54dIw8ls1Du6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8giVHMyIgSP/jOXjicljAYrHr5jTL5r0Dq8WFBuPPE21LQ+urU
	qox1ihKyYnk9HuTGCT4/9EwGSL2/NWDmhxwWkpqjCEs0s4lRfwcWowl76DBrS3U9wh2g3bUCrwx
	B9xCFk48JeuIZdvBeoaDAXYaOqm4TeoPqsH8zzzg=
X-Gm-Gg: AZFdTZcUTosb+PBrkgdmimhE5vflrr6wnH5In9yGMF5SRhcV30TE2Xe/aUBIKsUQfrt
	FTFtAazyp3rqz5aZQm6o8A2U5zs0WN99udiHpPtG3lOuN0PE68GP79K+rWp/CkU/ofAXljQuBOH
	2Kobt3waac0wWcO2fuXmFX14tmcwf/Z/dodUNDG60n8DhQS4bjjAaVvBWO8vyNe719DeNQEa0bl
	mmRB4IY7BIknZP//5zM/uqRGi8215rII7bAyAv+PYGxuUCIz5pPZIfbPRMV0a5s4oaReIXD11D3
	4kwGG75BW3ma1G1BhYdK3ItTxw5Vv/+8LvKpBrPogwaiIuWYCXPLEHZ44TznCmu+IeZ0Tq0WfjX
	5DQrZJ1843ricHLNy2maYuE3rLlgZ8h+IQpmcHA==
X-Received: by 2002:a05:6102:5122:b0:7d6:83ea:1183 with SMTP id
 ada2fe7eead31-7daec7db9d2mr533622137.23.1796356070577; Thu, 03 Dec 2026
 19:47:50 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 22:47:50 -0500
From: Anggara Putra <anggaraputra87.ap@gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 22:47:50 -0500
X-Gm-Features: Aa3M54qLzsgbK0xPen4ReFvUqcL-eU5INgEW7ZSN6FGolE3_x6UZYWcWe38Lg6k
Message-ID: <CALo22m3zGuEk3++3g4JNrvH8OcGB0C+j1PLBmKPgqEM4TsnVhA@mail.gmail.com>
Subject: [PATCH v2] cpufreq: Allow a terminator after a full-length driver name
To: linux-pm@vger.kernel.org
Cc: rafael@kernel.org, viresh.kumar@linaro.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

"kirkwood-cpufreq" fills all 16 bytes of the driver name. The
scaling_driver attribute formats it with %s, and its 17-byte
output limit leaves room for only 16 characters and the NUL.

Reserve a byte for the driver's name terminator and use sysfs_emit()
to fit the complete name and newline. Governor names keep their
existing size.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Fixes: 2a4bd9f0db24 ("cpufreq: kirkwood: Add a cpufreq driver for
Marvell Kirkwood SoCs")
Link: https://github.com/KSPP/linux/issues/374
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
v2: Restore the tabs and context spaces lost in the first posting.

The Kirkwood driver and CPUfreq core built for ARM. In the rebuilt
driver object, the 17-byte name field contains "kirkwood-cpufreq"
followed by its terminating NUL.
The scaling_driver attribute was not read on Kirkwood hardware.

 drivers/cpufreq/cpufreq.c | 2 +-
 include/linux/cpufreq.h   | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 4332cb1..a6885e1 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -841,7 +841,7 @@
  */
 static ssize_t show_scaling_driver(struct cpufreq_policy *policy, char *buf)
 {
-	return scnprintf(buf, CPUFREQ_NAME_PLEN, "%s\n", cpufreq_driver->name);
+	return sysfs_emit(buf, "%s\n", cpufreq_driver->name);
 }

 /*
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa4..0f6c0f5 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -31,8 +31,6 @@
 #define CPUFREQ_DEFAULT_TRANSITION_LATENCY_NS	NSEC_PER_MSEC

 #define CPUFREQ_NAME_LEN		16
-/* Print length for names. Extra 1 space for accommodating '\n' in prints */
-#define CPUFREQ_NAME_PLEN		(CPUFREQ_NAME_LEN + 1)

 struct cpufreq_governor;

@@ -353,7 +351,7 @@ __ATTR(_name, 0644, show_##_name, store_##_name)


 struct cpufreq_driver {
-	char		name[CPUFREQ_NAME_LEN];
+	char		name[CPUFREQ_NAME_LEN + 1];
 	u16		flags;
 	void		*driver_data;
