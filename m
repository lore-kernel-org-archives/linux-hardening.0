Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613239;
	b=L69ucNQWGLA58iaLB5HLhHYUmjxDoGr95THxEXW+Hg6F49dHXHmKv5h96NJpUkbrtf9D
	 PJrqYrRA4SxmZhUhpbNCCZ78mtliTHJFV39cq0s6Nk8RFqDhPa7kuu155hVUuY2Y0a7HT
	 8Akf+byn/NL3hAye5ljXB04PdiwZ6HuCR27mPLrkA86k6IP8xYnQWqwX+haHsbG5PbTYp
	 kglc2S4VTsgFwS9H0AjNloh5j7n9jbddwbPRPpoIA2SGv/P0chvgpJoRbcT3o5vi+pAsw
	 eg8X3VFA45TqMrXwafocjBFRIIPA3zG5X53dm0JaOu6xOl+NuW2HPQthfgfWxAQAojw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613239;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v3Y1dVPZXm1nljF5RwJwYP3N6QP8d+52eOKg84PgbWo=;
	b=arsP0YBqI0QvY8GRlCW5GYCn4bb105/sSln4SraBp2iOdPt8nTLvH6M9TW6sBtfnC0D/
	 Zywlw1rjrctybHl4qXYrt2mzkjI7hnZ9Z8JNPb9O4yBFBl0ydGu8psZXFc1XPZgUD5zpF
	 nXMwGbNzDUeuarxxIiE/QXw6/sX2G8jVqGaP5FTT280pY8k2/9qD4Lpa4GFveGFLoQd3z
	 aKIz7qAfORdnKUlqQlZvWL2WhKnOKQ//JTpdZgAQDewmjLEC9JgPDCrrJHNqjDT3NwtBK
	 RUrs0TfbDaiwJyVnFIiIz6DprKoi+FsmemZFjoZ1qBqNHbW+IKiMPFVQd58gSqTRiKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n07iuQG4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C963B606A33C;
	Fri, 18 Dec 2026 17:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n07iuQG4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4B431F00AEA;
	Fri, 18 Dec 2026 17:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613239;
	bh=v3Y1dVPZXm1nljF5RwJwYP3N6QP8d+52eOKg84PgbWo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n07iuQG4Wv9EKwEY2ftUUZMlcFWxsp3iQJqqAKXidno58QM4Uqsgw2S9PQBNOAqdE
	 zCxaHDhSgAUfYut354+qgRPGdvI2CPL/YDHKZRqpqKnnNtBD4jqDs6+wj7rvi6+YYE
	 lDY5bWnmoDU1LebG6Bev8bpBKuOsBndnsNTJ5xDgjg9hUJpvqC14CgtP9iiFR1c2BT
	 0ak7l8ZFc/QNnOA4Ce6apfV8S7cpPdQCEzzhO3OuYVxNveZXuOl0pXB1tZ0+FHpBMd
	 NC3LeWH6g9JpL6ostcRo5yGYzkhRkzepzEFlADt1BTbm5lcXr4UWq4zts7EmVdPtmb
	 plwQpzRP0mSXQ==
Date: Fri, 18 Dec 2026 09:00:39 -0800
From: Kees Cook <kees@kernel.org>
To: Paul Moore <paul@paul-moore.com>
Cc: Ben Cressey <ben@cressey.dev>, Serge Hallyn <sergeh@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH] cred: annotate struct group_info with __counted_by
Message-ID: <CA0442AD-E763-4CB3-A8FE-378C4CE1DE64@kernel.org>
References: <20261208-cred-group-info-counted-by-v1-1-11163d3c0bde@cressey.dev>
 <20261217041306.1569eb-kees@kernel.org>
 <CAHC9VhRzRzA4XoJoRN4mDNS6a46tu43H1YR4pn+yLSKxzsZMyg@mail.gmail.com>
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
In-Reply-To: <CAHC9VhRzRzA4XoJoRN4mDNS6a46tu43H1YR4pn+yLSKxzsZMyg@mail.gmail.com>

On Thu, Dec 17, 2026 at 05:18:25PM -0500, Paul Moore wrote:
> Either is fine with me, but considering we are only a couple of days
> away from the v7.5 merge window opening I suggest we hold this until
> after the merge window closes.

Sounds good. I'll take it through the hardening tree after -rc1, then.

Thanks!

-Kees

-- 
Kees Cook
