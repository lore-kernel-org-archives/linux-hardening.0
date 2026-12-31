Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798689435;
	b=rFtOu9zRquRZLJdKeVudtB7E7x+DAv7ex0vcOA/xNJxosFRxDTSZcSEWfJE0NqTtcgmP
	 0Zx2hDYW4leU1hx0EpweB72aVjofSyUyk1x9js+n2hBx/YqB4cs0LniQyNTi/m/8JHiTk
	 RCWUV0CsvBbe9z6+hthCBDFSJzeZGntdhTpmH9IXZxJrgEuBBfPDcWPxumtpQIuvjwLtT
	 Oa+cQBcn3m+dZpO27PdNQKixrAfB3eRKN4kieXx8m7lsJ4nVEiPCksNBVNEJW2F/kDSvQ
	 /8MZ5l2kZeAlZUVsweFZ3voZg1KLegTNBuvR7ouM4nQfGKwDOTsVCgKEbczJPlVGx3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HCI7D1h2aNhkBVRE/bMVQgHl7uv4f3GrN8jgZpmOtrQ=;
	b=v9GaPuiVjx+UOWQ2dCBFcc5SDuuwDQ47KDJGSQld2PWyAnno/hM8YnQXSeRhcQAAyc1a
	 MtnWGGmCOjfbCzbKyihgRAeoc8Bg2TD0S0x2G3uZ1CNyHmmrcLOsD2qxE461eWteSkej5
	 bdCDnCESFg80f2jQpV2mJz2usahWi0AAhroKMOY3ruM/i3anC2KdbxHTQYD41NFFf+4wD
	 dCPxUywnJHWtkqLkE70Q3zbIF6d1JcupfUkxHDKkNVvULBQXGcTBbnItUDzm0/zNgQa6K
	 c+5r/RbBMvUl5SkGm/HZE35g+woMtiEX8NLVCe4wvAvFDPU2GXIFJvSSxuSmgj+8hbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SM8cTEcs;
	arc=fail smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C94606A683
	for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 03:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C94606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SM8cTEcs
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so52264545e9.0
        for <linux-hardening@vger.kernel.org>; Wed, 30 Dec 2026 19:57:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798689434; cv=none;
        d=google.com; s=arc-20260327;
        b=o6fmjF+mG73hUbIkRmD8JnexXcwvhs2lrC4SstUHkOsp0LyD0ptnjcQikaWrV69+Cw
         Uh0mfWGmmjBLJomtJZdZ84EMveZPY4tuA2u3ZVxpvcfYrXD7sKt5ZV864FUPYCLlo3EW
         HuH9hdL1pkrY23iyYMF4VYEWZnAUOC9NRbOL/PWlu1VZetfOHhQMM3iQ2KbjMLJem9xk
         86Cjm4SqhJo7KCnW71xvD7Jzd6pZiLU2OiPg1u/5g+0Dh9z4envHE3FoddFPhvz05TqN
         URUD+BIbzkB13PqVnmwovh5Z9eGWLrOPxgiJ8vJx/ptYnw1TwQVA5h5V2BxsgSyPGDxn
         MFdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HCI7D1h2aNhkBVRE/bMVQgHl7uv4f3GrN8jgZpmOtrQ=;
        fh=zOdwrGKTryPVIvpMzEv4zCfVFdD8ZRL28hIWZc+j+Vg=;
        b=ese+qppWc4I00igTE8JTK2pILo5PGxviLZpmgkJ+4XCPo+LfB2m279Dxwlvj+a5Noe
         FDeD/mMTkJq+bnxZRLFldR8fktb/S3PcKpl27WxFMkbqmdmEChAh8+itAN2ZSvz6Hqz9
         fKa/hGUQDM7Qm6lZQasrDtU/cvB/JR0PdIv6LL/lby4tfI/MkFtzF8EMEPc63kUZJ8iH
         B9ZhWErSLIHTCa957FTkKGNBgVegyCcZx0Dc0gG89ywmtTp1zLRuaQPaq/PWh4/WoJUo
         QDpobedTGHqjNfBEnMDjTy92iIDZZpxA8T59WALy98b3yCrRkz5Bumf81Sl5NGrpo3gA
         +wGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798689434; x=1799294234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HCI7D1h2aNhkBVRE/bMVQgHl7uv4f3GrN8jgZpmOtrQ=;
        b=SM8cTEcsp9a8g/+tR3dbYz+lsZQhLgpooOHPCcm9AEK5YMOsxIcalmHGCPdaSUL0sP
         jP5PjG905GrsnwLz4nq/RlI9QgN5UHiT9dbELJmnGypce6rbHkCfiGZ7THFZAQggi/4G
         N3P7Znlr5ZIavIAaHueaNZ51j5Z9LYa5Ks9rNODo/J2ZPePALh7Ge1KBCstv+ER9ZXYM
         jobgmX28EzWBMYqnvhdiI4Km8kQN/IsPLNghekPzGaqqd8SJRpG2VzA2jNjNXT1Ngn0A
         ftz017prMNysVXVgT+OAnm4MsIMK6nQJ277nldvledONDTWzxc1IDkiEM5gtoSlarBDX
         V2Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798689434; x=1799294234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCI7D1h2aNhkBVRE/bMVQgHl7uv4f3GrN8jgZpmOtrQ=;
        b=KSHbKO/nq9w03CVI3WMc7Hcs9XiWYpJPpR/yDZfV/r0VpeY6vTo6cXCB/caTRjGllL
         s6f6DOgBhaBYDZPyB1AsrnbGOKES3sc5tEyudTcuS3DaJHM25JX+65XMiwyqVes0bsg5
         bjkxxLMpVjPIXQncB9X7p0ZMQ+9W/Mx56wF/0d2Y56PclBwbIE0Q8gH2oUQhlZtA20pO
         8K/vxH0sU8Fj30pBABWAE4W1lirCoN05i1lOn1c/kBgutWVcIrrCSAeBFVbnja9vqMQb
         lWfzUXVnUzDUAJrUhHi5v83TWdSANj/pzFTNzW6H2iOutyG5pKo30GI4EWe19vauYlki
         /AYQ==
