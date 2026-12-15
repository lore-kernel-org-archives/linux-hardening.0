Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376579;
	b=hreYwdXp2p26IMVofyHyg9ovTMKEi/pvMKBcjnM/6ZXKMpBiORwtBEIG/0Zk6xddWcnX
	 0WI5rConnKVWXgNMY8EaMQiQ/eDK02I/Fi5tnKpKHVglskOy/A9LLqCWaEiepb8X5DMjC
	 nwpKh07KzFv0YqOgLVlmS3koJdR9bfjHtc9LUSPOanvOULEg9cBqMQs4G1Yl/QTgJE8bU
	 9aUntyfjtSB9ikjhes/fd33uypOWDpt72yxXSi/+XswOXXF82glV2ZYYzPsZRRJ6SRdui
	 a97stxuCutKtqzYAix81upBl0updfEpfJFE/53zTrOPL1uVzkHfCguACqbiqa0zHLwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376579;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 User-Agent:MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=yuQAon6auBx9ipZKLrOdA6XCyd0pbBhg3D+X2EsV/is=;
	b=FpeTNCb0kgCTOTr4pit7lC4jx3MwUAr7vDti1vpOEchZfS9aUw5fsojdBuIaK6mkj9W3
	 HrvoiN05k+1e//c5xEYP2vlHKTOZdPDHSwjIIkbedZftwIqBEpPPtjocfEv54JxCAu1Rz
	 yPYWvvqqEYTv3I+j+HO6mIPizjudRz4fR5NyPUGWk2syeQtMdlO0LBHyTmIHOG1WKMVEs
	 URzuo9SmEYZDIsdjZLU4jJjfugqQXukF4p2vYmrOS3F228Ine7LSc3kk5kGjravjwH9fu
	 jpv5RfOM2siB3hdR0Cjq/5gsEfJKa6z1WYVeIIp6J3FK81Ey4mFbxI9rqdvQhsgdOkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dO1F4c34;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62451606A31F
	for <linux-hardening@vger.kernel.org>; Tue, 15 Dec 2026 23:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62451606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dO1F4c34
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797376577;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:  in-reply-to:in-reply-to;
	bh=yuQAon6auBx9ipZKLrOdA6XCyd0pbBhg3D+X2EsV/is=;
	b=dO1F4c34ja+xv0n+c3rvGo+uIK42MbP7OBFWGjaudreGxh51tFanMpVWbssT8HiOqzsD++
	FjRuXC2n5llQzOXqxjmaaDR6vA4hlh37qNpQ/QoyI746XABzXUzO/aiQxTdIjZHmi3W9EY
	Le3OuSF2WBZAAuQpVbadgxaRuw8YjsQ=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-bJQj4k9XMjSVgAU0i3nOrA-1; Tue, 15 Dec 2026 23:16:15 +0000
X-MC-Unique: bJQj4k9XMjSVgAU0i3nOrA-1
X-Mimecast-MFC-AGG-ID: bJQj4k9XMjSVgAU0i3nOrA_1797376574
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so862091eec.1
        for <linux-hardening@vger.kernel.org>; Tue, 15 Dec 2026 15:16:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376574; x=1797981374;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuQAon6auBx9ipZKLrOdA6XCyd0pbBhg3D+X2EsV/is=;
        b=ActF/w3W/FXx31JHgfHkYrP28DdXKVfLOmS8qKIYkE+QQjYRxkeL2EkBIZFAZcoMcR
         cRAflkE6BhY+mDbUbrxGRe3UTqrKBDQ4BqCR1ZKBctCIQe/J5thQgjGx09/5uvFvltS6
         ka1cHSq4bhRO+BRAFk2lriWUQajCeDD3zz56vTdpnh8/Px3r9mNdnALlX0SNAlO/4Ryz
         QALJIguNQyVND8TBj8N3s+Axa7PCLO+HKh4jk0EFYszwRQ8o9UWRs5+BvHAlwVw1Rjza
         E7oaWqvUoBrQwx3p1cckGmeHIQdlEvwRAP7mzXSYF8dDwTyij3ytviSrN6HKEk9OSzw9
         Y16w==
