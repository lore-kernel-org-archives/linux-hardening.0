Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160477;
	b=hfSQs3WH1f61S7J2TdVUIIw4ph/Dcv8YZthWj0F6KWMa2a2Lue0Mr3Un4cRvrdeQa5XI
	 qjkQDkvntlDNvCVVD7OWfD2ErD1QDIIyYN7X1MvK3Tw7oGxqOcEcOZdUmwT2IZQ/LMsEP
	 HMBQNdzsyWOQ/fTHRUHtjrDa9RIylbWLO2RYYyS4beIL/j3lGK/bXRibDvC4lEynESx+O
	 b5/zIPTsoUj4iVRETnQqLr+FOCDmi1ZhEyEkFYiNdCJMKLnDYxk3eDqw6rdop04qWqWc0
	 r5qUl0lz+U/NPmkj2Hwxe/07QEyUIb+4Fz3fuc/qrJgtQIAnoqiza9tMD1TJ7vevN5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bN3rEzkb9DTJW/qzlwcI0LaAxhoChSGnGzmsSonYbWw=;
	b=qgLvfkHdOixkfBnjBJGP/aXUnar3iTaPeIv+Dc+cLS2IkcGi9OYpkzCXEmU9pxJihkA+
	 0/OOgoWVPh7HMyRtkBhTqj0hrrrxK7NHwlSIeLd+lkCGsO/kRIbQRhv0/ph64TtHUoTIr
	 dcUjl5DYhEENy1BCLu0A8PuSYbJXJ0pwn9vslA+6mMxe7woS6vQBhc8sxzItMabu5VaNM
	 28XXmDjOpdXqfsVeyHdR0fUEGkqEF4EYjLlMG9rOJRERj0IXh1MnHEr/LX5B1r+raSm7a
	 1k3zFyx/XWG+VIEi+ldDuzKIcZrn3OUczzt+u46CzVLLpmjY13eA0go0qELAN6k1IGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJX76FR4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FECF606A320
	for <linux-hardening@vger.kernel.org>; Tue,  1 Dec 2026 21:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FECF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJX76FR4
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a05b210703so5775456b3a.0
        for <linux-hardening@vger.kernel.org>; Tue, 01 Dec 2026 13:27:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160477; cv=none;
        d=google.com; s=arc-20260327;
        b=Z6Tkz/fGCL8Pret3PKsr03yctjZEgdf7m8DxmWTy22bJkIsQ+2vSS2ZIh1x1Yt5WIu
         SVnkGTbtUfMYH2jpenqT2oW0/ZpP2q3mnGEfRt9cqX0aSV1oTESGVty5F+aEc4s+0vrO
         rGmoB38ceHwdC8TJZctChyvtZKFEz1trMmNbDgw10b/gO7L3EVpS6LZsTJB75zq9u5Yg
         zcgxsarptiJ2P+8/r54MmY09STlApSIJ36BRtbxK+CDM18gRyNM1n9zEvLEEScmB5Ogb
         V00o1lohehFcQzaRVdO1bEioTFeqb7W38sUJyb7SV7vYezsZu5W3icUKxwX/Pqp6tqbu
         OJHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bN3rEzkb9DTJW/qzlwcI0LaAxhoChSGnGzmsSonYbWw=;
        fh=dwK/M01C4NFYThrKi8A/l+LvU2jF3ibfVCaoEX6i4b0=;
        b=GYzqB4xieM+ChlWQ+7v/Najri/fEEtH3N7q9ljV2MgmEeLwamZCHecM3feeFbsUT/d
         UjWQIkZ4ZbXUTeIX932ePd+yUuJlfhLBScAQ9ssMW9+pxdfDxPiqU2BtgeAr/zoUm7Pz
         a4XQLyZDQxb0P3YIwjn0nAsI2DZv4BTGBJ01IaWicK+xQTDctW2KG5gEj1VXAYYpi1rY
         448pvcxbxpmwUz67M+SN7pWr0oo1a+MwyjvrwOMIKKiSMFw8XFhpEQSJLjzUMrljfEnI
         /X10s56DNr07XgCe9l6WbCtsO4keoeWhdNR3xDVPElld9r7ssr1+rJBbDvae1ZsAz95l
         g+sQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160477; x=1796765277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bN3rEzkb9DTJW/qzlwcI0LaAxhoChSGnGzmsSonYbWw=;
        b=bJX76FR4NJo1eL6k2gkg4C9X6v0eNgpkJiQjuHTY/Zvyoh4cCBK5UDaipZavMqxULN
         6KxFhln/xd/B87uTXPCKKRBoXeTHnOKgnSXokWU/PFRJ+dQ1GINv9NQg1W+NTJo8LvWb
         Z06LHg/vf8qrtZwSi7zXiClEPZbIUkw1Jt1dRSoTBfYyLHY2ynbbBENhvihWBvYEzLau
         tvl8ismI8nHgWWJry4d309KJMWWcyAvokciA9gG4aBp138g8YPll/xNuYIfR1kJhc2I3
         uY5Xv0oghp7wEjBh1gdqU7m/Xcym+4J/qnO1oIcOgvQeLdqTe3GjY5mbv9teznXEuAWp
         Bmcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160477; x=1796765277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bN3rEzkb9DTJW/qzlwcI0LaAxhoChSGnGzmsSonYbWw=;
        b=ZBxcR9DxSY1U94Lgwwz0gvCRQI2eYlg9nuIvV41rmU4XwsAK1Ny58ulUJTXUVV8eeB
         bxC0iXdh7Wc5FqOYQsiEOuBi1ukaHXZGUChmNBagIrCtgM5Y6D8Q3Fb1wel3VgMlqqCH
         hfzVFULir/4fPQfrwuacvtpUDp2IEApTitoDPW4cTC5ZzD8iwKYUkIv4jx5fNyfq5AHg
         LeYV70mdpDp7M0GO3KGTz4XuHT1tq4JxxzRGpNUdtfHMZ6jbqzlmn7tnEQ7UnsyL5hcY
         XZ76Ns0hNd8vq08Wi8p+BurkFZNGqEGqzOU5Cx3V48Z2lJkRfhf3CLyRjjK5mCl76A33
         Hgsw==