X-Forwarded-Encrypted: i=1; AL+hErErcjdPzS6uUXNzqKhVbyptu2ggPtgEjCkAc/sPsr1jVntm+CD/ouLNEmatGj4kqWITx0VR+7uau5mlzFe/X2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdMEExB3H1C+L3DNjY+lR1Pn31sZDUvPK9fbZ6beTb8IEZGJHD
	YqGLYnJ0dG8VeNhyn+x7bBkydpETzkF8nrAmc2QwXPSjkkdiAh77e5CnswCGEi1OWEtEN+QikAF
	+fYcMBZArYGCZyw9nZ/FGbAgjRgfwZiI=
X-Gm-Gg: AZFdTZfckLK/oe/+5qiaKVrUouYG3mAAmpp2pg0RYSgvO6E9ZvaFbwbNRTrRIQqXRs4
	+M+AMq/kUzjBzK5FXjK0OV6R9PqbAHbHRtFurRh6HnUkdtMD0k++y5tBr1bBTxnU+haQ21V2g0y
	2dzEGMy1+h7wSV+p5jOcvD08L1j7GRghWQT5fHQ70Cz9Dq/wmQB+4xL2ximB4pdzu2aeClFckgA
	mmRNikNC61qjNxpjFjYvPchCS2DYQ0Ohk2r1vpHR1PdrWEsn5YnQXYGv4cDpdW8WWCYNSeOk5hX
	v7MU1nEEeU7tdSQVaMOzpu0T2L1Pr1jQVTix9w2FWf/tagokum7roIAd6Loq2ftGfl9yWoXFzQ/
	QcD5fCqHwhNVLU6xZzZDV8PhknvjbC+M07tmK1fu2xQedVeJSyoVSzYxziY3RB87MSBFxTE7nPQ
	0fQHYCQ2dCh9MfkNof
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id
 5b1f17b1804b1-4bdcf891513mr276722445e9.7.1798689433539; Wed, 30 Dec 2026
 19:57:13 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224080315.16715-1-nikitash.mariiaw@gmail.com> <ay0T78UUXkb-ddjF@devuan>
In-Reply-To: <ay0T78UUXkb-ddjF@devuan>
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Date: Wed, 30 Dec 2026 19:57:02 -0800
X-Gm-Features: Aa3M54qpXruJDnoAZ1S22-81x7S-eIutV9n8PpbFx9JNr5vGgXj2aXtuAkQLNRM
Message-ID: <CAPDEY+XNe=XxfFEJ=jx+_+Q0N-+ZUc+2omtTyZanF7H6EPvcQA@mail.gmail.com>
Subject: Re: [PATCH v3] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
To: Alejandro Colomar <alx+linux-hardening@kernel.org>
Cc: arend.vanspriel@broadcom.com, linux-wireless@vger.kernel.org, 
	brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, 
	linux-hardening@vger.kernel.org, morbo@google.com, kees@kernel.org, 
	justinstitt@google.com, pkshih@realtek.com, alx@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alejandro,

On Thu, Dec 24, 2026 at 4:47=E2=80=AFAM Alejandro Colomar
<alx+linux-hardening@kernel.org> wrote:
>
> Hi Mariia,
>
> > Date: 2026-12-24 00:03:14-0800
> > From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
> >
> > From: Bill Wendling <morbo@google.com>
> >
> [...]
> > -                     if (end !=3D '/') {
> > -                             strlcat(fwnames[j].path, "/",
> > -                                     BRCMF_FW_NAME_LEN);
> > -                     }
> > -             }
> > -             strlcat(fwnames[j].path, mapping_table[i].fw_base,
> > -                     BRCMF_FW_NAME_LEN);
> > -             strlcat(fwnames[j].path, fwnames[j].extension,
> > -                     BRCMF_FW_NAME_LEN);
> > +             snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%s%s%s", =
mp_path,
> > +                      (mp_path_len && end !=3D '/') ? "/" : "",
>
> I find positive logic slightly easier to follow on average than negative,
> and I think in this case it'd improve the code.  How about this?
>
>                         (mp_path_len && end =3D=3D '/') ? "" : "/",
>

Thanks for the suggestion! I think it would change the behavior when
mp_path_len is zero, as it would insert a leading '/' even when no
alternative firmware path is provided.
An equivalent alternative would be:

                          (!mp_path_len || end =3D=3D '/') ? "" : "/"

However, since Arend confirmed in the v2 review that the
implementation is equivalent to the original code, I think we could
keep the current expression.

> Sorry for not having seen this in v2!
>
>
> Have a lovely day!
> Alex


Happy holidays!

Best,
Mariia

>
> > +                      mapping_table[i].fw_base, fwnames[j].extension);
> >               fwreq->items[j].path =3D fwnames[j].path;
> >       }
> >
> >
> > base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
> > --
> > 2.43.0
> >
> >
>
> --
> <https://www.alejandro-colomar.es>
