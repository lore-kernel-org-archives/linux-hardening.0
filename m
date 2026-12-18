Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797566903;
	b=XW4DPwU/JgwqAYJvNoSrB9YnvErminagAEn6iOzfKopzrInrVxHqGk3hgiG1ErUDRcCj
	 7eyJllyq3qCXfiefnPnxQvg7KDVu24mQH/CJcmaH9RSHA2PBxY2BdO0e8/FXrgArTUTzu
	 1YYkahhIZek496/WV2IGY4bELOgtEuSQD4Gu/NaXEh35oIDuXF6YLLJUfuHNA0Eg80Mek
	 7a4JhAPl9gRZ7vfEoilyDtzzlrtzc7SI+ohRTRCzFOluOKxKAoNMRcikfkQegF10xhpYg
	 xAWltVvAri2PTJdRfRLopnSLuz+A60U9fg37LkVId85LXP0Pa4TCkW8XLpayxWzPUrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TsNy2/Dt1WTxV714k+EKNdHT/z8ijwzpSCDuh6jr6qg=;
	b=UcV3ZF9Ja/iNcJpmZ2MMWgIzkL0JFXNgTsoCiJbNUQyAfiHF8HDGrredf5unszlvm0Rz
	 jUjzqtJzl2BCFrBmINerZw0wBnaJtUmdF2un3StL9jYaezmZm9Y6vlnFc5c6w4hTlQ5bK
	 t+UOcxwN+51oSkUFlR7aD/31TdqDffwBTYfmXNZlh2Dnb5+TyZmBOFs15QvwGrAUAmcLS
	 2WdmqEhSbuUPhTG0bcZZxojxh0aAOKSnkEbDXmVS/ufx0NeTPkOtK36HNJgqKl7ZOi5Y3
	 lZ3+N9zXu3GH+LnxnUjGXI1fvGMpIFAdWCr2p8Ax+LoFTjLjhkibC7+Z6GNQ6xNg5mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1nZeDB8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.201
