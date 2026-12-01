Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085326;
	b=JHz+HWQgzdTTfyxgViFz00XatFCw9ybJiuLB1thLDa/5fHykEs/K6t5yVHDq+roGi+VA
	 PVe7ZZQd9GfVRBACgUBkXY7oLdROHrrhAA72BT2qw8usKy8lneawJaLTmVypLHpEP+hT5
	 L+io1iBk81VoIa8eAY5WqScfJGuyOOy/k1m4V4majnZukBrknkH+4a4ceqVCFMXxRGQ9V
	 2MJxGeMA+jlJRptvj/G3+xF5Cil0tCFJ3Aunqr8z//So5QewfO9/fOr/6H99GR1+jZh/7
	 Sb4bcWXNOhiS++wU8xJoRgLaa0w7edFPyKlTBEsf57PZrZAy8H84bVNT8JKQB9v0Ycw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085326;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=FUQxDbh9Ia+vKi0brWf+mzkQWx/+aKTi8otapb+oK0Y=;
	b=dDRMtJafX6wLJhqUw8CIzcVr8oD8WJp7qUxJgA5vhf4lM2bwaIsiFTrqp8kj99N109/V
	 ncYWYgYhFch4YofOpjd7RaWQAu/O5rNPB7m0tdJ+u+Ag/FtZo8RSCgRJEMMZbRBPIprGo
	 NW2Boax9SELoOAOCHetFIdYshrO/7kScYt/o7GgvJAjW2bHT4edrRIko3OhUFW9bh1Bn9
	 YsQunigC+Op0LYyihTQd1ppFNlKunEYK+ad/VGufvNR6M9mp73HOkDeWqemvHC8mxoQym
	 xp5n1KT8crkrnLli9lNFv+OwgxNRAHcJU6Rxgw8nqWoID9r1MDRN9Nqccv3Hwh3a5ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=06obWx+c;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D51606A6B4;
	Tue,  1 Dec 2026 00:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D51606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=06obWx+c
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jdhkL2GT6z3xXq;
	Tue, 01 Dec 2026 01:35:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796085322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FUQxDbh9Ia+vKi0brWf+mzkQWx/+aKTi8otapb+oK0Y=;
	b=06obWx+cwmg46uvGgbtw8vXiPEful06YD7GF8Pc7pZQtfX/H+5J4O0Bc9q84qU28gquOgx
	6MRrKmakaLcqq8JwT/JENZLrHPiQA2kkG4ONZ8qJVaubdNk6NQsxbfy36vDcfEuXK9zJIo
	0WQpzaDPXx6khmtPSbq3jFdv7NjDuNqxkNcF1wZxZVlAc105yD3FIvwifpiqaRgg0UDgj5
	sK61aLKI1km1FJBVvPHKH+yIn+IIqP0WHT3bX3qHpC4HSgHLosHn00ZZaI0uPNtAiaHC7W
	c5pa+liliV2LZqQY2qvUjWUVaSbV6To1lyFPBX49/cFWzbAK2tgh7RYNLYqCJA==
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
Subject: Re: [RFC PATCH net-next 7/9] netdevsim: add a TX reference provider for AMT relay offload
Date: Tue,  1 Dec 2026 01:34:54 +0100
Message-ID: <20261201003458.3731956-8-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107184437.2783174-8-omar@blockcast.net>
References: <20261107184437.2783174-1-omar@blockcast.net> <20261107184437.2783174-8-omar@blockcast.net>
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
X-Rspamd-Queue-Id: 4jdhkL2GT6z3xXq

On Sat, Nov 07, 2026 at 06:44:28PM +0000, Omar Ramadan wrote:=0D
> +	depends on AMT || AMT=3Dn=0D
=0D
> +ifneq ($(CONFIG_AMT),)=0D
> +netdevsim-objs +=3D amt.o=0D
> +endif=0D
=0D
Whenever CONFIG_AMT is set, this changes netdevsim for everyone:=0D
- netdevsim.ko links against amt.ko, so every netdevsim selftest loads=0D
  amt;=0D
- every PF port registers a provider and gets an amt/ debugfs=0D
  directory;=0D
- every device gains five devlink resources and an "amt" health=0D
  reporter, which changes the "devlink resource show" and health output=0D
  that existing tests see.=0D
=0D
Please make it opt-in, for example a per-device debugfs knob that=0D
creates the provider on demand (?)=0D
=0D
> +static u64 nsim_dev_amt_cmdq_occ_get(void *priv)=0D
> +{=0D
> +	return atomic_read(&((struct nsim_dev *)priv)->amt.cmdq);=0D
> +}=0D
=0D
Command-queue occupancy isn't a resource with a size. Also, these=0D
counters are per device while the tables they count are per port and=0D
per binding.=0D
=0D
The copies are built by amt_offload_encap_xmit(), i.e. by amt itself,=0D
so this provider validates the bookkeeping, not anything hardware would=0D
do (see 4/9).=0D
=0D
=0D
Regards,=0D
Antonio=0D
