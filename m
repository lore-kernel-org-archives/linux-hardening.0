Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929677;
	b=MmOZcEcVNxZw7vQmmqCjiSAYTBuPe51Rk/nWRHmd5mKPN/Hy8n1jB4zy+L2ts4oLGkXD
	 0NbLtfRCidL9qr55FZi5mRkqe8P4+j7qAhHUNDbiNHTP9tC+s4jGBf+fLnhcJwuFIgc15
	 p42ASpZkbb+20UPbS15h9HCadeDEgrMQtbOsfUAuxZuVkNbgAnIHMrqfWHtt5ivzFLhdE
	 xCf/MpHe/BUmcZJ2HVQWpi8hFIGq8V1WCVrkUmDg0xyBNgNGPlCR7Km/Mch6nEq70P3OQ
	 B7t4rYg53xHjkYKxntTE8sLQ3xwhpIQfnNAPz7RK7jy2tb8mAN3esnP0AJ+AmnxDTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=IYw01PHk9RMJHthy0gSw6B5M2B+JQ+uuoFp5Y+I2ldw=;
	b=Osn5BL2p8Hk2SDpCPD2h0c5BYQE2IfPhxUBgM3MZ4UH2IIEwa75LMLHW6IkiQ9L2/gio
	 92JqMIIjDxR+EeBiMPvNupHX7KE2EKn0qGqAyURp7HuNHxGSJ+NNU67h85IwQiIF8ufBS
	 tOZAteW1ZJYqv8eDvdsPDo3v4IbgCY2z4d1KtgC6cALO8PeBqeBHYWuLr7VV1j2F05s4o
	 CT4Ft8mBd8+EETdfP7ZLX1S0gmPMqs1zNA66t+Q+GyvHxYav8+yJSZNTOmlege6UEW5dP
	 WaVI47mSk0B29u3PIBcnDp9vCBsRinsQJ+zAxzEs9jaDNFlEGu+Vm3ag6lT9uURHzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=d+zIH1gi;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0183606A331
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 05:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0183606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=d+zIH1gi
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d6981c67so60754677b3.1
        for <linux-hardening@vger.kernel.org>; Sat, 28 Nov 2026 21:21:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929676; x=1796534476; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IYw01PHk9RMJHthy0gSw6B5M2B+JQ+uuoFp5Y+I2ldw=;
        b=d+zIH1gistEn9Lf4sWXtblv+FQDla505gAsnclvgiuRdrPUMsAzFlaTunpjhy9VBaG
         H5oExXO+o1+/u2JfILKACTuGV0R8p3pwxUJD/5fBsImzqxo9mXVktPyOroT50W3ACI86
         Chw68pLe61ckx25EcnciU5nA/4ufn3O9cHq9E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929676; x=1796534476;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYw01PHk9RMJHthy0gSw6B5M2B+JQ+uuoFp5Y+I2ldw=;
        b=mDmdx9NS+pN4fQvikS/bIT/2xbyDwkmOdULd7341E83YhbNufyAScd+pAxkP4r2N2+
         Pb9n9nc0EDIVfa/Ojd+gAqPLHeMBj/BaNWq3Rx4BVoiPUFCd/UeRbghOga977K7DSVO/
         ehwS3/b4Qs4oD6L4dGrmAF1GDgZoKG3FXLSyG63UDn5wWFg9PqV9cIiZToee5JwErd3r
         RPLJU9GLofx1ldd2x6oYJPcld1aUJ4d0C3pblxVgHOId5HjsmM0gVbIBs+vb8KOKSS1x
         efS6aiiMVH42/0N+i5OsiKMkzXXrG7mR1H8I0T3ymzln1+Lkeg3gaUJ9MEQnlx4i0XFK
         lamw==
X-Forwarded-Encrypted: i=1; AL+hErFdsA34kUdNB1Rdc/dqMRRKbFYQq3V7WztfMEpm4LR9wMyBtnQznFcAFblxdWLEwh8f/74ojRll/uJlArCO6rU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Hsaopq1TuRPUhiP2h+ds2klpxjjvi6vsGrnasQzIdnPxhMyN4
	7mGF/Q8sX/jux4WkTjUC30qiH6njlfp99QggvxKMlq3zZ7piaToEM75AHk5VnQPEoMI=
