Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699089;
	b=w9Lu4Tpn0aFddq4NU++n2ge/Him1ljbadKzAIw8bFONZOuLF+ChVthydGgQcAgYvHcxw
	 BOdjHi2hJUZKZqtb9dQYce8biEi68BPITLZPOma5749sLPioY5Zp9RNOADUm432i7tGF6
	 gjeOl3n8429yeSueRfJAe0GX+CksewVHSXxgSXKw8beyPkUJqd7x/O8QBmMAM7g3WS0KC
	 to8oMWlUN+31FlIQDkkr4pRqM/bnRZhT0KEgSSIRByJRDJKMwpavGxwxzrg3siVdpRh9+
	 OMJAxDXGi7YLZhgb4bf5gAK4y/V2/2d3AgN/TggYh2MbXwrpZoDEQroitWRPlQqfUKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pzGIGk6v+DAjSfNyOM96sMEo79aikhnLSYnTsghnJ1A=;
	b=JPbepu/JXpW/gMnqqwT9AmOnd1pOs/Rf0K5v3Bk5i2VP0qGggA2SHx6xABIg8mm+Jkkz
	 wOBw/GFG5d8VAAmyKI19lL69OL0fOWpATzkBaQJ7EGHczqytVMIhEfVcW4cE5K+oDrbNa
	 TzX7VieyKhN0uNUzBiqWtsi5zzdK+gDCUPLHRp8pLojUtOTNDBcixoughWaR+ZNxoTp3E
	 7slYRXlFshnCPVPImPNd3GQ6wXl/fvINLd/M5Ed3fgBeURHLLxVOk2g/egATbHKwjjZaK
	 4w4wMupL4dVhEwUVNhPMbE/ypRh+4KInXFEJ7liWLPMOHv2JjWGdM59gqcvIL+7TOnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rp5dkRxg;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166FF606A684
	for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 06:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166FF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rp5dkRxg
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso5234743a91.2
        for <linux-hardening@vger.kernel.org>; Wed, 30 Dec 2026 22:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798699088; x=1799303888; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pzGIGk6v+DAjSfNyOM96sMEo79aikhnLSYnTsghnJ1A=;
        b=Rp5dkRxgLsyb1rfRPyCvDDpbU3DPGY+Qdrb2mybprX4lqC1Y2iAz7B6VOvmZQKo4/F
         AbuCp9n8cyaGJnlIfIrEX14axp77lBbVaozxhbR2yyFeHhARTjHcSMaBG/bCKolggB/V
         4UxJzXjBDbVecqs4N7UtuXg5b/5FRgTqPZDHQhuH3Gn/cUgDSSoAz8joigDFtbEBQiOC
         w39inEzYYj30Rzf4zJnMPvENon2faJxYFZOQTmSvoVoNtRvWBmfupJ3dl77I54lcDb+t
         F6uk8Blklkm+IIzE3wjcOfukDH6P7n/R/EcAjlWtuSpduLg51M5mZB2qFH/oTc2TuOQq
         18ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798699088; x=1799303888;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzGIGk6v+DAjSfNyOM96sMEo79aikhnLSYnTsghnJ1A=;
        b=ff1i9mfv9Xb9PZpT5AO5aCNBpFhwRDtvuwF1qx70BCm83fimBf9/QwtTp7PkPiAgks
         qs0BZdxPYfBtskc27sCruUDjQvDIncqPIo6TuMdHUwTBA7Kldr6d7ejyrE6S83KqcH9I
         4Kkc3cSofRRDiI/VYlX3fiEAbBJdlaFoZa+/o/2auTun4RVRTh3T1hFv7wGotcDIGf5g
         G0kB7hB/xT6A79hC/0smPOkKvgwhj91ZVjdWvpjv9bWcM7/VQfx9dtTpsafDfjG5z9V+
         exVgW5Lbw0l7TSD8ovpUZ+WWY+pvghfW+SKWCiLjKJD9+8jAENWttOKUsLq1HuSe119v
         4ilQ==
X-Forwarded-Encrypted: i=1; AL+hErHFxuBDLmmW9iiwVuX3xp3evy8BjD5r0zoC8VlpD3V3so7CoDMbtOLviTdJXwAYsB+R57gZeBuSJhsQ6Dboi5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeGqgrS6unrdlxdmNoFilFRseHiZxCtbALHbMGhz5h3iEGVuK3
	LvbQT8LPUDR9nJ+jevO9YcPZtNoUL4/p3dQLs+rafNx9d904HxlxFgp7HTbNGZxN7YJB8A1X0t0
	amnaTMgfhfL8T+QIixwR+33RgN7xdHE9VuA==
X-Received: from pjqz15.prod.google.com ([2002:a17:90a:b10f:b0:3bc:561e:11d7])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:10c8:b0:3bb:d322:7bd6 with SMTP id 98e67ed59e1d1-3bbd3228496mr13078952a91.48.1798699088156;
 Wed, 30 Dec 2026 22:38:08 -0800 (PST)
Date: Thu, 31 Dec 2026 06:38:07 +0000
In-Reply-To: <20261229112426.76726-1-kaihengf@nvidia.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229112426.76726-1-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231063807.3712394-1-rathodpriyank@google.com>
Subject: Re: [PATCH v4 0/4] ACPI: APEI: GHES: Fix CPER bounds checks and add
 NVIDIA Vera decoding
From: Priyank Rathod <rathodpriyank@google.com>
To: Kai-Heng Feng <kaihengf@nvidia.com>, rafael@kernel.org, xueshuai@linux.alibaba.com
Cc: linux-acpi@vger.kernel.org, tony.luck@intel.com, bp@alien8.de, 
	guohanjun@huawei.com, mchehab@kernel.org, lenb@kernel.org, kees@kernel.org, 
	gustavoars@kernel.org, linux-hardening@vger.kernel.org, 
	ashok.raj@oss.qualcomm.com, Matt Ochs <mochs@nvidia.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Kai-Heng,

I went through v4 and the two generic bounds checks in patches 1 and 2
cleanly close the double-read length shift and short trailing section
header gaps. Keeping the Grace/Vera decoders private to ghes-nvidia.c and
rate-limiting malformed and low-severity sections by section severity
also makes sense.

For the series:
Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
