Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612962;
	b=Y8WsZFjHWMsfpZPV6mwsaXnwWPF9vi0rvZ+RngeLdKeNzPBEpXvTwNSXV4f/3uf5LJIn
	 ZTpEh86b0lymOYK5lsHZptLCVxDsVzsIJCLwJTRqVNpeI5Au8pKJd5MWnGZ6HR/euiASP
	 je8UL1NY//ipencn1+ief5z8spvUZt3FDrJTRLMZOXrrhCMiXAX9og8c9ZP4v8NtBlWKv
	 hWyiTByZvI7uZhYvokKRljuB3u9NkKchmg5B+pjP2z385ZE91M+ZPp0IE49eZ56E8YtdK
	 wZ4uPTdrzoiPImXSfxp+SiW2PxYrZ5Wfs+tXakVPxPeRV2bmDtSMf+ir0IbC9DGsaPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=mPgbQP/aR6D/KfIYUhR3azbtIiGDUTgPtla5hWP1Gpo=;
	b=nfFBM9B7PSeySfxkjJbgDOnPaKP7K/RCijBzsQmPSPINuMQ+E+2a0BOZonAz8OYAZD4g
	 c1uhIxFgNV+EG1HpC/3JX2eYbNTcBsSjjmdg3hqiULTTeaC0Iiv6azLBrKyHv7FhTDRw2
	 eyvCbndLaL1LI8W6yuo5BEdO3L9DTRuli1VPQATgakfb5D3dt4rGvUVxGdakOgJqMaSUP
	 Pdtkm3nVo8SeWqkCSpVWAVpnv+op8wO1NvA4qGHnoNymiKcg6xDdIXJsugItNXTnGjm1V
	 tmZ5eBIk251lnY9NRzmT07yVhXXAkDTvGDtrm7WKwKbqlh/cAFUJx09vNsnM1oyMftA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBt3CW3N;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5CE606A31F
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 03:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBt3CW3N
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b595602a4dso4385417b3.1
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 19:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612961; x=1797217761; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mPgbQP/aR6D/KfIYUhR3azbtIiGDUTgPtla5hWP1Gpo=;
        b=UBt3CW3NYFiNDUPughBkeLiuphNKTlKSeYdVkQKmIGbL/V3eqyM+6F79feJ8BnKPJa
         QLgqzYXYOAdrUDJSUCef6XPswbQI05PwjwqbAuZkPCSwxG8/3Cpekj0j2alip8yApqWU
         f8fvS0wQ74RCHnD4EhEw0vHrwkT/d5vyRgegk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612961; x=1797217761;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPgbQP/aR6D/KfIYUhR3azbtIiGDUTgPtla5hWP1Gpo=;
        b=Guq8RPcKcndSjpEhtOLtsWBYf6yVgaL4i8wNIS7vx/Y4g6aOtgWiruTjf99TaVW6G6
         lVBjIjaYW38JV4rFUQGyZo8FaWpqb3l/gsR1IoTAR7MbKfCxu4D/laeMj1h3VYW9w6bJ
         RTNfH0MzKYFmz9kWuXamW2kiemF6NeZpCsg/8SiajooUWgt7+Toyf1jZhD5wMAsJ7RX8
         hDeaR1iMHhHOyPlWXg723BLxuKa26eL84vyno8gjvbvYZLJMAPgpkeFx9oPSs7a5+wi+
         aVU96esw6XDjNky2XnRxaVDEAIOywAoyrvx0FTNPM6SvOplqgQzhytcqgUZ543cPOR7h
         snvQ==
X-Forwarded-Encrypted: i=1; AL+hErHVvd4iWXWV3iOmQtCBp3tTeXeuj8v5QBZ8JEd/dqgJs4e0owm+MLOEJiMCdyLT4n79DU0oi6FWn7TBCohTFWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7AtSErjTxU2BADBbZXWLsJdLLVQMFzo+KC1GtlZN1uspxenLz
	k8PHlWsrzcfhIQZdJFpAj/7+/dxF8kfTUHNnThch5R/qW5qy/Q9W9PlmTKDEf1Mjskc=
