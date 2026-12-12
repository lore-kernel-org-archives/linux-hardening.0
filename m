Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797094673;
	b=4c4wmyBzE2L/+N4SaJOn5q2Imw2WN1GGE3Ak1AH3mlgcoGqxVwNRI6493Uqtjm2GmR1x
	 1SkbNZsg1OE05TqvBDN2AshKL247opack8kNkDKFuskURHK/uWWfLsRmdXHp+54vokpFZ
	 XYylJLEflqbZNV79FnMQLQcA7ppWZwyyilxKGYXBpRnf61rME0dG7IhNGZ6kZ/0B8Rct4
	 orbfPSl8YfKbhFKP7JVTciD5LzCMRhjcHeD+gpMFsyFO/HHIZjvgUv6RGvds+gTstQzrS
	 vdNg+/kcZZ4kT5Tw3fPfpnHAyXEUnAYL2cH2gjVAiTNvo6zT0Autry1SwAglRVWPzog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MI4OLJHqIJFhS8BGEoZiukHq2bm+Xx+JNtqdW3qicfM=;
	b=iRmGIpBlGAen3ZyA24ZV7DIQR31p3GA3iHCniyxHy0l6pELtpmdzqQcjdSVXbgl0Vawy
	 TQZweQcCcPcnHfO60itF7tEtyiYZK1QtzSWVie1nEYuwVR2iwRXynmIC43YYyyBM3wjgs
	 itkX+iPoCsSwNs5qvbK2MEG9MY2gPywJQ0l8/Ac0oqbWP5d/yfXaeuSE6/VlVxJYhUVNp
	 Dj2hmag+3HdYTBbHCCBeg6u5Sl5dy2Lifbc97JOBcygedVd7k//OB91BNnAASaGzBrBca
	 AMlms0crWelyLejM/64+ZtZV1DK3CKIVv30/LLOaBOaHpdscYaRyc4G8pd+F/ZkvZqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQrfVFh5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667E1606A6B5
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 16:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667E1606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQrfVFh5
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67da564d9f2so2564394d50.1
        for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 08:57:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797094672; cv=none;
        d=google.com; s=arc-20260327;
        b=ItDdktCspExcPTKx2UPBt0CJxfPTXyQYAWk9Hq3cv2HTf4fYwET2+BtkPrE/XriXsx
         8D7ztNtgvkrPHoQ3xjoDpo6WuuiVk/PZD2zCSSlk6zto8jFTdIamf4qFHdj1o9AzIDpf
         vh8EjRo+LAP/6EWQJl8DuH0hm2ObVdys+JeKIZOUOqj94SSmVlWLlbW4sFe1Yr5Vldkv
         sZo5rbThZpI5kPvUdfoTlNpm+FG9P2uxD4pMutYiGC/SS3QNltWsNChMx+KnYgR6k0jB
         QTWOX34eqR2J/E0KTzyerPrY1Xh/8Gvqx8pYRhxkkWqH+ihjS/lplPLLu4HdSK54tRv0
         Lndw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=MI4OLJHqIJFhS8BGEoZiukHq2bm+Xx+JNtqdW3qicfM=;
        fh=cwK4rRt+/Js4c+3VEmbPJ1e8WzcGR27MpunX3j3EkDI=;
        b=Is1fMe28aTtSV+6VJIDvkFC62kVQqaJCDwIIrybTgw+sa+BoML6IsRN2XKYf93UdUy
         xPKhSe8K6ZUxMEYqu/31gRU5rFXqlY27wWbuyTPF4CI7oJwIqLR6msGkRk71c7VSP4m/
         vS/1NeXcVK9M/KEx22iXRXjrgT6RSD2W0FZrlRvepKMXLkp71l3UklOKiy15P442vB26
         +2i0kCzfZR+MF5Oe0NK/rl8lux8EOK1oyi+yPZE2kmZKWO5zKtx0PdbV2/ysr0pkV//p
         y14hPFNxw/eVXGMsrEmKuYplMkAvswDrGBHUD55PbRbGykgQ6YLB4tQ+8w/4EjWaZGnN
         F9Cw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797094672; x=1797699472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MI4OLJHqIJFhS8BGEoZiukHq2bm+Xx+JNtqdW3qicfM=;
        b=cQrfVFh5Ry8wYOTA/WdNgIDFJTa5rX0zRhMot3+JjquoxkL0IeYyW4scIKWKrVbgYP
         YhLlnI/Zc8YYlnMFcM3PFcTtroSAGsKkX6hJ6JgIrzUJ9EsmVONwxfsO7vWeSvTdtT9L
         rlWAFXx43ZRARVKqLHSs8SvvW5zXUifFsGDuzSAOHhLRpZuJMb49LXKCw95c8F84lSNF
         l5ldt3d3N9+b+o1bKuYaC2nn70JU9cxOpgDoBYSmt1Cy5Jnz9RGtZH7GfOw59qhkziQL
         zIGNAcflk1oeC+N6KIm24NLKASDAMi9Nmv4S2RqhD5mLnSRqL0Vde9KFxAWVNHgOZEYD
         H1qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094672; x=1797699472;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MI4OLJHqIJFhS8BGEoZiukHq2bm+Xx+JNtqdW3qicfM=;
        b=QcuafEAGelVvj96UFiVFnBuuwMifP6iIbgHGqfWVwl0aF8sxraol2dXRDcO5ijx2MJ
         mF+Tql3B7VlyzGgwBoYVx7jvhvoQuBqQK6aCy10kGU9e/ktPVFh+YLfQeBnzIHFSUksV
         a0xIrsjrRraN8vEwMxsn9Zt7GEpcNvi6xSIjuiNkhyEF8Fgqk+R+jCqNQojxTzbAyYfH
         Ym7JcS85Vj4gQ+PWsdBuoK3+ftrWiB7mr147FbsTTU8pRFNA8WgBg9iNnNYQdq0u7ss3
         JyVBcaM28Ubn13ahQcbyFfNO4+s/90KWiSXAPOG64OJDvXm9PFbpcj1+HJcJUXbK+2VJ
         UwHA==
