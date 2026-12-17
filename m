Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545921;
	b=oc2ysfebZQiSIT5mtx/Pxh3U9ImW2nUWH3CbbXr7FM8x39C3b8SEF3P18T8qFzi6u/Kh
	 xgOdfZXNjWxv3wGgi3/Guxj1RH54AbByoLC9gOeI/CTwfWgJxEHrnE3fQ9aLKnLDl/GUh
	 XbEi4m2dVfOrzDS4iH2AY4wsp9VFtwshiHUtxYRl2Me9lRjX162P4bwF+oVsa3MLS7zX8
	 7VgAno6frra2ujG7DwEpDFhXLJTYIMkmVsDFFvl5IrDoH9ACw0iPjpW/zDTXu/30LOSGt
	 fcqaFTrg2t/KSz7CmZRHiZ65HqUGP/bv2Wo9VU4Xzh1ww8xi/obpFwMpkFnuoAuh+8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g+u0YerT0/vkQulx6JLNY98d6xxf4+20Gx+LWhvlQlY=;
	b=CEpVzQmjBTo0dCk/cLW/mWQ4ZFcB0UujPW8dXEuZF0jEl/tIstn876sJiOoB/MrRRO4k
	 vXpcr5uV7RsNmcgqzhhSXY9jT3ptQDZxyVdhwCoJ2K+/xbE3A9PPZmi/Fku534SD/O548
	 xrvdbbaQzB3RorkwD25Gh5kBeYVdTd1pPUxWF/enPcHYMaciqImqXYk9q+ToJ41BE6w9g
	 5SfJ97yeD44H8/YHtALva66ca9JfODVIvdR/C6mT3EFktFDrWXbGceie/+KFBLRLygrGi
	 ncpKHLvUPSZHQmCpPSPq9ibKfcW2BIaKIEP6YovdweVWXw1ah256cm+mfvW3sPr096w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="gn/OQSrg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33507606A31D
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 22:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33507606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=gn/OQSrg
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f4f5bf835dso10093445ad.1
        for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 14:18:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545920; cv=none;
        d=google.com; s=arc-20260327;
        b=LILVl+6xvQIcI0ZgVn90LM/k1GfVlqJZvuO+OYU0XIgpd2H/EBP6p53CRY4GudI1Xb
         q88dMG6IpOgZEXMzO966dg+IClCRVl8vdzTFewtCCgddm8AKfQlsbBqT5yNQLHeWobqO
         ZX6Jb4/BQubRWHxktQDl1T38aXTLUpT6jfVIkFwPz2d3+FWBEjYZMKF5UBfNFqzYNMCv
         t6oWWWFlAidJqRDvQFLIJzPrl3zJbEp3stmkq3E37TCgzICaVzVAZGLD1UyMOb/nhS7O
         jrQxdsnjD51YVVvObjb0a+rOcTzW+6uJcBebdlkyjCFmejg4deBEh7B1G5oZKnlzJby5
         5O0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g+u0YerT0/vkQulx6JLNY98d6xxf4+20Gx+LWhvlQlY=;
        fh=bKFrdLU5EH90wqqKlY1VCwSGkNUTHWOG6rZB3jyNWxk=;
        b=HnYq5bVhmLfESk1o4juu1hGXfxhwVan0OF39d59iDN58FXf3cQQikSfGOJcShrb2PE
         yNQCiH9xqndzk390vSzNQmZjx9XIatJKghjgevi5gixKCrDmOzem8WdEP5DHvGxNYPhE
         25gUpceiD/BfkeQaZDnoD3VnNm8pqCCbvph0BZ7KjFqlqoHEVjZCKX/eKp3c54ckx4on
         VE+D5l4vRJwDPKMfjgtWK7fmcAI50qH3TNfaLmIehFEEacRcavs9uRRL7AMqSlOmSDbY
         ArUDxZfc0nSD4J9fdt3P4iY78iLQcyWDw3/RkCEUetSe/0yZVHr7wuzkmQSvxvGXKeTR
         PeoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797545920; x=1798150720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g+u0YerT0/vkQulx6JLNY98d6xxf4+20Gx+LWhvlQlY=;
        b=gn/OQSrg1lHKOb5KgoIPsH/aEP2qwcv134cGmxtv/9oU7/SEX0tHCERID521GUy7i9
         jL88H+2RTbmiGxgzYgLvMk4XVUmKOFcKhJAZc2mAtHJmpoe385zaPbebfYRT2hwTjh4/
         03CTswfDlC2Y6djLTQnthO/fyeHoL4bROpoK9thLrTovm+1hsOe/l2GD0hmggN1LAgrl
         Ju0SiVIi1mHlnRFlnDHfKvb1TThr4ti+W/JnVw/ud0hBgG2rbBL/f5DENXXlEBiLnXJP
         eVzzajJ6lIJSPeJaJr38BEL2XF5Ch2Yj788VPBzm5yfPWpabyIpxnH5ogeDKuhK99ANg
         GO+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545920; x=1798150720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+u0YerT0/vkQulx6JLNY98d6xxf4+20Gx+LWhvlQlY=;
        b=r/xvvLI55wXfKfQpPz+wB1H9yBrdKC8qYb3iyBLH7fDORhS22kO2gLT5W8OJs9r57E
         0x1a2376DDdn0JV4VNNF8OO0jokFoX7EqC21sAdREV63sYJrIb4L1Sjb7XJQASY6oYBh
         lhNbmMhJpIjyu7yRnZnPutXtipjYbnS65Z3Ncfj8EmbLczLib168KzKO3DttJM9pokTw
         HIaHRZL2a7UFd8TYYagSh9UqPjT0e7Pt7GxxoVhZnn+x99iooG3IGQXfx5xpMOaoFhwW
         TVnXW9kFMq8O3CfU/NQS+aicSQUbvnFEeQrNrUSTSBcZIAnDyREtlFdB6VN3fUqgO/mf
         y49A==
