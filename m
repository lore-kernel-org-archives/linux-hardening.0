Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614977;
	b=ruzGVcHVz+Dr9RmvTDFViavg2J8RbVeyM4AK5ReP+y1xv15+cDYbnQ7s2z2WUOtXmKvQ
	 VM4WREV5S8oS7IfGQavtshvEu7L7k/5TcqsvxoB12PHkBK0dNpX9eZeXngrfksgmM/pqh
	 93yAF5oMXXupl0G4t4W/7HRzEHZksVriIDNVef7q2MRujs8EJ1oRv0K3px+wIwGymmi9r
	 hfhcXF8NEyQcAaM5RxBzC710DRxYKOK/nx3tokH8TtcRMxBe0TOrMssi4WV5gJFCC/RcX
	 joujeIxVpwCUBmZJiGYK1I9pSKyHRRJv+QpyRB4NjdKRfQdawCb7jLNoHJYBqzKfOTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614977;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zvu+cTPzAazov8BlrmE69n3GobNTJ4QO3NV/KK46ztk=;
	b=rTXXvyT5yhMoAlqOZy+0RLNotwSO7QCfrlV2562/nw2Qr6xcZ79j448AKOAvZP2HKLFF
	 83oSNnEb+wNQfy/zGboPMSQE0jCr5mpN6DYBioEYcS/Q2E30JhoX1n7G4LQ4D/BQnvFQC
	 XXTSo0dSowW/WUPYN3X7wH4jQ0BW7ErYUx5Vt64A4lwSOgyNIPcWUeLLFxrhXtIE6L96x
	 idLwBH5GGxvfMb9z+y8upGIGcCQkGUJyCSq6WWowLEltxRao+YPN/iRTslzkFEjuHG+OI
	 aFQ9ESCTkK8cJqlbzO5JU+aRoZOeW++znoNIwZ+Q8VJywyk//8PsZ+FzEUNtgAGbORA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbScXpwK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D6F606A32D;
	Fri, 18 Dec 2026 17:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbScXpwK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D45191F000D9;
	Fri, 18 Dec 2026 17:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614976;
	bh=zvu+cTPzAazov8BlrmE69n3GobNTJ4QO3NV/KK46ztk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hbScXpwKp30nMMALy0KCyT2eUntjymTqZtdwk0zYUJXZwp0/qGRYbiheGN9KHfj3S
	 QobKyU/kh6cCc+qaVfRrOUwEFnvK78ROsUDWBvtFtMkdW7UU+NO+F6pBCrNCUSTdvh
	 +lGgjwr4eI0j93eG+oij5peeUsX36CFTaEgHM/QGrAaLTVvUFCbIUaV7ytJeYnml3J
	 CKmjC5H+WOticHQgcfedrvAdYrNI/5YU6i9d87vj93bLNZfXCdV09JfrUgb0YuJRqi
	 sUMVE5MQ5dUvsZvfaWFT4cYxQr45gxZ/UGpEWbRnnYpNAXp64/KuLYnj8bWc1Al28E
	 4B6MMuaxzINpw==
Date: Fri, 18 Dec 2026 09:29:36 -0800
From: Kees Cook <kees@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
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
Message-ID: <1797540234.11034e75e51c7da3@kernel.org>
References: <20261217071545.2135165-1-kees@kernel.org>
 <20261217203336.GA4178260@ax162>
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
In-Reply-To: <20261217203336.GA4178260@ax162>

On Thu, Dec 17, 2026 at 01:33:36PM -0700, Nathan Chancellor wrote:
> Yeah, I think this is the right call from a long term maintenance
> perspective.
>
> Reviewed-by: Nathan Chancellor <nathan@kernel.org>

Thanks! I'll take this through the hardening tree for v7.5, then (unless
you'd rather have it in kbuild, since Kconfig.toolchain lives there now).
It merges cleanly with what's in linux-next either way.

We still have some open issues with Clang vs the union case too
(landlock's issue), so we may need to revisit this yet again, but I'm
going to try to get all the Clang corner cases found and fixed first,
then we can see where things stand.

-Kees

-- 
Kees Cook
