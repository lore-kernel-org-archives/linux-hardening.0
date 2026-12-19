Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665847;
	b=Cvkq3Hwscc09Htt0K9Dy2AulKNwmw/RqdxPN4WG4vQ5ar5+Aynkg1Bkv9fepuLsjoJcB
	 9Z/ZgNqmXQPUW6q2dUyQhOqk3G+dPzQRLjUje06vwdTstgIlxaJ1OLbjdo1dpEzBwajTc
	 eTQXZdbsNKOyh76q06QOmT0PBbH94ewLC0XPg6biBwLlhTwcP8YDprTdPZBJeHEmFpDkl
	 /u9mmyf80Kinc8ax99ffJGVlvHG4GHa6guHO703uP/IKeZtRLiQyNAKQAdPy6WFTNVr6J
	 2Pp/Ey8DRT7hIpV7T8z5w1+hK7nGOJhvo5b2UjbjQkAP0KSi+hoBoR8WR2mEH5sRQPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FAX5dYKeljy40XZHZG2TITgcroZa63ImP8t5wX62Ics=;
	b=hncp1p3SPjhm9sdaKZmfM+8CppyBciwhy2bzIbn0j6aFaYv2BXx3WTIwJnoSF96AqL67
	 nUlZ8Yg9fQ1S2NkFqq9WPKj8CpTt/5y9ZUCi/gXQ0Atl+pubarXCGXzTDobZ/Ky9tUSTu
	 NTEy+hV7YeOVYKGSSI+qW80JgHwYsAQ9hJlwn/cNdv9nbVdNMfpkaGly0MaNeq9Mo+ryV
	 gjz5ROMAaZBRcdzJdIWlWj5c3GK1njKv0CyAa+iOUuxCETNs7QX2yALF5ErNa54zhFAt0
	 sVyHo1rCTW2ogu6kP8acGohvsb/5msqA2BN1XXdm5KU1x2dTXAm+Tzt5wKA7RMBtK7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCiMNzmJ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D857606A331
	for <linux-hardening@vger.kernel.org>; Sat, 19 Dec 2026 07:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D857606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCiMNzmJ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso1609895e9.1
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 23:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665846; x=1798270646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FAX5dYKeljy40XZHZG2TITgcroZa63ImP8t5wX62Ics=;
        b=PCiMNzmJLKDnAn4gMTVjxdGd1KimLh3o6L1JF5eIVbw6ULpycMwDM93p1DSarHGm/N
         1ysvX3PtTypYu+BlwiJi+b4GsnxZON7hedexUvIKzcZmuxCHfZ+b+JBMXMlmuEIxJVQZ
         ArzSL7QBNsrtpE9o71S5TlkEBIErNVfn3wi0GlrMxznlEyxHKsRAlv4+w6UNmRIasDsn
         aXZ+bGC9yHsFiUNnvZ0xwhJBjMmbfUF3AsUYjMc9mjCdpH4DdRpwh+DdL47fbCtJt/8Y
         N7lQQtJaZjLXwSoefGDUeBIAkRV+M+TtSYatqM1ON5xleCi/ndGrwZZQljdaisGCx7Dm
         ur6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665846; x=1798270646;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FAX5dYKeljy40XZHZG2TITgcroZa63ImP8t5wX62Ics=;
        b=DPQK+ieaNwvpFM9Bh6lCbU3N1cB5LWG+IB4s5bAxxs5v4UqvxyDDilLrSrlqjCWlIC
         AhEQUlrP1EmH+t8+AmzzQ3T2c+dotezWRAgtsa2Q2o8uUsj58Vjaz2vu/FzJpOeCXaQ4
         esZz8nM399Zt9HltW67oEhmM36hEkT/ucNjujd2S9d0h4CUpBEZ2+5ePHaSxSJwxqcPI
         4jMpNKF3gRUurUs1giHOVKAO9WBiBYkuiAi0uPuOHeC2zL+K6FyEsuJbX6lg2gDwvoZ8
         6zZ6wOlHdhoZLiuKs5c6WdqMsMKvvUdIkcB/U1UawGYxb/kEIdXF3Dj5UeD0HHRZ2mdn
         vOMA==
