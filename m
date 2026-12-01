Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085331;
	b=aQ3J8EeRW/7+Jpuy5CIq2BgaGxvIjcyhuX+QSai1BLVks1RbQp1iASHNL/B6ylwwScGh
	 61W3B/FhHkcYj1LXUdM+SGakw/gkI/GqB8HCzH9oQCUknKorZfoUZoIXgDR6wYnbfPCmz
	 ScqWAZZg8uA03BbVpYUFI7FT4BEQ3V9uEumWXNbCkGDCtCNGT51hnrml7vaW2TTVCaNPc
	 tSAlPGGsRaj41rteBAL4dwIPJ/jlfwAhqn4rsUNlvwNPzPzqDXZ5VZA1GsDLhpzymSAgq
	 wimx5ggYMVWbw1jOQELYVy7CHxBHm/kKls8QgZbCtjP416gPuipzpUgjs+mLM/U9AGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085331;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=+PojH85xrNjMuK74jWlt0hHbzZkzJMOJnISP2yBQbl8=;
	b=lOQ+OAyGV4YeJXPGxb4LKnhHA5YzJPav6ikXZaswGIA9ZAZ8XvXkNc+Hstft7ITR5Aa7
	 eT4NW/GXtccWz/yjQMNa9kxys8oPvuRhH/GmfCDqnc5MZ/DAxkhfxyh/I4VpUngzfSa4j
	 Q7Q/iF0lY6T98gXNn/LlYMkV4clhoTlt7eValDAs3GMZEyPJrNOs0b8KIlZDVwZMocIQz
	 6LPufWCE1lYsG5Gtkm7rduJG0GVLIjlJIvkzQgb/wMvsurqmaYjRXjJ4vGRRc9a2Epb/P
	 1EGV2qOFFwqkInMyW9161gSebLNG9CJ40OteTco5WwerpEFMMvqhrpt3+sUzQmGpOMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="b/wARj/o";
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F1A60A260D;
	Tue,  1 Dec 2026 00:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F1A60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=b/wARj/o
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jdhkR1kp6zLlxJ;
	Tue, 01 Dec 2026 01:35:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796085327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+PojH85xrNjMuK74jWlt0hHbzZkzJMOJnISP2yBQbl8=;
	b=b/wARj/oBK/RZdcrnvRSE/lu+l057ZjcH8EJmx7TDwzKQAX0r72wY67LX36HdxbTmaeiQA
	BfPtqnWiAsNe/0H019q42LjmeTPNMoVuF/fLG0yRgyz5YhXWv7/oVsj3Z8phyESRN2slig
	kjFdaBcLy+qdKOZthdOpBhkGMNGPsO24OdQg7hgvQ444yIhbakPbIgS3gwFemdjiWQLodI
	1MRmeE+XJILfR8usVsUsoijlffTnFFYVPiQEhvrg33XN32dgDQJvz0DWFCM5w4YQW9v2Jf
	W2RD+8Oy+penScojd3mFN/Ep6Ue9I4jozPKE70829NPPWb9m/xYzS8NsK4dBOw==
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
Subject: Re: [RFC PATCH net-next 9/9] MAINTAINERS: amt: cover the offload header and netdevsim provider
Date: Tue,  1 Dec 2026 01:34:56 +0100
Message-ID: <20261201003458.3731956-10-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107184437.2783174-10-omar@blockcast.net>
References: <20261107184437.2783174-1-omar@blockcast.net> <20261107184437.2783174-10-omar@blockcast.net>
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
X-Rspamd-Queue-Id: 4jdhkR1kp6zLlxJ

On Sat, Nov 07, 2026 at 06:44:28PM +0000, Omar Ramadan wrote:=0D
> +F:	drivers/net/netdevsim/amt.c=0D
> +F:	include/net/amt_offload.h=0D
=0D
Please fold each line into the patch that adds the file (1/9 and 7/9).=0D
checkpatch flags those patches, and the series is easier to bisect that=0D
way! :)=0D
=0D
Regards,=0D
Antonio=0D
