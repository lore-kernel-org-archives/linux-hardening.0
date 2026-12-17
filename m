Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480795;
	b=W+Hylh4N13dLrJxn0SyX0kk0S5c73Xr0vP2QbEKHvIErIKpcpXIzjs3znImZKtGrj1yL
	 hRorJ2GfS+IiHgSI4jJvVvOwkNTjyjkMxZroYnVbImw0PmGvZWm6eeUgKcY4cXF+jAfP0
	 /MHJyUWiRFbXL+1b0+GW4cR1pg1Lc0AedxKZFW0wZrAq+Q1v2TEoXnvbOS/A4KqtlUCzL
	 YgFTUsSTRID8CK1tOPjkpcJZna30CanzyHsjjE2xvKBTC0Tx8cEDdQFGg3OH5/o91Badt
	 bXUVK4ZCpvIkCOvRbHLy+f6/Zh45yX0wS9gTVDxGRaLTMymyZBCAn6IRfVYIibFBfdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480795;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VXFJH4ixvZcbiK6T7Gw/w7B1zDXs4yVJEnE6zescobw=;
	b=nD2FkcwbBYFrpvcBsBcCJds2GTMAX5K6m8pZt798mu9CmNIRD/w7jpVLbzb06tleRYMI
	 P81VYUoOYeIdr32O05zM4VpPZiRm++HtZ+/WiTyYnpNv/Ni5QvQwlRTe1r+7arbHttwUM
	 NbYMYugESqYOSWpkM7OxADEJxmgTgq2ozbevkDAfTlHgsW5TZpXgdoEH/jnZM0CqQm4IN
	 eBWAbh0JMFw2w9/5gn6yfxfKuL03jRU61BZ+c4jlnJreOxAAbbUshvLFOjU9zIgSrwAJK
	 ry7XMih/YWaiFGCJB/I+/2nZGjLyorIN11s9fNUw0jz9ExLf251G3htq2z6DX33BhXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B09vONDh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4A2606A31D;
	Thu, 17 Dec 2026 04:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B09vONDh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8849E1F00936;
	Thu, 17 Dec 2026 04:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480794;
	bh=VXFJH4ixvZcbiK6T7Gw/w7B1zDXs4yVJEnE6zescobw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B09vONDhU6sXNQX5GkwGT56SweNPUWxLhDqHJAm3Lrtxle0VN1rG2DvU05ziGuibv
	 xuvhFABP4lYDwjbORqjrbfsO7/Sm1YR98fjxHUSUMM46ktkk90A1o6P5R1IBHllNMj
	 VSvFS4+uEmi+BakPcKY6G/oTt/BvdflNa3Fiyq9zNwq5a4Te/SK7qrxTRjSuJqg43f
	 FNHOMPDGskLwoyr5TiJLwOAn6WNRu5RuUJnkNYijTnld1iRs4xZfh9qIzeTksw4Wm+
	 gXFcX9+ITu1yyFnBG3l3tUyVVML8x0faZfjWJtXN/teMQBjzEbl9HPwxnAB7PdzivJ
	 /V4tRWWvhJ4eA==
Date: Wed, 16 Dec 2026 20:13:14 -0800
From: Kees Cook <kees@kernel.org>
To: Ben Cressey <ben@cressey.dev>
Cc: Paul Moore <paul@paul-moore.com>, Serge Hallyn <sergeh@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH] cred: annotate struct group_info with __counted_by
Message-ID: <20261217041306.1569eb-kees@kernel.org>
References: <20261208-cred-group-info-counted-by-v1-1-11163d3c0bde@cressey.dev>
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
In-Reply-To: <20261208-cred-group-info-counted-by-v1-1-11163d3c0bde@cressey.dev>

On Tue, Dec 08, 2026 at 11:56:39AM -0800, Ben Cressey wrote:
> groups_alloc() allocates gid[] with gidsetsize elements and stores the
> same number in ngroups. The static instance, init_groups, has no
> elements and a count of zero. Annotate gid[] with __counted_by(ngroups)
> so that CONFIG_UBSAN_BOUNDS can check indexes into the array at run
> time.

Yup, groups_alloc() is still the only place that writes ngroups, and it
does so before anything fills gid[].

Reviewed-by: Kees Cook <kees@kernel.org>

Paul, do you want to take this, or shall I carry it in the hardening
tree?

-Kees

-- 
Kees Cook
