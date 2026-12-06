Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796563316;
	b=1gdPcSAt+vSwOSzyf63lrV/l3AlH7sJao6bYLHFptrDzvN6ZsN5B/21sZgSyig7UF/B/
	 P8Bb9UMmZWBQp5PGOstj+3j9fm7PQFYc6XHbVIpBwHRJmnDMipikq8blLQE4ZYe/gkDk2
	 58VBqihK8pNOIEQiZa1hBH0ug3ptGYrjc2WdoPH7Q/i+9sGyjR83av2G5kZnRLdWG3SYy
	 GrdhnsOcf8U9BAh7cYzVOX92mqCx98Lsb7mU1FrIPHvYGfO9QrNRyATgUKHof2esUyiin
	 JDycTePTacHNe3CkakAjvtrqhgFy42RLybJ/2ay+P7QCCuuPKQocuTMBROGC4oYFGHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=HzTHHQus/Gih5oAJXc0WBchxXy7IQvxt22Tuzx8tkrc=;
	b=OQVwSKG/ZSlwcXDnlxBYnWV3p13c2jQ/i+61sE0aPLztF3Ak65s6B/XHuJpyFe4kYOcw
	 Iw6MLmqXX+mLs2Rr/xaRKChFW/MZ+ACG5VCn4Kf3XMfo7DpVkzIQln5cwpVKodqLAiuWn
	 ZsS3mCzNqj6Vy//aSS91HAP26ZReMIbW9fOgISTOtesymvsjaYkvOt+Y6LEbVvNpbsnkP
	 +QjcFq7ImDBuJMrtUILQVaGdZyhGrTpbniLchuxnx13kpUf/BLJVa2kRt/RpVqXLJR9EM
	 DFzHE3c/WwIOXYIiKmti1KnrwOG/5wlSWBCtZ4J6WLPwdtv7vt81cGnrKrgnMKfmJBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Sg/BWzpb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8848B606A31F
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 13:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8848B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sg/BWzpb
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f037541aefso78970e0c.1
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 05:21:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796563314; cv=none;
        d=google.com; s=arc-20260327;
        b=dFRyEnktDiaAPHI7lLDKbTva8aazv8MJ4icmMBbUNsaCbDwjRu+SmkPQ31i+wvcup8
         RNnsPrl80EHs+fAqQ82IAgu9x1scHQ1iQvSevjtd9adDKOlj+rIbdg1jCXuzJWvbBjMJ
         MlD838Zy5lh/c8Z1kI6gVpDPeaQkE4gaov8J0NG/fEViOD9XwOGliQHtUgkUxXX4qKvF
         vEKs/S4rwXgljTsBpqPCC7NArpp/a0uIqdnMnUHEZ3pTH/XgnwaDu7g36zWJEyF2x2ID
         fcXOPEtWw7StbdrQB4V991b/ozRs/Hhv/l8OoeIB9LOWSnNfdkbMT9a3fWu+dixohuft
         DcNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=HzTHHQus/Gih5oAJXc0WBchxXy7IQvxt22Tuzx8tkrc=;
        fh=AxW3TA7SxDKjU55frFoYYzqu3RIC+TtugiwnQJl7CeU=;
        b=a0XnFMszl7dffVabpZF+HV9MGpucScv03xPDXZ8l0tIU6WvXbpN+kxUJIO588WxKw6
         S39uSXhKIvwCIdzTVCbHvvsP8NWekk7ORTxXBSTr2vQPCqxt+1vjYMYe4OJZZ0ltJG5A
         Hmg1RHTp1Zs9Fx2xpoqxbZDEfPFAudCof1Mile9555g4ZaY2O4/B0rBT/P+Ds2kAhkkN
         cWSjtZXmIkqUrBhXWY/jRcapkjpkiIRd8XAA/pjLo1wd6HnEjenqoYg18ZJnA7xDChXk
         vBudxfO+qK1UoLrecKKzE8GC1+G/xPEB1sCfwLc/V8bz+46tlPfBm3gGtYLZxF7iIoty
         +kSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563314; x=1797168114; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzTHHQus/Gih5oAJXc0WBchxXy7IQvxt22Tuzx8tkrc=;
        b=Sg/BWzpbQmpwMkRgfNF5AsM/XXqhvJ6/DXamOgZwhUK/3DKfdM5P0HD9OX9sHHWMdn
         8oouA3+MeJ8/0z4gBPFOkt2wBsv1h57RwdGt9SAzjuo23aco5WQDRtiGpVhbxxwXSnLy
         4ego1+SMx9dCBfMHf8DaDkevhAGc9Wz3Dn6JNrtdG/hhNH7sFiZ5xvfGIS/4omK2/9Sa
         us2D/qxY+cal7erKqorZtgCuhzXeALVkJDuaonzYxmu4f2cPwjfVrRdkJ04aT0jAoN/b
         F09RFVGlK8i57RwU2K5IX88ZXi007oN+17OOJLkAbTqRZWslDHgUKDxPFYlegVcbzAEV
         PJqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563314; x=1797168114;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HzTHHQus/Gih5oAJXc0WBchxXy7IQvxt22Tuzx8tkrc=;
        b=rb0BvpwRAOKKaFwubanNfnFVXltn+8gD33An6U13bOQwkBvU0btOP+u11XNM8LIBip
         V9jKNE9Gw25pAQJuWYk2VBfzZRdEXm8qnFcEnSZFV9hAnXPm2OqbSuuC+zAx1GUEH5U8
         Ownq57JuWa9Ga+I1WJxGQgSJ2z8S2rcbItaYta2kLHQxfSt/AAVd1a4+/nNBnZRapZKz
         Meq8Kiuhb3rM3+4btxZaafAxlNmjocSBYxgDv66bLZm8nXeF71rXDndg1/fTcaosOXXc
         /v/W8UQQ9gqIxGTrh/AwNkFHsLHaJvOMT0qiNVk2CKceoXEAO6hr78oiuSX2pHigo2tP
         26Sg==
