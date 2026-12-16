Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414164;
	b=LML4b/4NjReTWJYwAd6uOEYBAyqMIfiiuJiqojfrvMoKiNczwbXWDz53oF39Hf5w0yM2
	 BX4+5fEvRnQh1AqMMaCMNuJvEqa7ZR0bCTuH1+TwhhS/AInlgWln77Jwxy2SWiLtTtbUW
	 PqpPLTe9q/95tBN6D1J2Ek4BNz52irknnseUuQTrfccoBXni1vQGjh9vLj50kVPiQiOHN
	 cWSXIfzz4MGC28cwJVdQIP/NOds6ubb1Kr+U+ze8NJ9tIithzOULdAPtMccaaCTe2h/TZ
	 +zDNrMBLyCfAs3AkBJFzr84AtwyOhcnbigJ8xCYMtvnn5seMahciQEUVFR0kY2kU/Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
	b=DzMzLS/GeGmcLZQtrsx/W4NexPwvoAVL6An/W8rSSqob519hJXBXwC+9t0gcRWTRtF+s
	 ybDyY0zjCUzIvAdHVHh+qjoypDvXNBNghcNbF/RprsoWLfq9DmbW43wLz5AOdSYw9KXpy
	 lt7yE4z9YS+4F3f4eizHOLwh7uRUaxGCJecrUOXG06HXdJKvkU+s/De6ULxDOY2qBnmh7
	 VtlzTQvON03dffVy0eCATRA9KLEVbM1m3vgyH9Y6umSzFbBwIc/68FqoeihPFr+8s4UuE
	 A8egDLpkdXIVKkRrob6AxxoTv7TmicGIRyCpwojB32PqwK4Wy9AoKPrepNZ85vx4SBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPk1cXg8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FA3606A320
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 09:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79FA3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPk1cXg8
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so47175ad.1
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 01:42:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414164; cv=none;
        d=google.com; s=arc-20260327;
        b=bOlwzKq5WRIEFjhzbDYekkSxtmXAqA84iJPI47darp/f+0aTAUOQsfTXj6ZNdz/tXg
         mPT/qssEF61VT85a8J4ik1/V30TOvS9CBv7dl6dmRv+z5+RFVj0mpbnjTsv/07pgtnv3
         xrYXlTA2UIMQox44/yT974bqjR1RIICa2U5TFBZzr1cgDd6pL+fjYTGiX4PpVV92ZQ6v
         Ta8H5M2YzFCPY30MsGBqejgOZR5NQKIGp7MmPxWnoo81W5k1+wBd1XRL59nvKJfCHnBO
         aqEQ6SWinlnVxLF+XRJi9AIKDzIcUq/YFN5KgzlDx+c0c0sQ3ugUROl1ZF5BCpwzu3o2
         VmXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
        fh=q7FaJx/t3UpUYoT2OxlPbgZNeQ64SEiMtJhHKgh7ASM=;
        b=Gxng6il1yFSVZiJQ9X9UkqNJrmYx02IGASMKw8jbpzrpv20tcAVUz4G2eCDizE80TR
         aQj0L3emb6qkNCrPkDLOWDEKXZoijMRvvcOnDhDhv+nBDq5evfu2T7nyDCjOT0qNDcqO
         LX+QV49RKQpb2WMDCXx+iFo6SKqrvVYd0FyRGlF8RLvfx3wzaTtFUgsTEqqIclkdQOMQ
         tRTw9v/oX8SOX/Yzh8hi5khfqh62TaBbdidvpsWj5e8WoL6neNFK7PE5J6O7a7alodLF
         cP+CFL6w0GgOxGHfpPUGSqcWW3i+46ermzB4TuHUSlsEBMtqT7UPgibGs9ywBxx0knG4
         Q8FA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414164; x=1798018964; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
        b=GPk1cXg8BhwJYD0siUDGTW55R+A0Mu3gmWbVbe2G2lvO7Lx6CFJ6XjJbNsEgpovVJu
         a5Y2aopWoahrl09WNP/RG5fYucEoz9YzkyC5St6JH2LEBdhS8N1dyPDNdH2L5Shu68el
         dR4gnlltV8SEjBupW6IYaVC6BCA76RAlZBk/b8EIS8LsgV9bNhNiHirTTcnN4p8gkmXv
         UcV5SLyI0/r9Lvkbpdahamg1lu++IFjMP2dYgqRxPX1YjCdMOL7sux+8745PoB/ZM6JQ
         qQUhm9B8mqkJvBocy89egnwaLgFdb4JZlzb1NuNrfD460r64HS51rDCdDYXCryYjc+RY
         LrXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414164; x=1798018964;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
        b=oDpYnHkgerZFjdVZCnoSSIaVzHQAooLJ+PUCJN2u1rzQSPJRczLE3EhTZ+E2BfLGb8
         7TCVm2FVRTP3Pg2gNzdWPeoP3YZmJk7+VUXqXK7kN4kCtdcgLQ8N8FamsXcXfRUuFolm
         B0yhc1OHrc+UJcTp8OTvg8DDsL0uvemldZZiBam5bRGQ/cmUzWaaLwkcbMklYAwX+uMC
         QFRzdnghJz2ypMwGssV05z0BHoqGiDOC6mK2uY3vY8wch4MdR+q2j/CLQfhX72XTi9LI
         3ZV76Krg/dQnKVvXmvV/CEvOjVRsLMkM7vLWKNdkzBsMMs5+bTynr/Ip1amDjnY8Ns42
         FaJg==
