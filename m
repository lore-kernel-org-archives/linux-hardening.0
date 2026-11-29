Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795973568;
	b=eRjaSMRi3Mx2Ain8xo0kb8ICXciBItTMaJ6rtQguIEn4gHcKu2t+getanB6Udo9OKjX5
	 MvyTYvr1lfn4wd1o4xYVYbn8viElKPRomx8rJf2voy/oVLYESeb9ZQ5flprHbupskqUbQ
	 gFYtXT0qpIeMkmlSJue8iLqb5e07Ka7IfGMEznVYKq1CTj0zH3JBecVtht+ou+nzkVSHd
	 5opL3EnwRVMjkQ0pz77U0YXJePOzj5hB/P3BofxDf3DyvE4fbi2W4/jIpkmqiBk6lHJvN
	 kRUqJzarI0uH3aMBjou6VtQYX2RyQnYMQLYLvTJhz9xdoEJB5/Pwoaa985hGgMCUyPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+V8SQyI+TG06SjyQ5kvuagYGgqH/UYmbaQCeWsKB8Yg=;
	b=XEHiuXngRt7mvMF+2ihUJITcAgh2ELd6Kz1r0b3f92PzTWUBBvror1jMbtQoqzL9PG1V
	 THfot7cdf32jglCahLg9MyVEpXTS9FX+tqLoGB03PwfNTRLLxARYKOUQOKSVScUQL1OiL
	 yffOLA1AFJO8+ACCyc/WQiWpRzYJ9TDaKIES9xqciheErrjLberAzxijvgePfBHjpIgLM
	 mpUXS2Ow16vZtUyswurM9SUIM0K3f2u+V9uKnexdiWcmn3T8boz2Gn0YA7cb/QfIBTfPh
	 REZ5nd4n5z1F6PvY8ajOVYzx/2sPw+DInPoh29/78RbArBBQLwhuxP6AIcIelzdCGMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAmJXDrf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811C2606A31C
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 17:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811C2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAmJXDrf
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5ee029fd76aso6442161e0c.1
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 09:32:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795973567; cv=none;
        d=google.com; s=arc-20260327;
        b=EyDXNH5M6Qo/KUtBE/PA1Cect3dm+bDSWclm/UX0UkWr4h0xopV2SZgbv61p9GeJGM
         rLIGjdsx0J1zKoQHV8jMrLAEN+Ub03QWQcpoM/1pzmoMwg6fah6gGJ7rAF3HBRZYFLJf
         vzFwPML6zVK+3Oj9W2EDaZsXiPI4hKMdsz1Fy9ZBGMRgJ70grGpTjoSqfLIZT/7Ym/li
         VykghDQANgHLLUPHl9LWBXVuK9noN2DiQJCnI7rMsN5qTdDzFJGPqP8JnU7altsURvVs
         McxtAk01P31scaAPIEvKm6F783rFhP59mb3LDhTZAo41xDHA/zrGIkAu3p+mAHt5n198
         PpEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+V8SQyI+TG06SjyQ5kvuagYGgqH/UYmbaQCeWsKB8Yg=;
        fh=DH90VeT/+X78l6+zNCgFIC3kYC3QpPj8fDDnGl5ywPk=;
        b=ZHnSRuFtUw3h88rx6L2x5WpqDqiZtwpfLzPGfAf+zF3D4yu3A/clp5j34p00P44ZRt
         BAPyCfetQYOvQ35Amqg8gfQ4BBBNVLP1rFAvcOSfPcXSMVIm5r8BtB7F7PP8ghJQ8L5A
         BaEcdS+fO5G4S5Zr+UkMzHm3MZKwX71KroXEtldbiTY92Fsel+kpklgDLVjtmdAp0olz
         sOqFTiwGzSwd+OvJ01QWB5/cqIHwzt62NbNtFfl9WcORLuDbBjwBFwndE5xSFAzFTL0J
         OTk2hTfMnbWsGes8rrbVxAZO3n4JmZD3fYmxozXrogmaVzlEpDgseKgIMcddn5kTZG5q
         vkyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795973567; x=1796578367; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+V8SQyI+TG06SjyQ5kvuagYGgqH/UYmbaQCeWsKB8Yg=;
        b=AAmJXDrf8Ij2rsiONS08ZcAmk8TLbxF4kGi7dfHN0AjbHMIpiMvVCx8V3NmXwQYv47
         7ul23/21rOn+ZjrjEANbF0YW0xjdrUDkagiDc7sviF2Y22NqqgfTWMfKn6IA6qPF/zxW
         XQriMm3b5yfSMCyXQbB3JYNXkApsaFCd4BjpYohKAF3T9KJztzXy4JkLmxf23t0KBYEB
         JSthlZAFnvWcTv1jnJu9mBQHMuWyQrqbZmEKkQIhNFSy3GIIWLuJwZnxD0y7ekHngnxB
         nvK97cPC/s6y0gT6s/a4iHE5A+YHQdv5x6eqQ+4RLJgchUzm/T17z7VeemZ1BPB0c7jl
         Upag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795973567; x=1796578367;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+V8SQyI+TG06SjyQ5kvuagYGgqH/UYmbaQCeWsKB8Yg=;
        b=yWlZjFq4aCpCZgpN8qWa7jMmyc+0bXF4im+YiitkCvgKOTFI9/TZrbY5sQypV/Jyyh
         MlTpSQPb9iSVUz3ooEfcKXo73zE6awfOt0Xfu9ad06DcccL9VwpZ3Vkp+1wf5By5RGgx
         kG7YSYnM2lxeiRRHvvU7qjoA9s7UIvK6IXMrcPe9H3qrWu9fP370prtxGlpgB9yjnzUb
         TIgeUsNeynr58AXC7tU5doM6Dwbr05q6KDzoPjioGY9HbzIXm/zh8Va7UD9XM/eW1UA4
         V6ub9GGC5ZvlHv6YCM77p+gTkRGJksxpKHeLTpQkVyvyhBdtW0Su68oFeEMikPCDkfuT
         2UkQ==