Received: from mail-qk2-f9.google.com (mail-qk2-f9.google.com [74.125.230.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCE4606A31D
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 04:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CCE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1nZeDB8
Received: by mail-qk2-f9.google.com with SMTP id af79cd13be357-934956d1044so121294085a.0
        for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 20:08:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797566902; cv=none;
        d=google.com; s=arc-20260327;
        b=STJiQOyIG5Ust/OQyn9yYmISRQy0pYZIDdOKDyalIEj8aoC4BipRKwSH5T/d3NjbK9
         oWbmy5KSrKPWWEwS1RLcAv3ircAUFcZrYeHzyS4QNxN4qannwkRvuVN26cQ89ciMrrep
         nFdz+1lOTxjOQboD4QHguAU1xWiQfT+0odw6Ckp1qv54ERYia6MMwZm4HUs+2U/Ea8xx
         jXa6inqRSlz07dl89jPPMjlhyzbIZ/2LE8wadgZ0h6DvkP5enQkUUDPBqrxb4Nico5+p
         K0k0NM1o1fEfeJ5DlOJhGJ180jym8iPeMxV5HpILREodT3Rbvsr1lc0RKmmyZZX7+ZwS
         KUtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=TsNy2/Dt1WTxV714k+EKNdHT/z8ijwzpSCDuh6jr6qg=;
        fh=cwK4rRt+/Js4c+3VEmbPJ1e8WzcGR27MpunX3j3EkDI=;
        b=o52Da4+JJDMjzDJjxTyUEq32M5dUcSHDMDAy1e7TRWgbwZWJLW0TKJ96qQW1mZBkYF
         Hww6Yu0NStTDqMSNdPqrMTvupCBgSZVBoqQaIsXrXpXAPBZkXuNz/3l2B5aFT1rxtYq3
         yJsFFmEQK/NGrj0BH+L/FlFkW6/znOJVdo0wSodnNRb/Tuq89NIRRSkeiq+z8Yj1BMfU
         Ccr354Rwz3sCxleaUif6ZFhKFW6OhwIQUcT8aIGfp7nLGuta4/kW6k1gGdgk0UDh5+Ti
         Boo8/8twg3ifvbZI5mnfZiDpsliy3YcmQvV4/9Q+Y2rK+PdhNHXtPCm/5UbhQ7LvQlhW
         Cujg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566902; x=1798171702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TsNy2/Dt1WTxV714k+EKNdHT/z8ijwzpSCDuh6jr6qg=;
        b=Y1nZeDB8x4Fyw7WENOT2wjapMoqUltmkmzjAi32zks7WDHp8dUYAmrPgvO4llUd4xz
         /gH2H2izdolXTiszavf0Y4D9auNRhiDslpaDLC4JCrIqO6GCchBZpUtZIt8gh7rglYOZ
         tVygKB6CVm0/7kFe0HvtZ7OHb7qdfb2LZCzlyMgloPasATKYcNCaSyU4Mo2pejCC/Fl7
         574xkcalYRXPgJj74N37QQ2l1mqT4592Sw0/JJo4FJ+2M3O+6luyssRS/IVB0rGL10Hn
         soK+cG/XTVs4PvXPZ8HXPs7WlqEBSePSnISpODeW4E3anLU88PI4scPcg3eumikXXuYF
         7CpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566902; x=1798171702;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TsNy2/Dt1WTxV714k+EKNdHT/z8ijwzpSCDuh6jr6qg=;
        b=DAcFEbHAi+bDTdDOG6SD5n9xLaOmxMAWURnc7MtC65Ia5zN516ZuJ3a0qrX0+hs2Jd
         SYMZ8jKEX7gS4+V3fxKTXEZr8hOgxUb8gVQcGWRjBUvWdtHuSwUwslwoidscW3nSCnl+
         tliDEfrFirs5xbAKvo8b/DcsY0kQx+rgE4KP5G8JCwewMkOz+YEqgJDB5b1pzMuY4bCJ
         SLqG3oh0ijpcuRCnJ0LEZgeDGlMLHVovae6027BPxxMXkH+1KR+MklMnyQcSndDSb/pJ
         +96KmhxZZu6+PH+KvbgqIAdWreVGi3tx2YPdfIw0563sYlJWW9PRzQH2jFfIZgwDtEqk
         T2pg==
X-Gm-Message-State: AB4q+uFgNRq5yqx9bIdnYg4ksPJvj00Qn890P33kkxIjSMvQCQiWQ6LT
	Awv/NPPHGOV8iwBMxzeHsTEsyS4mjBc/tiJDeeaZqUenNuzJBBgouz6lvCzTuAkr+0wTLT1yv10
	1cSLgBjeWY62d8ubmt1JtOC5NtzOliLuiv5fue5w=
X-Gm-Gg: AZFdTZeKssmqNCNuAcdc32LFbS79kWrYEiIw77uQ6TmGik17WeIU+W8LEdsqGS9D1Mb
	Rqv28xUrAKFnsEyFDR37GfDSUBQqoUfcE6HX26rKEFSj5jEUTmoMO1h/aNei4AikF8GMAjooOpe
	r4mQmzPDXFsuz6J7bwx1xq480svAo7/7h0hQdXj7zDNHQ7jhnf9yGvKpY5fMVuurXK1UHjAnlbE
	oNb3WhdVlJ055kb9K+yxvB/IbfXS3TKx67MshhBhP/P6wU5liLrGwANQh3i8S1av3S36aVqiov4
	G6NEn3wiAKLvd+eS3Pkalq+4L8RT9BB5IOHgkwTztc5KtnYpmqQyl/HA4TDLqJsKkBQTS5aHvA8
	YUNL1vLsq5k9LYECz/vUzER+9o2v9UlBXn8UgdjtKSHJ5jrYFsdpNTZpf3pUE7ByHA1EUXSb7j0
	A/X6o1ouNW/ylaOjs=
X-Received: by 2002:a05:620a:a88d:20b0:93f:365b:42bc with SMTP id
 af79cd13be357-94f125d1caemr558031685a.52.1797566902051; Thu, 17 Dec 2026
 20:08:22 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?THVpcyBPdMOhdmlv?= <roberdoogarcia@gmail.com>
Date: Fri, 18 Dec 2026 01:08:09 -0300
X-Gm-Features: Aa3M54plDI2NPXs2T4KfPqDh56VZLAfLSHTd6Wx9vG3iGgDVHG7ADR2FljqaHNY
Message-ID: <CAC24RN0B3KAXfuW2mRzw9rSDovJQqae4kQ8MW-0fYJ6mTQ=Mww@mail.gmail.com>
Subject: [DISCUSSION] Reducing Ring 0 attack surface via userspace isolation
 in the age of automated bug finding
To: linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello everyone,

Recent discussions around deprecating or removing legacy drivers (such
as older Ethernet drivers) due to the increasing rate of
vulnerabilities uncovered by fuzzing and AI-assisted static analysis
raise an interesting architectural question for kernel hardening.

While the classic monolithic vs. microkernel debate has long been
settled for Linux on performance and complexity grounds, the scale of
automated vulnerability discovery shifts the threat model:
unmaintained or rarely exercised code in Ring 0 becomes a liability
much faster than before.

Beyond deprecating dead code, compiler-based hardening, and adopting
memory-safe languages like Rust for new code, is there room for a more
systematic push toward moving low-priority or legacy attack surfaces
out of Ring 0?

Specifically:

For legacy device drivers or obscure filesystems that still have niche
users, is migrating them to userspace frameworks (such as UIO/VFIO or
FUSE) seen as a viable hardening strategy rather than outright
removal?

Are there ongoing efforts or architectural roadblocks to isolating
existing kernel subsystems with finer-grained privilege boundaries
without incurring prohibitive IPC overhead?

I am exploring similar privilege-separation trade-offs in an
experimental OS project (BLUMIX-OS) and would appreciate hearing the
perspective of kernel hardening developers on how Linux balances Ring
0 exposure against large-scale automated bug discovery.

Best regards, Luis Ot=C3=A1vio
