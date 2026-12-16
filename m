Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414056;
	b=ItIwlg7u7Kk2TmEB6X1zvNIqfXudPODEv+q2J7capgF51DOPNgclYKtsckhB1m5ul4ZM
	 ffjS9oINideeLuK0AG9Jx2eU+DXh+sQv/vY8MWeuboHJGpiK80VbMpHASoujaPrzDSvO/
	 a5ES6CaDuDUYfoeQ3tuBgPGOmKJvJ13qk3CzPmfUZ5G1HG7AfZ5Q+Md0sYkUaBQEoG2V2
	 y5WsNsVCD89xRKsbGSr95t7C8ixqcdVRVPFt192pYO2zwOWTaKN8yIdrAHfk/iNdwLPW2
	 izr5rw6quT2xpyG8tcH/S15jDB5jx/wZKY7rKHee8lTivq4PQy7OLGhs4FSQeT365kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
	b=C8/PUwlnfMEPv+vPAdXKEZHz+Tm7joZQRBWhfLNJ72JA7Rw6d4eVUTRQSejkkCCA85ZJ
	 cE9d/F4cgDWKVjnMwSAW5wtrrnePzYxZuMdsXd7DuVb+7fLJBsYiE+yWWNfLcJXJdlKGP
	 RTimXVhPGE7djUTzv3+xD1o3mtwr0tLtFXEe8vpgf7Ari/JfP272zj5w5dhYVI9CFLNfV
	 61I9ajEN70g1InJUjEnn4s5SVeN27/YU/eAGJzweCBZ0gmseJwFBou3WaYG3dEKNzYN4w
	 xgyZJCn35KxFkVZQR03YYxii0kHK/Gen5n5uz8aO+JoLmb7Kp3nsKaPOl0fCa0uxQ3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oWRJ5mOr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4EE606A31F
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 09:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oWRJ5mOr
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f429e7f22eso34695ad.1
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 01:40:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414055; cv=none;
        d=google.com; s=arc-20260327;
        b=lkiGhiQ42fgQZv3N004WdW1SrqKH9TpiCmK0kniSS8MJQ3C1IKQfXn+zd5cTVAvyAC
         QCVh3+Gbil8unrg2MWqoV43fNa4biWEam1emtYuPiohMhNn+TWDu/GFaBUNjDeyGkzU6
         lEbPu7CvJjrU6EoqyDYw/8eZT/Stc8df25xJ/27SgPfvHlInvHrxXZJFNq1Z6TZg04ut
         A1yfbouco78KvR5cUC76jqmHL/Nw/N03pE3N0UnPWI7DaIWjV3dpEjAMlSCY2G9EX0jr
         tAPZobJHwzYvENy/NfcJkmnTslPtYZB5WQev8Dro2bU5kpAdUyFBRKSYAOXmzb4P8tvZ
         /55A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
        fh=i7Rfrsz/YWfs91bct7eGGfUc3Pj0csiePHLb22bTt28=;
        b=DKiqtj3OWZ+C2FCLZ5nGWN8B5VQUqXy6NyE1PoIkWpKAAojzwcP54XxIBs4LLpxUut
         FnEaKhWeimWz2ZNqhkGYP5jfbMyf/XDmGyDkG+Np0stF7b5TYUtqQmbFnkdE7KYcJwSK
         W1rYajQ5W8FNg5ei15RsmsGxUbQGAM6TOyZ0q4HgCz59CLy13B0D49krksqUCmBYPMqh
         q3BxEXhns+FTOcjgzRUb0AD6MXYZVV9zzQhe4cj5MUufFg0opX7RdTPlxMLC+JDEXweF
         9S3ExebUTLr5AzCR72xk4+Ve0PuGq3tB4m5jZsupAE82UC6kqv7K9Sn0e7I+eO+hXdcx
         D0fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414055; x=1798018855; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
        b=oWRJ5mOrMydC7AEtvy0mLKx5tr6enqwgiclvAV17O0bAQ3hcAnWRXvbE127Lf7XlpS
         fIU6g3w2PhjG6PkBtdc0/L6k8j7NiH6fw7nAUx8W+sDcPV5sXxzdSH684GpbLAjUbQgN
         oSIcycAewGz/KQPRjud5aE8igDvsj91+NwjLRmQVthNNLx2MIHcZTuRVQPb/4Holku7n
         V7HEOtafZlds6hwWtVxVSB4+W613p1sBXl4j11/RMd3TB9IgTTdfmM5tsNJFzH52UE/4
         3TkzAqAcWS4S5uH7xJWhfJcpfp8sXTYWAqks34eFKR8Jv16TV9f2jydSz5bvAcEsGV/J
         +xYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414055; x=1798018855;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
        b=uNFO9lhiqbp96KHZhcf+twWHoIBTP9gS3Tqlq7RuGIOkO1E2jDiEVCWJXifmBZYxhP
         UJEFq4DZTpnL0aQSLJepBJkBhtjxo0wngHj6Bx24MxNGgQnxOYa8fp0uq0R/gZduH5CG
         vRKTxTwGUik9iL5g9rqFdUAJkroAP9VPANbpOhWIXkW+DTml9FmF+8mn4Hnu5LxeFd3o
         o2OlBOGcUMLcfCCaFiBQJolfty2tNbQk0RKYWKIo14424yXbp/QLRq8K3igVVg8zkAP6
         VvIFbQAT5AQuhTR7ha2CmGNGStAdGhqSX2onvCKXkEJDxCreZOGY0pYio5b4F6F5vVfq
         7YSA==
