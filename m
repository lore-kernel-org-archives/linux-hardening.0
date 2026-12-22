Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974671;
	b=YENZBYTGd5wgT2D8F4nyBjZJ38gb6SVubfgQMw9CmboBJ2+cpWRvia25K8jzqTA3fmNm
	 2MV9GMyaTYKj/wDUPDz1hmXR9/uqRTaf5+Y9Bd3fO7iZCFdep/5JUVncWyKLhVsMfM5AN
	 riQe79VmuCyscDZhqowx0JLxO+4rBPW9Nqf8dU2MMFItjvViKNB4oNHMRBq328Q2SF0H5
	 sLZH6YzCLv2CTR2FaxaxGCMLO7ST39w83DySUOHvrHqdtc97WeRjxHafCXkO/4SyOvg9C
	 gZrnxAARAEv78TfPfMU4I1IPF7wTDnxYwWSfsTFkdd/n+OGzScNbffQaWGME9VF8oug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
	b=E4N/beqaDXYEZS6JzPBYevbld4zwbUqQPNHVetEJGCcm70VxtL+QSKdQWGWWWbj4esr9
	 80JsjDX3VTcuPIzy7S0xJTaZtwuoD11EoTe0nkRBn2DZV/uw1Fl7P+5JybjfENpMcfAPD
	 Ydfez+zuyzBH5oorD5PLoWtq+O2JFUOMYt+BhKuq/ug+Xc6I+527ttXwKMT/xgBHxw7db
	 ywiYvPoNz9hPHJKTAz/TsPyV47vs8M8VebNSTBxuqkQ2qkgT8WMrAYVWm7oqLjCpquiVN
	 FHVnDhJQTIZhdbt6nbxxZNoQtambW4NBW9jAbMF1A/WwP2mtLvozHAOHKFGW49W0/Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gbo6uiBC;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000B1606A333
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 21:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 000B1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gbo6uiBC
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94b0803169eso108070085a.3
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 13:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974670; x=1798579470; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
        b=Gbo6uiBCPMfGTeit4qf+AftX5iGtoJcGtqJTfyn73oTe3MQ+VccVEoPD/T/oFhmxPd
         YDaP4Y7MUvxbFenBVIUh12ZmWDh9h7kYZat3j5c5dq5QQU97GTKBYdxsNB+Y8bWrBmB5
         AjpappowgtqLCESqJeRmHTwLePTXba1WYSNwtVTbOHBy3UvigtaIJLDL4t8VrtZR/Cb0
         Xslqx85ECMtOvcXDqr4yZfa12OxtZBMhyGhJtfun33lATSmHST/4vawX46VUljP9PU4b
         wJ8Gc9aCpEyDdCzc/REx+/aAh12DCAuHqO0qj8TAn75Og3FDyB7ZToRcvB9NxZeDdU3k
         TmGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974670; x=1798579470;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
        b=Lhxv3KW4nVC+//RbeTbzKYFm665qSjmQP4rgYfQV3tga6T2duBbZFJ7h7JED9ShlAp
         GRwdo7t3Vc6ek7QdRf9gi3P69dRkwpHLiJvGuspVfr6n6MGavyKqegR5TF8iQraYoSqm
         iNO81EtD0HqfpapU/WpaULr3Wc7I4dt/wAKTpshMKjCJiZR0/GQ94S6zBOZWu1UIRrIj
         oT9qJLk0AGmnP2yZn8d7cz6yc0rI5vCVXWLpH374jiSe8yXnRGXnXPP4sW7NtgBxiS96
         95sLN/iJqpfcgaMusk4VJSCpVA6q2mexiWslPvJAgLpFH//T5ncZLEISPniE6Q6cwSUV
         LHbQ==
X-Forwarded-Encrypted: i=1; AL+hErHS2QESReaWAVx6aAqnAVGorvuGeo3NdI7MBFf2KecVR81mffwNm0xWtJg6AeLJ81otp6bxNVaqvGyF7DNp/cQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3qmHXLLrQnUeSXbt4oz3apzgF+egvsy/spBsYVPjBXFDT+y+Y
	Oq+fNiUC3ExOhw36PdY7v1fMAgtzGDqtKpwKW/9KPno87VNTT7JK/QwT
X-Gm-Gg: AZFdTZd1SDwa+Bzp3uBd7yNHOUtHs6+XnAxVIDtb+O2ZGtbi8Ah501cGfT30bkpzgX2
	v7hmFYm6GjY3ElyYGjryIPYfMVLUxgu39eK3Cn0/USo1s8dbO6tCQ5ydnaR+/0bcXt095B2mLKw
	pzK/4nYjUqwG5Vt+7bJ18UQ67KVK5UbWl9eRwcBYJ21etBZzW/EAIjTGTK1+ngokmqCtVerOMqT
	OJN6A9LP5Ul2DTfS3YBy5rVOkTHjxnszcAtynNBnhhWy2NPeZhj21dYONVcELXBBrRhx96iFfGl
	A0hSx6OV/hTvK1UezbdpqJHn944VGCQ01gaXinXipA0tzw+eOwEhaBQnI/sjdnJGhB7M8S9rj6h
	ov1CNNJEKle2EA4VwYq5Q/lYqeoTRDy9Q8DdBs8DLqLRXjCU+VGZ6qptzoAC5U6PSN0+VIbEuqx
	ofYDuqBWevIbNYk6UvqTkIBwy/PBlBJJFJKoL0VOyXjRXKDThWbB1xOuP2HGAc7DgiZVuH3xqYI
	bt+t2r/pigJ2qwnLk+UHaSqBNO0TIIYd2Fvd5pNwNg+56U5Q+lFj4Kvipax6VCLFLKyNts85pbT
	F2G2RN4znM/WLLWxSdm6i3KDGN+aFMzOEdKX
X-Received: by 2002:a05:620a:3726:b0:953:f9bd:d7e3 with SMTP id af79cd13be357-9562b83ebbamr650887285a.40.1797974670011;
        Tue, 22 Dec 2026 13:24:30 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm888907385a.20.2026.12.22.13.24.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:24:29 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:24:28 -0500
Message-Id: <DNRKTRZCAZW6.2YZDHOICBTBQA@gmail.com>
Subject: Re: [PATCH iwl-next v2 14/14] idpf: psp: add psp tx key
 registration
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-15-stani@google.com>
In-Reply-To: <20261216102331.1525250-15-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add idpf_psp_queue_insert(), which queues a TX key for insertion:
> - The key reserves a SADB entry, released if the insertion fails, or
>   once its SA index was deleted. An SA index that couldn't be deleted
>   keeps its SADB entry, as does the SA index of a late insertion reply
>   until it is deleted.
> - New TX keys are refused with -ENOSPC once the SADB or the insert
>   queue (IDPF_PSP_INS_QUEUE_MAX keys) is full. The RX SPI allocation
>   isn't refused then: an RX rekey needs no SADB entry.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 55 +++++++++++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  2 +
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  4 ++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   |  4 ++
>  4 files changed, 65 insertions(+)
>
