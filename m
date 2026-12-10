Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796927314;
	b=j8Kyi+BXYKiLEq8XcKx6+wwISpiPECI9ZhcqFoSG3aH4mzoxFDB80DSbz9H/AnBTC5US
	 6x2DDXgzjf7AjuUckLxGLrPSm8qmuT8Bx0j832u/TW7/xOfKy+VTcoh9LvNAVPeDfj5o/
	 uN/uYkGNUb8qzHAciVuBmnNk3zgmBUmsQWrwhCcJtNDJ70ugovHPzdaCGLJLLbFSF2XYs
	 B4SS+vAqrJp4cRoGxWWLj3yWJEw+SMJdojTAKI9fxLl+VqTdvSlCS58gldB8mTNH3TQpM
	 hhYmNI9Dn3eudrGK3OuPcyA+TFy83ha7eYWuE71RAblf/ibAirPFwyMnjJEXpbj6U0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
	b=wWjlYcbGCNt0ZF3b1r4qnxe5Q3YWdKTREM2zTln4Hl4DcbF47ufzOZcHOEebSKCOzYGd
	 hQqFCc+NdaQ+BGvsGk0xY3dkeKklpeSC+0vj7ZoD0StQjxrHiCCVGQRXd7eowdd1e1/4k
	 p46QrpT5xxWYVThtLi9B2cYmeuoaVAshMtlZByz0vhLhvnKY1RR7ltL1HlsTpebHTWNXu
	 W4EsnZloako719Uga90hKa4W1O1WG11m/IJwywUt0iwfGfNBFTZpHorNnGD2YOX5wFlAv
	 UTPVmGzFDDpQ89WsNRVafI9hXsxsKWkANVjM598nJ3ykFI+E1a/FnRCYXZccQ3nAVLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=hQTeL4BN;
	arc=fail smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8FA606A31A
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 18:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=hQTeL4BN
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4e2fcc300so668017b3.2
        for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 10:28:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796927313; cv=none;
        d=google.com; s=arc-20260327;
        b=Pd2pfiYSY4ClY+xCgvhsfFuMnfJuWlgRlqCr8I5fZTtzFhz7xhMykk31lF/0t+2rz1
         Az3fHPH/H0bqmPfFbxcSPGsiyw6iPcAFaXl40iVkbq9x0reT2zlYfPbOO6luSba/wCjD
         3WzcXWIDx9O5MI32cgYg7J9RiB9yzEMNeK+BbQMBBkJICYyP9qPA/KdzF+x2Gr+N4zUG
         Fa/ZrW8O53adXaFxR3zBQ/mEELc0ADR/NW3zXBq+EUwg/AJQK0uGNUJHfeixpCA8rUYc
         b1fFb91XFMccas09bRzKwUj3vAkH/7giptO/TIkFsQWQsyWneNP17Hie9x6QgeERytvn
         jnGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
        fh=RjgvHBjyHHXtXXkXHRnshKotmriCw5O59vZAmDx5cqw=;
        b=baHCmGpM0kzXcZJeHer5h9blxJ22NqLsqRAmHSEg4v9OyyE8+6oFeAkdDmuKwzSCSA
         G4zFW4uNc+aFhq8j4vxrmSfTcax+xDap1b5ZR0MAZY8N2hB7vOdD3OovGXepTsBqN3LU
         H3jVOKIvADNqynpuZMbGFM8LjjJTGASPyrzpWCtA+RpCf7Mtjr2JEeyqQAyxMdSNpH3M
         mPzdNaYA7xjT5aI8GwNtavMEVeYmSwyoxyx+wfPqxv8ZyihNdaqvOs1M6L7OMkMUM5zz
         v/Vzcb5ToI8uDdR2DFsGW4bIYZKqVMLf1aYvIyKvdLfczFUMzAMbAxCgltNtcGt0QRSe
         8Q3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796927313; x=1797532113; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
        b=hQTeL4BNWO4G0aHhy8NUOPGzG6Yulva+wYm6G/19QekBYxu0Xnh5TKa1oHYG8BxcXg
         Y6HV+Lc8sSvAcLmzRaL0OM4lULBs9+ePzwUFE6vkp69z2QJFvg01M9MGgs6OuylcXVe4
         8VPr0plJrXtheZMde/E00UPzvbO9vA6qrQhjMhs9F0p0pw1f8fF93Lx1mUkhlvSgldRo
         NyGkLjVotyoDy0N0e2gt8FRQAxyr6xhz2ct1aN+c5aX8vzFmbaVg2Au1cPrul7v19prC
         sX+qWAwPvYEMouyp/RD3cykKz7BrKQ1bC4XyypqhT7j0vGjnTWhTXKtxedMoPi5XPE3v
         awxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927313; x=1797532113;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
        b=205rVJ6DjvQPOC14CWj+W3+q3+1e2qpQmCINaKVABtSdHBk4V6EmUjKCbquz3y3JOL
         MuEbzhS1GY86b4lnHtQ4L+qJuNNFBehLrihS2aVtspLkLFKG8eXGHuGu1D5K0P1yIIxT
         hYOdap8tiESPA8cXbrCKl3jei4Jsj2QUREvrhubvw4w2qyccwsWEJZ/nqlBc7M9Vnwj1
         66Xum371+rbpRdCuFefLUvRkBSf9HeLIwumqtOWlLo57BOwQFDn9AxQpIzscMdiszIEw
         WDWWf/RUwsLSXO1CfhLlqoHuk6/DPGBBwZPKYa5rku2aR7qF2mjvk9XtLjYVKHWEbM2/
         wN1g==
