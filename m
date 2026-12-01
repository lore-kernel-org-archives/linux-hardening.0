Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085323;
	b=rvdIidKzLK97J6y+o1c3Fd7X+iRekMJyIO1GABMDTBjmagOFkFipP+g002YrsuJNuLr7
	 1hzD3SceK86yD5Oq7ejtuB98fsTwUFR7n0Y3O6W74bwXaya/flkAUSacn2L5PHiAXgHIe
	 rS46MmNhmiY6hZorp/94sdpWBeZL9jUqyMZbWB9mHDGrh0IO0oddmevzck+/vmCfLyr6Q
	 aYpQ1/6ImEJ0Dcxg8Ci2lTDFgN3O9BNqE4SjVX7ZqIU78ehKo3QeGAzQD1QIIMhnePMcR
	 AnBAOOBoKaTf2lohWaO+MXufprwsNEZGH1o/ndAQocyu6ziPVjgW2G469/zIfSXsGyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085323;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=zFb46/6SNsEhk1LXRs73fCfpZzD/3yTI6XaWMWIIpX0=;
	b=azTYFWfFF5kpJ1RrL+Udv0SqJQ0d4zlSnpfeFpYGMtad0sCuPM4lY0GbejyJRiytbdUZ
	 41T4m8RDHP9/6hZWKqlvRoMI1ESGoCMm7BXal9+HJ6iDaUCtxQGJ/6/5Fy/rzkBIooAl3
	 2vt1sstpshOxZBsK2f1TljGWoIvn1AGIS9Av3hSSXIDsmL6RIhqujki9JwXyqMF9Qaeim
	 SKdHK44sXAGrqwAjHYPyGXEo2vVm0vcIzony/EA1x11a5AYQgyh1wsXd2pY3Q8SBf3o/7
	 KctXibxGHh6SXMlpw71TY74aB3d4O5Ata4k5cU+okLd3Kr60GZhrRIl8tQLgKT2WmdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=V68iE7tH;
	arc=none smtp.remote-ip=195.10.208.50
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52905606A684;
	Tue,  1 Dec 2026 00:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52905606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=V68iE7tH
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jdhkH6Txtz9tN6;
	Tue, 01 Dec 2026 01:35:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796085319;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zFb46/6SNsEhk1LXRs73fCfpZzD/3yTI6XaWMWIIpX0=;
	b=V68iE7tHxyDSRyI+iuudawnNCHs3Dkow/0cY3WLVa+fWohRjYgchkIkVb5xm/lWVmFo0i9
	g68App3nHkb626W3tMxY9Oj0IxmAnjBN2EMFlbGZ3YGcVQYuslsJdVZRc0sz+8THjF7AKc
	ahCdUmmod8JJonTFyLVwamwAGtJ7mkNPdjxFpfq29KtaXQMehVwJDMt98aUr97ms7dWUaD
	4+Y5E8+IwVNL0sqsCJQ1Gj8XwTBVs4jeZD0VKUaT5C5JTv9wajRq0uYUibjyRLPYEpp2ac
	9SZZZ6xvEB6T079fLfIsjNKtp/j0/2SxdYZWN+sArgHVPCQemxUng8yYi2Ofhw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: Omar Ramadan <omar@blockcast.net>
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	Taehee Yoo <ap420073@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	michael.chan@broadcom.com,
	pavan.chebbi@broadcom.com,
	saeedm@nvidia.com,
	leon@kernel.org,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	brett.creeley@amd.com,
	sgoutham@marvell.com,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	intel-wired-lan@lists.osuosl.org,
	Ido Schimmel <idosch@nvidia.com>,
	Satish Kharat <satishkh@cisco.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [RFC PATCH net-next 6/9] amt: KUnit cases for the offload contract
Date: Tue,  1 Dec 2026 01:34:53 +0100
Message-ID: <20261201003458.3731956-7-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107184437.2783174-7-omar@blockcast.net>
References: <20261107184437.2783174-1-omar@blockcast.net> <20261107184437.2783174-7-omar@blockcast.net>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 4jdhkH6Txtz9tN6

On Sat, Nov 07, 2026 at 06:44:28PM +0000, Omar Ramadan wrote:=0D
>  drivers/net/amt.c | 2062 +++++++++++++++++++++++++++++++++++++++++++++=0D
=0D
This puts 2062 lines of tests into amt.c, which grows to about 8.6k=0D
lines, roughly a quarter of them test code.=0D
Please move the suite to its own file and use=0D
VISIBLE_IF_KUNIT / EXPORT_SYMBOL_IF_KUNIT for the internals it needs,=0D
if cannot be avoided.=0D
=0D
As built today it also breaks the link. With AMT=3Dy and KUNIT=3Dm,=0D
AMT_KUNIT_TEST is m, and the built-in amt.o references symbols that=0D
exist only in kunit.ko:=0D
=0D
  ld: amt.c: undefined reference to `kunit_binary_assert_format'=0D
  ld: amt.c: undefined reference to `__kunit_activate_static_stub'=0D
  ld: amt.c: undefined reference to `kunit_kmalloc_array'=0D
=0D
The Kconfig entry comes from one of your dependency series, but this=0D
patch adds most of the code that trips it. Make the option bool, or=0D
for example make it depend on KUNIT=3Dy || AMT=3Dm.=0D
=0D
With KUNIT_ALL_TESTS=3Dm, as some distributions build, the fake provider=0D
and the suite ship inside the production amt.ko and run at modprobe.=0D
They change module-global state there: the provider list and the=0D
refused counter.=0D
=0D
Patch 3 also puts KUNIT_STATIC_STUB_REDIRECT into four production=0D
helpers. Since amt_ofl_op_overran() is one of them, I think the=0D
timing logic it implements is never exercised by these tests.=0D
=0D
Regards,=0D
Antonio=0D
