Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625158;
	b=C3HCqgzUc+ISJn/EzoKN8mGPGxF7ou05c38ruuA464iG2fUtCLdEwwketiW022075HOm
	 g/lLfn8dx5+uRgNj7F8a+ISdC9Bd2JRWKab22WVU3FwOr0oltL3cy/0mubIv/TJ+PgREZ
	 zeD4rPzRZPGpwApRFfMYE9h9sUeoJSlHLLgUgWxkroNDb8JQaLms5RYE0uqAy/Cbt7oZc
	 O7amqkvuPfcwBXGHK7x56e0yMJiVrymgiPkmDHpBSUasWNHhE6TZNH1Cr2NJsUsTHSGel
	 WypwuKMTGMOV4WRIYkd8s/7U1a+jDmsEJOdDYNZrss9zLLmmErTUyDzZPasl5NeLlSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TFWf9KAPw8OJBRED69pIYNAcozzCV4hRFjjIewFanwU=;
	b=38ODlDVui/Fp8dbnOaIqphEWzFy8D4YW4xvlC9NEdin4kCOH3o6KLfALlljLQ5tpOqhC
	 tNYzkh7IOTDD7VD1eAMAbAIUZ+g+r5fWsdCPLPkggtKojPJ0sN3MHXtbBG5pvnyhzNvoc
	 dQ10OjB5tO/w95CyG/FM8hSTAqi0Ug6i5RmGrOduRGSIcaYmzQwSWEM+7vpSrv2c6JPG8
	 msVlCuqs2pfIndhqLK+wuwdIj1sMIdyjKdyK8D86s7ApbyuL5DxJriMNW8OYVJQcalhS0
	 nekM76sILut3rrTmCjxUj/jRnKy3lx3cmIky6tUpMp61bEHhBY38GBOhkK5fWuaX0VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmWzE8zE;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA24E606A333
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 20:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA24E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmWzE8zE
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so20476325e9.2
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 12:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625156; x=1798229956; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TFWf9KAPw8OJBRED69pIYNAcozzCV4hRFjjIewFanwU=;
        b=xmWzE8zERMgUkWhvNhEJmBHFQ1ZBuKrU5vtjMURjW/dQax4XZ/B1jGPlnpL/xXgJLC
         JdKBtAT1mOi7Fl2CXP+im15892qvv6b1LL+gozymLWzonBlNR9myiAVah73NiLf5gu2Y
         F8KZBd5uwA6pxJdvnoi2xzX2tY0KbMmdIarNdf6uDxfnH+QhpdS8mgi5I2ZV8+67n10Q
         MG7lghmEW6I277NeHqY+J9wYEh+F6mbmiljpATpf5Mg0WxAn9lVWts54NXcBaPMAI+LB
         FmLIr+fipXM7Inw0nBJBYeIDhwmky7pEazWQkFJQ+/EJNN/xinOwhzzR/k649k+iYl0C
         Acog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625156; x=1798229956;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFWf9KAPw8OJBRED69pIYNAcozzCV4hRFjjIewFanwU=;
        b=tEVm8MWTQT87HlxZUkyXmXNnvFSHtJ6r8j0LA8eOpcT1+QdSLRcDGWczDN/1dfXKal
         4EmUmg0lCQcElBmvjDwKlm+cbJvobVUJdAFWcF/M8UQHD3MvUeIahvH1dfBha95DACbq
         iXZinrHrtmTj0aUvaFl+24aEtXMjRxuUias3P5S4ww5wB/OYSMlKlKnnPI+5cV0SuuL0
         1ZQo7dJIeP9jRlqREsBO7Eti2ELENX7TynEo4OLkJKibAMr44qU+wR/ntcz+fcnO8LK4
         e5gWVhuNHGHnNRoMm5RBlAt4VikuokmT1eimO5BQzi/rF4Y6Y/eCNJkykBiGvFcOKF0d
         mCKA==
