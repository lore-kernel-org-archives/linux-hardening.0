Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490759;
	b=xI2KrY94GXiRkpjHd/wQhF8AL9FhD2fPcebeHJcvNQh50SrAWU1MghxyevSoiYN4RD9e
	 Cq9nm9+FB6XpCCRYTRB5CLQvjrTZEXD3bzApCzXzCoD3bjwJC5p4Ha2IK18v7Q/wq4s5P
	 qdDmj1gNJHCjuyb3N5d7hK4oaP8UrZqsGcxMuub1EjOetzO9eRSqtD8aIsX+Z3QBFQQNZ
	 +uoSHHbrMAQb0vtEQGFyo1o0gHN148YDLY6dYjbb6LZ20Xtu9I+AFIzmzdMxGAyhxql7x
	 iBeq1JxqYFw6LMi+Gcaq2aiiRL2ayiEqsEo/7W1Qykmy6Ab68WJn/kgbUVHXZHTFEmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490759;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=woC3CagTmFecVnZZUR7bWI/ocxhiNzhMYLiXvAeKjKY=;
	b=UJM5JICJCjAqPOM/sydO1+YpovjVCy459dXGqcS14KOExD49KjGF6/cBpU9RE9mYQrYb
	 Or8YQElVYVs8Twjc8/AJHuMDVfpm0if9Tc4C9+1eeRAStUUdCJBi6Ww0e9qdO1eZAQ3w9
	 ieei7TES+yz1wXIxxYbByaZGe9h/JTK9nWgzFGfNPdlJTUakz2vDB8UjYiQ4z+KgpD/It
	 lQuwHRbsM2Qt93OoAmNfCtATCwZ2oK8h30O9BBFTMyN78NrXyU5GLvGjlGygsmFLa4+31
	 jAA8i5KTtHfXCFkNPBNdngTEuJmd212IMh4XbvhWhf2p7YjxH2SCam6rbG8lRCfkXHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lge0iUMV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3B9606A329
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 06:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lge0iUMV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DDEA1F00936;
	Thu, 17 Dec 2026 06:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490758;
	bh=woC3CagTmFecVnZZUR7bWI/ocxhiNzhMYLiXvAeKjKY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lge0iUMVFPYINWYxnmX1o0b5Yb2XXoxtavGPSCyTtlk2yvIPlWA+iOI0WxZz0dBFE
	 LXbLZ+y5CF4CdWC2zHoDP/pAdHYxUMh3cQl0VgwsLPGBFSpEQDwfqQJqZlyGmAHb5H
	 kWRtGNnXMjTSVUpayikOv9HHFDyVUgh5Pb2+biGq6eDzdytUKPLpPbF/aDDdDu9oWD
	 BYk4OI/aVqd3ml4WQ8In0kzNc4VZD65E2xyi12PeRyHuZIt5t6njErShWKbRM9NJge
	 Y7QEpg9ecuTyy8Wuzdt1yv/WxPeofBuia8l0347ePIa8ysEyLkggrChZRb/iT4HjKN
	 GXWVchKsrdNFw==
Date: Wed, 16 Dec 2026 22:59:18 -0800
From: Kees Cook <kees@kernel.org>
To: Siddhesh Poyarekar <siddhesh@gotplt.org>
Cc: Andrea Pinski <andrew.pinski@oss.qualcomm.com>,
	Richard Biener <rguenther@suse.de>,
	Jeffrey Law <jefflaw@qti.qualcomm.com>,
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
	gcc-patches@gcc.gnu.org, linux-hardening@vger.kernel.org
Subject: Re: [PATCH v17 0/7] Introduce Kernel Control Flow Integrity ABI
 [PR107048]
Message-ID: <1797490566.fc43ecf857dd7a8d@kernel.org>
References: <20261005154028.out.839-kees@kernel.org>
 <2e6749af-430d-4429-a0f8-38b860f85c6d@gotplt.org>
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
In-Reply-To: <2e6749af-430d-4429-a0f8-38b860f85c6d@gotplt.org>

On Thu, Dec 10, 2026 at 10:46:44AM -0500, Siddhesh Poyarekar wrote:
> Do you have an updated patchset that you can post? It would be good to
> have kCFI support in gcc 17.

Thank you for the ping! I was travelling and distracted, but I've got it
done: v18 is out now[1]. It's rebased to trunk, and has the fixes for
Jeff's comments on v17.

With stage 3 underway, is there still a way for it to land in GCC 17?

-Kees

[1] https://lore.kernel.org/all/20261217065331.too.717-kees@kernel.org/

-- 
Kees Cook