X-Gm-Message-State: AB4q+uFisfmmxOu/mhGPZY6iHITC1XmEzOFl4oN/I/KrWJ1L894ifaK8
	M2UKFoc+OKzUqa7+m/3bQ7l7CliFFrJ0Ow+5AH2L+K+dca9No4lygjP4otgSNUM2hwytOoEdSJ7
	IlNWlcM0PjHZwQ23Bz63lNLJ49QafhDWvV5Mn
X-Gm-Gg: AZFdTZff+MUCGhvlAgz0dTAgFQk2L8gOXZuU3ik9LFfWW0Rd3Zc3zkVzy7OKaXhiJBD
	YRaVkRPwqvOYd1AOTG+i82QIwy4hiqxazpmHZ2ys9XptiOC7Lf3p+IgQ6ry5njw8LdrSXIneywu
	Rjwl71lS8TvIwMx0MsH9zKw9SQna7F5Qh0/MAokbkIsfAiNHsxfF6z6H2+V8eJ0NzzNsl1MK9yY
	okix7m07Tj2zkK03TBYpVXEgWnolYgbzTi5ccoS9PqsjfqsHIyuYNLhO4CkEcuSxyeBGVIYcJRQ
	nNXQ+aVvyZQrBezIFRy3MHfZkj4NKcF3DGVVpkRNhnr8citF4iiJqTmDIo/yEpL2Ez/Ff7dKDeJ
	Z7gy5iWQVu5hGGCZA64BVuq/6yBCOds+0a2M3
X-Received: by 2002:a05:690e:4147:b0:67d:b898:4b30 with SMTP id
 956f58d0204a3-68067e0f7ecmr451655d50.41.1797094672237; Sat, 12 Dec 2026
 08:57:52 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 10:57:50 -0600
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: zubairraoter@gmail.com
Date: Sat, 12 Dec 2026 10:57:50 -0600
X-Gm-Features: Aa3M54qu6ONH0fgzqzCx6tPlNE7vAWMFbhoSUJTYuGtLL5wzK5mgCvCKVY260aM
Message-ID: <CAN5zFze3yWpjJ6f-ZVxfk1SYyF9xpZX86Vx=J5w9vhge_NkkkA@mail.gmail.com>
Subject: KSPP #182: Is a mempool allocator-contract pilot available?
To: linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kees and maintainers,

I=E2=80=99m interested in KSPP #182. Is there an allocator annotation serie=
s
or an existing owner I should coordinate with?

If there=E2=80=99s an opening, would you welcome a GCC-first mempool pilot?
I=E2=80=99d like to check whether the scalar allocation APIs can gain usefu=
l
diagnostics while preserving bulk releases, allocation profiling and
inlining behavior. Would you prefer to wait for Clang parity? Which
branch, reviewer and test coverage would you recommend?

https://github.com/KSPP/linux/issues/182

I used ChatGPT to review the public references and help draft this inquiry.

Thanks,
Zubair Arshad Raoter
