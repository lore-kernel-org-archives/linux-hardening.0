Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753353;
	b=1vSf1x/EZ2i6LTK0GT/lYG6zACn0RZi/Krot1MT0bgR7NGON6VdQ0d9uAG79EC1/8DLd
	 ci4WKsOk2UO5x5IB3bk5n5yV4uPYxVublboyRcyBgg07t6YR//wgZNCr6AQd0QpCb/cay
	 H2LRNMNUfZG/JPja/MGqI4eGSfrgdbSKrh/uh6Jnw8xZLQaphF1F7T1EoBWjuSh0xA8e8
	 8ZcFyItVgoTcrqxMT8HTqyzF42u19c8GzeaLIouUzXvktHsb5DPuIXzDc0wDmLBVUedtm
	 QGK91Ws30eJZDwyOURNHtw+0iMJ7DH5xPpfiH6DgnUcvwMyzfdqaJCCku63EKPaaFOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
	b=QSl07ekCnqsWA8jgGoLlvgOrr6mY75/MwI90K97TCn14Hc6XTCB3JirRDjJGehtMeifC
	 DklDEinN0UcSAefR1uS4qmmAOqqH4SvnYewYCeJf+oFTunXz38g1SqlGPjwSk0egk3V4r
	 HOhJU1l6N6OY8MN5Ojbha8iN0Iy/QTFYh7/xRT9Jo2i+tBkzq72q6ghgSIYJoEm5ieCXg
	 4QMahm8Zgy9Vob6Y3aVQe6pV3NzpZyHEW/2BMQgqcA6FmVrANOqg6WzJB6sWeGcrxTZqJ
	 ENFvq8z/ETxlxTCiLa0pSV05+83nnGnEmsICZHL+gxW3nABeyUKYYWaSmz8O+63izpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="LBnU/1R3";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1D4606A330
	for <linux-hardening@vger.kernel.org>; Tue,  8 Dec 2026 18:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC1D4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LBnU/1R3
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso100289f8f.1
        for <linux-hardening@vger.kernel.org>; Tue, 08 Dec 2026 10:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796753351; x=1797358151; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
        b=LBnU/1R3ZPZWnRZNbfMKWkaYR0uRXWZ97QjFKIKcA3hcJYxAYIT6Uedbx/56M+cFOK
         0SYFID1/SHTGnWhMBtxXJnE/A8IBvph663GclKqfGv++r1z5dpFJTSCi0Pn1fne9M5hX
         QN4LaakVJF7xnkt+NqKstGo0G08dZSxDQZAJMkFrz9HaFgCsMakr60N/V+x3egOjmjt3
         oJRlIzWoPdy/2YHP/tIRJZIXgyRJy86ItuAf+j66GdFHr1FN8ezm9q6h6OWlueFBABs8
         nULcqdwAPjLq11r0uhTSeIICFYZLgtAXrtQn4++Hyyo7J6iqfy1aaPj+RmsF/gPxccSS
         6ASw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753351; x=1797358151;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
        b=qVnSmnFPQWiWwhDKkSaWH375VbeKiLNHOZ3iTgWXEqcpmhTZkZzeDVj5Iggsxik8CC
         bjWXVhDECsJs3bqdmQgr0JVlNyTLpstNZhWSqnRjvPc/HvMZLxjJ2NIdJmKM/YyV670O
         emv3NUCY4lBLFqqRsVDBJQjnU2mdur8bXCWQ20//IeAaQ4h4XqRu+Wq+DXr0/fhYS0+Z
         wnIRSQGfR8OKvBpVYOwmH0ePGnedFlHNkaIvcsPDqkeGrbXH6KKGKEBtxHRcVUqrABLq
         XjJUd8aNbLEnQikLmznxeHPIHtGsp+T+dcIOYXRU40f4HDAGUQNaiYPDpX3FYlej27Xa
         B45A==
X-Forwarded-Encrypted: i=1; AL+hErEOFfk9zK+148nPMWSbSwk61TMx5LNAU1UK6d+EkCfe5iRzNLFN7zAsxDfzhfK8Eqx4dljs568B3ww1cPzgyLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z++QLJSU2C9BCE6gTIS/4v8lSLvoAdAsxMqpd3GWQx3J9dkPo
	sP1JlYUIgJ5HFyW+jfVbwgQxfbwxZUdc/3pVg6tHHFER804duwgKJ2zOQ0VYbswJuhU=