X-Forwarded-Encrypted: i=1; AL+hErFMYgD9qX+YEFGrnuKffBTCSJmKt25dE0+wOsuoL7ZfE57m9X+xaKb0pxEUlFULCtiRaIxv8VZqLPwLlIt5a/k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ADDHNkXbrmd7W4z8dTxdW3jehkaNpB98M9g6JdVlwi7F2mlD+
	mpOBsRS7weptkDEi4pR4lK8aeX15rWO8EPOxRfXdiOXdc9wvD0clx1GSN2tS35aux06QJKbb72z
	uLykbrwBHaEEpR9X0FYKPNaXeg9iIVtA=
X-Gm-Gg: AZFdTZdVWlA2x8kV6iY51YPCr8deN49OVWOF/Xi7CeomeOmwS4skpQhjUdxkt4iCO8d
	ZwM6UpXZRkD+eHnTe9Wk0d+yn82evcFkNveXXKS+PdA9G/ukWC6OiBxpEBM+6VW0+YDeblAoc8o
	Li8ZQ7xHTsc5aSmVDpTcAIAfUR+R6FpmO3PY9VZ9aUbBOg1mbCf/2B/GcMhu6M+CKSBI0WsPXWs
	p+fmB7EOPWZFLG79AelRXTVJUMqVE3QJN9nT0Q7F0z2KChKY5m5C0Q/qzO+nu3dhMIVR92cQRL5
	epCSMLdt+Aso+syQY0RrSGffOQEI2vQVyankxZGlayU8mJZV1nlR/w1+zHAIvIxgI7upkVv82Cj
	24MNQpaWEadnmDWEhfF6RCR2+p2Wb1f7vGe/krpRrriH2iIOvnjcagEz/n9n2hVFD2nnYS0gM6A
	yJbICB9zBTkbCas+LfKimPSB6fgNvUW87SirZqpf1wktegEU/shLusTNcItg7PXAJVU7/nNjvP2
	fu6ysNE
X-Received: by 2002:a05:6122:17a2:b0:5c9:a7af:8178 with SMTP id
 71dfb90a1353d-5ee8adf15bcmr18608734e0c.2.1795973567325; Sun, 29 Nov 2026
 09:32:47 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129085612.22266-1-jackwallner@gmail.com> <20261129085612.22266-8-jackwallner@gmail.com>
 <awwD4Mnb1qtKSfHx@devuan>
In-Reply-To: <awwD4Mnb1qtKSfHx@devuan>
From: Jack Wallner <jackwallner@gmail.com>
Date: Sun, 29 Nov 2026 09:32:36 -0800
X-Gm-Features: Aa3M54rs6NnWWd8DfAcfbzEyGARlcCr_aNnA1gjA4XDHyYiKgh4721wl-CPyBvw
Message-ID: <CAPtfcKisZ3vgF4Dr9ZB7gBZh36B0yArp9BcZ3T35SxaZQ-N6HA@mail.gmail.com>
Subject: Re: [PATCH 7/8] vdso/align: Preserve object size through PTR_ALIGN()
To: Alejandro Colomar <alx+linux-hardening@kernel.org>
Cc: Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Andy Lutomirski <luto@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Agreed, that reads better.

I made both changes and reran the fortify KUnit suite with GCC 13.3 and
Clang 18: 26 of 26 pass. They will be in v2.

Thanks for the quick review, and have a lovely day too!

Jack
