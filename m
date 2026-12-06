Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796563265;
	b=vwVi388AC+cFWAB5PUX8jIhVvuiekKDlwcjzK1qt8PkUcFFOMNn3TbT3czZruwSIh3+U
	 lfW9pYLR9v0nTSE8//p03e/yX0ZxahKpINeBCa/3zWZAbBfk/HY7JBFKV7JIqfx4SWV1G
	 q8Tpd6AvIBiYwXEpSemyTtqwnEs6+6b2EpOuLnnX5IlnHNXSTIKdloKC5EKEpr0+XcKcc
	 /Xk8DAKimGhefqqrAPO0Y/mKa2xrT6y5R1nOMrW5mXLUZoNGAQCX4VlGkIdJ1TRFKz+1Q
	 xb6UuZwXl1NAAhwnZrB+LNWxkFP8cXBKJG3fd2tM2x55eTYo021KKl/OEFiODEKZjnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=SBcCfxS9SN8jURUMlDRkd84hVXa9/riC2j78OVYJXIo=;
	b=XOWLtmcR/ut7vB0pJkpQKKRt65JuY4B/yuNISmE7vc3Dst0pmjzqG4cuELMA55nuXMKg
	 GsqT2Iz4wuPZbHg33ii6ouxwwJu+V54e07mWsVztWCEiwBcLcpFj717xXP3B/gZHPQ8Iq
	 nAjobyF9pMAvCFrzuQU9domqXS2cT7Uyo4/zMT0YsbS5rURcd0JCYEV+m1qw1USbw7ts8
	 FCAiVPPAKu8QaERvHs8odZa9AxKedT77RVkpFbKTz8iPZJbI7J/Rf3Oz9KQJBpdx2EPaI
	 BBeOLRa5wGvPvydmBcCfBUKXUYz1++fWphXo41Xj1L7OXOtwx/agPrrH4KZgBZl9SIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgWysN6O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED6D606A321
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 13:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED6D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgWysN6O
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so673694e0c.0
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 05:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796563264; cv=none;
        d=google.com; s=arc-20260327;
        b=AH8GC4f4RQTz/cYgrSVE3MaL8yv+s+wd7TMArHLrFi7uMg6XD5f+0Dy2F7CuAY5HSW
         CBoAh99VPZN8VLiX2q73LLeCXXEPyUTFTA35DqDTeyEG3XPrejBbYZEn+vZ9a0Mk06nF
         Ov3e0r3L4O8TgG58/KmBOpaJuIjh5kKHtzN6CAmefueSGGJOb4tCgQiaaKh0PaAtnNBb
         ZMhRxabBhlA1fIukRaC/hFFGVNklHikh+aBY6OLKJqN71qFJW2dB3K2jvFCdUUHOelfV
         3RcVpbljSrR1qQLZ8FakndTaMbj3XFCRG6ymaeQAABSN4M6L6l0jyEv7Yac3wjVReyPy
         KhWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=SBcCfxS9SN8jURUMlDRkd84hVXa9/riC2j78OVYJXIo=;
        fh=aaDLLZJxQNdFl7gLAo9ou8oeWDchoacr12lJH9+NxJU=;
        b=Lk6i7b4a7LQVmmNjCEzD5J9O/5jD9+FN1oM6aDKs/hGrzOrgwE5RIpNBV8SWNnhXQh
         HmxlDNsrwaNkRDr1MGKBgVwYeDtNwLGY5T/hPeJzH6b03L59cM2SBYwTPMrBgovmGP5f
         IzEqeYr+CHddGsJ66CuyNe/e4AAGlEJUfxIXWpWY8gYF3LAU4PdWKX5uZaWOsRMGH/nC
         DwpcSKoOPinU8zrcKfpEgFOSeG9Pe7mHDV5y2OZbBNbhZUwhKzxTHRZmM926ZPha844b
         5AH9jygLPZKIiLjk5DTKlIofBtXAh0HjU1cH+rnoQqp5BFKBrEVmYqnuHcta6SPmo0pK
         ir5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563264; x=1797168064; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBcCfxS9SN8jURUMlDRkd84hVXa9/riC2j78OVYJXIo=;
        b=bgWysN6OX2NIA8eH2xNGh3fQOm46/izNJHWjWPU4Eem1o3SGRo3SGGW1WW8M1pyijn
         mOQDSvo2oIPK0O7ShYsWu7NOZaKkNe2xHRdi1USeOCh29rw9H4q4V/WlPsvATdmdZcDZ
         RnKTFtTgZLt9NVNefSzNJ6kQ/e5doUW3+ykp9JiJwripY1MOdqpiIoTlrn5EhE+rlARn
         QjnAveNi6woUFJJxnTvw8BIj4EKaoq2y+UStkBgKkC6QSJBokqysEj/PRQEj5GG+DsxH
         8eTu1jAOpFad/aHLk4MaGEGquiF9TBE0u+5xA4KQ3ajE1VZ0vamQyR4+2x0MzSW3LOSm
         9FKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563264; x=1797168064;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SBcCfxS9SN8jURUMlDRkd84hVXa9/riC2j78OVYJXIo=;
        b=BOzJHqOoYyh+nLV2eY2Kx2zEPvhsKjRfRtlDbYMHZp8rwd9FlM4ogoZe4bGbN64CYc
         904SNGCYzXDPpvZBnodH7tyc4UwemEb1WiT33nM6dppYLWJcfUSfW9NrD043xRpGkK0B
         zDQCN+HCpa8Z2MCbaHpAJUCydsr7dp1OhYMRonUOk5hRRdTTyYvoLJ0hcCE1ACCaD6BI
         520deeUHITmlA0FLw1knh5TuSXcrSDommWdJVzCpHV3oqDZbwP/see4niDgak5fiaXMm
         YZf8KRVz7OgvlGxm0tE3ENQZlEmk5O4tLIov6+X1V1u9DkG3IFYSsb5zxZN0JiORKYZg
         qseg==
