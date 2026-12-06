Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796563207;
	b=nIoMjKe1Gi7MmT2GCG4//t8mly8vg1nIg1IITADdgHvBREyZtqxR/fN2fwh0aXlqwpiT
	 c+cH95faj3+WaoTubSsJ/iKw7DkdsLfYy7urtFvsBrfdbdeSH4PDY4gqAoXmNWF0h05zF
	 7aPO6qnNBuzTXYK06fSyxx/iovDzH3V9H/0UwRQd1ao53ggYEAl4vkPCgdzujOdigdS3t
	 JgoUJ6H2YRtUhOpg55a5Ofihi2HF4zay6fDTL1JOav2MR4BcNX8RSpRFJo73aY+AD4F4f
	 Q4taq8AxwJ3vMk1m6ZdgLSREj0HUoP7HPhA0TXduRQkN2Ykfs5r9IImrAGGwedAuh/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=JknDFP67VdkOHBUj4vDR7vlTZXpWOH47TtTQaxgh4qc=;
	b=0n8//vfmBivQ7BQ0M/PAAztWPYJswTr/ITo40JGgwf8kXCvPu9eeNHg5maBgM5KdOYZi
	 hyNSOMVD1UfTKtJWsSp0LtbTMj9qkEWahKGlemYUJTbDIPFJNSSY2yo8rANiwGYbpAuz2
	 c9SVu/01l1gShbk6Ubo9KYp4h9NV+ZYICTVerv/gIm7KefogQ2fbJarPoCaiAzhpK1wYK
	 rY4lwFEvEGB2Xca+ubURtooo1/sO8vmr+jUoDFbZHQKfq9E/zZvTuI7Ly4e+u2hsaHofW
	 avibwxTtp/foDwOISANB/EnnkFKPElHrEB/Y9TDjFwc2xr5Dfa+H6nZ0BZj6cKhRcxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfRj8uQJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B840606A31F
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 13:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B840606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfRj8uQJ
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f020b2ebffso1305071e0c.1
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 05:20:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796563206; cv=none;
        d=google.com; s=arc-20260327;
        b=qEtW6R/cez4/y1Z20XTpXfPHnXuvY8Tio+CxvfJXrIG5J341+5TfLDSf0eh8CCBPsV
         280l89yOIR/ngIh52Qz0ykadCvlp6nZhQDiX1NGKhNVzfK8IqH6brf/AJIP4EIrU90HX
         IBAcoekatLS+NLggiCF93C9su3qNW2LLwQyFsYrpVRLteNge9QUayGB1SsYQhSzlNngh
         rydFi/9Un8h9RuD/wV4igj5uVWgYfj+31R+NoFIHFt4JxhuxeHCGZNbvkATWflzeNF0P
         eRm0dQaXVW3xerGM5fgxQvGey+80iFx/aLeL9auRrKN7ZAWDJ/T46cvUOZa460lVX3Fm
         Zz4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=JknDFP67VdkOHBUj4vDR7vlTZXpWOH47TtTQaxgh4qc=;
        fh=cwK4rRt+/Js4c+3VEmbPJ1e8WzcGR27MpunX3j3EkDI=;
        b=ItWTy8q1gBQWTr1Pk2P3CzfCo68KFnNKl7RYSv3aAk9VBrrUVaRbYooD80BNN3V866
         FbEAv18B8Xb+UQDDVYYIYDcAhRKV0YzjjU0gXSchDq5YRuW2XdoHcMy2EIzlxfGTa2Bz
         5f484eItMUomLv5W9kA6bKcHQ5QTm4/0cmdVN3MCIRsiOulSKf7oBpLMeLQTm2WZbBK3
         cbYTOBPcRc3SE362/uYh7QzF4NjboA2lfRrXa8modaT3EM1xbbex/hlNSTgkpdjVawwg
         iH/CJ1+s1kAMzfV2wkRPR11fR6oCWVqk5TAI2S7HBGbHRTB/NV0xAKSOLrvtRB5+JbI7
         kEDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563206; x=1797168006; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JknDFP67VdkOHBUj4vDR7vlTZXpWOH47TtTQaxgh4qc=;
        b=IfRj8uQJbVvCPZui9rr2FQkZvcMNjb6MEnwcOFnPwJoNF5f7GpV5XlWIJS0PnkD/py
         ADZdqh+htQoizy/MzYA9a8WK4Zblat5OCo6kXzhhmvMuozq6Pd3ouXo4SrhN4HKhXRN1
         kUIWIOCTSGC3znvce07EMTEYvFSEt6UIsVxKsbTf0Ma2EfTjELwJ/OUw5cz0VmfGbDtv
         Nge+hfVQ8r58nWazSnGLi4dHjehhjxQg5LgYrR82TK9ehGh1hwv0Vl2ShBatVPgS8nr6
         acwyK3MRjpJP0cNd0IumtLvkVTgmrS8JYAdo3K8+ec3sOwH3iiUodez0Z04BwY03vS5X
         9z/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563206; x=1797168006;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JknDFP67VdkOHBUj4vDR7vlTZXpWOH47TtTQaxgh4qc=;
        b=HDSBmeehgBYYtMVhOew8Z/60thczwWxzTF03p4YUkCMrg28W7Tziz5cxuG/jqsdApU
         RblFvZQ+FY/Nr7EPdNVtrQdzv3WGDd+jXUK9Rwr4ObUMt5JSTnPlmWwKlA7sm6k4JYew
         Fy89oAbh0DtU2kqH+Eprr9cPaeK+A59LMSyN6RYecDUYcHC3ZfH+pF/Zx8lMh6tqPR1R
         YlTYEGB533ZWdNihbaJSGf88vuqqjHdtJC5Zd2vFggu9HkIe0LsJTscihc9M2vkEr61w
         3zFB2Lj3226spjBVmj+l24Se9B9g9kXl8Z47il0lKC0QznJc+iwvjp7Xg6dqz69rxA+6
         lhSw==
