Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652963;
	b=W4gj6BmeZm+GJj0I24BCFLfqJDtqw/xxQ2oPiLpEeu5l8KnZTiRoL4Mtu6aUyLVhHBoI
	 uI68+3K6a2QAwtkxF3++CLTCHuaEcETtpCmVClRKkpYqb9PBVvbNkyfO408U6+NQywaen
	 n/bc2T2U1lLARY/LESjbE0Qul6Na1lJ9IwBDD+7ArR4yMVjAm1UzqQahwhJCPW0roG81A
	 VQGIeW8c5FSVWrAbTDkTj9QubqHByJEFghTEqECGM3VoapxPQqAAFbOksvideLFRINaDQ
	 G5fZTZs9GTBTLtyzAdPQ6QTCx0kbNw83t08EsGozMRkoabZRt0QhrlPK+o9PbS7wC2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652963;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WOzT5cDhdONs7A2jaeDZw6UlKJagMXtjqWvoie1jz8w=;
	b=J9c0D7YQEt5v0LRQyYv4qfSjc8UwG8zJ7QGuTWNN5p4rr2LvDzjIJ+d9dLwIT5Cmb4hu
	 y17QC/AJpyxNx9M2xCawTAEhvypGZtz8IPhFDK/lANivt4464XEm8lJsfZmfiHU+lVQyP
	 SEK6hwomnJX0kc3pYluDQSJiOBv8BMpzn9GTB3tUHYhxMivwGmVznQUMkm8qcIJGyYT5l
	 KFcx8CfEA7Hwci7Ca1X1rznX/dxZPdEJXWZQ95I2x2HZOqhXMk6gEpb/+3NpBP/bjzhua
	 ZIFZiv5hthjAET1wr2BLWhWNpjbVW+P//gCyCUeXaQsCHF7uurZp+snEnQ4UfW5qJKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KzpUk/Lj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DBB606A682;
	Mon,  7 Dec 2026 14:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzpUk/Lj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49ADB1F00A1B;
	Mon,  7 Dec 2026 14:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652962;
	bh=WOzT5cDhdONs7A2jaeDZw6UlKJagMXtjqWvoie1jz8w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KzpUk/Lj5f/OrqJVNs3yNPSgfHEeJFzy7d2iqDKWEllT/6lt40ub5qoxk5Hb1sTb5
	 yFWO35rPvPXSAQn90W+XyAAjeHxP2TTPgwIBmiso7GpaoO9ffzyICBhOgGdCpsWuXp
	 6/ImlZDKKMKmULptTEzMwx7foGChthoz0BOd17T+a2aq8h332gpV/530n1x7ypP5cp
	 gPNuCQOKT7ciaWTj0Hl5xBKTe/enLei6TjNMZiMaFfkO55RGKrGv+LYAxLoIu/wvxn
	 35Renr+aJOoFevewkn3VCWXTfglTnwZiL6s+fde1ZGISmdUo3yJ1s75V5MPgKxRKb7
	 KHXlXriXAm9Fg==
Date: Mon, 7 Dec 2026 14:16:00 +0000
From: Harry Yoo <harry@kernel.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, kees@kernel.org, peterz@infradead.org, 
	hpa@zytor.com, gustavoars@kernel.org, ardb@kernel.org, hca@linux.ibm.com, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, linux-hardening@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com, 
	rkeilty@meta.com, atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH v2 1/2] x86/boot/startup: Disable kernel stack depth
 tracking
Message-ID: <axa_U0VCTLU9CVh0@thinkstation>
References: <20261123174703.133167-1-usama.arif@linux.dev>
 <20261123174703.133167-2-usama.arif@linux.dev>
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
In-Reply-To: <20261123174703.133167-2-usama.arif@linux.dev>

On Mon, Nov 23, 2026 at 09:46:38AM -0800, Usama Arif wrote:
> Commit 57fbad15c2ee ("stackleak: Rename STACKLEAK to KSTACK_ERASE")
> renamed DISABLE_STACKLEAK_PLUGIN to DISABLE_KSTACK_ERASE everywhere
> except in arch/x86/boot/startup/Makefile. The old name now expands to
> nothing, so the startup code is built with stack depth tracking enabled.
> 
> The startup code is linked with every symbol prefixed by __pi_, so that
> it cannot call into the rest of the kernel by accident. It has no alias
> for the tracking callback, and tracking stack depth there is of no use.
> 
> At the default KSTACK_ERASE_TRACK_MIN_SIZE of 100 no startup function is
> large enough to be tracked, so this went unnoticed. With Clang,
> CONFIG_AMD_MEM_ENCRYPT=y and a minimum below about 90 bytes,
> pvalidate_4k_page(), snp_cpuid() and do_vc_no_ghcb() get a call to
> __sanitizer_cov_stack_depth() and vmlinux fails to link:
> 
>   ld.lld: error: undefined symbol: __pi___sanitizer_cov_stack_depth
> 
> Use DISABLE_KSTACK_ERASE, which disables tracking with either compiler.
> 
> Fixes: 57fbad15c2ee ("stackleak: Rename STACKLEAK to KSTACK_ERASE")
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
