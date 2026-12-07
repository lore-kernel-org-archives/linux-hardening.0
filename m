Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612963;
	b=AzHa9F0rFnIW0QVhFLAUgTzmCltRMdNqOulDRpqEKDML1NAs9qngSgkr0pboJPiUVz7B
	 KuG7PAQtFIqAl7h/oDXk8PFEYE6Yz+EofylS+OtNWkfTr/QNg2N8imGXa4C1kmd4b6uTL
	 2vYg7l+P9Y7Fkjmul8+8ytrJ95Er5tblSlXTeoG1mMypyYMQJZvL0N7qkGC7f2iNXFzWJ
	 HoH4A4tuauJGI8m19iZx+HpffueaMypqBjEmETgL0CKi0CuFBmUL8edrbknsbiifW9N1R
	 cPmFpX6TIXMxxI7REYR+YNhWJhnMtoPe0aaYFxZDQMYlF0hBGr+/lp3Vz5nJ0ikIQUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Ap+MvXGaejsMffsYh8q6dTEpjHnoiRmM6A/4VSxux7w=;
	b=OT6evqizzU9nV1pbRn4No1PFsp1dC/gfjISzG/F1TvMR70UDyI9hW2uLGvuYYNQ5QnY4
	 mnkDe5J03/wgoppYLE7t/0mCQDFBfPzePyK0p0dx0qeFNw7M7J1AbWZWdAzT0xyhxmqit
	 nlboGVknIic5W2HYYTAARQhU12PNVkJrHOodJ74DnWSYduqbqLKLNB1jyU66ba9H2CFVA
	 dVkak7CYgRGOUyoHVTfObhg9Jc7Yj0h+rsE9NdcfcQdQNE9k66ee1F+HXV49scG2WFbrX
	 OUJBfYtWBYIiCmrP09IKGqEfg4pdbfgD3SD0m2NRRfYgWKbZ5tGLKWqKxLdztnt33Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TbvxA2r7;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A67606A33A
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 03:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A67606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TbvxA2r7
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67bee1f693bso1708754d50.1
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 19:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612962; x=1797217762; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ap+MvXGaejsMffsYh8q6dTEpjHnoiRmM6A/4VSxux7w=;
        b=TbvxA2r7JQNV5HrwZeR8/Wh+1bG9WwKkYKdvDkHcKSlGg2JrLJJv6Xn+5ECde8ifzG
         burOWxN8viB014A1Slk2C1VAupOJr1wprVxvyddsg6Sp3VNUAVlYqKQUZTEmWQLaU4QC
         Fnos5y674Gl1gXNK/ZfHlToGBQZhcvudRf2uY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612962; x=1797217762;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ap+MvXGaejsMffsYh8q6dTEpjHnoiRmM6A/4VSxux7w=;
        b=VTlTiL59Q5sxuJWgslWctjs6hPmHrOVzGO5WCnbC3P/Yc94LsSwiZffDy41+kQF66O
         ix5gEA69IE76WtNsfzuAvaUxLY3XtmS4you7hKfD25wlqSbdLth033q7KyuNwDXvr+UK
         HdodvTi67/q4U9zj7U1AQWAIylJaMJlz5bKb/Aw+iK2ATlfEuyjbrMQaSFgCKjJ5HLzf
         uXayuwYZyrs2U4oWvFXpiHO5dlq8Ty1ab4kEYOQfrUHaexLcqcwQhTJirW1ldssIg07J
         rJ4M7j8ar24sodCOaLv+60MqzMAsRjl5I9/vTgSnIjLmRxZVqw82psseCHGa0oO6qEZK
         7Iqw==
X-Forwarded-Encrypted: i=1; AL+hErGppceguoH0BhwK9pEPFHsRr+K9/R+Msnkg98ZzcijMTwZ83WSm31aLJzPeXGnyRqqI0qUGw2kMPMtDrYmW/s0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFimixFh5MnLD9+fZD+AEWZx0D5VvEEXc3++ClmoEQt5ckw1BIy
	IbhBhGaLqpB+8s0f09VFR2YBzO3pvKx9QoALnKLpH6jUhRq2d3EabfSOT7JOUHtV8t0=