X-Gm-Gg: AZFdTZcrWLLEFu5Z1GSmGA0n2aYk0KJ1xPO2wXERK5Y4wF+SNLngNQO8JP97Dt1syt5
	nb087R7RM8+VakNoDHj9EghLAy9Vt6FYgWKLBQ+DEK3Nh+uMZMI5rqHg+0KpWkqiYpH+72i1R15
	HlqTL6OM6T8HGWQ5/ywO54+35/3KySDQ4zyV9t+A5lGcvzQyLmulHYpHrC74sjAC6+TT/KoQk8j
	g6K06JmNWCnj9S9jIgLkI225RvD88jf/QdAnlVx2MOTnexItcXkv5MO2Db1MWtObOWmBPTojRaI
	Jd2PRcvmcipfNQYKH7mx4wM+C873OmaOYS+WmWIha1TQZAUKreRJLK6z7ZihQMtN04y007qK30P
	I/URM5k2KjVHyFSLQpxapLH5nbJEtOvI+VBoka9iMEnRfV3QIMkthP8H7exgFbKFTL5tMA8RppX
	4/vpFf3ZfK6j5DPDxs4zJgg+ByKbEPUd3nKxqnITE0UjJRrDd/GkqAVm3t2Lh7rxh6UQLWOokCH
	Yrg9gmh+mKFSW0Ns3zEOlU1kg4zDKIADqSyFkhfBsVNOr025IM/+gDpEJ5OjdY1kmBqUrwhJBjG
	5KNKAf3+Sz+MaCr+qPMVksXiTbGUIXjsIeGdcympJozFnTuUwYU1KlDWOgDOG81ooUPttvRYvWT
	/RpINn9o6PivnUlCoBh7WGe4egNNtm371q1DHIWJKqnnx2fv4pBmNswRXEF/9PrGBj2zahvfocd
	AW0elnKbQbK82sDFANrCeHxFhlTkw2U+Rkp5yIHpOuNjbTYaj8DP82RHSu7Uh22CsWnh9d+KLYv
	Axh722PPH2rPhH8p3RM8Uc=
X-Received: by 2002:a05:690c:c9b:b0:8b4:d8f4:8cba with SMTP id 00721157ae682-8b5205041d4mr136900727b3.59.1795929675921;
        Sat, 28 Nov 2026 21:21:15 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520309d3esm113870017b3.30.2026.11.28.21.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:21:14 -0800 (PST)
Date: Sat, 28 Nov 2026 21:21:11 -0800
From: Chris Down <chris@chrisdown.name>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
	Marco Elver <elver@google.com>, GONG Ruiqi <gongruiqi@huaweicloud.com>,
	Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 0/6] mm/slab: Support selecting slab hardening features
	at boot
In-Reply-To: <8b6e489a-eb73-4b2a-ac65-dfadc8c73bfc@kernel.org>
References: <cover.1794506262.git.chris@chrisdown.name>
	<8b6e489a-eb73-4b2a-ac65-dfadc8c73bfc@kernel.org>
Message-ID: <awu2R73hy6gULDkz@chrisdown.name>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Vlastimil,

Vlastimil Babka (SUSE) writes:
>I'm not thrilled about the "default to on". We usually do these features
>opt-in. Now our distro kernel would likely need to have these "disable this"
>options in the default command line, with documentation to remove it for a
>hardened setup.
>
>But yeah doing it opt-in, the hardened setups would now have to start
>passing the extra params to enable this, even if until now enabling the
>config option was enough. Also not great, but we can argue they are still
>the minority?
>
>Of course there's always the possibility of adding another _DEFAUT_ON
>configs. Not great either. Sigh.

Yes, it is ugly. Given that Harry asked for one of those [1], how about
a single SLAB_HARDENING_DEFAULT_ON for both features in v4? With it set
to n, a distro kernel can build them in and a hardened setup only needs
to add slab_hardening=on (slab_hardening= will replace slab_buckets=
and kmalloc_partition= in v4, as Marco suggested [2]).

It can still default to y in order that existing configs don't quietly lose
these features. The downside is that SLAB_BUCKETS defaults to
SLAB_FREELIST_HARDENED, which this series makes default y, so a defconfig
kernel would get the buckets built in and on at boot. Or would you rather
have n anyway, with hardening.config setting it to y?

Thanks!

Chris

[1] https://lore.kernel.org/r/avdbfEfQHpF9Ez-e@thinkstation
[2] https://lore.kernel.org/r/CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com
