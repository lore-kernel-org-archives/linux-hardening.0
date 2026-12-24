Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798090906;
	b=m8jrBzBd8QN5pDlXzoxxRopo8+5TjGG5SYY8LptHJuvS7GA4tg3SOhbFw4aJeAKaJbeL
	 LV9InLksWNMb2AR9gtPxSBDs9iMpauN0pWv7vLKqDD4Y+u7u+EUObvjpAZWK2c6Z9O25/
	 PJRarYVNcGUANFPolUr/xXjHEqM5olufIMziO3V8ijJIfFUtOt2sYzhwtHeL7E6ux8LW9
	 eobBdfyv9kOerQltyA8jy/9Trf7wNJY0JtEXI0S88Sa056VOtf2OhA1zIux+IUie/YAts
	 KLs+eMYn0Xb4tOuV8EkoW0WE60uer83thyRTNoEdoD6eOgcwySweIJjUq0rSGYJxfbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qnr2Wi6VK5Bv/mcvq2CU+/VDZ/HiJ+IjbLhGZ/B5oK8=;
	b=KhN00Lb4zovxx0UqnciE/G3X00MMyinhfCPVqw7RkdicGtFsk1HMe7kQjvotv0JmSC1x
	 EIdfuQIgrgeA3DfGO+4+ET9szO3UzaBpoq78qB24BbcdjYcBMx2nZxb5T87B5ick4+Kss
	 MY1LYplnywIAtECdNeclDQ3H4tvVyJggCThfD2rYVJbYGK8bUQjRzZJwsAU1tETQNwcAx
	 fzqtPv0npZJrv8xus5YJTUyJZJjne2V8AJfDWPv6Kz6MfxjvgDaP5CcFBL/eELuErBQMD
	 ilV7aoUYw+91wyh0HHEyyiEQYyvRFtYDKH9eeoE35ZuyhsrntRZrBFiLZ9BsvcCwV5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cicY/x9H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30915606A333
	for <linux-hardening@vger.kernel.org>; Thu, 24 Dec 2026 05:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30915606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cicY/x9H
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so17504315e9.0
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 21:41:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798090904; cv=none;
        d=google.com; s=arc-20260327;
        b=bcsykTmp4n5KnTdrV+FuEgL80ytFBJsy0Op05h4WRaqabH9Q06EpRn+dKeQNz8DPV7
         uHkxs34XtCfsFUfO6XOGcjL0NOQFgUT5lKS6sIenYf2e9hgosTMVoicP2aavuyf+9SGJ
         2TG4uYa5BEuLYEgxQYOLeKR6pLllhZF5VHL/nPdglqpMxPk3TVxdJaTL2uTSmNZTlZhZ
         Xw56qtn5RKogobyxL2XaLbO5ghUDrtzqEf32SA12+DrtKkHJ8ODJPJAnC32O8GQhzqPX
         K9btuEMiAU4uAC2s1GljxCrGq+fxi4i5JnhTmhVaAlErYzHEGKEsPcgmmqRZMKia40Zp
         JnCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qnr2Wi6VK5Bv/mcvq2CU+/VDZ/HiJ+IjbLhGZ/B5oK8=;
        fh=qAGch3TRy9OuO9Fx3i8ZgwP1In4c+UdRKRSbkcQ6doM=;
        b=XwdB74mFLj1dF8osw+spyam8fY3fPGjfgMcDgWSLVO1gu7dTfGItLz79L3HINhzhxX
         CMhsfyTdWp18JpNzipumW5Tsj/K382g4CiatfrromGhWjKAt8klZCYPYwV8ln914TdOv
         CCZOhRV/weMDTM3zilO6JEPvz9aBfc0XNvfW6+++5EeMSBX8tqLV9Olzx+u3WBhLgiZ0
         RYee6N7f3W1P2ANLJtZeGH7Bpm2FuwKTx/+i60rZVZg1Vt/YGK9/uFUJiqahL99ss62N
         KDNCNJddmrUruV80AYlITOr2nu2tHv1wt7jJXXom4Dy/yj/qHyjsR3MVO7E9aFJ/o0Vk
         kgiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798090904; x=1798695704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qnr2Wi6VK5Bv/mcvq2CU+/VDZ/HiJ+IjbLhGZ/B5oK8=;
        b=cicY/x9HqEjsdNzzV49uUzYka0j1BOg+jEAFe1SeIPwKfLWO+UnU8ahsg2UBnj1vVc
         7a9URWMj6ZtbXI62MaN79gAMZhBA4tWapr1Ndy5v7BBUtH0Le+K59ZExJwRchbgOj+h1
         lj2YsSz10kqai6GH79LNxsr6gMvIKlm5huRfzPiAcPIHqd+7XzF7wHzK5e59dSI0iuG0
         /1dbevGj0YUT/6GgmjGQCSEqBOcwYRaPjBSQo+G29d8WcexyDyZUacQeADnr85QJiv2T
         6djIDEYRVI8RXdRknHWCfODnhKD2AtGquoYdiQVXJH0ZxrrhGHYjXfw6TFGgDdDcOlUf
         9KRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090904; x=1798695704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnr2Wi6VK5Bv/mcvq2CU+/VDZ/HiJ+IjbLhGZ/B5oK8=;
        b=MP/wQ2LcYHjgHycWaN0Ux8BR8sFDTHcfbnRPgMJ8WlTnKcmRgaq0TYdfSv5W30qCSW
         +em6kelcFfMKEqqXntGy+7pVTpRgs8XNIdKp80xPcc9M5riK/2OWWp+nYiB/oYVbMP0E
         DDxroPVCy/Fb0W9YFHyplKS9/BO2L85641OxQuQPeROgQfM9KcDI77gC7ela+k3lwx+U
         ZRcuAUDLS1wxg95sOYF7HFalRu3r2F/5VDEeB4R13xoP7wA2MZthJUSUAKyfxne0eEV8
         vfGYqZa89mvcJ/iXu2kjr+jaXzvtKixe5Nm73egHISMl2LnUAgmUdc1mOckGU7fMFyo+
         +trg==
