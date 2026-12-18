Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622986;
	b=Sr9MP9U04poYmQFepbWKHZW/FbSOogtNIQanjpO998Hi0I6mYK3emEYkUfRZNtw4TQDU
	 xBprdNRVqFAh5UxnNv5yI1FMo66T1BAmXj18bYpen/FEDHvB9ObyErIw61lmWWzWVg8ga
	 c7//u3HllRtJeKfx+c39MjPK62E+vOH0O8qM/KmrDhb1A3cL0RL9zc+1Rx6O9JoqZG4kL
	 hGlRnXL44wIGImmkBdbqAA836e/U171LB8J2X3NW5YDppaSrsxVnYcLFd02mtLV1vq8K7
	 IJz2yC+KYAdbVb+djw7rOx8yFREfkbjbkXLOb64W8HKqUEomHrfaqFEI/p7PdD5GGFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622986;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=fYuj6y42L9VbNcjMHuEa2s6YfJQHSsgPut8U3JGTrz4=;
	b=kD4NT/ow9WpxUntza/tdA5b5N8ZzcfFvJBSJXsD0WsQiChFZ42tKxYSVo8YywgMhF/3Q
	 1TP5qnYnLOfd7t4osrjqugHVwaahl1NzcGeVfF/+K0HalA6LsB2ab7zfKeyZgJZJaw0dk
	 HzalbO1jbgUOOXQkHKJ2bpucYFnvyV/cAxym7N0shV5oGZ0GVCfNmzoVvYjwvHlkkoer2
	 4cUOhAJwlSPpgc8oBrQUba3hF6/8eNIOFCvIZqXQh9O+DH4ZmVVHJTYPLvh6fLURdZiov
	 wEisZNJJnUfTKO62ISjHgIvC981pLDHFvDrUBqf0YcNHe2WNXF3P5E4DPd8lFOca5lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YlL1+f57;
	arc=none smtp.remote-ip=209.85.161.99