X-Gm-Message-State: AB4q+uH2La1fde1GQIueyIVxLPOX5j3m91+DY0fNGtbgwGjDzFOit0cJ
	PQm9TUiSBzVSL/Y7dPdWObhzPxy3muwF6nYziQUiIfjknsKVXdbGtQS81u0tFXnVneOn3XpBGRU
	qCDu1L0Mz9OVfmd1m9vHrdCZv7kmgDh/hZ3fOmT4=
X-Gm-Gg: AZFdTZfzazyxQMIPcRRPeMFjPo9It+Jp4C9vg4vZtML2TNCUzmpmmLTrMVS26Dq4Gar
	Otni2eLk1o5XLk2BngREqUCaFageAMZyj2qNd8S3nuCo89gj316qrCXiG/sNqBG/fYKHOuSD229
	sF/DPGheox4/3blVEzkn1SSvrJCzveNpJ13PXQTWhCoAoPYS/APmQPDta7qoTSWrvlbBOVFFUz4
	HCnjCobuIbRsd5PRgzWfx3R0rr8J/DBNyKbk0ASmp3fA3lGOCKcA6VZ47pV429DQmEwHwbr5XK4
	tjKKTJZZkggr+15e49xGFSYlmiHIGUmLxoNfFB7/xu2UvrgigWvvE3yqd964BKXl+SG0tcxPbxb
	5nVS8D2KgDPBHY+Uxo07f/hDecSkrksavo6WZLCjJh7nSxUkf8TRZd9BAz4g=
X-Received: by 2002:a05:6122:21aa:b0:5ea:d2fa:c2e6 with SMTP id
 71dfb90a1353d-5f01cfbf5b7mr6687858e0c.14.1796563205916; Sun, 06 Dec 2026
 05:20:05 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:20:05 -0800