X-Forwarded-Encrypted: i=1; AL+hErEMTAvDYqZbqx2dLdBHykwbSTX8Z5JLRZib9nG8gLGxJ9JFdno/BcMhuh7/btuX0cheezLDxBzGblkfVDQwVvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuCdjlPsYV3ML2jdgXVhS8GjaVTbSbGL1g8iJkh2u6KX+Rj4z3
	qDVuf9cL0P+c9oDHvyxW2+FNJzGJ32d+uBOLNeRiiDeN8Hg2GqF5vmBekvvl3Og+
X-Gm-Gg: AZFdTZdGyZGoOaLYg7u97dl/iWro82hBaTHV/3cI3QyMItb7gpTkZB3EaB6bsKUkjo2
	WvsCIeskz6bQj6fjdjcDNoCqvMRjE7v+V5mwNoRQGkPoGK3ftudEhevhpu1CPb/b+fbPaFMcXEB
	UOTRrOqosN/ZjO0ARYhtB8v5be+AGi1tgvkrdsiom3aOvUMpbQXUO3K8i0HikvhmTyt2W2SEcXs
	TbPVvuSue0VxWn65fdycnYD01Z1tXEdBgLZNuvPtLwST+qYVsfn0JntC4P3exxumhIwIFuFMibR
	Z6ycNH5mAzpULgZrAxgqus5DtpcxGJn+HfjtHYO7CrUslZWxn4zXYOzT3PBLRw7oIDknEtdlJgf
	lTnXFCSnM/xBLsAABgbpBW6MknIGn0Uco1r+ysp6oYIqaV6pSZErMejjezsaXQbw0pdpDMG6Fpw
	vY/+RZAN/odSAZA2gg+tBgIcyDIdLP+NriFBXAMlXaRrnUdUsK1U3I+L/A6mB2Y93xAV5nk7HF2
	mXf7zvqxIlFfPASX1XXRiE0qxHo+sy2t/gUiSdNn3dVAFUdAq18f1aqrcgSIi3e9x/k+lXsjwSg
	WfJSqmLMZd9I+LOfvjWBFcvBv35QomJic+4pOLbcMmdBgZa+5bKGCip58GKlmmWjxdzg5BXqYnV
	s9V0VrgpdaM97LMo6
X-Received: by 2002:a05:600d:82f1:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bdb28ca311mr9993945e9.25.1797665845596;
        Fri, 18 Dec 2026 23:37:25 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm49335465e9.13.2026.12.18.23.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:37:25 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org,
	oe-linux-nfc@lists.linux.dev,
	linux-hardening@vger.kernel.org
Subject: Re: [RFC net-next v2 0/5] net: Typed peek and pull of linear skb headers
Date: Sat, 19 Dec 2026 07:37:03 +0000
Message-ID: <20261219073703.2066053-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CABBYNZKz5Y12O2TCSz0EfSTGV9qA0YixbpF+KGxNvL73GMvKeg@mail.gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com> <CABBYNZKz5Y12O2TCSz0EfSTGV9qA0YixbpF+KGxNvL73GMvKeg@mail.gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resending to the lists in plain text. The original reply went to the
individual recipients with an HTML part that the lists rejected.

On Fri, Dec 18, 2026 at 03:56:48PM -0500, Luiz Augusto von Dentz wrote:
> Looks like there is already something similar sent as an RFC.

Thanks, Luiz. I found Jishnav's RFC [1]. Both series check
skb_headlen() in skb_pull_data() and convert the same ACL, SCO and
ISO receive handlers.

Jishnav, would you like to take the shared helpers and Bluetooth
changes forward? I can follow up with the NFC conversions once we
settle on the interface. Three of the four NCI handlers can use a
const pointer directly. The interface error handler also writes the
masked connection ID back into the packet.

Both test patches use alloc_skb_with_frags_test_tail() as context.
That function is missing from bluetooth-next. Moving my test after
the IP tunnel flag tests and registering it before
netmem_ref_test_page made my series apply to both trees.

[1] https://lore.kernel.org/netdev/20261218180609.52-1-deepspace185@gmail.com/

OpenAI Codex compared the series, checked patch application and
drafted this reply.
