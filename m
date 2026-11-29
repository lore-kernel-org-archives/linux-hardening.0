Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795942164;
	b=XG0Jh60ZhLfy8x4fih0pY4/kx3je2Bdhdvn4EEse61l0IZt5tm6ZWdBC/zmwHdErc+yp
	 zZMKvF7vSCW41XZF6WYJR4hOUZol94WCuYEoD77SzVYVI96VTCRFOnP5lWPqP6IEgbnNP
	 +TeWKvWcdQZ7IwzVNPp0nlgchzShZuLRiYtHxjM32jynr5ubs7lvM6eoexTbjkKwkvkzK
	 U0kgR1Ah9C/k3tMsdrnSp2bpgFvy1on3Q3ZYHWEzQ3CI1iIcXz7PBepWBU3ItGp25Z8TD
	 kAOZOTxK+MozW1Z8TUNNS1W+KiwrnNXzW0tCaf6rv9fFnEr8yh6rMUb4aGsNQ9IULXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
	b=0ghl8j4a4VJpPEpaI4xlhcefkaBfemJ+ttZkLZw6A7PGUqiAEtasZI3H98clWTKS7p2l
	 KQ9neFQen1erOWqK00GtQglnLMOJC8CmbplZN4B+oL/npK534+mSU3PRbwzo7q6KJJTt+
	 iVDzMJEfYCDoU/FXnTUtdmcyhO0rSOnCVVMSFFldjlpRbFXBJXXXeRekYb2GoT+Bsgldb
	 RaMmiFVMQXgWzQVET5OxIFXedaOLewospJoIAlqyxh5rwkQdfmp/F61rQ61vUpD54TSx8
	 D09CKh+k21gkfEz8C0mzciyjJtg97OOGbURd+zRcPq1eKHuAg7B1KQ8OFuayWh0rjfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Lyd/Cpwh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71AF606A31C
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 08:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71AF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Lyd/Cpwh
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9496577d4c4so1082519185a.1
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 00:49:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795942162; cv=none;
        d=google.com; s=arc-20260327;
        b=VFfOwbcCZCWSZpoI2svhKjAe1BhaitwQaKCOhVdi2DlaV8PYfJo9NFBIShQzjQ5V8B
         FaskTglSnKli/7/vKvQxleMmnPsM1kLt2ea7wl2W0zzwzV1glbkRtpACad8uz85eq47N
         UYRJ+zLZRt+zR9hpzU1CaDNSuHrBPysxnKfz6zNScSVs4SCtTulvgx0UU1CDGXvq25Yk
         RkyNNqLp+SW+IF4XaVrplRrgBteEwYVd1rAi6rCs3zg5z1msetNkIim1vIA0uwx0YWab
         XFYuW9O1thz0r3bueIaSgJjvSpdacCH/EOAAq22u5owzbFbhtGtZSvrUgmiGbInJc7/C
         b4JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        fh=+UAxb3yF9jxZGcHCfZnXaPOVdBn8TktBSjy7mZA/Hlw=;
        b=rh/yXjHV9giqtIvsQZAUNhFInRUclTxcJifiUX+8DRR4O4djRwcRtU8zUxYL0hD5AG
         8VoAjO0F8WwoTL8rTjYDeLXQAQnJnRW/9XlJMAysyKwP7/l2un5wuS7CPAVr6xhuTrYi
         bumcklENz6q8x6SsFTIjdzZUyIh6muteGwOrz+8rScIczlU1I7O7TonERUhi1y3g2unq
         GEahPKLsFmpWnFw4ijRkJcKhCogMvgXuHUKV0gM7uOaHM8c3Rib7oiBh6rMq6NtngPRl
         TfL0E8Ew6TRzokNIak6shpJbSiGSoi3at81gtAUm26ZX/vI/aVPT7cARK2g+y2H+PcPx
         wtnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795942162; x=1796546962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=Lyd/CpwhziaZqroXW4mHNbNKcri2pR3UEOLTUdH/hTeWW9m90ATVAiYVX+K2s7ziTb
         Dik+Y/M4yWBhHXZquvGyN9S8iuukn6SR8au+PSspd09Neqvys4Y5ixgpDSIrfGibwFpv
         xWCTToPGKjFJBVq1fg9A4O37Bz338U1txqqBjaXT/auzra2VcbeEV5EH3dYlAENCQRpu
         O2d3l9gwj864TOZUiJTnD6rUdTLjQbfr/mkOqrxpPJgKWgKELiwCr04pic9r+b19HXbT
         vP/DKwcRm1q+4a/bjIUhOMy9ZD+lCllu+pXRGrEAzMS94EJsIWwWsT7OWKS/6s570FTy
         wKug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942162; x=1796546962;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=T+Bf1/fMe1IdeltkC82hjL72jJJA3JUcKtsTGR5ygfodkNIX3Pd5d1zEYrhZrs3j6l
         tX0GVH+gDBXTsNL0LjKEg3ytD0+CMlznvXkq+x6DTLcGdgxFmlCLn33a38JZmkPH9vo6
         pw2DnCMv+Q3bZWordevut9H/sHHNE9mCpGZ4XbNeR+ukjSV8nSUzWiJJ7WiDMMwYwu9t
         B7dReI+qUcs4+e2QZHVeOvwiTBmBBkl713ac+ab8a2TkP2QKmbK4t9h5aMMAPQGLRXu7
         9m7E3LBSdR7WDkOszY/srabrjjUKrcGfLbSr0mxcfrJW1Z/nj0yqg03R5qFWOHBkatji
         168w==
