Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414000;
	b=heqw7tUsJX3TtMUVrmr24rtjjEieEQ/cnQg6eVAcgtQrIIXHfiLr2sHHt6rs5iYRWVAq
	 f9Fk5Vdr797bRJXM2VB/vvFVxtsEUU5MTjtSkRfirVb1xlUpRtI0HnAx1nTz5xV80ncv2
	 BaDiLqIiOi3nULR49utEr8I1wAZqZ5MGOwlnBsH1md1jrN6qWBk5Mq2iQgV+tikV+oM5w
	 Mg/tLS1o/dMJNWRlGUmpi/TVCFncXy6469OA95XB17vnC6QVylk9MW9LEwl1jfdljko9R
	 hgG7x2yWLefDqJtd3gVjPZ0vr2talR0YL0cCY8ndQC0cov1rEtdkc9zuSN6Gzi/fNKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
	b=PsvLHnCcyBJu7D5qpHXUvCyFae3HsAO7lFISERyXnL+c969Z93CUgVTyPy/LwY3bT7yQ
	 rFzJ7l0YnsPQUIIJxx/2Yba6YJbMVz2/Q+9HfMPRrL+ahibCfbFIJxRWVX7n+BAWhyB8N
	 wNw2n9rGuum1pdPPnHpznZPiJNpAINbsVJcZTluaygN7JXoqqaO57IQtqWca69DiRLZPf
	 uN27bT51nHUK0t7Ok2vHjSCOoCeoFE/Q8cNvkLEbnx1QFAZ2wl/SiuToFqT6pGtXP4blF
	 Eh1xME59Z6xC8KFlhChYjoWHLI4rlJ4/0Ntk/D60uUS82GdnkHaLbXvMcVWflw4O45Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J9CsW4SI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAD1606A320
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 09:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CAD1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J9CsW4SI
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f146d5607aso50085ad.0
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 01:40:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797413999; cv=none;
        d=google.com; s=arc-20260327;
        b=KTzGPHhJ6YGmdd7edcuZ6oaCx5YqKKMNTP7m9JUPBaRCb+aHKxylvLDunoKkGCLeVv
         7YnrlwxXHnpJC07FYIQxDdZRFdFTxkG2dAmlBAVs4292k8jO1pkgifdFUUZ49ct8p/Lv
         Iebf5xS5wgFnHIXaJJmzlV2oEE4MZFrxsxbQZ4Gj8ihmO+BnVbR+KAqznOX/BfTspcOP
         iuDlKKF+Aae3TBsxZaB+itBD8ohOQQ2mUB7ik/rGvSDPCG6Ccs4ok/EztugQ6KaWys8E
         NYol9aHyuYgvw9O0OAa5GlPBd0+wU2KKZYsDaeyuA97/34Hvn24siVEDHD1AnYBXnFbd
         yX1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
        fh=fxiTZ4F4uyxqcVJCoSzTVzPdhbTJqvJ3ojDdVpFHFIo=;
        b=SSs8qy4/zuCm03vq9wX7qiV+LoZkEjItGFWppTNeZq4c1NV0WT5ePUXfNeq3nyVsEQ
         JwPxpXoMxAKOYHJHkVg0gu9Rl011BPmBM/14cfn5FIRYheFVPXGkpx/ZSy8SCw6AQEjO
         3CtsILAUAtTTj0A0bHuJlFSJI3s7ppJQ353Ae7VkyuyDpqTB112azEeb1+TSVOJiqKgx
         O7xPEVlhF97DQQApJFmraUoJVQrslg+e8zWekYPr0Z6fm9OiSbO9mtUAjR9Y3bM9r4ki
         yAMlG9fCaLdns5np0v0tEQ0xyKqEEV1UmXdyDW4inrTgBES5byL753SKGR4WzugJv1oF
         80MA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797413999; x=1798018799; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
        b=J9CsW4SIzrGNBhEA7l/MJEWmMa3pvYinerLGnnIUgFHTEMytmoQlRDeU9RTaBqAboH
         AYmG01M71wvNPgCVTQnBKJ+6XwLwPb6wcpM1l3mLou4WVTxdlxU8bCU2pJRlOEgIg52K
         r41SYLE9ahRKHUeOPDL7UscaVKbAw/c5Lctb/3RazJTm7o2ig7usPTyOtTAWziP31v9g
         t+magAyDuldKS4KfPc8oHBJzm0hlX6qcJd8VLdu+4TBdZ85v3rWG0QabGGGzevjX8/Z9
         uDUjX6ZPry7fH2jnl27E2FVtlzacQ3pMGRXQgm0GRdnbUL/CGLurS5VM5VH4axWnX22T
         uvGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413999; x=1798018799;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
        b=JFnucWRbfFet1zVXfND7NgRdGT2+zjZztaTafnZrgK3HEQD7GphVJHH6jNznWeurJD
         d5uo5J7r4kTi7uBVfdvAoHopSK0alk5SCH0q5dhsZvWhzts/2xwBlXZqCNGjkzJe1X1H
         Ql/GU35UWrymzZwd3+KMyy9KCYUR7ActAAQh447BWffFL6fMkv6Dt8oM7UaUPMTC59EU
         5bafMiEsVlGVGWY5UEktdayu9BtW8ZS4y8jRkQhRXxI/ZJG9+glX2ZpSdEinu7SFJAf0
         XYdtRmC0ha0Hnp9+UDI9U0CykOIKhTEWEsw+zqVvVj2tPEoq1Gr6yIeI4bck49IbVL1J
         F3Eg==