From: Anggara Putra <anggaraputra87.ap@gmail.com>
In-Reply-To: <CALo22m1U85H5u18eH=RUt0bSb8qifamq=5ueGVJeHyxxwBR7Kw@mail.gmail.com>
References: <CALo22m1U85H5u18eH=RUt0bSb8qifamq=5ueGVJeHyxxwBR7Kw@mail.gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 05:20:05 -0800
X-Gm-Features: Aa3M54plBT047d02vzS13_WHtK8dnu_iqYF0ZJ_TXuPStbgTpHGZYN83ueWscDM
Message-ID: <CALo22m0xiyfG-oMK2Nh82V4FeMxUvX3iDAqypaaL=jiL-xaUBg@mail.gmail.com>
Subject: [PATCH RESEND] riscv: kgdb: Use string prefixes for XML transfer requests
To: linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The RISC-V KGDB stub uses fixed-width arrays for two GDB packet
prefixes. The arrays omit the terminating NUL, which GCC diagnoses
when -Wunterminated-string-initialization is enabled. The existing
strncmp() calls compare only the prefix bytes.

Let the compiler size the arrays and use strstarts() to preserve that
prefix match, including when packet parameters follow the prefix.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Link: https://github.com/KSPP/linux/issues/373
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
The kgdb object built for both RV32 and RV64.

 arch/riscv/include/asm/gdb_xml.h | 6 +++---
 arch/riscv/kernel/kgdb.c         | 6 ++----
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/include/asm/gdb_xml.h b/arch/riscv/include/asm/gdb_xml.h
index 0934211..db7aa4a 100644
--- a/arch/riscv/include/asm/gdb_xml.h
+++ b/arch/riscv/include/asm/gdb_xml.h
@@ -6,10 +6,10 @@
 const char riscv_gdb_stub_feature[64] =
 			"PacketSize=800;qXfer:features:read+;";

-static const char gdb_xfer_read_target[31] = "qXfer:features:read:target.xml:";
+static const char gdb_xfer_read_target[] = "qXfer:features:read:target.xml:";

 #ifdef CONFIG_64BIT
-static const char gdb_xfer_read_cpuxml[39] =
+static const char gdb_xfer_read_cpuxml[] =
 			"qXfer:features:read:riscv-64bit-cpu.xml";

 static const char riscv_gdb_stub_target_desc[256] =
@@ -61,7 +61,7 @@ static const char riscv_gdb_stub_cpuxml[2048] =
 "<reg name=\""DBG_REG_CAUSE"\" bitsize=\"64\" type=\"int\"/>"
 "</feature>";
 #else
-static const char gdb_xfer_read_cpuxml[39] =
+static const char gdb_xfer_read_cpuxml[] =
 			"qXfer:features:read:riscv-32bit-cpu.xml";

 static const char riscv_gdb_stub_target_desc[256] =
diff --git a/arch/riscv/kernel/kgdb.c b/arch/riscv/kernel/kgdb.c
index b833408..ae45a5b 100644
--- a/arch/riscv/kernel/kgdb.c
+++ b/arch/riscv/kernel/kgdb.c
@@ -264,11 +264,9 @@ noinline void arch_kgdb_breakpoint(void)
 void kgdb_arch_handle_qxfer_pkt(char *remcom_in_buffer,
 				char *remcom_out_buffer)
 {
-	if (!strncmp(remcom_in_buffer, gdb_xfer_read_target,
-		     sizeof(gdb_xfer_read_target)))
+	if (strstarts(remcom_in_buffer, gdb_xfer_read_target))
 		strscpy(remcom_out_buffer, riscv_gdb_stub_target_desc, BUFMAX);
-	else if (!strncmp(remcom_in_buffer, gdb_xfer_read_cpuxml,
-			  sizeof(gdb_xfer_read_cpuxml)))
+	else if (strstarts(remcom_in_buffer, gdb_xfer_read_cpuxml))
 		strscpy(remcom_out_buffer, riscv_gdb_stub_cpuxml, BUFMAX);
 }
