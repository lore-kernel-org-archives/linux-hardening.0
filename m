Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617259;
	b=w+CI12R2I56+kI4maRVlHTz/fGZJcSSZbQBcP9rPJ+BQ1+chcOd419jt86ZjLbTh06WA
	 ZuqZ9cLKgR74yHptKYk7erA7EhTfbZP80Uk1MxgrglFuFuCtWOXYXM0VX+TE/G0uW6Ykv
	 TWVjMCmcATRjgQ0P9j7AwLCj/l/jbBRZziqxh9uZjBk4Vmlw61NXGpQtpZjbOWHFNYr55
	 B+wRMwYE1T4Kozi0EfROnQ1hWkRMp9vw5CtwaMwvxLht6sa0+LvshL45bgzVObao1K+41
	 wtDalDR1/8yk5/2vecjukV0SdMXgH07lRPjPOWNapUBmvhyOvQKbpaYDFp6q+EvECog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617259;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3Ci4dSAwNvppahxfQs03fkrcE2qy5H/fjXQ78pyhvuA=;
	b=bWbxBKzewYAEmhqwKVFpwnd+PdbK3ERjgY2l+vvKr8ma5xQqX1aw0cpX8B45bcK8AJXD
	 ocI1S7txMkg/JARwaIoywvVuaXU/KgJts6sfyhxVOu3G295+EXTeES37djBclxIBKhjjD
	 SGlAyyTKICmn6Xiptz+a9AVliZ+BROw3DsJjTEBodCgKHu1Ozf1KytDv1FVSPd/lhTysu
	 WMPaWHe3ghoqCit2q+z/BqRXur5v3kuxdkMrnP3WIEbuAxb0HwGw61MCMtIv7ZzERM2ru
	 Vt0IZFmIZEYF9WSipw5bf+QqlSRS5Tu8gzXIbPhWJCIZ87qvP9f99eDLVujlfU1A5jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOszevzQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1657606A32D
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 18:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOszevzQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797661F000D9;
	Fri, 18 Dec 2026 18:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617259;
	bh=3Ci4dSAwNvppahxfQs03fkrcE2qy5H/fjXQ78pyhvuA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HOszevzQA53iSdldU2NO56e3bHyOsYjtOlLtvHgrHOkyapulYjgIp5ggskaJvM6GB
	 Q4zjQx0g/lLHVHLF4YGs59fmBJXK1RGx3D4tiRduoxoEnlh+/J6SwdJapuAU36M3Kd
	 7uhzE4CZCEYgR76OiEfrNpfEmPgrRjO5QzMmHMPoa0EuN9sUsOxGRYR9T8cYE5ePxA
	 EdVqhIl4L/atqXQD17qlRsgLBmtCz8tPR5OhGlJx2ph97U9OWCMBzcYNNxlb5T5PIZ
	 zTrt0OQ38izIDxVRRaX+jzdR3sOV8derayh9KIEqRdORLOIdbgv7/wKvgtafW1uPU2
	 TukV19ZTxJmZw==
Date: Fri, 18 Dec 2026 10:07:39 -0800
From: Kees Cook <kees@kernel.org>
To: Kyrylo Tkachov <ktkachov@nvidia.com>
Cc: Andrea Pinski <andrew.pinski@oss.qualcomm.com>,
	"gcc-patches@gcc.gnu.org" <gcc-patches@gcc.gnu.org>,
	"linux-hardening@vger.kernel.org" <linux-hardening@vger.kernel.org>,
	Jeff Law <jeffrey.law@oss.qualcomm.com>,
	Richard Biener <rguenther@suse.de>,
	Joseph Myers <josmyers@redhat.com>,
	Jakub Jelinek <jakub@redhat.com>, Martin Uecker <uecker@tugraz.at>,
	Peter Zijlstra <peterz@infradead.org>,
	Ard Biesheuvel <ardb@kernel.org>, Jan Hubicka <hubicka@ucw.cz>,
	Uros Bizjak <ubizjak@gmail.com>,
	Richard Earnshaw <richard.earnshaw@arm.com>,
	Richard Sandiford <richard.sandiford@arm.com>,
	Marcus Shawcroft <marcus.shawcroft@arm.com>,
	Kyrylo Tkachov <kyrylo.tkachov@arm.com>,
	Kito Cheng <kito.cheng@gmail.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Andrew Waterman <andrew@sifive.com>,
	Jim Wilson <jim.wilson.gcc@gmail.com>,
	Juergen Christ <jchrist@linux.ibm.com>,
	Dan Li <ashimida.1990@gmail.com>,
	Sami Tolvanen <samitolvanen@google.com>,
	Ramon de C Valle <rcvalle@google.com>,
	Joao Moreira <joao@overdrivepizza.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Bill Wendling <morbo@google.com>,
	Osterlund Sebastian <sebastian.osterlund@intel.com>,
	Constable Scott D <scott.d.constable@intel.com>,
	Siddhesh Poyarekar <siddhesh@gotplt.org>,
	David Malcolm <dmalcolm@redhat.com>
Subject: Re: [PATCH v18 2/7] kcfi: Add core Kernel Control Flow Integrity
 infrastructure
Message-ID: <1797499030.e042b2231534b8b0@kernel.org>
References: <20261217065331.too.717-kees@kernel.org>
 <20261217065339.314033-2-kees@kernel.org>
 <5F7D0C5A-1F6D-4E85-96EE-2D5938356374@nvidia.com>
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
In-Reply-To: <5F7D0C5A-1F6D-4E85-96EE-2D5938356374@nvidia.com>

On Thu, Dec 17, 2026 at 09:10:27AM +0000, Kyrylo Tkachov wrote:
> I'm trying to review the aarch64 parts of the series...

Great, thank you!

> ...New RTL codes should be documented in doc/rtl.texi with their semantics.

Ah, yes, I missed that one. It'll be in v19, next to "call".

> I'm not entirely sure what the new code means in the context of the GCC IR.

It's a CALL with a check in front of it: (kcfi CALL TYPEID) loads the
type ID from in front of the called function, traps if it isn't TYPEID,
and then does CALL. Only indirect calls get it. If there's a return
value, it sits inside the SET:

  (set (reg:DI x0)
       (kcfi (call (mem:DI (reg:DI TARGET)) (const_int 0))
             (const_int TYPEID)))

Passes can treat it like the CALL inside. It's a code of its own so that
the check and the call stay a single insn. If the target could be spilled
and reloaded in between, the call would go to an unchecked address. The
start of kcfi.cc has more on that.

-Kees

-- 
Kees Cook
