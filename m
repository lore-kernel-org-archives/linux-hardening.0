Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355498;
	b=iw+gJ6vGRSB0kdHVueLYDiBsP/Su0QW7t0lBYrHdoOochk1b0wcmlkBo50pwUI7I99db
	 Ha3cV/Qw+1cIV0intPQS1NOrAfMQ0r2CEiPEyMiJqCrhbNEB4j7sBbyhcdPmWKH8C0OMR
	 HlWVQL1dNbo0FHrs7+D+uLZ2hLPOhYr8Rw7ktahJ0X/Ns1vQ6AeDGMw1gfASA5c5Zt/TU
	 eChNxwvcCrsAHmlM4slgI55lI5VXyYaSxfih/Rs0VPH2nFi1xMFweVn4p3TzqxtAI/5tI
	 9vffmQlBSlqqSPFeiWF6RoD+Q9JYJtrjQn+Oq5igkOq3EQqDV0rbbyGxxiRFHJ5/z7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=d4AlNsOGCOMkMKsDoaKKtSBegd9sl2+UN8aTg5jo0tU=;
	b=J/8F85YU31h5pa1qdQccxoj1j1cAGVOKubrMQvnhC9AEwjJ6bvXfpXlVqS375+FhfPou
	 dTU0xyS1+QVsW3YMjxOIgBylKQjjapf8h+q0AC6gYzW4pyibvYyaXevSV7cLITxt/vlOM
	 ON/X9Goj6UCNOY/zAbC43psGmvKbJdAW28iEECzxygtcMz6ZUu+2s0aVUONMxTTNMZTIV
	 5LivDDN6xzbuCB/NXqCM9deEj845k8cSo1sVlBJtE9x+X+sHQ83luXbgD4OU8T2zLFwlJ
	 u5DUcvMnwKV4M9w9xqXyI2jhfDe1DjaKrkvC0Cublzln8ghC8jjRQy6wJoVFR6cBxew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSAhDEac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F130606A32C
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 03:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F130606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSAhDEac
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2db6408cfso315432137.1
        for <linux-hardening@vger.kernel.org>; Thu, 03 Dec 2026 19:38:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355497; cv=none;
        d=google.com; s=arc-20260327;
        b=e46jwhSgAbCW/BsmQwFKIYvQCJMT/rJjvjFLMLGenjcs6wwyHmw00rqVtCtBR6H5y8
         5p4OBymqUj+acIfjR3MfLE5TZMIvp2jtpTotSxcdUyKrc2BGzkvajGqwn7RIw4lSMNrT
         HIxJBH0trRjg9j+uYXFH8mCXjPNYm2tWASW1onKSpT2iBp0sINU2jdGYpVyZMM/TvrBk
         kTZ8N1ke33/edszX9EoZr4l5OWJt9RzvPYEVRGHqh7woH3ojMN1/hYNMtVJdmHthvwrK
         JVbhWBF22es9GtGSWPhtNk5NEhUX6oR/v4ZL3tiP+HPYvreJC4+tdmhmoLYNxafHSd7O
         lttg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=d4AlNsOGCOMkMKsDoaKKtSBegd9sl2+UN8aTg5jo0tU=;
        fh=Eu6IBnjo6BzwW1Qq/J0a1XB3jn8isd4Vlt0AHTeUcuw=;
        b=JnvyM+MrNBNNOgMnQxLMXg+RZ4xJVUq3wisdkUw34wlGABYMHUtYQGiZuTBIZQW0SO
         pR4jBiLwPCoX6Ju7nVlwn1ayzesbXcGLqKvdRJjNNM2DGd0dRitghcIejmbu4FelklpW
         qnFguBOyaQtV4z4lGH1QkP//mnU9HuyWf9X81FSpKhO1jH0wjIxhGMOGW5wJ/SOqRqGc
         Lag4jJNGbrlbd1QbnWZM50VOI7BaVDUGy3ACow1kj25hcTDQTNym0OWv218HMctTH0aS
         rAS+OxcfNzToAcKSDUDY76f5neRcLiGrIPpbKewD9sWFehGpbkv6FfQzbcQvzqQOue2Z
         Xa0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355497; x=1796960297; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4AlNsOGCOMkMKsDoaKKtSBegd9sl2+UN8aTg5jo0tU=;
        b=nSAhDEaclWIQI/EGK2Ju5fSFaSSbqc2MgYi1OPY+HXV2cXvryZCLZTZaF74nsKQ9NK
         HMvYm9wf1VyE2HNvBK0pJe95WQZkW1VitVTLej33NajjrGexmzj/xlzfhA2mQQaoqN3g
         RvvY1yr6N9itVRFLbsiJDCsxo8SK5yvf9LtaKH4FWeR5/77dXyHFVRdU0rR9k94y146o
         Jh2JMcFzzMusn5oS+BjczKMPGofV5XKud6BrBp/PjVFm8rsHbIh08XlLK7p6UK9UcY0U
         KxW1Tglri7+dkNw2SRngNfBI+7VA4D7pZGXrJMtHUKDWgfpi87PjbfWJjO+BkZoAsbxs
         7pHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355497; x=1796960297;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d4AlNsOGCOMkMKsDoaKKtSBegd9sl2+UN8aTg5jo0tU=;
        b=m44CrVB3AC3rgYMlXV798yf0EicpjvqZlW7BZNLqCUrKX6oKGDJSztN1YfxuBtimFh
         sspnUWO2iPQd5U9S/mp6XH4+JYjBZYiPXLh9einhH+qoGr0AdgLcxGOSHmX4YMlrota9
         ROpvGPwFqVtLuk+lztNW6CW500HRqGQp8P1ADVWL7ry/9/NTgtKTvNACL4paR6vd6CiJ
         vrUSHSUrkWp64Gk5vJHojvDs9SdNZvfgmSNUluFNNO0pnDv1MJSDJdZbkOgyny5zk000
         s5Ot05FnU+8lGehFijMBpuqMtZ8kt2WRFdJqIy6WX0oqxXxpY7jb3/ZAQu/xxDXLjJ0F
         sm/A==
