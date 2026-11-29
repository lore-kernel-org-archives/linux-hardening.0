Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943352;
	b=eNmBEZU2oTiahOX2dfwy1LBHQK0Njn6RjcetWjwvraTJKiOdVtLCt8AYnaQpwApPZz4E
	 J8nO8fvFc+oe33rqklBAu+wqnCbMDORRfRzuDKQmv7QOj31hSisNrLl/xaFb6XrUE+GCg
	 2aGGL3rsiDsWw/MRmEGhjOuWckXACEIlEDYCX6Ed/hVotzE3cBeUWqPvSKlLa7dcp5NN+
	 UazQeDkMP0n3dDJ56JTDZjlYg+1jZ+nwTiHCH2NdYWSETgIrs0CunTeCrqtETLIT1mMUG
	 XbbNW02gAhLk9MIAEk2zIIlCsBGTvNw8Gs713AYY8ocgu2OYPdI+TLlqYjTH6GcB8TQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
	b=Jyeg4HY+St5FkwbaBfdBnDDBwxBT8qvnp08Fp+Il6cwyRrtOLxDg3It9msIlIDTdeYBi
	 boH4sKy+ZJ+xx2TbsmFNGxYqTzTZZxyllBGqunSPqi+pfqiKHQgE1rFwRLCPWsnaVFJSO
	 IBnv/bX8ZoFvlvap5n/IBJMslfgS2av8I3macQZzMJgs2239ULUERyFYS7WMv//crHMm+
	 FnvlljOjQo7KXbVqNO71WdtSFrsjid2OZg2eKpQqA/h+dB5QFbJR+l1fnzOY3ZGPFQP+h
	 QL8qqr84nB6RCg7QJeVd6+d/AdsMJf5IP7HAfvHFD+oQa8pC1lcxbjT530wb5vrIWsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWGjHOjk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB761606A323
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 09:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB761606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWGjHOjk
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-930c0f9c1b1so1009224885a.1
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 01:09:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943349; cv=none;
        d=google.com; s=arc-20260327;
        b=jHboUFH6/uor0Z1rBaM/TOVULs/NjIg656omTQrZqQ17YPOnxWejiTSU0j+HygGWf+
         nqhJ/WxwrAX2q7o6E+oksPTjcck1VUSfxl5Hj6O2hdsL+ReuycemE79l4Ac7K6WdtHka
         C3ePII4WxIqD2wAWaQ5TGlna5d3YILLD/yEJsfguFlMpeZi3uNIW3oJMz7gI669Op1wk
         PdnR1uuoax9HRj9Pjyc+kd9+jZS7h6T9/c79Et6POEBuucF6rWNraNak0iDcIEwns/07
         Fb3ASso1ovUYJw3DZ9u1xRDgoP16LDnBQCE0jvNEBNDttxq7GiyjlnTBMofin78gw8uc
         Uk6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        fh=arpnAFXnxTabRHiJkQkXki2JFRXgYiZpQ+w9enqL/fQ=;
        b=eqAvLIR3B6Wv7twMlR/bwDYBI6z6ZLU0NNrU0QM9K91Ody1BBZ+ylTXF6vgMSqaX4n
         FZ0F98vzOmePbSJ6R2l97wtju8xK3pCxEXdxu2n595c91vZsEtjTpx3ObR3IkRQSIitt
         xL15xxjGhK9i47R5RZfXrAk9O90mJT7Ckv1dwj7/3YxEOvz8TAPTATgc5BFTSw0r+dSI
         IyddoqwY09vAzxZbs036eTqSUuT9t9E5oAyb6X0ra5FXvO0tutE4htTzSqIUfmoQeje7
         F+xYyOdzzuV0j/tJRYwfWXsPiPvhpuFymJ26qFv6yh8B50qRYfjTPZznEp5mQsMgLU+i
         80gQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795943349; x=1796548149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=TWGjHOjkCyh8i1LC9v2HrvjXDrVe8PeuAUXDz58x9noe2aBv7IssmWCGYT9rV4eMDw
         tynZD8QR3vYRGJACr64LfbBn0YHCQfJQ2ErprG0QxbifAs/zho8w49s5P1ewmUKSblB5
         23KmD1XtFnA9mndzmFBcN7855CEMpgOfu87xcouIUeQ/ceCt4irzFCdHXTHCbXbH/xNu
         dwFnBnqrMTEQQnLp/kAElZb3z6YeWahNo3b3xg/+YSx7N4G5WjnfdgVKewhr5oZhkK8Z
         ZXq8LKUcuNtAX/eJ7RFUz/70Eq7v7M0fKnvy6QJxl1k9dRnOXBdyRIMFSMLz5SHKvqmY
         FbkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943349; x=1796548149;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=hT7KI8oSeCiXFGLCxfvf9+rWV3N1ZwNJNKFdo8J7oNrFEhjkSFwsBSBKOouJIRizr9
         p6lMU6QtD3ZbVGhIznsgCf2IXaUin623A/tzOM11hu06rbcNsBEPPAVaxiKKuEbCiKlJ
         csIzNpFikFL/groousLxRAAip7yT/gutf0BijCEZ42VpbW3ZrM7NzklZ7XrMj0CunZZg
         RtRogsba7M093uj3ddQLFN6KLd08+BhkysbOB5ZVBPjikoB1rLylESK55I165AsSG0p5
         7aOM8SucmsKXxKcJld8zx0jNcZiPLVhQg1lsQV1d0fgI3oPIm1bAAb2PHmSmGO2XcXAc
         Rk1w==
