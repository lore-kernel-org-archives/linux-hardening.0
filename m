Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500003;
	b=3ZuPdZoGs8u2z0XuLPmSdJoIRqTSSssFqEA9UprtucUGtYyYM3UoH90CAvdZP5mZEzLM
	 bgl0qprwiyDK8pGt/XR+hdAz4iqkX6ftWzDzkGV6tS0Q6nVb7osqOnU+Yr56vHLgPQnPb
	 JN9R1g86A08nxKRJJrJPyW4vpc9x3y4b3GiZ/6V5KYzsVz2Y26giw4YS1Gb47LqF2edLA
	 FwCwwYiFaCLSQ3qcvzjujk6fEUBWjW06m1Xq+loQE4af6cnMZvsDFHtJYZAGR74T+Cpu0
	 VZHmeCL86wlmbNNBbo/1+62IGkhYAPp7OmlK3NmoLowVZIFxypO4/Z29r4DrXTb5TwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500003;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=LiPu2RUBEOit/O07+52PcBVUCiz0fdA5csu0efLmxC4=;
	b=jS+XLp5Ip5qajclsMqw256luMkUW2TgZL5LFIGGNfGSmjRoQB5BXvCIX+cckCSg91VZZ
	 YeY7k8g/Ks5UbJN2BaoBBtksjsn9OlrgzVnwpJzylj49TygtRAM934KLuo33iERlUx5fy
	 5WoupUX54CKIL4oafvbsGy4XPNa2KNiXr+W3LWdMpRO2H12az6j5Iu2cpMcvqDfjV4udS
	 wIuL5zmeKs9azj3tiiqhyyI+qMpa1n5A9oa7PL3NmPc8UJfObPmWlyQ3+3QPldNP7tXun
	 RGg0yi+11EtOnRzbG6Dqdnkh6BwsRCRIDQcV7CDbykChGRkZa10OJc5SxfIVoIg/aYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=ixNNYBxA;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D03606A333;
	Thu, 17 Dec 2026 09:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D03606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=ixNNYBxA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797499995; bh=LiPu2RUBEOit/O07+52PcBVUCiz0fdA5csu0efLmxC4=;
	h=From:Message-ID:From;
	b=ixNNYBxAfwJ4L2v8/v29+8lMRbfHhT0DeIpPOWdzvLM/iqlKvW0XVjAI0N5Zrmw5a
	 K2ez0xXrhH9o2FS3ZiV/MmPIlTKqzdHoSx1Kp4lpgDyvTgdy3hImytHKMtaS6yrr4Z
	 PHjk7V/0Qqe+PilHeXKCFfod2anWjVIIFCx6BVTA=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 067A4C08E1;
	Thu, 17 Dec 2026 10:33:15 +0100 (CET)
Date: Thu, 17 Dec 2026 10:33:14 +0100
From: Willy Tarreau <w@1wt.eu>
To: Kees Cook <kees@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Security Officers <security@kernel.org>, workflows@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-hardening@vger.kernel.org
Subject: Re: [PATCH] docs: security-bugs: ask for a fix up front for AI-found
 bugs
Message-ID: <ayOsWm693QIKgWYz@1wt.eu>
References: <20261217050604.i.756-kees@kernel.org>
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
In-Reply-To: <20261217050604.i.756-kees@kernel.org>

On Wed, Dec 16, 2026 at 09:06:12PM -0800, Kees Cook wrote:
> The paragraph on AI-found bugs, which is the first thing an AI reporter
> reads, says to treat the bug as public but doesn't ask for a fix. That
> only comes much later, under "Propose a Fix", which also reads as
> optional ("if a fix is proposed"), while coding-assistants.rst says that
> writing the fix is not optional.
> 
> Ask for a tested fix in that first paragraph, rename the later point to
> "Send a Fix" and say there that a fix is required, and rename its
> section to include "and fix". And "resorted to" is weird; just say
> "used".
> 
> I found the line-wrapping hard to read the diff, so here's a trimmed
> version of "git diff --word-diff":
> 
>   If you [-resorted to-]{+used+} AI assistance to identify a bug, you
>   must treat it as public{+, and send a tested fix for it+}. While you
>   may have valid reasons to believe it is not{+ public+}, [...]
>   needless embargo. {+A tool able to find a bug is almost always able
>   to fix it (see "Send a Fix" below), and the fix is posted publicly
>   like any other fix (see "Sending a fix").+} This applies [...]
> 
>   Responsible use of AI to find {+and fix+} bugs
> 
>   [-Propose-]{+Send+} a Fix: [...] [-Please ask-]{+Ask+} your tool to
>   [-propose-]{+write+} a fix and test it before reporting the
>   problem{+: a fix is required, as the procedure in
>   Documentation/process/coding-assistants.rst describes+}. [...] the
>   issue is likely not a security bug{+, but still worth fixing+}.
>   [-In any case, if a fix is proposed, it-]{+The fix+} must adhere to
>   [...]
> 
> Built with "make SPHINXDIRS=process htmldocs" (Sphinx 9.2.0); the
> changed text adds no warnings.
> 
> Signed-off-by: Kees Cook <kees@kernel.org>

These are welcome improvements. I also appreciate the stronger wording
which aims at trying to preserve our nerves on the receiving end ;-)

Reviewed-by: Willy Tarreau <w@1wt.eu>
Willy