X-Forwarded-Encrypted: i=1; AL+hErE90jrRr04S/2imLIZlVo8a00VqQLyjl4tRUOZLrwSHC/aVmOu0aRZTuyQS0Ynpk+OsKOL204mbS5Lr/FBYwPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AYNNCLoNEunEWhHevoJIELQWp1b1L/dEu/E0EWyb+/Njbrtdt
	gVF5bYGLcLY10YxHMSN8+G7ZBJb91z2+874Y8/jcadXv9glMj4WVepldgfCc5H5t/iNPkt7oXg4
	vc2bb6XA1UC+NKbr12I/Oc1fgx88XsYW/N8LtYjWraQ==
X-Gm-Gg: AZFdTZd+bRQk+90Q278pW2kRtCPnvFMOYY0uJf4erjennT7L8DnitTgwEQVqF6TiCn5
	bTumtDR9IF+XBoDehiihVAzKZOeSE0mqoWVB5OTj3YIGnYNne5At2sJs9LuI9w5DRtfDuEAPK5B
	7dN4/8N4Ue2IV4rE/j4lsKyc2HHr7pJ6QQIs+EkzDyHyISckkgqkDNgE8R2C/+CLa3l6o/pYETC
	RlwlOL1x2vtg98bgSOeLhRkOGTNP3fs7E9VP5raJ1JWv6kSC1um11XOOlq3N8MsVeHOEGANnTgX
	j/d6iGQxh5utCzFVTOKMzvB3M2nRucL65m7aFt0ieWZ5sYHhov4QYhBNluSnUB6NBDL5qa6ah/a
	VHE0Er4IM2laYsvdRRJXRn+8AnGCa1j4tvXWTYiw=
X-Received: by 2002:a67:e706:0:b0:7c3:2b19:6267 with SMTP id
 ada2fe7eead31-7daec88428cmr446534137.32.1796355497278; Thu, 03 Dec 2026
 19:38:17 -0800 (PST)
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
Date: Fri, 4 Dec 2026 10:38:08 +0700
X-Gm-Features: Aa3M54oeYLwJOMhgvo2D4orlE7w3rc4CKIAHFo43-OxP4iyRm1fB_SUDc_IaFQc
Message-ID: <CALo22m0A=hEDO3uopK3-gn9LOpJweOPVvPLOFqv=h0G5PkMQPw@mail.gmail.com>
Subject: [PATCH] cpufreq: Allow a terminator after a full-length driver name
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
-       return scnprintf(buf, CPUFREQ_NAME_PLEN, "%s\n", cpufreq_driver->name);
+       return sysfs_emit(buf, "%s\n", cpufreq_driver->name);
 }

 /*
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa4..0f6c0f5 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -31,8 +31,6 @@
 #define CPUFREQ_DEFAULT_TRANSITION_LATENCY_NS  NSEC_PER_MSEC

 #define CPUFREQ_NAME_LEN               16
-/* Print length for names. Extra 1 space for accommodating '\n' in prints */
-#define CPUFREQ_NAME_PLEN              (CPUFREQ_NAME_LEN + 1)

 struct cpufreq_governor;

@@ -353,7 +351,7 @@ __ATTR(_name, 0644, show_##_name, store_##_name)


 struct cpufreq_driver {
-       char            name[CPUFREQ_NAME_LEN];
+       char            name[CPUFREQ_NAME_LEN + 1];
        u16             flags;
        void            *driver_data;