X-Gm-Gg: AZFdTZenoZ9h6o6/8FsEwnIX9eKzpu1F5E+dwxHJEuRuDiFGyuknWBslXkhGoo4p/ia
	VvfSPOrhKmDmEEx+07jHNTq+L2XcpkZVbuCBxGeKqqaAFo61qN01v3ThqFeEalswaNdZXybVqGB
	iinilTYin8bzuL7EASYDC6UxV7IF8xeq5Pu3mLfHcSExtdfCBOTfktobA06NgaAH6DS8DyZI3pe
	LmhkyYC1XM8fuKR3jOzkygJXKHqPAKXvfK+I+NJNRePM13RmVD3RUHR8lTkPmPvPmyD+pL3wTU8
	dL3I7BE93weDx48RVsNzSS237L0Ac4U/NQCs58TwbOXboLmxuCSMSclt1rPUYaajXgFsIq73CCu
	GdoBJy2drjCgdqBEMeRcAoKiIgU5b0Kkixu0uMGcO6+5GKDow+nmJCfs2GPRZL9C818IC5XEzjT
	cFVt27mD2sGpltMw9aN3WqbYq6EKlvtm/rZF+hArbMCIQeANyJwaFQPsOJlGGSnI3+9dYvgo3GH
	v0DtIPmySEn/7LJEZxbKc37avBOrySS5ivC/0YUBD63UY5rPuhwy1AIaizjl75/r5M7U6fDsFNY
	p99/QFWl6D6FgTLuiILJZOgqO6m+L2ZF841tnm7xJ3YWXpzNTu7gI+iDBitVUJIl66jaBc8klEJ
	9DkxU7p7AF4LprzVb3kRpmbPEvHnpRfO25Mw4H6BOpBF5n9bu+wbZmj+v6FmvgvUI0f2FMRwUrU
	G3DuFkoGpG9gtOknk+Emz4+uvez2f5XT5/MvXfiktg020gS27nCmeqKbvbcwbCqwJQxhnCYlnuw
	9n7X0jmlOp6K/8aP98XRuU=
X-Received: by 2002:a05:690c:442:b0:8b4:f1a7:4190 with SMTP id 00721157ae682-8b660dd2e3amr33272647b3.104.1796612960970;
        Sun, 06 Dec 2026 19:09:20 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660868dacsm40568167b3.8.2026.12.06.19.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:19 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:16 -0800
Message-ID: <c44f2a374ab682b8f4488b3c0a33c383f783f344.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/6] mm/slab: Enable SLAB_FREELIST_HARDENED by default
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

SLAB_FREELIST_HARDENED obfuscates the free pointers stored in free
objects, and catches naive double frees and frees to the wrong cache.
Most distros already enable it, and with sheaves its cost is small,
since the per-cpu fast paths don't touch freelists. Measurements also
show this quite clearly [1][2].

So let's just enable it by default. SLAB_BUCKETS defaults to
SLAB_FREELIST_HARDENED, so it's now enabled by default too.

SLUB_TINY doesn't rule SLAB_FREELIST_HARDENED out any more, but configs
which set SLUB_TINY are still aimed at the smallest systems, so keep it
off by default for those.

Link: https://lore.kernel.org/all/auITixAJMfLtfa7i@chrisdown.name/ [1]
Link: https://lore.kernel.org/all/179312451613.474906.1475329637924619088@kernel.org/ [2]
Suggested-by: Vlastimil Babka <vbabka@kernel.org>
Reviewed-by: Kees Cook <kees@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ec91a4cc6c83..c4e62ed40b13 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -208,6 +208,7 @@ config SLAB_FREELIST_RANDOM
 
 config SLAB_FREELIST_HARDENED
 	bool "Harden slab freelist metadata"
+	default y if !SLUB_TINY
 	help
 	  Many kernel heap attacks try to target slab cache metadata and
 	  other infrastructure. This options makes minor performance
-- 
2.56.1