X-Forwarded-Encrypted: i=1; AL+hErEmV/IkMc9ptInhto8nwj9PzAbUykyeGrjC0fvptl/otqxTihm+XoIbEsWt5hDUTBdjy8pvH73Iojs+XGgOvCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeBg41P6ix8c4tPKR2+P2mJbE0PDEI71HfJRxbh66HtrTYeRtQ
	8NO1F33DVSsRM1ev/w32AwyVwaKqwHOYZmjvDUwqJr6kUBXUNPEtXUAbCnwqMiy+kIn5x5K/V/k
	v0vzvrLls75uqsb47XpIbA5p0JlP8o/hpfoojbJSm
X-Gm-Gg: AZFdTZdDa8IUXOy1KQss9VVsscvpJBFdkHO7fsSyaGpJkQsChh8Uk45cj7oCnCACPL9
	oB4PD+pL6f9XAfH0ssLF2nIyBQDfMnRdpPJu2Dk6XCUBg2ziaAbWnuKQqKjX763d2XEiuWb5HIw
	xky9suqM6HjxkH2kxKHyJsQ0sapnwQem/tScHg270vg8RGNCV7sVktNE0l812cO3LiJoSyGLBjP
	x0/muOZFQ3bxYT2O3BzojiYOQW5eY4YlxPAYflDGJQ1Atd30hM4D5kD5Y0kHy3ibMDXVbsuJGfF
	3zOjG15G4/yQSE14DyWtOB1Qj/N6zw3p4ZN+otK85clx/S6eIoYRAogKFgMlGS3x7hFWIEWHE2F
	Yn/cAKea39Nd5bYkR61h+5Gpa44UUGlfLZKZL64n6kN4vIaVlfEYFZboUzm0LpcT8LHQxJ8UP2c
	j7fdWiLALirtKxCJls
X-Received: by 2002:a17:903:3c66:b0:2f1:b89c:159f with SMTP id
 d9443c01a7336-2f5207c69a2mr2101775ad.36.1797414054483; Wed, 16 Dec 2026
 01:40:54 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-9-stani@google.com>
 <DMXSBWB0425F.1NVVQK5JZ4IIW@gmail.com>
In-Reply-To: <DMXSBWB0425F.1NVVQK5JZ4IIW@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:40:42 -0500
X-Gm-Features: Aa3M54qY6-cektZw0Qbigs2wwjTeg9GXM2YNv39IWrWePd2hUxFbJ2HOtUjM0XM
Message-ID: <CAMGmCKfngRCoE8bYyNWtUH51NSO_Q1nr6X6DFbWVj72XaefpzA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 08/15] idpf: psp: add support for psp rx key allocation
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue Nov 17, 2026 at 3:57 PM EST, Daniel Zahka wrote:
>> + if (!(spi & PSP_SPI_KEY_ID)) {
>> + net_warn_ratelimited("%s: invalid SPI %#x\n", __func__, spi);
>> + err = -EIO;
>
> nit: seems a bit defensive not to trust the fw to provide a valid SPI.
> No issues with keeping it around though.

Agreed, I'll drop it in v2.

Stan