X-Forwarded-Encrypted: i=1; AL+hErGdngGbQsBBvTCjUVnjC277jsh2Y5Kd5PzY2ml1O7/o/lZm9kwJwuh/V9nlJqDxIo0rOJ5R46T6hk+0TfH9Eho=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rg5xRFbhyR7I3UzDHSmRN/yd9i5hPuykfAUZtnnK7hUroYwWK
	PgLNh03QEoO8Wety0hqHFuoa/2KsmeetNsM0WG4RqRVDfzzQFiAaDt3bLCuNR63FiG5nYLud6Md
	NSPddrZF6afP5+YKmm0O7vuiqYTYKQBAy0ptBSYP8+Q==
X-Gm-Gg: AZFdTZd4+HQU8D44c9XKVgO4CW6/ny66jM7zytpbqllVA9quGvlLjDvVjWEx4K5AQzN
	rVOGu80W00UvWH4c9AshYhBXmHepPgo6znF1KRYPuoSk1qqoOWtTkIG6o/Dm24sDFrKy9Nzj4EH
	20Q4vLVe8FZycpmtdU8/53tYxAec2/VVpn8U+i6F30pS26qvND2Y6kUtBdVtYmgC3orn6Sg6sDR
	d3wgFzpq0SfYQVVWKYTusxnmZxXzWtZlzKJ4QJhsWal86CgyXgNFn4dfeF61InEYpZaAlVV0kGZ
	K6HNO2CkSWEjU9hyemCtSDWgkWMwWoR119CDURzQB8KIXVu2Vo5AU1JI0Ncsj5a4u4IAGIh1UGE
	B/vnBIjxq+iZZon6IDvb8NH/N/cynaIwmiYLzN8ITGinGDbzpT6Z6mtLmSEDQ7vjbTTWpCglAef
	uvbi0gm4fSGLzQfEfEaSI=
X-Received: by 2002:a05:620a:2856:b0:949:873d:3dbf with SMTP id
 af79cd13be357-949bab58cebmr5607247885a.59.1795943349594; Sun, 29 Nov 2026
 01:09:09 -0800 (PST)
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
 <20261023-thames-v3-3-3ab40aa17157@tomeuvizoso.net> <20261026-encouraging-musical-piculet-debfeb@quoll>
In-Reply-To: <20261026-encouraging-musical-piculet-debfeb@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 10:08:57 +0100
X-Gm-Features: Aa3M54p088p2E6A7GgcpyVfXAcHpn3uSf2z8DN35tS-j3XUAwdabl24tI07yYyU
Message-ID: <CAPsqS2Rapsi407Eop8D+SqujFvc=8H1207r_B5=0G8skdMFs8A@mail.gmail.com>
Subject: Re: [PATCH v3 03/16] dt-bindings: remoteproc: k3-dsp: Allow
 referencing the timers' power domains
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 8:51=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:28AM +0200, Tomeu Vizoso wrote:
> > A firmware may drive the core's timers, which need their power domains
> > held; the remoteproc driver does not hold them, so let the DSP node
> > reference them for a driver that attaches to the running core to hold.
> >
> > Assisted-by: LLM
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 17 +++++++++=
++++++++
> >  1 file changed, 17 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index d6319c8e96f8..80eaef0a19b8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -76,6 +76,23 @@ properties:
> >  # Optional properties:
> >  # --------------------
> >
> > +  power-domains:
> > +    description: |
> > +      Power domains of the SoC timers the running firmware ticks on an=
d
> > +      times its work out with. The firmware programs these timers itse=
lf
> > +      and makes no power request for them, and the timers' own nodes a=
re
> > +      reserved for it, so nothing else requests their power; a client
> > +      driver of the firmware holds them on while it drives the process=
or.
> > +      The processor's own power is managed through ti,sci-dev-id, not =
here.
> > +    items:
> > +      - description: power domain of the first timer
>
> first timer
>
> > +      - description: power domain of the second timer
>
> second timer
>
> No need to say that power domain is a power domain.
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks, but I decided to have the firmware request the timers via
TI-SCI, so this patch isn't needed and I will be dropping it from v4.

Regards,

Tomeu
