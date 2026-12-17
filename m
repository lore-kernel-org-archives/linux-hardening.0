Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507995;
	b=yXYlx7wse+sSFCrhSpKO5lSJkrPfK8Kmk9kIcHZRDTLGqiXawfxAmvw+3mV834sJ2emy
	 km+RxnQwH0i4hYQx5Ghe/DGxZH51lwOCg2zIdRIvVbdudkiCWD8eaaWXR1aEOjFCA2JAx
	 lQ+MFaLkpOID5D3iUQS5S9amTF5ScJlDm9gZ7b9iQf/N2gILXNHMpKtj5kK+0f3ZQhwFh
	 dvvfGM4YF8U4FMZPTUbXmp31rz3ztV73foVh1OOb1RiNreFBzHdwIrnwkrBnCPoEiKyOp
	 JdboxdjP7nEBnYl1vep4CIJeS7uavFJtmsFcxQDwVjNopbGTqOTZSRMBhM4okW6M89A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507995;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Invention-Scare:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0NMDdha6nmdwWhL9q3x1v9TUjnx3rODHgi8fiJalK3U=;
	b=dGBULC5Ln2Xv2w9lLLPfrKDYok167GQRkr4YpFpTj9AMHNihAgmUYkDEZuWthVk+8sSl
	 0INZikxm6lzYeMIvs3KZydD23tRMt+/7EfI/jjvHCYd/G+58ylbnYENMnRuvl5kMcoEDF
	 jFlhyoWgsBvgFbY/DUa+4n8GhIsO399dlQJOlWWIai/5rSaR8nZvQ/59ZVequ8nBrE2OI
	 FeOydcTXvPlytQNGWLO79u7NgAx/sw1mu/8vYwkZhv20MxRwoH4Fq3OPsq5fKB8VbmEXN
	 6MNyqunl37jTj1K+8lBmF66JPVZ+OhtwcH6qevylYFCIT3sg5znp648quE2QAOlt4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gotplt.org;
	spf=pass smtp.mailfrom=gotplt.org;
	dkim=pass header.d=gotplt.org header.i=@gotplt.org header.a=rsa-sha256 header.s=dreamhost header.b=wVmYrDY5;
	arc=none smtp.remote-ip=23.83.223.166
Received: from silver.cherry.relay.mailchannels.net (silver.cherry.relay.mailchannels.net [23.83.223.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C15E606A31D
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 11:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C15E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gotplt.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gotplt.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gotplt.org header.i=@gotplt.org header.a=rsa-sha256 header.s=dreamhost header.b=wVmYrDY5
X-Sender-Id: dreamhost|x-authsender|siddhesh@gotplt.org
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id C26333E27AC;
	Thu, 17 Dec 2026 11:46:28 +0000 (UTC)
Received: from pdx1-sub0-mail-a229.dreamhost.com (trex-green-8.trex.outbound.svc.cluster.local [100.100.124.94])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 384DC3E2384;
	Thu, 17 Dec 2026 11:46:23 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|siddhesh@gotplt.org
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|siddhesh@gotplt.org
X-MailChannels-Auth-Id: dreamhost
X-Invention-Scare: 59272e7d5e667e70_1797507988525_1221443305
X-MC-Loop-Signature: 1797507988525:1868490771
X-MC-Ingress-Time: 1797507988525
Received: from pdx1-sub0-mail-a229.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.100.124.94 (trex/8.0.2);
	Thu, 17 Dec 2026 11:46:28 +0000
Received: from [192.168.8.195] (unknown [38.74.41.78])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: siddhesh@gotplt.org)
	by pdx1-sub0-mail-a229.dreamhost.com (Postfix) with ESMTPSA id 4jqps85Rdjz1y;
	Thu, 17 Dec 2026 03:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gotplt.org;
	s=dreamhost; t=1797507983;
	bh=0NMDdha6nmdwWhL9q3x1v9TUjnx3rODHgi8fiJalK3U=;
	h=Date:Subject:To:Cc:From:Content-Type:Content-Transfer-Encoding;
	b=wVmYrDY5sNYDGprSsXhwhPltty36ZMjl7aQBLvIyTtyCYm3XUUwVVSDEVFt2lW7/J
	 kPbh3AUjNYF/+vkyKHyOYKpDsL/F9y8h2XF8ONlYprEcBh7e07mQaIoGcBpDrs+Ihe
	 S5In3UWEhPnqx8i9OQFm1tNtjee33jpWfn0HRZoV6zQfWi9L22BNJEM9SDlRteREkh
	 xhKDMv4P19E4xI/nc65aeaaLokK2pQsMkFHINyr8g2xKpEOhpRSATnvAPLk6faXsxE
	 H+I7TX8xoUcma/U6l/aN3UhEe2y2yY5wr2uR8zjNDtaVnyXfXbYlHdldcMqSfvKBD4
	 thoHP7835p+CQ==
Message-ID: <e2e1280e-271e-4d83-806d-4d0602f1f71a@gotplt.org>
Date: Thu, 17 Dec 2026 06:46:09 -0500
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v17 0/7] Introduce Kernel Control Flow Integrity ABI
 [PR107048]
