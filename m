Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974414;
	b=FKOg84pB6mB7ge36e8v3GgmKMFRl0TRUauY7h5qsYVJiQTBVZ6nt2VXGYwTHy+jZYnZM
	 rUQAhzdhCzFCbQ0ii0DDuFPDkw2IHIA7fHHfK4m2OkiglE2cEoJZpH/AME5i0ao+qxc+n
	 9wl7C9mAd7JOilMoK+N8gUAAxx6kXVlxDxsv1yKDnYEvMsC04jiikYHt7nwb03unaTxeI
	 URqGe8QB6aOB0YweGiFMN3fVTF9EPYTCeJyl/RIq3Vj9PfCExIKpOzrj4CECMsmV+WKMH
	 S9yX7hRhM0QnOutELMHYvXJ3Rwcwn3TvA3h1cqbalEZ6Nj3Wpip7SiflfMegOsIDD3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
	b=j/0CYdMwA1l4tZsNRYfwpI6AxwFZzlB9iUF2Cuxsar9u7gUCjZLd/kvuOMpYnt91WmaZ
	 fWbsxcwXjYPDssLpOs4WCU3xGB6LP2vPo55nBZo2Dm3u/L74cAU02VjNpm572+qrd/3XA
	 wUVEKdTOix9F012d63zdbhYO6eDf/F1oY5MyZEL687XUn1l/mYujRrJOLY5dYInTrXIaQ
	 wJF4MFGExk/XW3/naJlZ8xycSSvN0YhxTzK516yh8p+p0+xZuwxC3z/o48voqQqVWjein
	 7AhBXX0KfFB2YSDCd9LYOFxt5JeQ7mhAGYhq4vB9dOjPDQZj/CU5JTxEIHXeupm3vrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzmSJvi7;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5EA606A334
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 21:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5EA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzmSJvi7
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c91e29ebaso135564785a.0
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 13:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974413; x=1798579213; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
        b=LzmSJvi7J+F0fievIvgboZ2dfRbrCjQAIf5o034oUo7eHZDbpq5OcXXgd4hVMe+SEX
         LR8kmM13D87T5wP9fDPblHJgyUtkt03Dv+OOQWiUKW0asLbIzxm1+hYJKXpjgTOOdGPk
         smYsuxBmQaPPUch+l0fHh/sCSHpmMGFsdwGMZ6CunNjedaHK0hyxkIKOUVz3Kdwu0UKl
         XlRSOWj8/4olIuasswllaA1RUjnQ5cO7T2RDcq2NQ3JYme+6WcaPIUp8jG7Fj2XeYkYh
         5DZ2kpesKCedf3RxD+nfXLfoLz8GmAn3lW5/P0WWLMiOj/aY9bEiVDa/54Cxs6njkODF
         cIow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974413; x=1798579213;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
        b=AOV8JGNQuTIt7qRM+W9wwWEs1cTz7KuzzkCIuXFHJ2eERzTXO3wLLOAmrwRVhvqKZn
         e94wWMNCIJdEKu0Xx4ZiK2zWCKbKGTO4z/LhI9ywNKakVTEjdKPIb7Ls5Rrj5Ud1kukp
         3RQoBQutHM30jTXikWAaoQCHPnxjrRr4OGJCEfmlQPghz2Y6n9jhjweARrdPAAA5AqaG
         VC4ltDWE14uI6yfIwmrXNxOL/aoeMb/GlC5FKoy9jG0+pGKwfLh7npR7+Pc+7pjH0nw4
         G9kimGeONO2VNIiyE/ydkmYAahYT5Ou3nqHdNczldFPR3aXpP1n8RFNfAXsam573SkOf
         uPIw==
X-Forwarded-Encrypted: i=1; AL+hErH3MlOglfgCbpmsQ1ZhEfi2553tG/yDWW5KQEYXY7R+nVbqNpM7zr1mLEMElEOEtsOrXH5OVs+dSvHKRa4IcLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvG5Q1m0FDaC/9WBGnbPEYTG592KLAnc/G5rIVynceVCCOcoN5
	20ABIiV68WPF6tsZH3+BC4odv3S2fmnS666dm8JMLvlAavG3AzzmRiGN
X-Gm-Gg: AZFdTZceGIa4t52D7MiV3oxCfKEFJzzSekUk5hRA6xm7/yusMRrrGvGS/n373aMBhm0
	g/L0VYLHfE8nV7DvOCL5qmJyIDx6q1mPERIavLSlORhT2g+S6a2/dWPCQifUKgKhxNKKjUo/Az3
	Xipqc/EhWTprJgoj5NABZXW0A7lt797Cfw+D5Kp8SLXeubSctAhleegpseT3Txc/BWapPcqrSNr
	Ku8xmQvmi62kig2y/lkqTxDXH8OJtWRtxtxckcMBsVVgV9BRcPLhbEnLK2LaQ6nOCNQ0gMFQEF9
	NI7W7WlWmfVjLvttp+xn8FL9ZQ6lsa0kDwOWA7pQD8tYe1BnG8p86EOMtVzf9tvvhKSJLdUZvFD
	Jm2uqxUJ7e9iM5hnRrTKNR9+IT0FwZdXgyuHdJw+bkY6FlwkI31ifkdAFBlQ2ybEyjKgtd19FI9
	ZSHs9o2ALLss/hRMPjbCv5MGUJv4yfRDfsiPtUlQsLSjB6KS2I8djw+aJYp+i4VlG/MLaPh7qHm
	3iFrazNd9y2vX0ymLZ17cftCWryLsM3RclD4QObI+W0DEsBMFLqPNAeewWTx+zam71NJuT+8RAU
	O4iwpTS2waN1GOlyqz791akHaKkSohAdCmjc
X-Received: by 2002:a05:620a:2941:b0:949:744e:12f2 with SMTP id af79cd13be357-9562b554898mr623042685a.22.1797974413030;
        Tue, 22 Dec 2026 13:20:13 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2206bsm89795906d6.22.2026.12.22.13.20.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:20:12 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:20:11 -0500
Message-Id: <DNRKQHWRCCRG.3RN5I07X6QU8F@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 10/14] idpf: psp: add psp tx key state
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-11-stani@google.com>
In-Reply-To: <20261216102331.1525250-11-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> TX keys are inserted into the SADB asynchronously: the SA index of a
> key is only known when the CP replies. Add struct idpf_psp_tx_key, the
> reference counted state of a TX key, stored in the driver data of its
> PSP association in a later patch:
> - idpf_psp_tx_key_alloc(), idpf_psp_tx_key_get() and
>   idpf_psp_tx_key_put(). The TX path reads the SA index of the key
>   under RCU: the key is freed after an RCU grace period.
> - The SA index is IDPF_PSP_IDX_IN_PROG while the insertion is pending,
>   IDPF_PSP_IDX_ERROR if it failed and IDPF_PSP_IDX_DELETED once the key
>   was deleted, see idpf_psp_idx_valid().
> - idpf_psp_saidx_ok() checks the SA indexes returned by the CP against
>   the SA index width negotiated for the adapter.
>
> Signed-off-by: Stan Iliev <stani@google.com>

not hooked up to the driver API yet, and same for the rest of the
series. I will just ack as the FW IPC vs. the PSP driver API
implementation is of less interest to me.

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 51 +++++++++++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    | 31 +++++++++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 30 +++++++++++
>  3 files changed, 112 insertions(+)