X-Forwarded-Encrypted: i=1; AL+hErFOfb1jTlQys/82VI6JUkfGsMrCRa91CQ7ESAFs8Zjkj9ozBJ4BIGDhoZUqsRwRjtWhQ4JDcMYWt4TGI1QKa0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHapqLehvO7GTk/GNZQIjV1yhZNSW7kM+0QUeeyfpZaSThMyBRr
	R/GhrYX4tBEVdozPkcpu5VM0dooJWeoXvYB3IZFoQkpcmdqk6n60VSmTSrziR1gASKkRX2CFEWq
	gp/pF2MdhksQtv77euGly9OtOAOTfT0zWeesLq0w=
X-Gm-Gg: AZFdTZe5ljH9xnOMPiDOOUP8wMgBKYdlbeyIt4KvKbF9W2gR7TS64lnr7ecd2T/wFYl
	AlYp/ttfYGqsn7dh+TrKT7BOgRne2fvkPWRkXyFJkS4pHj6qzuUiIUu0di3IqcySAj/sYS43NaC
	c9MSw41ZoZ7NH5psrHea1Nn97C1FKaY3MtJ52IaMllC1dsUX6ImkbwJtknFfM1JMPNqVzdzp+dX
	4HesIAxHpdpg6kg63nCgI6JGpjqfvaXmcSJGRw10eJccilRQv9aedWH4/8iSTH2+DK6/Txz8Cz/
	ERSnAJBCGnQBKVI3NxCTk83/xJ+/bkiNKtAROfVDMX+AOelVkdpveXw8Y0NW1CkDqc+FN1pBPbu
	E8yqttOib11Bp4RVCUk+IEO+PttYxv5glQQ4PbA==
X-Received: by 2002:a05:6122:6e09:b0:5ea:9218:eac1 with SMTP id
 71dfb90a1353d-5f01d0eb986mr6238035e0c.20.1796563264317; Sun, 06 Dec 2026
 05:21:04 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:21:03 -0800
From: Anggara Putra <anggaraputra87.ap@gmail.com>
In-Reply-To: <CALo22m2iYci=gT-f6FcitM5T8OBTLfoWJhPdUe=2SyLNPxU5RQ@mail.gmail.com>
References: <CALo22m2iYci=gT-f6FcitM5T8OBTLfoWJhPdUe=2SyLNPxU5RQ@mail.gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 05:21:03 -0800
X-Gm-Features: Aa3M54o15Bqmj1FTxdA159qJy9TtFcRd3oxVjyp47SVm2nxQfwUrWpYkjU1sflU
Message-ID: <CALo22m32sc656u-bjJNvavw1QaPNY_=v-BRS27PB1QnwF_f+8Q@mail.gmail.com>
Subject: [PATCH RESEND] cpuidle: Allow a terminator after a full-length state name
To: linux-pm@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Armada XP, "MV CPU DEEP IDLE" fills all 16 bytes of the idle
state name. The description follows it in struct cpuidle_state,
and the sysfs name attribute formats the name with %s.

Give the name room for its own terminating NUL so that the
attribute prints only the state name.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Fixes: b858fbc19197 ("cpuidle: mvebu: Add initial CPU idle support for
Armada 370/XP SoC")
Link: https://github.com/KSPP/linux/issues/375
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
The mvebu-v7 driver and cpuidle sysfs object built for ARM.
In the rebuilt Armada XP driver object, the 16-byte state name
and its terminating NUL precede the separate description.
The idle-state attribute was not read on Armada XP hardware.

 include/linux/cpuidle.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/cpuidle.h b/include/linux/cpuidle.h
index a248534..a0f0fea 100644
--- a/include/linux/cpuidle.h
+++ b/include/linux/cpuidle.h
@@ -47,7 +47,7 @@ struct cpuidle_state_usage {
 };

 struct cpuidle_state {
-	char		name[CPUIDLE_NAME_LEN];
+	char		name[CPUIDLE_NAME_LEN + 1];
 	char		desc[CPUIDLE_DESC_LEN];

 	s64		exit_latency_ns;