X-Forwarded-Encrypted: i=1; AL+hErHoGfUGq+CFTg/JGcEBhltiR8V2OHTprrKqGXZ5xrJYA+MenDpLYUFuzuH6qT2dUi7S3dYAsnHLEMiRRD/qaVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPTfz85dXykpwU3tZXitbmwWTnTKNKM+FeP0usgqetAUuchQiW
	icVa65YjGg4zL1d7Ql6o+xFwdaQgUpeXRRf7amZjc2tCb0FKuHPsceX0
X-Gm-Gg: AZFdTZex2FoHP0fb70nkoWIdwOHUmQnYyNDkDrQxmLvmYG+uoA59W+vGNKSgRk1ii/v
	UzE38HiafWTB4zllu4YAdlZNhknpTvm29rQo+7bB/hgaWVsvSLb+U+COTEbmaYkj7mpLqny7dII
	v7xuSm5OuJ4ZM1PTMEuAPXhUEqpg2ziAaH42qmmhJPobQT4kQaGFEbFgsiiWpRBFDL63k4enbqS
	IldK8WaVxkCa0hMiV/Lq7BiFpX+matjGtwooVW1sEQwhkREsXmFEK/WEtNeV8woa2hpXlLKzz/r
	YThV93cUvTbdQBAecM/tjfBi/3wMcvJOt1MjZj4WJGRrdcoXjKCQw+TTus1GSTebDwJMemNQFbP
	FpZSAYFYD2pDdhsNqtEnMGJm6fBRAURUONyCF745/hW70tn+8V2+liZFkxT8YZapwBnE1g88cDc
	ZkJIDiee7ZCRaIrao1JjBJaQsdCPJyv2L6iDyQK5HNBqiqB5rZJC4vBa2ZuGhNN7li2GdHuUYZZ
	Onsg6oNwe7/rO3pkQCgMe7Z6RwHDXh12eC4jTdBelrgzXXCEGSyziU0ZndE7XEJBlf0jUU4wnc+
	dRSadZ/Ubzk1XkPvGgb6NC3Uomb/TjtR3y9cbyVl4ANFmPXvPj9rK2L7I6vw6cr9wAiBccl0y3a
	U2ALQ0NiYGKNZ6mCS
X-Received: by 2002:a05:600c:4689:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bd9e0aeddemr119600745e9.11.1797625155740;
        Fri, 18 Dec 2026 12:19:15 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm15391044f8f.49.2026.12.18.12.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:14 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: kees@kernel.org
Cc: netdev@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	linux-hardening@vger.kernel.org
Subject: Re: [RFC net-next 0/3] net: Typed access to linear skb data
Date: Fri, 18 Dec 2026 20:18:41 +0000
Message-ID: <20261218201841.1956792-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1797527797.ba561d51f620b906@kernel.org>
References: <20261217171114.1457818-1-christian.sagstetter@gmail.com> <1797527797.ba561d51f620b906@kernel.org>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some 20 of them also pull the header, so could you add a typed
> skb_pull_data() as well? Bluetooth would be a good first user of that.

Thanks, Kees. I added skb_pull_linear_obj() in v2 and used it for the
ACL, SCO and ISO receive headers in net/bluetooth/hci_core.c.

The existing skb_pull_data() takes a byte count and checks skb->len.
Since the pointer it returns only covers linear data, v2 checks
skb_headlen() there before advancing the pointer. The typed wrapper
then only needs to supply sizeof(*hdr) and the return type.

Sashiko also pointed out that skb_peek_data() didn't make the linear
restriction obvious [1]. I renamed it to skb_peek_linear_obj() and
documented when to use skb_header_pointer() or pskb_may_pull() for
headers that can span fragments.

[1] https://sashiko.dev/#/patchset/20261217171114.1457818-1-christian.sagstetter%40gmail.com

OpenAI Codex drafted the changes, tests and this reply.
