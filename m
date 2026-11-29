Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795946584;
	b=yvjFAFprIH83O4rwKuLfVSPN+f2L8T3vg2P8Frh2FaU65cnfuWtpE6LrzxhdOwcvcaMk
	 hsxOj1P0PdxfTtOlRJzBZRy5a5KpfiS4YLg+f4Tqt0E+fzm9kX6xF28y1UN8aRY4+NyRj
	 J91H5v6p1wntflaYLXv9/bt/0NIJ79eVYYvMk94HqhfIJ+6W8uHGC7SqPcWQOB/dB7uU/
	 JTBD9YuduzVcovUlUgkc6RcYTgTwyXU7YRgbZU3upCJDu0Uf4w8y3uxQlJ4cBLC5y4Fff
	 2Dyy7WUs4MRhe4bCQOCBGdZpFtk1Cufu8BPf8LdMYyS1D0Ijkyazr9qLNx1XJmSvwHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
	b=wuUby/v06vi4ohgSkdvrVEpkXNkSkhn10uR73NL2Ot4px4EwYCVn7MU0hWzHiPjxyJOt
	 E06zjUB771V6BmNPzsgl9z/GBePzeWnjNNvd04EvwhSBjOjF7A9rRRxRc5l4Y4uAq9HmH
	 O2BzAEHo5bI3P0wRtsevTmT22tRAYzlJVCTVOkRiRAKFKzLrxBxIbQPwiCW80nr6UGOch
	 MzSz3hzpaCBhX/vLG/hFhh++FSWnoqhE+Gtk84Je8K76YcEjMSue8XsZ45dpK+8AXBaLD
	 vgq2+yaMa8wmm+AfKxOYN3pznHbq/3//w3lOe3jwjvWUZXCuSrCJpSUqnFmHEOCloGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TRApcy4I;
	arc=fail smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685D4606A325
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 10:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685D4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TRApcy4I
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f3c616c84so738435285a.1
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 02:03:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795946582; cv=none;
        d=google.com; s=arc-20260327;
        b=GE++s++ARWxS+sBCs1JQGKN98AfDX6Ey9AhZJFEN2erEQJr7Quy95vxkkPo1skjRHt
         h5uJ2O46OT/NEhjPUgQHQKViX3k8pJZjzdxakHQHGcyZqwshtArL01/UrKhMwQzamBJE
         peJfE2L+BSoGVHMhq4RHK3nB017DFOL6aBpOn4Xh5051LYb0rAidfTwNByXGiBc35763
         QFwPvdoLVSGqOLejW7EUIQbNqaVxsoA3b3NClzAWNGCBCN+/kiRrgWAM0TW3LLAj0ww8
         n/z/wv98su1sjttaiVWva1WYoHvu9hjjq99M0gPXTsdDz0Iz533PXgjdXLIlVoIKmvGt
         1fnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        fh=NIunbLrufbokvJ2A2+NC8QX7FVWdZPF92DuQfYv2yEE=;
        b=gvC+UiX7GQsltJUldl/B+NNESrZTTKXKtI0DMxwLuLOcG3vngBEi6tvzq8lZYvajra
         UgK9MsbK56cw+i9wvlZjaAzV+ie2XgaOdoa0XjXK4RDnRfyxX0l8y8W+ix6CuXfa7fXo
         54XcOPvCpcLfExf0sL+pPPlJOLNKoDGro6n7cvLwt13EAO6tLFxvdClbT+n9eMelx/SI
         eLzbpXAwOxKBdcid9sKZQGHq0/Gm1BrJpxMwbIj4bmP5Inzx5KPzh3LnHV2HGHxYBYIZ
         00sRkh45bkdJGVozdRL8pUtRQ0DiRb5Z5y/WU6Zce5PjIQ0ASQsp1fqmNwhC/ErkXgNC
         3+CA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795946582; x=1796551382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=TRApcy4IPpYImom3G9v4YLlp49KyK4XkjwqNZUw8pRY/wJUBMgl2QGwEDCmLFbVI7T
         103bCSRVCtV76T0FCNVVUzjhx8uBTl3dY5Qi6Ho5G30FwgyW8sEmXx4gC/UAT8jPQa+C
         riWO9ww/uuHBx72DOGnbUQf0ZmoGf5NlLepea8jhW5UA+IQ/oPj7gBfx3FSl7hvbZlon
         GdEag1J7nHyu/3xmt+DYDIbNt33/M0obT1DfX3K5Ym0MfchGPpNCHQ9RfFmw37K7bVMF
         WNYIMnIsJrmWyIAzF8kELYwM9Xv1kmtsOqtAB9PKxdVK527ephhHsfZO32rjVGrS/D4v
         Onjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946582; x=1796551382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=oE5scMZZmeL8SPUjasjEU326Atn8GxrJYSAb6qfuhQOxqqc6lGWxcGwWCwxLQxXUS0
         mZibxzYgJLsqmPmki+w/Wff5NSEQ68gp2tEumE/3lK3zTlH04SP6Xj2ON6UYq+4csE/j
         hg/7+4GzuWaxjAl3o+RieIOp9VUnHlK1TAPg7IdW9hkA3i9MbpejD34APRbQ+ymfQS+4
         fb1+A2dP6dLWFzgzKMxKz8VA5Yl2VWUxf59VvHQ9orKN6YThOdXz47fbJCSGCGmXowMu
         7gJQHbg13bI8Y0f4tOx5w9ZZ2aEmPmUUqyEIoFy4eGgbh5cokTAPCLKIZ6TG9auBfsmM
         mqig==