To: Kees Cook <kees@kernel.org>
Cc: Andrea Pinski <andrew.pinski@oss.qualcomm.com>,
 Richard Biener <rguenther@suse.de>, Jeffrey Law <jefflaw@qti.qualcomm.com>,
 Joseph Myers <josmyers@redhat.com>, Jakub Jelinek <jakub@redhat.com>,
 Martin Uecker <uecker@tugraz.at>, Peter Zijlstra <peterz@infradead.org>,
 Ard Biesheuvel <ardb@kernel.org>, Jan Hubicka <hubicka@ucw.cz>,
 Uros Bizjak <ubizjak@gmail.com>, Richard Earnshaw
 <richard.earnshaw@arm.com>, Richard Sandiford <richard.sandiford@arm.com>,
 Marcus Shawcroft <marcus.shawcroft@arm.com>,
 Kyrylo Tkachov <kyrylo.tkachov@arm.com>, Kito Cheng <kito.cheng@gmail.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Andrew Waterman <andrew@sifive.com>,
 Jim Wilson <jim.wilson.gcc@gmail.com>, Juergen Christ
 <jchrist@linux.ibm.com>, Dan Li <ashimida.1990@gmail.com>,
 Sami Tolvanen <samitolvanen@google.com>,
 Ramon de C Valle <rcvalle@google.com>, Joao Moreira
 <joao@overdrivepizza.com>, Nathan Chancellor <nathan@kernel.org>,
 Bill Wendling <morbo@google.com>,
 Osterlund Sebastian <sebastian.osterlund@intel.com>,
 Constable Scott D <scott.d.constable@intel.com>, gcc-patches@gcc.gnu.org,
 linux-hardening@vger.kernel.org
References: <20261005154028.out.839-kees@kernel.org>
 <2e6749af-430d-4429-a0f8-38b860f85c6d@gotplt.org>
 <1797490566.fc43ecf857dd7a8d@kernel.org>