X-Forwarded-Encrypted: i=1; AL+hErFJM9i0TxcqK8OmiUHgh7pGCxuXBGBPxg8UAl1lfotpHHOCIIxlgd8mjaH7OHz1+prZctqXLzZq20ewNuqIGzY=@vger.kernel.org
X-Gm-Message-State: APuU4Z80TKVYqiynvLBAl3Da1q8NkFCWrLAIZAIC4dcS2AlKlVj/p1yJ
	1RoqfvqEGcXSVrQxsauRxgYFcjMNUxN6yiPwp2mykc6xPtVlPOjVuugFQttzElR5Myu1tPrz+FB
	IWFJEXA/0j2jPd8MQU8JR7bhF0+sLbrQ=
X-Gm-Gg: AZFdTZe8MEh/c8zUwgvkSjcGMbA/e6ogA8nM3fYUWZnd8fKC4HCsyhNSej6mXmHgbu9
	K0Jl+YMNiHCvT9r/oUPQzLd0XC0XiSVmwjlsEP4fhmSdOxkmChqyOJ+sQnDqlXlGP0vdu2c1Zop
	o9PYXo1HOJbHfwbDToRjQzhWh6xl4GPNWVtXZqyhFsoEMA5jS83sMZ42G53m+mxbuqVTyj8fEhh
	yy9LHZk9Kfeo1FU+LqHPXk/gc39FOase3NDi3l/ob5vAwOOWD3O53eEIwLp5qKAVH1htPbm9RGY
	XWU9LGeoIE09kGp6e+NShroM2qrq3Xj04eKkJRVh6FcEUz5mKQ2yqrNkvhzxNZyAYtbF1r+8HaD
	tjCrrsrge5zLY5W0sRQj+Hx0xRKHA9dsAVi6AGVIUpbiOGC5N/PzWX8fmS6q530IKWggec58UZV
	eayR8aVKkzvval+fiwXGZl1HxEswrAnV4Mn1Y=
X-Received: by 2002:a05:6a00:b43:b0:878:38af:1970 with SMTP id
 d2e1a72fcca58-8c87dce532cmr38173401b3a.60.1796160476748; Tue, 01 Dec 2026
 13:27:56 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <610167b27c7b303afe9650a950161becf890b48f.1796103100.git.jamie.bainbridge@gmail.com>
In-Reply-To: <610167b27c7b303afe9650a950161becf890b48f.1796103100.git.jamie.bainbridge@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 1 Dec 2026 16:27:44 -0500
X-Gm-Features: Aa3M54qNCgAf3bXpjoEKvHEwAcaUdkfFZwDfErlLKevqjmEuFW3oLGvjjR0ONRc
Message-ID: <CADvbK_d9ZcdX-3ZNMBRynG0FC0LLPJceXGSfYv0+TtGcGs16aA@mail.gmail.com>
Subject: Re: [PATCH net-next] sctp: improve memory allocation patterns
To: Jamie Bainbridge <jamie.bainbridge@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:42=E2=80=AFAM Jamie Bainbridge
<jamie.bainbridge@gmail.com> wrote:
>
> Much of SCTP was written before helpers such as kmalloc_flex() for
> safely allocating structs with Flexible Array Members.
>
> There are also some instances of allocating an object using the object's
> literal type as the size, rather than dereferencing the object type.
>
> Use modern alloc wrappers and dereference types where appropriate.
>
> Annotate sctp_auth_bytes.data[] with __counted_by() to enable checking.
>
> Use a macro instead of magic number in endpoint hashtable creation.
> Only set the global hashsize if allocating the hashtable succeeded.
>
> Tested under KASAN with tests confirmed by gcov to exercise this code.
>
> Signed-off-by: Jamie Bainbridge <jamie.bainbridge@gmail.com>

Acked-by: Xin Long <lucien.xin@gmail.com>