X-Forwarded-Encrypted: i=1; AL+hErERdcZPWEDqAwzfBgM8vCfegf+IOhoNVS3x50NXP/ZZD+4ZWWZETEansfSRVO56YD7tUY8tLqwDYixqq3aegvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmL230+YRJHQKQJERaxqOorIBuZVxrm3Fq+6xQxbO82HRwmcr3
	cjPC5Itgk4iupJHVPIKSXjQQv8whYXs3rR2vKyuxM99HB0Fq2S5S3UraKUTwuBrqGvo319YyHFn
	3+waXjNPXXrluajuAyuQFhHtN1mJdm02fC1Px8cU=
X-Gm-Gg: AZFdTZefZRN3Lwcp2Q8yv9KSJ/h2RzPAKkR3fdoW/Wg1MZn9jQ2Hm5JaoCvSy5IGZ1M
	o+7mNTh4KmhSfEcvOcdvLjB1UsPkIovkB4qYDrJsdOXtbRUdM1wAFEOpeBQDb1pLijFfQyYo58k
	GLRtGNIcPS2WgJ48yA7RaJahKqkcmAF6pwcmtI6eVZAIWG7jx6skX2QJ4OINt+wb243CghId3hW
	gWPwHavFmWJpm8It3ntzwygugyAFFJsLSe3JrMph8tk4XW7HVJZeCV0XG5umDwbABjhKWnIZFsI
	RdjI18elBNFy77sIITxhmSoVt3nH0H/wAt4NvCahau8abZCCcrmRTfklFN4c6vF3ZSOcHbv1WM8
	mLfLpNPkE3qXYx2X3jc+DUr4oB7CV/ju8SyDzLg==
X-Received: by 2002:a05:6122:3a0b:b0:5ea:d32a:16de with SMTP id
 71dfb90a1353d-5f01d0d6d8fmr7024686e0c.15.1796563314561; Sun, 06 Dec 2026
 05:21:54 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:21:54 -0800
From: Anggara Putra <anggaraputra87.ap@gmail.com>
In-Reply-To: <CALo22m3=RDXwU15tdmBTjj5wnZKwC5SgffJ_VnDH0DT6zebkpQ@mail.gmail.com>
References: <CALo22m3=RDXwU15tdmBTjj5wnZKwC5SgffJ_VnDH0DT6zebkpQ@mail.gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 05:21:54 -0800
X-Gm-Features: Aa3M54oEMe48mm71uF7ai33zSGmaG1ngEb9EzkrSSLlJPKrHgJt9K6lllfmyw68
Message-ID: <CALo22m3sjUA+eqe5M9u=ZV6M5WeTJtjvTfa_dhy+rPpR45i4Ow@mail.gmail.com>
Subject: [PATCH RESEND] soc: ti: Allow room for the external wakeup name terminator
To: linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pm33xx prints the RTC wakeup source with %s. The ten characters
in "Ext wakeup" fill the src array, leaving no room for the
terminating NUL. Reserve one more byte in src.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Fixes: 5a99ae0092fe ("soc: ti: pm33xx: AM437X: Add rtc_only with ddr in
self-refresh support")
Link: https://github.com/KSPP/linux/issues/380
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
The TI pm33xx and wkup_m3_ipc objects built for ARM. In the
rebuilt pm33xx object, rtc_ext_wakeup.src contains "Ext wakeup"
and its terminating NUL within the 11-byte field.
The RTC wakeup path was not exercised on TI hardware.

 include/linux/wkup_m3_ipc.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/wkup_m3_ipc.h b/include/linux/wkup_m3_ipc.h
index 5e1b26f..087d6b0 100644
--- a/include/linux/wkup_m3_ipc.h
+++ b/include/linux/wkup_m3_ipc.h
@@ -44,7 +44,7 @@ struct wkup_m3_ipc {

 struct wkup_m3_wakeup_src {
 	int irq_nr;
-	char src[10];
+	char src[11];
 };

 struct wkup_m3_scale_data_header {
