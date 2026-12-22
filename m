Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923630;
	b=PWVOKWKitNyeM16DAKpd1e0A7Vl1rstauxxO2roafoCfb1d3+W4udBH9bI8yIxA3vB3l
	 slQolqeGhAcrP8q+EfTRhNFrWyEYhvUKXGmreP5dILTzzVPxharOFf3ouXcvnv+UCj+s9
	 PojnxZ2HwdoXvKKXMwJhywC6GbhS9QUceUhEXWDTteKG6uKZeSP9BqoXNoTItqNgBZ8t5
	 6NuSSVgT5j/nx/Ds5AvlGEZVcc4lVIS7ZeyL1tdb0fgQlcitHqnpLyjmbBbJaEB4HBM7z
	 bzwc7Tw7N+Prdx+cV8zo18DjalZfq1T/iFUYT3vj3U1Ao3bij1NudeZ0zCzczw1BSvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1znwhWVWqbmDjNqQusarkDR3B35DK2rSOKdQIPh21Oo=;
	b=QuluIBzu2Rp+hOJwOI7mY1UcficmT0nSa3oChdLDsw7Aq6LrcJy1IhNT+Mf9tI95oKek
	 mxxoeNAWhN5ZzVShnkJZRIfr3mUpt6o9J4hgDDjv7qmv6OwKzbiz6LtEw/4dsBvNO+W0D
	 bOr/5xVZnD+5iHyUEPkvq62nXMIt+zPfYV3jSJ5Bxrx74hoCY+kNJ2LXaK/cnwaWdvx3e
	 smYEkKBF16mYhTfH89JFgS325S15JP/wlP+BoL2qHZRVt/EtBSR4ZjpSnpE4gnODiH/wf
	 +xeZ6BZjrnMz9I15nV0OMVqLg1sYF5kRl6RflZWmW6ibMSfwBX9BjpukCujiqoy0aTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=J76wuMcS;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A95C606A31A
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 07:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A95C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=J76wuMcS
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso4190005e9.0
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 23:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797923629; x=1798528429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1znwhWVWqbmDjNqQusarkDR3B35DK2rSOKdQIPh21Oo=;
        b=J76wuMcS9a1eqxS29KYbEi+v1D3R183nh4YwM6CmKgiiKmK6sEsyZ9T1FEdRsG/yIc
         hKf0pBt5EaqK3V/qslqsycBclGGgqDbHspeb7CQV0sZTYHMWqwiwFaoU8g9rpgF1undh
         JMyH2QMo1/uv3epg+UEvIUlQ7Bn6e4uK+54qlUfF5jPH5HY7k5rx/2ArRyEv/d9o56/H
         aqFREOiDrVYn6ynb30ZjqgFCUMmEQJGdOjvIxTSpnwRpcStvgjc40CJBomxnMjzZtC9/
         Ll0K30YN3KaknvleIVXNsjbF9AAsg2dvd6FpGWsFdYVizcBwQ1afwjIjpPrMS8D4XKTV
         /sXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923629; x=1798528429;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1znwhWVWqbmDjNqQusarkDR3B35DK2rSOKdQIPh21Oo=;
        b=g2q5fzCWuCFM+qVMfSAlymc4wGgKDoLkpNVmPD0WeKMy0hYXwZ2WhL/s8wX9/wdecD
         EOyfb8Se0z9F5dJnciLBBQ+Un4lEX1/CZD67u+qHoHFprCwC42pdiz6h47qpV74fIDRL
         1Nbu0Q0dVT8ziUCFn2E8fqEjSDNITwJ0QW+V0PL3fl6cfSj810ytud39xfQuH8Ez8Ek5
         icI3D5vQQFXrE/gGH8NvNEvQdLfDBWGeTw6meUMuyFy8F761V9RAnG3mum2gBzgEvAOT
         Ai1RjyEW7nxwEneVYqxbL1RtnNo94kiy3eNH88AKMbwl/sb5/1qpxP4CCLXhM7oRfBlV
         cKlg==
X-Forwarded-Encrypted: i=1; AL+hErFX1iX/WBMW4GBWvE8/68VhHVUUXa5bN2TOlrStHGURv5ZSWF1xCYDsF7aLhE7tX09X9rfqn9dGnUo43IW3oZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpVBhu4YuxepMX770pRw81FYJ1UlW18ydbqYX1tPfh21zGN+3K
	LKk8SJ4A2XCz0+wFS0nwv4Rt/NOQqm1Jg6Y28SJXCZjf2w0zcunPu1ivgBO44sbx5bw=
X-Gm-Gg: AZFdTZfGL8kws4d1TbpLBdPi/qbN5x48D0iOUA+XkzrMZngx3v7b95geg3U1MnkOvqr
	1C1q74iSeeTgq0+jOxSroRdWgRUQMGtMPQWWjpHO6Bk6belWw/YV3wW0ZYYnIx5HqmjEfOjWo2l
	paGQ987Pp6JAHX42CZ4PbnvNdYdjFch6BfM5+jmIj2fDBvB18w7i9PaZGTPtFi5RCP2RpqZOfAf
	dtNRVY6g57lqgUVWm3VzrTR/dCAIh2OypOfe5PqTVB0qEQBsgn4dg7l5s50IqqKf1ROUUfnNeE8
	kjHkIo4iz/wkJU6fdu0y3BV6hi4zPTUsKTK3OVCUdGj+QMk4pUNrsvsqxDgRHWXekYhqlXqvgQI
	UlqYDVy4xFq5b9va6k72KEfpAIIMCqEO7kckXXczH+mVgeau4mXQnS2x8nW9tV/9lj6skbtXNx6
	QDAVvDu7au54lZoG6MFrally4ySkOrCb3IsMLDKRbQtFkNl94I5GX+MIl3D0Z8QHghfjL1baOjX
	VPOMEpvBSXAmIntHFfjPQikgUNDopMInODfmLerCZLVBuXL0B03hFz4Xnnjk7A3QaqDUV0T2xJ7
	TsDGwJoUqGYmPEW2GdznyQipzUzudlzFkmnYP631Fb7PopxQtsteRRiFlso5noIe3iyQ7VwUsMt
	HtSxrEnyhs7ikWZzUsgH5N2TvPsnie1A1i+gHQIrwgt9+EYbaOZepeNG5P2hn2866PAf+KWvTTB
	2k5YuAUMM=
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr18119705e9.15.1797923621009;
        Mon, 21 Dec 2026 23:13:41 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm3198762a91.2.2026.12.21.23.13.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 23:13:40 -0800 (PST)
Message-ID: <92cc6929-1603-4935-8776-2a241a1a4ef1@clyso.com>
Date: Tue, 22 Dec 2026 08:13:33 +0100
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
Subject: Re: [PATCH v2 00/30] libceph: EC direct reads, pool migration and EC
 pools over zones
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks for v2.  I tested this series on top of the ceph-client testing
branch, against a cluster built from ceph main.  12/30 has a problem: a
watch doesn't follow a pool migration any more.  I replied there with
the details and a fix.

The other patches look good to me.  For all of them except 12/30,
please add:

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>


Thanks,
Xiubo