X-Gm-Gg: AZFdTZfJTvsW+8nSHZHN+54H+pFx+4V7yZ+XBbtCL9gt0esEOt58HFROj5sIxdDQk+U
	vv+z1AFBld92mbea5OFaWWfGBIN+9CW2nxObmmL7Jwc6nJN2+stuWPWzLE/7AK33G0rRojCZVgo
	F5iiOpn5kgwjrOUBZumiUfLm45uep0r47sJB62ZIU0jrvUUOB8lOayp1uL8Lk/0swMpcOqxwplj
	Rvs8TDktgbmOh6GXpeyvbFik5EbQ4AyNqQLagBXvhEn77/uVSrfzv36Cd5iIv8ogprPWaPMtLQ9
	FAq0RbwBKwV+/0CLkkw4oRFaTOi2FGn23W9FhKFRZXTtxP0g3OkSVId6iCLAfMQA7aODLjBHJTX
	/3u9+1Yr1Zhcfgx+PzP7uk/m/PCOvz/PYU0wEdFPLfKskCAIn7Dx/d6zfg1feY4FJ24f0TrztXF
	v7dhdxzd+96hGVBT3FPT291stIJbKLf/9FuZgKRQEsejMnF18+gn1XpoCZRZcswug6Jv5o4ElIs
	sq8IJisM6QAobuy0lJ7VHY9/m3AGNvutgPDBmvfA+Cx8EbNfex9U4riTx5WL/pCvuW1UJm9QANq
	lA53nIuUvKUVVSti3wACli7D4yy5gRNaNzwPU/sURJOw3BKheGNqsdM=
X-Received: by 2002:a05:600c:3f0d:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bc0ed3d1b5mr2615025e9.21.1796753351096;
        Tue, 08 Dec 2026 10:09:11 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc0eca7d13sm3110875e9.8.2026.12.08.10.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:09:10 -0800 (PST)
Date: Tue, 8 Dec 2026 19:09:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Douglas Anderson <dianders@chromium.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Joonwon Kang <joonwonkang@google.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Subhash Jadavani <sjadavani@google.com>, 
	Peter Griffin <peter.griffin@linaro.org>, =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the
 goog-mba driver
Message-ID: <axhGlm0Ju-qFYsfm@monoceros>
References: <20261207221902.1761867-1-dianders@chromium.org>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="u373kyqiogp3jmtj"
Content-Disposition: inline
In-Reply-To: <20261207221902.1761867-1-dianders@chromium.org>


--u373kyqiogp3jmtj
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the
 goog-mba driver
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 02:17:55PM -0800, Douglas Anderson wrote:
> - Remove unused headers/macros, add direct includes, drop double blank
>   line, use unsigned loop counters, and rename platform_driver to
>   goog_mba_driver (Jassi).

I guess due to "add direct includes" the driver grew an include of
<linux/mod_devicetable.h> in patch #4. That is wrong, please drop that
again. If you want full IWYU only include <linux/device-id/of.h>
instead. But IMHO better rely on <linux/platform_device.h> to provide
of_device_id and just drop <linux/mod_devicetable.h>.

<linux/mod_devicetable.h> is a dependency hog and I work on deleting
it.

Best regards
Uwe

--u373kyqiogp3jmtj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYR8AACgkQj4D7WH0S
/k7s3AgAt81JPq8V7E5VAX6lKmUxK9/UWJZHhq2d5+JgVgxfjP8gHtkopF7epleh
qzJ4ODeyuRqv5NLBbAXSRQ6Lu7EPHFRGvBw53RTexqvpSNkecoQG9OSa5tnklIHW
YoXs+KhtBUt5Z/bFGSfwiURj8ASPA53MW6fAZYX3qjTHH2AWbyQ3AQZwLV4vch9Q
KYuPqKRyfpvDCvnw8mQiM2sgvgH7ML270RyPMXj8uyuAEM3f/gKz0fDh+33kiGRk
udc9YAfHcJc/chvQ/cVqnBjp/FlSKifzJeQGHtHRpnCxC9KMsANgfBpQF4xpT1UW
BotxuTTh6P/ih2egJgQF43iXZ5UWqw==
=ZVAE
-----END PGP SIGNATURE-----

--u373kyqiogp3jmtj--
