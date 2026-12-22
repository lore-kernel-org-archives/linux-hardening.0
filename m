Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974468;
	b=RStPJCXM6Nq6+4H/FL8AO93bT3VeBzoSr4JP8M4hkiG/fZwUc65pHlLKIe4Fg3uSHSU6
	 ZYwjHoUxvsYj3xbktdD70TdYjYyurCGJ4ZMqhT2fRGV+SxfAuwa406QTqNgqHxTddrdUZ
	 hU0SnSzFY84aWtdaZg6U9ehWSldjjsRMp8rPJTVNoNuiBuFecn1x74wHq+0WWmte0Pn2/
	 Hp+JWdbwwL3alQ52+0mjama6b60PHYJdix7izf+yKk4hQ5/3X0Psw1y1BIrEj897ei7t5
	 ra+zI5Af8rMF5iL3aH0PNXTrX6vjITT9vHTzrSvWD0ILhjF7gs7iKA1U8roc1ljJXdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
	b=2mKC7WnG9ghxxB4c+N411zuk5P41iC4VbYioTx5g4kfc45u4ihLn0y74LEmEK1fgYdA1
	 EZzNzrznOWgcjNBypQveVDbvBuUPH1hIj04oC1OCkf2rbsywVamsBzk/QBZxf/+PhbfIP
	 HFUCH61m88L2hZAEmgQmEeTmYw2oIfYAwwCsDdp+iWNe0MrMiWxtiII/oqpye48usIvqn
	 z+YuERbYtNcN4Ll91mBrmM8/qJ3QWFKsekwzcRrT3IHbe/tGT2GCcmQQgJmspsIXjYqw/
	 ucVdSefsqzfHKEo00FHBKyi7wWz34BtlcOagg8lez2BLvjP/sg/lsC4jBIGDppVRsTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CX6vZXA2;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E35A606A31A
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 21:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E35A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CX6vZXA2
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91c847584b8so11765266d6.0
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 13:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974467; x=1798579267; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
        b=CX6vZXA2tA+gRp0ePFul+XUMTmZJ/dZ+yroXyxuDZELXYUmzl9S4j7O0EDX9Fi1jab
         +wNxu3NEyh+/KAar6fuxmTJV/g+k5b35ugGfbDpAjW7SSxqDHk44xvYCs5IttgZ77Mk7
         FIth60JTGDribc9UYr42+FmmDNS9o0N2aYblXkqa39M2K9Kv18zlHogz08/smNF2mW0D
         8jZ8bwv12B1aHUVNyS7qw2Gq2RK1Q1CSfg6cMzPQJgJzPd1Rxnwnr0U7BaMlT035shOI
         Y78fnemyLyF6UXBa3UCg5QictJ35NalO7XuJklialIg7e3MROeFWG/Y24A/4t0tVa9bp
         B5xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974467; x=1798579267;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
        b=DYBV8hXwB6tfjjtsKqgpSx1O+66cY8IDYtDTroUPgElMnlDXKx0vSlqW8df8AZGBpl
         xPe2EIkWVabloN+mb1kyhj7mrfx13BaPGFcLpTh9pX350AjEFzC+SUFFNBzLpQl8e3zH
         vYxkZIlZFSTw0odJtE/T0Nc/v6neqOKY5LVJbwzGG4zG5exTOTTEeOgHrNtvK0S7tA3h
         khaxkIlX/bDEzCG3l2xEoiC21jQZe3vsTqFKqtfKFIJL49CRVGF/EZBPz7TUHPT+k1Be
         2vjYeorcZsPA7UYhxZ9oRo+e15EtKMEqSrgx2LQC03JoLI/m+ZssiLwc6EhZLs0BVXmr
         EOIA==
X-Forwarded-Encrypted: i=1; AL+hErEPuQpsXC+CHP300Eu9GbY2fjjhY1KNDTKa4PEsCsm6qDamcpScmumWHzHs9bnG9RcfREKI59ujLhUZVjOLY3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWD+Plwg9e553ZoC+dukRlNjgRpLjOdY1jfcV1A3xduMUnBtP5
	l09EOZz9Q1c1axC6coVkTpxjlyKn+/8/XFywx/wc1J/9skrQ81us54OT
