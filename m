Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491031;
	b=oQuMeC2SdNt73IS0ffC5Y75zbMTPwOYWqrpg81afGljFHd7AVJaQuwy2I3dJ1fo3UUXA
	 Rh7D3GkJduv5UAMvOlZs/KvB3dyCxzB1pEtgdJnxAUbtBGp+3vxWUm1NLQ3Nlra/4PVRS
	 w03g9QmLH6vN/UVee1V6tlZOJSC/4H2faRbSdPbPDxvOp4WtugIPKW1C82RgxYthkvy9D
	 0vMWC+hZEmqM10cYKLLu0ky5T2ZgM0b38qXMmzWtfzyIRSgo03DjAcHsiBxfnMvWcrb/D
	 GrdMhtoEkgQB+CdxoG3QXvTCgCtuNxvbsrU05syyZR+oWN6MevQ9Kd6ReIHIwL2ZzTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491031;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MHApRfQ1HGYoAAMNQ0nDbRt0Uy7HoxNWZGGkdb+XJp0=;
	b=NuDjY2jTFQHgh8FISEjOAbP3VbqnbnF04qqi6SdSjXDPXx7yeVtwJkhqDepe/acFdC8Q
	 JQ7Ekx1lwghs3pMotaoAUp9eZqOx+bwzrzXH26EprV1E7DSuzB1Q1n8akcLPK/tIT6Seh
	 om1CrDYAE7At8siaYrZJUg8Agjr5ZB8700o0V3Dt9h9tqu3BQBGkp8N7uFi7qz+Xfx3EK
	 pZrndTEWiEHX69eiLR3tDITXXXdfkcXePpngQpVSNGtdLQO92XlmcZRDPn0srpnXoGdpL
	 gjvn9b5stF3pRDQtK2+fXqTJOZSCemuwkkrzuiMGdi6qdTrsvseytowGrvj06HCPj6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Gxkvr/of";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2FD606A31D;
	Thu, 17 Dec 2026 07:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gxkvr/of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34F931F00936;
	Thu, 17 Dec 2026 07:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491031;
	bh=MHApRfQ1HGYoAAMNQ0nDbRt0Uy7HoxNWZGGkdb+XJp0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gxkvr/ofUv9j2vVD4z5YQsPXewDXmUSp/3qFVhhbKT7d5NDQw5t1Qq8XbRXARrKG6
	 5iSspF7WgwDNRvKngO+xayHLHD0vdSxcE39EewEsbwrl9KM5o0hJCS0c7mVzYhGO2j
	 GUS+mSXnivwedPuo5GSwPgi6YzqECrmBy8iELKDeTwcAzvKSvtYWGdqo6jzCIuEsB8
	 hwoM2tmV/uHcWPZO4FqPA0Ou0P2JALuarkNh25PZ0JXWybILaaCOJ1ybMYSXKB3Q53
	 hdZCqlvcwI82TzQFo7xRj6/GZgOITkeoM+ef1FgeHGp0AFUwAlLEJG+sRaIEcjTCJ+
	 /WqO59Hma6IYQ==
Date: Wed, 16 Dec 2026 23:03:50 -0800
From: Kees Cook <kees@kernel.org>
To: Benjamin Dornel <benjamindornel@gmail.com>
Cc: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH wireless] wifi: iwlwifi: mld: fix net-detect wakeup
 report after kzalloc_flex()
Message-ID: <1797490196.2d38a64109aef4bf@kernel.org>
References: <20261125110347.884775-1-benjamindornel@gmail.com>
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
In-Reply-To: <20261125110347.884775-1-benjamindornel@gmail.com>

On Wed, Nov 25, 2026 at 07:03:47PM +0800, Benjamin Dornel wrote:
> Fill both arrays using local indices and store the number of entries
> actually filled in, as iwlmvm already does.

Yeah, this is the better way to do it: with the counters left at the
allocated size, an overrun while filling the arrays still gets caught.
Please drop my earlier patch[1] in favor of this one.

Reviewed-by: Kees Cook <kees@kernel.org>

Miri, Johannes, can you pick this up, please? This is a regression from
my treewide change, and it crashes on resume.

Thanks for finding and testing this!

-Kees

[1] https://lore.kernel.org/all/20261113065608.i.785-kees@kernel.org/

-- 
Kees Cook