X-Gm-Gg: AZFdTZcNtCssWPz0TxOE2EVBIHUe1maV123/yq9R7Dkzyr+8XphXdCto3o86kUO1s70
	lOXlW+eNbf2tF88pWd8/kFXTBml2wfP+9LzdFsOOUa6w7OEC15pL3Ooe/DJKuRQYMJBq8sJpIRY
	3xwIoIdSTYM3IvtNDf6v1k9ARZbjtcocsPjskm221BUQuRsH89/15MuUhIQhLqMA3PYWUs/IXnK
	0PNHRl+nRRYvO2ybjFHtOJ/FIOWxkg/W21U63khGW+R1FGFN96KApRGPBZH7gQOlJSt20S7Sa4W
	o2m4mfRd4A464DYdwAJiC+zvbNdUdvFI98DBjGFFGsSYgfEVmpPLlhk2KRVirsNKP0UUgt0hqqm
	XHsILE5j5GdkLlqpsO18OAikabx3l/hHTdfxRaNswiP02s+qblzojPo2oUSDeCoGWTfMrjSC4V9
	/7RAGHTlu6gJTqhE9IUTO6Mphkswrx/I0CSlF/PNn5fNNz3MmGABtpDa2ozR5HVi5qlOsh706ey
	DjLEN4+v0grJEd1n0g/ifAo/h4Ct2+D51/jrlp4lcewe1ilQFx5VjDKXMMNuTFtkEyOxErtg4in
	J+z6uey3pjA+1m1zeUpL5YOTonfTD/sU/ctQpKoyYlvja3xFJIqJcdLp4GZoOrFnsP/YA1ZWDN/
	CaWynSlzQ7oW/HfFI+ZxpteDeVFjlKh+I4auiSGiSYGKUyO6sJvYo40eowLaag8/Jl8oellpEu1
	i86njxGIRwjJhkErqrz+oNVx8IVN1DwB0plpPAJoamhLgQ+2NoyOJWo8zcrPC+MrDPYQ/0Zk5ML
	3g8x+6bH8HS0HgowlQC0EQ=
X-Received: by 2002:a05:690e:1181:b0:679:9e0b:dc48 with SMTP id 956f58d0204a3-67f72486d6cmr4965256d50.102.1796612962231;
        Sun, 06 Dec 2026 19:09:22 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08875bsm3973072d50.5.2026.12.06.19.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:21 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:19 -0800
Message-ID: <093ab99af0cd962d11d55a003de935ebfefccc36.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 2/6] mm/slab: Enable SLAB_FREELIST_RANDOM by default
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

SLAB_FREELIST_RANDOM randomises the order in which the objects in a new
slab are handed out. Like SLAB_FREELIST_HARDENED, most distros already
enable it, and its cost is only paid when a new slab is set up.

With it on, the same system level benchmarks didn't change measurably.
Allocating from new slabs does get slower, by up to about 30% per object
in a microbenchmark which does little else.

So let's enable it by default too. SHUFFLE_PAGE_ALLOCATOR defaults to
SLAB_FREELIST_RANDOM && ACPI_NUMA, so it's now built in by default on
those systems, but page shuffling itself stays off unless it's enabled
with page_alloc.shuffle.

As with SLAB_FREELIST_HARDENED, keep it off by default for configs which
set SLUB_TINY.

Suggested-by: Vlastimil Babka <vbabka@kernel.org>
Reviewed-by: Kees Cook <kees@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index c4e62ed40b13..dee16cb0e238 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -201,6 +201,7 @@ config SLAB_MERGE_DEFAULT
 
 config SLAB_FREELIST_RANDOM
 	bool "Randomize slab freelist"
+	default y if !SLUB_TINY
 	help
 	  Randomizes the freelist order used on creating new pages. This
 	  security feature reduces the predictability of the kernel slab
-- 
2.56.1

