Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615483;
	b=KT6zcUHrjJ/XCYa0EVWO/F85z1/SZAxMVyUdARr12AHOVKjgcpYthmBc799LHnERkCzz
	 bPwqLCLmDvYgNAppgd5XcjDlS9t3KtBARQtuNSnBMN6Xez2KAZyPpfCaacKTyGh6VwTiY
	 sC9D/R3rL+76BfpJ8YCG9nT51KoDwYYhy/4KbpNvQiBKlXf0tU7Kf6/8yVxlpQVac9mld
	 jG7rC5lu71VpCXSt22Oq/qw5rved+TZ2a7mk8X5llJ8W/r/ttviV94ibx3BWAnBsK2Px2
	 GFQffaxJz2hstNeYN5vuKTKW8Snex7mKx/yqvL/dTwSAGk8gRDisfMzQzbuej8yu9QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615483;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=N+7ZO7PK7BVg4UApI0TXi5YR7hEvXTNcf0ueaQ23Fec=;
	b=cSyBzRzVZ7/PoZvReeWTS059jP/ffLLBN5RfwqjxOv4Zpcr/bHb5fEnsibz19B73fiUa
	 537tMf6428LtiYM3e0gqVlAQCV5ryazDfsGaUTKxOU+frlRIpvsPfVTzbklDPrpUsh0jf
	 kc8bLuuLod2jPOJxhy1HDq7lFxWDtXuAuoFrb6ZCSSwFq5+e0PLcPdzUEBzU2wnmX7HnG
	 gekOKp7CgeC2pgBSO4e1r4B0rKrJfYayt6MaHqIBv2sCr1f30zwxo2w93Vz6qK/eRnFxQ
	 IqSHetTRzkTlV/2NlWF+wSASso/y+v1An2OxQzwAJ0oDlNpH6srkz3x1iew/ssuGPAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ab1ZBItN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A57606A331;
	Fri, 18 Dec 2026 17:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ab1ZBItN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D60691F000D9;
	Fri, 18 Dec 2026 17:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615483;
	bh=N+7ZO7PK7BVg4UApI0TXi5YR7hEvXTNcf0ueaQ23Fec=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ab1ZBItNJj2ZGLu0W78X6mEN3OEkjKkx9uvtFK9zrP+gE0PmRU9YmP1hD4e2b2ATj
	 ADLEShgQt3uLdiq8dQnehe2OOaroWg3fGTuR+e/WDKlyAWw7t5WYJSf8GaApelYtCF
	 ndLMz4MM1gKNjMswsXWHhFKqi2IkF+ucLgbpI0LItljmj+UMaBCUDjG5KCT9n6T3vE
	 tokfUY0b3JoZc7TiA6ETcRzRSFMfisZm7pPnbmUGa8avziAdIho6DPmInD3etq4pwH
	 6z8Cs5o/fjTjhvVxUKdeDJpBQfd53elLzfg9nFLBS35dzjrZ5COmZgMCOTckHC+XA1
	 4yiEW8JYCAy3g==
Date: Fri, 18 Dec 2026 10:37:58 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Kees Cook <kees@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Ben Cressey <ben@cressey.dev>, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] compiler_types: Require Clang 22.1.0 for __counted_by
Message-ID: <20261218173758.GA2122431@ax162>
References: <20261217071545.2135165-1-kees@kernel.org>
 <20261217203336.GA4178260@ax162>
 <1797540234.11034e75e51c7da3@kernel.org>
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
In-Reply-To: <1797540234.11034e75e51c7da3@kernel.org>

On Fri, Dec 18, 2026 at 09:29:36AM -0800, Kees Cook wrote:
> On Thu, Dec 17, 2026 at 01:33:36PM -0700, Nathan Chancellor wrote:
> > Yeah, I think this is the right call from a long term maintenance
> > perspective.
> >
> > Reviewed-by: Nathan Chancellor <nathan@kernel.org>
> 
> Thanks! I'll take this through the hardening tree for v7.5, then (unless
> you'd rather have it in kbuild, since Kconfig.toolchain lives there now).
> It merges cleanly with what's in linux-next either way.

Nah, take it via the hardening tree, the 7.5 Kbuild pull request has
already shipped:

  https://lore.kernel.org/ayVNcc4lA-F1ZmQ0@levanger/

> We still have some open issues with Clang vs the union case too
> (landlock's issue), so we may need to revisit this yet again, but I'm
> going to try to get all the Clang corner cases found and fixed first,
> then we can see where things stand.

Sounds good to me.

-- 
Cheers,
Nathan