Content-Language: en-US
From: Siddhesh Poyarekar <siddhesh@gotplt.org>
Autocrypt: addr=siddhesh@gotplt.org; keydata=
 xsBNBFMAZNMBCACeatEKl6YY9iEVxzS64bPbvJsA1mLE2XFWmKXyYzm58dFqPMa0OQQTKCxj
 FCOrc+LD2KtmypttcahKnk5Lk1lNU/lV2hCuR7jJ37sL+/TFQuMMgsLPED6XU4/AYK3VUJvg
 GYLBnMVfpAGYLB5rnPvhFNx0r2KItO/CfiSEyD4g1Wu26SUAXGOp5hbSyBRGhju+8YJlhHBB
 jn3vZfw7IpwAWDVjK0crqMhGDXoZwK+ADUFY5NERAkT3Lb7d11F6+W4558WQZCYIWa3rZ62d
 986OE7+7xKmJUcLLWvlv5spgUmvotZ4DMzaKba+waY5ygXdGIpm5seVIEUCTaBIe6QVLABEB
 AAHNKFNpZGRoZXNoIFBveWFyZWthciA8c2lkZGhlc2hAZ290cGx0Lm9yZz7CwHgEEwECACIF
 Ale0y0wCGwMGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAAoJEHnEPfvxzyGHUggIAJtLMvzH
 jRQi/Dg6oSMUMPtH7oEmgnk482dC4MGNl/bCtUV7VVIAtEN5TGvHxk1EKBNqj49Q+mZjef82
 iluW1RbXRY6+72yZ380yUC41SY+2hVOurJ//h3nvE+YHfO7QjV97yhIegc1kdwArVtgNNApL
 xj5Nc2epT824uaSznVhwyAS2OIHFLmiMYuIW338uXVEug1XKBHwJ9MppVblk4zapc9fRGvRG
 72ivbTGXNgcza+Kkx1IdA0XB2dEQaAE1XR0FOshKtpeSDRERwZ17+rRT8EjmkRsR7qm1uvPS
 NW7wMTtlj8ox/XuSyG0Coy1NRgqe5bi53ha1kBoKlLaxvyXOwE0EUwBk0wEIAKELSISlJ9rz
 3tSBPNkpyqwIPn4//ZBuENJQfIWIWYM9r72sBRHZgiilsN7K7g6Ea7vLUVgv5+WInE4PWFQa
 qUSbMubTjshnaIAIeSU0rslwRRqu2B9HmS8marB+UYdQ+MsPVEInrB8uroFf8Jh7h+2Oqs2M
 KUMsayoFyQkVtwh3HI/AMTkmK6iun3AikOK+J9WLQx2Qqf+fLjY5/ZIjbowbd8GK3B4h4kUP
 beUI5TNg6xcKVyxVPMy8HazfaDwlUHfh07K0UFWtaFuw9v3tlaieOTLH0D0cBXyYTAqgs7C6
 6cytxw+Qr6/+uHa8MMREDQwTEEwwick3h0h+vIhCsV0AEQEAAcLAXwQYAQIACQIbDAUCVOqz
 3wAKCRB5xD378c8hh/UzB/0Q13oL/aS8km9sXOa8M1roQ69NUpqpMEOGBWO5naK8wZ2QKh4D
 05DfNa7yT5FgPLI+a4kdOgWbW2fiE/wMYOMivjoFveOdlzPpsew6n2q5/cvopspriCGJWozT
 kwv1dv9gfTKB7dDJt+ICdabp7aohvNi5xeZgM4GxCiO1rfr0Jn7NAR3L5tpQsVD4eDTa9jg0
 qq/EiF+uLQH82D6bsxtS/Xre7b/sTKK3jE6sthui64w7F3X5M1qwk8XCsqCNA1Z2c+zWkLGH
 4ZeB/Rrxapu0H0/TAhBBtbDo665GaRb3NSKzG4rJSjXSEQc4rna/Y7/s3c9uB0yjdyXX08mn HzVO
In-Reply-To: <1797490566.fc43ecf857dd7a8d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-17 01:59, Kees Cook wrote:
> On Thu, Dec 10, 2026 at 10:46:44AM -0500, Siddhesh Poyarekar wrote:
>> Do you have an updated patchset that you can post? It would be good to
>> have kCFI support in gcc 17.
> 
> Thank you for the ping! I was travelling and distracted, but I've got it
> done: v18 is out now[1]. It's rebased to trunk, and has the fixes for
> Jeff's comments on v17.
> 
> With stage 3 underway, is there still a way for it to land in GCC 17?
Your patchset has been in review since before stage 1 closed, so I'm 
hopeful.

Thanks,
Sid