X-Forwarded-Encrypted: i=1; AL+hErHQnTCYy46zU3KejeGh2d+bNrXOamEAqFbDS226Yp03vw/sl/7ALZpQOleVDRws8rqEbKs5HbGTvO9CFhZr9Iw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XvIaJV/BsjMc+y1yb11ohWNgktmnS8jQ5cKL4Iuun2g/m0eKk
	Eo86o+/4rcItx+9t38rkpqiVAt6GIYb5MFaNz3MR+xf8V1Enqus7gS4p7Q0C2+KEPP+Fiw8N0L+
	zWxq/V/2eyps/jj2XTRQc16lH82KcOduiuKRBks44sA==
X-Gm-Gg: AZFdTZf00KV29bNm4B0HAxwGb9XmBVj8lryaQDvt+6iQVwvNYeni9mHXpPVDeOC085T
	GIgH0FMnU7DIIxpLI0l/+tDdifnfBXC1z6sMmZkjrwxZrRWBE148mD7kmbpr9w0orv+ciCkTYNY
	z4X863vesGuplI6o6Uf4KRgTrqyU5D0kCGhasv28KM38Elisi2i69mtpN7oYARG/WiXwkQTlxDL
	GpvXqVPr9xTQrWUSVhbqQXuSlb6VK3ru4VrHxhUxokWZWd3T77LOs52RwKPU3lQTnPJfepVfiel
	VhgXvhMsn0smYx2aLTSqIcSbE4E0qyqzUfRDVUsQKBhUoGW5AkDwT3t1dzTjv70eh9gXtzCksLo
	sX9ywda4ihAt9jh6o6n8YI8UHQu2nfYd8m/7IpSD2HhdYA/7yPrg1m7FVnvnZfHToxBMicIxB3W
	r71tjc+r9t+MEXE6Z6z0aONkM0P+o62Yd3Jzge6HZauUWYrRCIpIQOazQzAeC5MRrM2rG1+t1vD
	/3q0wp4ZOJsguCeAJKW9HQeUo2vGg==
X-Received: by 2002:a05:690c:7442:b0:8b5:9561:c874 with SMTP id
 00721157ae682-8b735af1e1amr28078987b3.59.1796927313236; Thu, 10 Dec 2026
 10:28:33 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107184437.2783174-1-omar@blockcast.net> <20261201003458.3731956-1-antonio@mandelbit.com>
In-Reply-To: <20261201003458.3731956-1-antonio@mandelbit.com>
From: Omar Ramadan <omar@blockcast.net>
Date: Thu, 10 Dec 2026 10:28:21 -0800
X-Gm-Features: Aa3M54pFwtAX26TbWqBnid-aVugqNx5dplBqrMUVqSTi3uytjptWxHKfQIgpxqk
Message-ID: <CAEx2XGz_Us1PAX61ikuw74UYXh=5rG+mQYUy8yVN5d746zJbnw@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 0/9] amt: relay replication offload provider
 contract (RFC, not for merge, seeking a provider)
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: Taehee Yoo <ap420073@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	michael.chan@broadcom.com, pavan.chebbi@broadcom.com, saeedm@nvidia.com, 
	leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com, brett.creeley@amd.com, 
	sgoutham@marvell.com, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org, 
	Ido Schimmel <idosch@nvidia.com>, Satish Kharat <satishkh@cisco.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 01 Dec 2026 01:34:47 +0100, Antonio Quartulli wrote:
> I'd shrink it to "member added/removed" notifications plus an
> offloaded state, and leave retry and capacity decisions to the driver

Agreed, and thank you for building it. I checked your points against
the branch: all held, in whole or in part.

v2 will be rebased on net-next once the amt series it depends on
(limits and IPv6 respins, on the list) have applied, so that NIPA and
Sashiko can review it. It will:

- put an ops pointer in struct net_device, no registry: bind, unbind,
  member_add, member_del and xmit (consumed or fallback);
- drop epochs, generations, op_timeout_ms, the op budget, the ENOSPC
  hysteresis, replay, ingress and the punt rule;
- go netlink only: NLA_POLICY_MAX on the mode, read-only state, counters
  in IFLA_STATS_LINK_XSTATS and OFFLOAD_XSTATS, health in the driver's
  devlink, no sysfs or module parameters, with the rt-link.yaml entry
  for amt as a separate first patch;
- move the selftest to drivers/net/netdevsim with lib.sh and YNL, and
  KUnit to its own file. The AMT=y, KUNIT=m link failure is only in v1,
  not in the posted series.

One part is still more than you asked for. So that a joining gateway
is not left without traffic, amt serves a group in software while a
member change is queued, which needs a small relay-owned object per
(family, group) and a bounded per-relay event queue. Is that too much
for the core?

> Please explain in the cover letter why neither fits.

I will. v1's claim that nothing models one-to-N replication was wrong:
TC flower with N tunnel_key and mirred does it, and so does the VXLAN
MDB for VXLAN. What they do not model is membership learned in-band from
IGMPv3/MLDv2 inside authenticated Membership Updates and expiring on a
timer. Only that is fundamental, and I will say what building on flower
would cost.

Two questions, since there is no real driver yet:

- amt has no changelink, so switching a relay to offload recreates it
  and drops its tunnels. Acceptable for v1?
- For a stream_dev that is a VLAN, bond or macvlan over the capable
  port: forward the ops pointer, walk the lower devices, or no offload
  in v1?


--
Omar