X-Gm-Gg: AZFdTZe4Ie1DKALwvEAoL3gxbGBuob6xS0rMX6N8msio0viNGaA758QFZl7y822HYkP
	/PihuGQiC2uDjULgRsJKJoS/YrW1uTeBkpEO8MA2Ai5N2PL3Z2m4yx3rA9pj/sQ5mN8lesfiYB8
	soh+zxDwlQ0+Ibe9mUDQf0K4uL7NcTHXid2CZfdnBd9wuWrxGMngVZB9FFEUIyF7Eru+5aoAoLD
	hzZFeBI2idNV4Q3Dmo6xckZHjY8SBJBAls+c/6fmqkH6di7V+O4TWBoJVQGKuNmrucyX2/9Hc4n
	evDFtViQnMEhY4YSoVSpmIZhhzNErYqXTbmTRcd9mKfJB5b6Mxe6Lf2FQ/4YTpM79sp8wOqjHI0
	By/GyCAJbwiD0kyMPjSq2AoxTAK4wOZvxG85CE0k1v5qkibQrsc8wnO+e1eE1pWb2BA456CK3Ez
	qUJlePtLaoOvJwYcktrkQ3F7xkxWIPpkKLgKNhsyVFPJ87XrM7xmEO/KOAwUTupVyCEyHw7OPok
	aQFEdt1WxiDu0rqVhzUnUVctD5oaFuQ2qwrYmkG66Je8EnbJh1h9DZXBCYTdY8Ch2Umsen+oETM
	ninPsm8lpgNjcb8j1u1ZGYci8dvwIC0fb/8X
X-Received: by 2002:a05:6214:509b:b0:924:96fc:b148 with SMTP id 6a1803df08f44-9249d048c6dmr80774836d6.29.1797974467091;
        Tue, 22 Dec 2026 13:21:07 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92478e771dbsm85426626d6.14.2026.12.22.13.21.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:21:06 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:21:05 -0500
Message-Id: <DNRKR6RLQVSH.KNPWAUBROKCG@gmail.com>
Subject: Re: [PATCH iwl-next v2 11/14] idpf: psp: add support for psp tx key
 deletion
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-12-stani@google.com>
In-Reply-To: <20261216102331.1525250-12-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for deleting TX keys from the SADB:
> - Introduce VIRTCHNL2_OP_PSP_DELETE_KEYS (562) and
>   struct virtchnl2_psp_delete_keys_request/_response.
> - Add the delete queue, filled by idpf_psp_queue_delete(): a list of
>   the TX keys whose SA index (hw_idx) must be deleted, which holds a
>   reference on them. No deletion is queued during a reset or remove,
>   as the SADB is flushed then.
> - Implement idpf_send_delete_psp_keys(), which deletes up to
>   IDPF_PSP_DELETE_KEYS_MAX (1018) SA indexes per request:
>   - the SA indexes of a request the CP failed, e.g. because of an
>     invalid SA index, are retried once each on their own;
>   - only the num_sa_indexes_deleted SA indexes of the reply are
>     removed, the others are counted as lost;
>   - a request that timed out is not sent again, as the CP may have
>     processed it: its SA indexes are counted as lost. A late reply,
>     passed by libie to idpf_recv_event_msg(), moves the deleted ones
>     to removed, at most the SA indexes counted as lost. A late reply
>     received while a request is in flight may be the reply of that
>     request once it timed out: the SA indexes beyond the ones counted
>     as lost are held back, and counted once the request settled if it
>     timed out. The counters are reset under del_lock, as the mailbox
>     task runs during the core init;
>   - a request that couldn't be sent is queued again.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    |  44 ++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |   3 +
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  30 +++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 240 +++++++++++++++++-
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |   1 +
>  .../intel/idpf/idpf_psp_virtchnl_def.h        |  17 ++
>  include/linux/net/intel/virtchnl2.h           |  30 +++
>  7 files changed, 364 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def=
.h