X-Forwarded-Encrypted: i=1; AL+hErG/JbLyvqid7AADY/OLU499MPvmXJhde8Rqf4S7u/sJzhGHPXiaBK2dkCPyI9vMemTGgr4BDPYuqqQy7D4KI6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFazkLynlHTyY1QBZRqw1H/u3Rv0QDwRYHZSNfcfcM3xmh6woQe
	iYf0gjVD06E1qotKaSybdkOWEV9hEt7bAuNXJWMuFPBp4ZYxZkaYkEtactDwlZNv+IBU7Rx0XUI
	pa3TQPke+8Dvg8TDKy2UcGjRlJowdvqtgxpi8d+JT
X-Gm-Gg: AZFdTZcAflvEKrplieqxxG9SpxCjCWOgtDhWW//NtbLnv4/hfmQatXNeANM3z1KP4aa
	cyhQdX/29F7X9qjAG/MDYTaTTgm4BpBej7N9hvf/DKcOFZl6ePvD2BYIBjpgIdxGd938J8YB+pd
	BdV8gROZH8BquyUnOwfoIPofZZbLO6HpQwbQMGUWDda3i8cNoR2qZNQEZmddfbwrek+AD32sI1+
	h1gJQP22B6WaKWtrAJly4DuG9NSd/FhYdaYHbB5SrXClrft/UUaHIUl2mSTyl9yc+TJE04qPRc8
	t+7UpiznJl0UAuOWOftjWnu8cWp1yw+ivN3RJuxqpHT0wbFHPR/v1uIl/EWynEWRAu6z+qJ5QXE
	ZzdFzy3l1mpx2fZG1s922OAlNEQ78Ba5DoRglmnf3p8mfxB5YbrNqqcoe1HeyLRa4uYWAW+MLDz
	joPA6Hg2FOSMyITAcs
X-Received: by 2002:a17:902:c942:b0:2f1:b893:6697 with SMTP id
 d9443c01a7336-2f5206a11e5mr2232895ad.22.1797413999036; Wed, 16 Dec 2026
 01:39:59 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-8-stani@google.com>
 <DMXRYOOJPIXS.1DIGZP64RMRLW@gmail.com>
In-Reply-To: <DMXRYOOJPIXS.1DIGZP64RMRLW@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:39:47 -0500
X-Gm-Features: Aa3M54qlSj07sMOSVBR45rLizYNO1WAgu8ooARcXO0YPIzL-EOu0jfDRXrGF7tE
Message-ID: <CAMGmCKcrgigM83HpKFm2E=EO0V2Z5Ae2W-Sz-Q3Ok_wX-CYq7w@mail.gmail.com>
Subject: Re: [PATCH iwl-next 07/15] idpf: psp: add support for fips compliance status
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue Nov 17, 2026 at 3:40 PM EST, Daniel Zahka wrote:
> You should think about exposing this with a netlink uapi instead of
> making userspace parse it from dmesg. Maybe PSP dev-get.
>
> I would also suggest moving this to a series after the PSP
> implementation. It doesn't make sense to have the PSP driver API
> implemented over the span of two separate series when stuff like this is
> in between.

Agreed on both. The patch is dropped from v2. I'll send it in a series
after the PSP support, reworked to report the status over netlink.

For the uapi I have PSP dev-get in mind too. The device returns the
CMVP certificate numbers of the modules which implement the crypto
offload (none if it isn't validated), and the list doesn't change while
the PSP device is registered. So a nested attribute of the dev
attribute set, filled from struct psp_dev_caps:

  -
    name: fips-certs
    type: nest
    nested-attributes: fips-certs
  ...
  -
    name: fips-certs
    attributes:
      -
        name: cmvp-cert
        type: u32
        multi-attr: true

absent for the devices which don't report their validation, an empty
nest for a device which reports that it isn't validated. It would show
up in dev-get and in the dev-add/dev-change notifications, without a
new op. Does that look reasonable, or would you prefer a plain boolean,
or a separate op?

Thanks,
Stan
