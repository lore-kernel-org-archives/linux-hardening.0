Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616303;
	b=14VjSiDAFZcSLefqKWj0Rj9MgRHcziOwIsiDc8ytuMWI9W4wF+HHdpJyjIq4tsTsc8QX
	 pzLFLL5TIMOgdTC1/3gnrpCgOge+P62j0luzgW1P1f4p+7gxP6QQzyu53fso3KwedKGG/
	 /0UT3MVPcJltVX6DNmaQ18InehH4srNRQJzlfzuBeq7E4sDCPutl+NSUad4V9G21RXELX
	 qza1BopMabeJbJP7M7htqueApXRMHTHiKlgsLa5XawpAPZHd4RkVYmG14yUsLacER+rKf
	 NH1xo0wcj7CpKpsN/MzHxFkesENRYbqozqdp44OqSG5c9WIiTZ8WhJy4hdpNQeRgqow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616303;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wQM4T8QRDh3pXaAO1qN28RJlT9JwYbgf9trzDmL0tQw=;
	b=3sxm/duSCBPmhBKDobF7R2IQrx6Tq5alwIqKYDeJPGY2RhVre2SMKjrAd02qqQnEdCaU
	 BD5zpK0cEtRIHBq8gcYqo5NH1SFQtldHvMwO8CTdWrPxiUxOObOcMwZxSIwsTpy8uqu07
	 kqw0aK8bHozaUm1Hu/PhYY12v7VYioAJno07jyXkcZWNBDWcU1J+ProvDu89xucPN8xWM
	 4owbg76u3+fQytk52a4+cjFwYD+75f7eelAlxkIlAlSf8BcMqIYBwTALy9Uz4Nib8tSLV
	 NeZnN5M2rSqkR4cXTTqaO+5+cG/2hcRTeAt07NZjUyOtkzQp2fujb5xJx28gAiAmfCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOsdgQA2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0259A606A336;
	Fri, 18 Dec 2026 17:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOsdgQA2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A25771F000DA;
	Fri, 18 Dec 2026 17:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616302;
	bh=wQM4T8QRDh3pXaAO1qN28RJlT9JwYbgf9trzDmL0tQw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oOsdgQA2RIZCMlrcTtv10T8zJQwj38smtPGvoIeg4YMEweZoIIEFWDJevDooKcl62
	 C3kxpEosGMDzETYjlGmYgJeNsmPwaqHbq+507kfXkEdHAd/1Adf7aUKfSpJm6AW75M
	 pQfArCiF12/txwwrDGfERpBV5/1dNetv/xLesEFQVFfpzt5gCjlWMUKoa87uI+KXTY
	 +yUmFtpU5CB7h8xoPCvyS1KPpv0sACHGpu3G8/HI2APwJjpW2yVmqWq62nFh3X/kiJ
	 uRE1tfIqh5yT/PGb+icwZs+Kqgv3kGVMsKvYsS4wlMQxWKVESbHg78EYqwVgQ1wcC/
	 I5ojCnBONay6A==
Date: Fri, 18 Dec 2026 09:51:42 -0800
From: Kees Cook <kees@kernel.org>
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev, linux-hardening@vger.kernel.org
Subject: Re: [RFC net-next 0/3] net: Typed access to linear skb data
Message-ID: <1797527797.ba561d51f620b906@kernel.org>
References: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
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
In-Reply-To: <20261217171114.1457818-1-christian.sagstetter@gmail.com>

On Thu, Dec 17, 2026 at 05:11:11PM +0000, Christian Sagstetter wrote:
> Is the typed wrapper useful to netdev and NFC maintainers, or would
> you prefer to see skb_pointer_if_linear(skb, 0, sizeof(*ntf)) at each
> call site?

Thanks for picking this up! To me, the type is the point of it: nobody
can check the size of one struct and then cast to another, and there's no
pointer to use before the check.

And people keep running into this. An LLM went through linux-next, and
found 53 patches from the last year that add a missing length check ahead
of a cast of skb->data: 29 in mt76, 14 in Bluetooth, 3 in NCI, and 7 in
other wireless drivers. For example:

  60ec1b9e43c9 ("wifi: mt76: mt7915: validate MCU response lengths")
  23882b828c3c ("Bluetooth: RFCOMM: validate skb length in MCC handlers")
  76dcee15afd0 ("nfc: nci: Validate skb length in nci_core_conn_create_rsp_packet()")

Some 20 of them also pull the header, so could you add a typed
skb_pull_data() as well? Bluetooth would be a good first user of that.

Jakub liked the idea when it came up in 2022[1].

-Kees

[1] https://github.com/KSPP/linux/issues/140#issuecomment-1258853861

-- 
Kees Cook