X-Forwarded-Encrypted: i=1; AL+hErFnz6zgaAIgmYfyR8XVkEHyhJrMC3Z+snKDINVl0R09k7CoBlInY0WKOKsy0sluxV5XrPwjG8wMLn2HzSgwl4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDcgX/sFiWs6KX58ifMY+uMEfmdbOcPPEARJIu8rsi7Wh5iZ/g
	/BnWFjHrpNdARkIKx9wx54MH7/2zR/vWM7LE5gDETfxaQKpWQqrqoBwNaM2Tup3obSLd6RwqV9G
	ROADASQo9vCI+D/cLZuaowNHirMAkiLUQGomIOsbz
X-Gm-Gg: AZFdTZddjtdyq3q+xQ9Tw63K6J36J3Xz6wybNQupFhq0DbYmOz11Zle4n8+aJzplO5K
	iObGLUTy10a2zhSVrIeFeqZ/EJsUSP5hjLytWIsSlVdWOw8TlZ5aUPHM1/YYRRuMZ3VGa1PLccW
	fX3cYMS1DPrLnUosksrE2jEhJ1YgFAv9BfmY1w8P5Mn5HKOyT0P4hIb6LEnCE/nvnfJAkVErRKc
	obGTpOcj6wKBb7zDgnJabc3uFv0dOiD0o+gyx0r5aGbVUzmkFuEaT8D128PkWuQP+SzII6p6Nrc
	TNyx3LPFDWqWa0ucDzyHFfG2RYSlncwjUyEkIJWPwnASlD97iy5tx51lVuRZ/s877P9rDqmtmlk
	iFXRE4HVEDDFxEa5jHMbk/FrYA+gBl/nJZ/tNtY5n236luYSN82SbXk1BJwl22cQks65cyxSScz
	RRwCjXmiV04+Df6e0H7Q==
X-Received: by 2002:a17:903:3b8d:b0:2f1:b826:1fab with SMTP id
 d9443c01a7336-2f52068fccfmr2004985ad.20.1797414163395; Wed, 16 Dec 2026
 01:42:43 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-10-stani@google.com>
 <DMXTZHJA6OGI.3RFGSK5SE9RUF@gmail.com>
In-Reply-To: <DMXTZHJA6OGI.3RFGSK5SE9RUF@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:42:31 -0500
X-Gm-Features: Aa3M54qPEv6ZtbHmVtFcsgIzcI4JMPk3n0zo8xNnusTvU5Kb2sB2A4Fzw1YLNUg
Message-ID: <CAMGmCKfqeobmRBDcZQnpm3pTn-YmU=8BEkf-46sVYO+ThmD3VQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 09/15] idpf: psp: add support for psp key rotation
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

On Tue Nov 17, 2026 at 5:15 PM EST, Daniel Zahka wrote:
>> + rx_gen->cp_gen = cp_gen;
>> + WRITE_ONCE(rx_gen->gen, psd->generation);
>
> WRITE_ONCE isn't paired here. I'm guessing the Rx code in series 2 will
> copy rx_gen->gen into the psp skb extension, but that would likely not
> be correct. The generation field in the extension should be copied from
> Rx completion metadata. If such a descriptor field doesn't exist, then
> the key_rotate() implementation might as well pin psd->generation = 0
> like mlx5 does.

I would rather not pin the generation though, because of how this device
rotates. The RX completion has no field for the device key, but the
packet has: the key phase bit of the SPI selects which of the two active
master keys decrypted it (the phase bit alternates on every rotation),
and the control plane returns the generation of the master key with
every RX key. So the driver tracks the PSP generation per key phase,
separating the two live device keys instead of stamping a single device
wide "current" value (unlike a completion descriptor field, a packet
still in the RX ring across two rotations when its phase is reused gets
the new phase generation, which fails closed for the old association).

What it buys over 0: on this device the control plane owns the master
keys. It rotates them on its own (the driver gets an event on the
mailbox task, which can't take psd->lock because the lock is held across
synchronous mailbox requests), and a function may not even be allowed to
request a rotation. The PSP core doesn't see these rotations, so with
generation 0 an association of a discarded device key keeps matching
packets of a new SPI with the same value. In v2 the driver advances its
7 bit PSP generation by 1 whenever the control plane's master key
generation advances (in both key_rotate() and rx_spi_alloc();
key_rotate() restores the driver's copy first so a failed rotation
doesn't advance it). For core-initiated rotations old associations stop
matching immediately; for CP-initiated ones they stop matching on the
first rx_spi_alloc() under the new device key, even on the -EAGAIN
attempt before a new key is handed out.

Thanks,
Stan