X-Forwarded-Encrypted: i=1; AL+hErEDm+UuTYHzh3G+2w0ge+EAspUJC6QfH8LQr1BXAQLIIapcPbMOjSGZbPCyj2k9v96rwhYk2dZ0m/bi+W0zPHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwGSK0vgJgIhL8AbLY7XxjXfZqCTVvl9ThuesTWWopk5wJI3xZ
	SlUV9g/4XoO7KU7/JPv8sxuPjTYApP/NqzxqPnVIezxwkahEUSHzNGrZExWEuLtkkQhvo+frU3G
	JNJ5CcKCnzW75oGrB0FHgEhyddBFoj/k=
X-Gm-Gg: AZFdTZd8yZQCqAomAXGVr4WqvODRGJNxrMVaEBt6h/4WuZZKy+LWGTZWViuEXHPNAN8
	Ntr3AtzXBFkNvEhu9PJQMj+pHMgFjJYVokV0gPz286DpHmoeS7yq7AmAJ3J/kSWp8sqEb0ridII
	0GMDRzMKS08cZbTF9y0r0auxN8Rrz6I1e5TTvrwBbDweEZp0G/gX7rL63sm38O5W4zF7jHKzgdY
	a33+YRE7eDqltELVCvsAQIWUTorY+DXNHPzjYssNtZbgIeTZk+V6ERAnfQfmWk240QRdPd0SB00
	UinU1xcdvXaNzexFROD/aH04F20B8i/Y7kbebZkR9/mULefRMkOHlNjp5TqdjRCMeJjESWOCLyh
	pkmMLYB+0FJUoCUdr4C0/9HV+ZBdF4q7EVmQLwzQSWHGEBsCQz+ly9+c7xrcYuYEsx75BR6G1Xy
	69g9FDDg7CAL+EX2d1
X-Received: by 2002:a05:6000:2381:b0:4ed:fd2c:fe06 with SMTP id
 ffacd0b85a97d-4effb7a6177mr13693252f8f.6.1798090904296; Wed, 23 Dec 2026
 21:41:44 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212071910.311041-1-nikitash.mariiaw@gmail.com> <20261218194258.1802909-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261218194258.1802909-1-arend.vanspriel@broadcom.com>
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Date: Wed, 23 Dec 2026 21:41:33 -0800
X-Gm-Features: Aa3M54pl5HNmpWlgL8isSIItDK9nR3MTg3NfARI_cTyQikIcKpCydg4J8In17tA
Message-ID: <CAPDEY+Vt6E_2TO=uufnt557_yFZViaJUPKQApAQMbrXgMVQG8Q@mail.gmail.com>
Subject: Re: [PATCH v2] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-hardening@vger.kernel.org, 
	Bill Wendling <morbo@google.com>, Kees Cook <kees@kernel.org>, 
	Justin Stitt <justinstitt@google.com>, Ping-Ke Shih <pkshih@realtek.com>, 
	Alejandro Colomar <alx@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:43=E2=80=AFAM Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Fri, 11 Dec 2026 23:19:10 -0800, Mariia Nikitash wrote:
> > In preparation for removing the deprecated strlcat() API[1], format the
> > complete firmware path in a single snprintf() call.
>
> The v1 code concern is addressed and the implementation is equivalent. I
> agree with Alejandro's comment that the commit message should explain the
> removed conditional: an empty mp_path emits no prefix, while mp_path_len
> controls whether the separator is inserted. Please add that explanation.
>
> The generated-content note identifies CodeMender and the part it produced=
,
> but it should also summarize the prompt and state how the result was test=
ed.
>



Hi!

Thanks for the feedback! I'll update the commit message. And in the v3
changelog I'll summarize CodeMender's task and tooling based on the
original submission and add the testing I did.

Best,
Mariia


> Regards,
> Arend