X-Forwarded-Encrypted: i=1; AL+hErFmfvR2S1fIiokG0r3ReXLSuswvLoKeVb8hzJlnRNFk7OOJ8bo0S4nBz9gceEUsrLYRK37dpjDLFPExuxvNZoA=@vger.kernel.org
X-Gm-Message-State: AB4q+uERuddp/FExWfaTp0D6N4a43kZuZfbf9+BX1VcHrBw5WJ3PS+8v
	7T3jCQD0mVETWz/i1ylrvXb/ANMOlfB3qPvGBuVBQK2NWrtaXdJ0R0F5OELMenJmMjHo5m3pLYq
	4ElFxOM16P7Bka2XJOP6OZyEkJQ0vth//LOATU1uXNseK8eCib2QVjBETyWKe72bnN/GVag==
X-Gm-Gg: AZFdTZcjOukMzG6ZdAdLltxqtDyQBzgiliFkyCWhgngcdQ62AsWRsXiIOpAeuaYnnrl
	GGJrPYFlekluIzoYRvkBkXDSP/AEqCPdEnMgoP73ZUloCI0djhO1F2SlxXmUvDj7Ncf6qwERYLs
	CUjFSdURmuSEJP5QjSxFw2R7hLJnRdIyWuKV1WcQwWb9/q2zQS6G6lhE7uwrv+xpmUgc5JqfwN6
	s+WLjZQLDB9Llfpjgpu16Z81XJrPGAea+e7zY1DVAPvtGATYmpuxhap54ksJkmbZ8JeJW/uXrHL
	XvXdzbhsSwOQbQ2nHVFpRR87Q2BbvgTxoaaSphmMhqWjjBbm2jEIb71BqHJCkTG6E2XtRDv9Y97
	e3zNdFAJ9WxoY7AtmcEE3UHcqTSU/Z7UkyI/8Buhqkdq9biYYudDT40sNQCSYW8rXb+qrFm1Ze2
	8ZK9aRbIsyxKWExpxL5lgw0F6YdJHXp3KXnU5nrMtIdYUzLHcdyvyaug==
X-Received: by 2002:a05:7301:1902:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38a5745ee8emr332465eec.1.1797376573973;
        Tue, 15 Dec 2026 15:16:13 -0800 (PST)
X-Received: by 2002:a05:7301:1902:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38a5745ee8emr332372eec.1.1797376573173;
        Tue, 15 Dec 2026 15:16:13 -0800 (PST)
Received: from dmalcolm-thinkpadt14sgen1.rmtusma.csb (c-73-38-242-98.hsd1.nh.comcast.net. [73.38.242.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm7013680c88.7.2026.12.15.15.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:16:12 -0800 (PST)
Message-ID: <3aaea3ab84c707c236b5012aebd4941dcfb96a20.camel@redhat.com>
Subject: Re: [PATCH v17 0/7] Introduce Kernel Control Flow Integrity ABI
 [PR107048]
From: David Malcolm <dmalcolm@redhat.com>
To: kees@kernel.org
Cc: gcc-patches@gcc.gnu.org, linux-hardening@vger.kernel.org
Date: Tue, 15 Dec 2026 18:16:11 -0500
In-Reply-To: <20261005154028.out.839-kees@kernel.org>
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: EYWkxWhyu_XuUey3S5TM5pG9c0R30Jfyt8h1I3hteew_1797376574
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kees,

I've had an AI agent build GCC RPMs with your kCFI v17 series as a
COPR to make it easier for kernel people using Fedora to test it:

  https://copr.fedorainfracloud.org/coprs/dmalcolm/gcc-kcfi/

It provides "gcc-latest" RPMs (17.0.0-1.kcfi_v17.r17_4907_gce4b6019b8758b)
for x86_64 and aarch64 on Fedora 43, 44, 45, and rawhide, built from
trunk r17-4907-gce4b6019b8758b (2026-10-05) with the series applied
unmodified, i.e. the revision it was based on:

  dnf copr enable dmalcolm/gcc-kcfi
  dnf install gcc-latest
  /opt/gcc-latest/bin/gcc -fsanitize=3Dkcfi ...

It didn't quite apply cleanly to the latest gcc trunk FWIW, so I based
it off of the October baseline.

Smoke-tested by my AI agent on x86_64: indirect calls get the type-hash
checks, and a deliberate type mismatch traps with SIGILL.  The
packaging (patches + spec) is here:

  https://github.com/davidmalcolm/pkg-gcc-latest/tree/kcfi

The ARM and RISC-V parts of the series are in the build, but the COPR
only builds x86_64/aarch64 chroots.

Let me know if I messed anything up, and if/when you have a v18 you'd
like me to build (though I'm about to disappear for the holidays).

Hope this is helpful/constructive.
Dave