X-Forwarded-Encrypted: i=1; AL+hErFBao0imjsTK+SGgoMzSKYUSPW5eIqMH2N8s7dG6GqUP3P/YUFHoQ1O6r6igy3iKAKbYi/QI74FxEUJranYRL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXTQ4vC4Yf13dFjok+yeVjq93R9F0qXLxfhUQpj/nI/UyXepti
	ms/xh8OIS93h9O9y/3ow60O/jduPnviybGNn1KJqi40Ia+uGsLGrXZpqHpYuq1HsKRyn8GWbSuB
	YJUTUoMoN9FnTpxSvWBXlhj318bTm4Lys8xd86fwi
X-Gm-Gg: AZFdTZc7jlwvaTrqzSTN2GtLiCUOi6cv1F5K7Iz7LlDtuwZBBEgVfKPjPIRH60NZg6e
	H4FdaYiXt1q5YgV+yDzjryItBAmC33Gs/VncdUPSaF0Py2TbephNrCnZwlNvSjA5HnGAQa8v+FZ
	M0DqJmk/u3tk8dTt8bniaepqcsdAWbNV6z4niRbefytSiLsesprmg8PDuvSyzsS+xvxjnzi9UL0
	MDsW35EsWX+0qYzUL/LfpH78FuEguDdXMGBUHvxYbYIdMPRd+S5Vp2S//f/SNnHdCGDWjJPbF+0
	DaDQ8Akzk46Mp4tKR0CRQ8q84IjuNK7ux7Y+PdyD23ErKeUa4R8vyvhrsMioCAgbTA0PA/WNCku
	OOTgsjh4IJB+cqR3ZgIgAQWr+/uto6q1R+fqQRE9RQXv4Q+RxRj7LmD/QeHAtYPI9p58NC/J5V8
	gUIoGkjjnivXzaNzAzeH30AdAhMLHP/ffsLH2ynxn2vWk491WdXAg4qmy6F+57n4bDb+cl0UY=
X-Received: by 2002:a17:903:228f:b0:2dd:ad73:c98b with SMTP id
 d9443c01a7336-2f56b65fb3bmr1698005ad.35.1797545920526; Thu, 17 Dec 2026
 14:18:40 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-cred-group-info-counted-by-v1-1-11163d3c0bde@cressey.dev>
 <20261217041306.1569eb-kees@kernel.org>
In-Reply-To: <20261217041306.1569eb-kees@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Thu, 17 Dec 2026 17:18:25 -0500
X-Gm-Features: Aa3M54qJmP7JDWnAfxpHHiS1xvDJ_Rp0PQi-RCyAUE_eSd5Y2kGCh0WUtXRW0j4
Message-ID: <CAHC9VhRzRzA4XoJoRN4mDNS6a46tu43H1YR4pn+yLSKxzsZMyg@mail.gmail.com>
Subject: Re: [PATCH] cred: annotate struct group_info with __counted_by
To: Kees Cook <kees@kernel.org>
Cc: Ben Cressey <ben@cressey.dev>, Serge Hallyn <sergeh@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-security-module@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:13=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
> On Tue, Dec 08, 2026 at 11:56:39AM -0800, Ben Cressey wrote:
> > groups_alloc() allocates gid[] with gidsetsize elements and stores the
> > same number in ngroups. The static instance, init_groups, has no
> > elements and a count of zero. Annotate gid[] with __counted_by(ngroups)
> > so that CONFIG_UBSAN_BOUNDS can check indexes into the array at run
> > time.
>
> Yup, groups_alloc() is still the only place that writes ngroups, and it
> does so before anything fills gid[].
>
> Reviewed-by: Kees Cook <kees@kernel.org>
>
> Paul, do you want to take this, or shall I carry it in the hardening
> tree?

Either is fine with me, but considering we are only a couple of days
away from the v7.5 merge window opening I suggest we hold this until
after the merge window closes.

--=20
paul-moore.com