Received: from mail-oo1-f99.google.com (mail-oo1-f99.google.com [209.85.161.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF4B606A32F
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 19:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF4B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YlL1+f57
Received: by mail-oo1-f99.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so1389567eaf.1
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 11:43:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622985; x=1798227785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fYuj6y42L9VbNcjMHuEa2s6YfJQHSsgPut8U3JGTrz4=;
        b=Wd7fQau9WujWd4u1WH57pa99LG5X/bSNTefo/eCDXmqKA2Ox73TvKJNgY2rmKwU0Af
         jhp1rKc38aMNDbllR+KESVJCsi6jnu4MsB8RPoSB7WyDaEovVRNWOapz/hlr2wszv6U0
         ydVri9WZdG3sitog5aWEQWavRndFSrurwhAf9b3y9QnJKqofYZ7Ku2FFIPBQjmnL1rok
         RSnUAh0TDugMI86lKRZYsLLHTYo6K/LNjxBwpFWAOGG9TWhFmymvVA+dr0P8MCCny2al
         WG8romrFF3qDgN7T1vJk1bk1atvqzBIMjAYlbo4yc6r8X/9zisiZk4oKFLwfmGXdxHmV
         1gSA==
X-Forwarded-Encrypted: i=1; AL+hErF13Y8qCCNuggVutpJTBi13+Jp0kfHjvJ3PtIFKJDrAaffatijqVwp5VRq2R1MgOB5Es7jviNOXlqfh/5jmkNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqee1CZPTx9SzaLlglEhzh0t1hw/Re/8J0lLbES5L4AZ5K1hNy
	a/TSlShWivfwrmI2YqqtoM1m9l5zfZBx/9N6NkUoZqmqx/IaQOrjK0ykjD/nF+90otzIr4nvkFf
	4nnBRv3YbWKc4V9QuSy22oNT1n0CpqHthhOB3VUbGcdMQlsOyEszYzQCRZc05pyPzZiJ+YwOn4I
	AiXpAQmCpQb4rBX2SCg/GqxZOwE9Neg+5upsYxuX1kBp6xfku9YjT+5kpZ55B86ROuYz3y8sKJk
	twQtrKOQWIfLYQp8DMX4zrQ3x8Oqw==
X-Gm-Gg: AZFdTZd4r2HcBEiJBySO+pQ8NxCfuNRcHyrQGbRMZW5Lx99KmFL3kfdbtUIvVHsZ6FJ
	G6wWOT8Rq2o5LQHWF/6ndJe1M4nHZfHe8sAPh6i6w2AHpM0ntMwVNAeedWBr41Iw1P+iXkFRIGg
	c8zf6dZqVPBbxqac+CrNDCBZxdzqpLa9+j7xXHiVwHU9o8C6evl1IKzcTfW84XT/KZTx7jYqryn
	z6vbZJb2HcRQX5z7Aitnq23teTeIUELwlEUn/l+K4JtheUsK/9Q3av7ggorVBti3omWJ7dF1d9r
	KIuo5PYBGmt52WpP2EGUGI87/rFNI+R3eTygchsoUJeW4pprBixyu8Su2VAb0dSUcYrTbeMjbfQ
	ap+nQktRgjlp3EPRtZxllaOdLLksbkykvcPIim4ShTcQ92+bXC+MYgpB0srC3s8kOGpZ+G3SkcJ
	NPCr5nwQg05l2dUGk7OP882ruh0a0HINyjnI9xjYMoVrms0ng=
X-Received: by 2002:a4a:edca:0:b0:71a:f390:ae4c with SMTP id 006d021491bc7-725e1d942f3mr4052158eaf.82.1797622984691;
        Fri, 18 Dec 2026 11:43:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-506bc212df0sm255320fac.29.2026.12.18.11.43.03
        for <linux-hardening@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 11:43:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c92342b0dso331923485a.2
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 11:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797622983; x=1798227783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYuj6y42L9VbNcjMHuEa2s6YfJQHSsgPut8U3JGTrz4=;
        b=YlL1+f57ykyoNL69gLs1LRnGACkh54kEp+r1oFgXQ5RB+nRktnBIoH+1ev5VQCKIP5
         U/YOT1yPo3ih3/RoDIAsIWNHtlBnnXkgrdlx7CyCyCWQujniWKQGrFlAzNF7YdYCvCqK
         1sn2tTK2sJavtG20UmA/OyWL4kAt1w77Hwb/A=
X-Forwarded-Encrypted: i=1; AL+hErHj3eqsD2sRsmjFE+k9jyQL8t2CjYqCCt2Nlpic7Pn+Dc9waY3sTb9qryiBu/g2zaB+p8f+mdnL4J7dRT7Iy7U=@vger.kernel.org
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr1291855785a.29.1797622982523;
        Fri, 18 Dec 2026 11:43:02 -0800 (PST)
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr1291851385a.29.1797622982055;
        Fri, 18 Dec 2026 11:43:02 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e0e13d19bsm604741085a.38.2026.12.18.11.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:43:01 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-hardening@vger.kernel.org,
	Bill Wendling <morbo@google.com>,
	Kees Cook <kees@kernel.org>,
	Justin Stitt <justinstitt@google.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Alejandro Colomar <alx@kernel.org>
Subject: Re: [PATCH v2] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
Date: Fri, 18 Dec 2026 20:42:58 +0100
Message-ID: <20261218194258.1802909-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>
References: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Fri, 11 Dec 2026 23:19:10 -0800, Mariia Nikitash wrote:
> In preparation for removing the deprecated strlcat() API[1], format the
> complete firmware path in a single snprintf() call.

The v1 code concern is addressed and the implementation is equivalent. I
agree with Alejandro's comment that the commit message should explain the
removed conditional: an empty mp_path emits no prefix, while mp_path_len
controls whether the separator is inserted. Please add that explanation.

The generated-content note identifies CodeMender and the part it produced,
but it should also summarize the prompt and state how the result was tested.

Regards,
Arend