X-Forwarded-Encrypted: i=1; AL+hErGWmODK2TWaad9aQ3NgrS++TUZSZ8Ty31+x33O3WAGpDcKNDCtA1Iarbtah4p1+XOPsG85fWdsE7SGBdi9gQS0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lipP3DfM/ik7hED2hs5ggVsFvc66OMusUwXD10pajN9EV8lUx
	SSCRK35rV6NbRk6nP4SejsT+xWJqkRUnwxZ19MIQBZOU6dWTbVm5/iJn2zbf8mA2KmUCnePkgb0
	ByiW1uR2j5jnkvfnTmcXUkezwjIEmc+U6wBSbjXAApg==
X-Gm-Gg: AZFdTZdaFB6KiDAzuLcVkQ1pbfq6ckaKDmQXsiXEcQbgPsHoWz8AZ0DIGlJtbrcDaxw
	Ec9G/daJyEtQzEtFg5sQVSEVuU40XMqZH6NO8R9xvwVdfwKwXBsJ0LqhPGTVqIAgMkzu5WbG890
	hsyt5EDkNVaje3mHpW5ObYWx0VwjAAJfqFn7UOCtPDwqD03Bp7a/E0cWzQOqKo4959wFN3MEGQg
	TbMVZRsv8KW53mWV3sPeurWjmq1UB5y1qgBS3K7i3njua7NG0XjXW2v6sG0GZgO2L941cfZ6KhD
	yf4AoCHG2v53aI9ynH8jV1eqTLzyRA4t+u9I84b8Dj4qbEgnoIUCZgnWvNlBvKdLskDxYuwLb+R
	jPpOq23fPW2vVIwoKF7zJw4Kwn/zWNWA8/J06lXNk+iDIbHub0wPZ3zAVR/IRNTpUYU7CuHGNOr
	wW0BmuR9zQNETurAWrm+VhXBofUvIyyhE4rdIsLU8H
X-Received: by 2002:a05:620a:8387:b0:947:8f04:1c1b with SMTP id
 af79cd13be357-949ba7e4216mr4863537485a.3.1795946582229; Sun, 29 Nov 2026
 02:03:02 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-7-3ab40aa17157@tomeuvizoso.net> <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
In-Reply-To: <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 11:02:51 +0100
X-Gm-Features: Aa3M54prkYx1d2s0G0ortxXu9zHoF1bc_-aVPDtAWe7JsSStISzOXNWU4ZYeCkk
Message-ID: <CAPsqS2TuMqariZXAHj8tCX7MYjcLEif7J0zQXVZLiYvK7uX3cQ@mail.gmail.com>
Subject: Re: [PATCH v3 07/16] accel/thames: Add IOCTLs for BO creation and mapping
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Robert Nelson <robertcnelson@gmail.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Jani Nikula <jani.nikula@linux.intel.com>, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, 
	Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 11:07=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 10/23/26 08:39, Tomeu Vizoso wrote:
> > Creation returns a handle and maps nothing. The client maps a buffer
> > with DRM_IOCTL_THAMES_BO_BIND at a DSP address of its choice, as a
> > Vulkan driver would; the kernel enters the mapping in the page table
> > of every core, because we cannot know upfront which core will run a
> > given job.
> >
> > We use the SHMEM helpers for non-contiguous memory. Contiguous memory
> > comes from the driver's own allocator, which aligns a buffer of 2 MiB o=
r
> > more to 2 MiB so it can be mapped as blocks; only the GEM DMA object
> > and its mmap and vmap helpers are used for it.
>
> How exactly do you do that? IIRC the SHMEM helpers can only do 2MiB alloc=
ations on a best effort basis.

Only contiguous memory was aligned in v3, and that doesn't use the
SHMEM helpers. But I have remeasured the performance impact of
alignment and have decided that any gains are not worth it, so I
dropped the custom allocator and I'm using the GEM DMA helpers in the
soon to be posted v4.

> In other words you don't get a guarantee that this always works and when =
memory is fragmented the 4k fallback must work as well.

Yep, thanks, now that I have dropped the 2MiB alignment and am using
the helpers, we allocate contiguous memory if at all available and
error out if we run out of it.

Regards,

Tomeu