X-Forwarded-Encrypted: i=1; AL+hErHqPkWZDk6Nr1wxk0l7XLXhVewhr5EMA0F/Cf3cuo3D2yWskHC+GOffTwvsTztcl3s//iFWEh4dPycscR6h8rM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+P5VncHroKo3zV1Evd5IirXiygJbZBaKFWV+ckZ+HII4wimdoG
	j542pABtl8M7sq30flcVjITBAzd5HomcPk1Ok88hZeOage8pSDUwC3Nhh/w7XI41COl0ORq0g7N
	rM6gByWidLqPK+QP1pIKbKVmxQ8sq98NVfCyB0DMKIA==
X-Gm-Gg: AZFdTZfakEHe2xOb+2qPzo0fwVI6+poZBzEuaFJ0PUCt2LXHRKnnZ/xqyhtiOGcIEih
	ux40W9liOGCYLLYwFiJ86LIzHYtve4WDY26a7IG+nLJF4vE6SScmloVurBk1+fxu68pQO5eOEki
	3Ywc3uxQTj2EikH2zH2007fGc6tJhk/Aoe9TcrvwebFpFlvm3LCa8qugwUcI0nUT/mXbt1KFDud
	iiUxUxGvweLejY0jrKKxOL5DDEOg7tMXOky62g2ZCjhSVlVXSAgNDmFWX3dqcGTEGIhefNkQ13/
	3gS+Q1Ag9LfudQQ45aQBy8nKPladh4Efjw2j7ULPMtoFZuWtK0U+YWBuxe7oeTtDfoEkZ2RErXm
	wy6SkNuaxvABKoeRLBRqBtabxkFYuKnLMrOHNy1s7Rghio5Tmbk4CmPjADHWd7hLQKRrVh8aiWN
	EouO9OKMI24mOu8xoMcYU=
X-Received: by 2002:a05:620a:29c8:b0:93f:2bca:2cf0 with SMTP id
 af79cd13be357-949baa09d3cmr5138971285a.35.1795942161665; Sun, 29 Nov 2026
 00:49:21 -0800 (PST)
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
 <20261023-thames-v3-2-3ab40aa17157@tomeuvizoso.net> <20261026-illegal-gifted-rooster-047a1a@quoll>
In-Reply-To: <20261026-illegal-gifted-rooster-047a1a@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 09:49:10 +0100
X-Gm-Features: Aa3M54p7GJ5Ss2cjXAcaMR3h4-G0ruol84bIbd8RXtmKmjpssIV0-_V6Q9_Kr50
Message-ID: <CAPsqS2Q=ykF35p-W0QQQYKqt6VoZYtux2QEZU78Ys7gb-1iEbg@mail.gmail.com>
Subject: Re: [PATCH v3 02/16] dt-bindings: remoteproc: k3-dsp: Allow a second sub-mailbox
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

On Mon, Oct 26, 2026 at 8:49=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:27AM +0200, Tomeu Vizoso wrote:
> > Allow specifying a second sub-mailbox that could be used by the firmwar=
e
> > in addition to the first one, which is taken by remoteproc.
> >
> > This is required by firmware that doesn't use rpmsg for their
> > communication with the Linux kernel.
> >
> > Assisted-by: LLM
>
> Drop
>
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
>
> DCO mismatch.
>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml        | 10 ++=
++++----
> >  1 file changed, 6 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index 278b88b7f906..d6319c8e96f8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -51,10 +51,12 @@ properties:
> >
> >    mboxes:
> >      description: |
> > -      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
> > -      communication with the remote processor. This property should ma=
tch
> > -      with the sub-mailbox node used in the firmware image.
> > -    maxItems: 1
> > +      OMAP Mailbox specifiers denoting the sub-mailboxes allotted to
> > +      communication with the remote processor. The first is the one th=
e
> > +      remoteproc core uses and should match the sub-mailbox node used =
in the
> > +      firmware image. The second is optional.
>
> Instead list the items with description and minItems: 1. Don't repeat
> constraints in free form text.

All feedback taken in v4, thanks.

Tomeu

> > +    minItems: 1
>
> Best regards,
> Krzysztof
>
