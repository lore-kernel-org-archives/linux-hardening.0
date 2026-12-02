Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192126;
	b=uCwke1CrU02A+E1YT1HksD1maYQmQdLiHxkLiopJeCSRIwTS3p1RVzUZ6hGLCF3FxTFY
	 eaFQ+uRDkfMAA8oeCoBdeEpaSjwdlVDruc6MApflaSb78MGFADgNRZXLNVRap14AJbyAc
	 blcQH6zUDXQJv8V8ELGrziXuoIIMlVW0BkL0gqohr1mIWPzhvk99gA7Ech7YMzewKylYF
	 regWp2QuxWP+7IjQUiulhDtvf4XFtXDoYST2SwJdilZ4kDHLIQaQ/HMLasWsGdrexQNDh
	 4pjGwhPnGV5S6zgaHy+VS3ETfRJoKj9n6JK4ccjtw6ibkPnWkbBSG66kobaP/doxqhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UNOCd8iNvzrHLl5ZAdKS6Mb8n5GNh9vWhXxQ5p0rqqU=;
	b=OqFU+Tef2KauG2MJEBgA2miVyeJrpFs8f4cmjaRjpdVbOGipq6zoOXGir9f0ZcPhWOkA
	 9SGWH4pxfZYN8ug0usOkNtZsp0eyShhTappiPtvdJh5XLoTT1h9Kfcpb0ltPjxkqx6Cay
	 mfHfDOEmz7lXBPHlCtZaOQyUetCt5rq0OBpaTieWX0xhG0yZujtHN65r0fpbK+Ia/JPRu
	 Sviuhk2R/IP47rXP4ysctOmxgLcExuyBBsMcr0i55bJek0n5dfZyhQbdNW+XOSxtcPqIz
	 Ai4bghSKzMCnwHrHEuVluq4TktNIDrSH+za00mMLH0lQnvG3E24Cwd5+fm4j0oRtL3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsIaGzYd;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D934B606A325
	for <linux-hardening@vger.kernel.org>; Wed,  2 Dec 2026 06:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D934B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsIaGzYd
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2082180c88.0
        for <linux-hardening@vger.kernel.org>; Tue, 01 Dec 2026 22:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192125; x=1796796925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNOCd8iNvzrHLl5ZAdKS6Mb8n5GNh9vWhXxQ5p0rqqU=;
        b=RsIaGzYdKtbkNgx6+EPVYj824BHhwnJu3+bKj4MeGuEQY/rhL0tCBgvvz/0S9j50q5
         Wh4fa+n+jYv4Aw8EQUsfZQf3l6mpoP8nDXjzoq+eHIaZmyhVRG0jt2DvH96Th6ZJ8p3p
         VUPEJkyzasew1cYdQWPpX9QnE8x+UJjuA1iF1f9ROAT6KOYK1XlAw+E7QvhoDaUjcFnU
         Yqm98+DTRDI9qPhciwaUEVq/4WemhnNu1omnKfAL24BYdp2uEwqlNhVXMeKVuUFp8OA4
         KCL0BF5WBPMA9Hu/fy92ipIFSi8ZoJP0dcrsfk7GTF10hYZLUsK+Bq5nX2KQQHj4331T
         1llw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192125; x=1796796925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNOCd8iNvzrHLl5ZAdKS6Mb8n5GNh9vWhXxQ5p0rqqU=;
        b=FLG9VgmTnNTwgCZ/k+WCRWf/hLYC+aSnDByezPBRA9QZrFM1mz70zotXwHX/5iPoOJ
         PJQBRFBFmK7ZeE2FKxy4bCY7uNcqc/FEv4oiJixsH/l7Rj/LYcHWWBt9bZfW6++RLYH0
         5AJdjf5C6UwpNLNW0JOJ9ThF1rLjU5foznq45CefTfJLRqt0h0IuiQgk5ZDemVd4Qf++
         9ufX+b9rWbyuYMSL3x/zbsm7UM4rEdiVVZuAtAaSddjV96+GtM2PrGjsZSzOVKKnHavr
         0FIPDvONVSL2KbL6zXmYaniXpTrrLPUYd9m3ub004emh+FG1lqyL9+4R98n0goRFY/fI
         6B8A==
X-Forwarded-Encrypted: i=1; AL+hErGwbEEr0mYKd4LNHy5eiPituvRQ5O7UPuTMFYzhRBViFNAHU1vuyytfxqVEdq/q4UJPQUCMkXWJVk2MdYYYjpI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yxGA2sJm439tBFpAI6leCMdUS/sSi33pWziuE9Y6/xRs0WJux
	fQ1+A5XkA3yYZffsZomCSArY8mYTjQdoA0rnyhTkb3hOEvwZBpzlM79n
X-Gm-Gg: AZFdTZe41yRA+YG1x3B9T+kW9QIQ0g0ufC3ZDjlh2EhTPaM8/HxtiHSxYAu463oQs5O
	Kl6NGWjwGYiB4Mwa/AtVCy+ab21Y+w40/jy90X7m6+9Be7xFUTsTbgI79Wd08qbATBedgGGE9EY
	r9mvv6t5+RubYXI+HcXrJvprNC1bX2RFb4fAW8Ye1abeh0wHZ353TVag6DwlpTf/TcVk/2vDr3j
	u7atB/PZS7YsptDVuwnqYu/H0d/P5EVF90qLqXeCJQJJPp97et1AlCz9BipDwinYTGIxTQVTnZe
	kqpkYjn2frpeZTv1U/F9Zlpedi50H3EipHqJ6gd+xEIafMpivjPlB8IlUYxDDGNLHoe8HeL3bNd
	OzNsMEPyJIAuVw6gP+Qe0vSxdlZJNbBdB5l1R+ZAjjbAd/G72gb/pr2fbZT1P85Hhr/nAfokGmm
	5JFMkUtKdWaZhm7yK05VSaXJyxkXSmgJdVD9gR4LGqLf5sGXKw7xkbc3DbTq0AF8t1tyJlbzpwh
	2uv390e17rBVZYbGWV7ZlPVLD9iijXWEhI1OqEeWzDRdJvoOX5ewtTKSs6t23WMTF1oyybnsHU+
	WdgNZ8I0isbG1DmMHG2JNBhlJMPchqwBtmLO9m+g
X-Received: by 2002:a05:7022:3f0d:b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b5568f03b6mr41492952c88.31.1796192124800;
        Tue, 01 Dec 2026 22:15:24 -0800 (PST)
Received: from localhost.localdomain ([204.13.155.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm93006059c88.10.2026.12.01.22.15.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 22:15:24 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Chris Li <chrisl@kernel.org>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v5 00/19] mm/swap: introduce priority queues for swap device allocation
Date: Wed,  2 Dec 2026 14:14:54 +0800
Message-ID: <20261202061502.89284-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CACePvbUV+EDwwmjeER3AHrr=CgdFiGd-hRyqNqKr-MUp4VR5Uw@mail.gmail.com>
References: <cover.1795439990.git.lianux.mm@gmail.com> <CACePvbUV+EDwwmjeER3AHrr=CgdFiGd-hRyqNqKr-MUp4VR5Uw@mail.gmail.com>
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

On Mon, 30 Nov 2026 08:50:32 -0800 Chris Li <chrisl@kernel.org> wrote:

> 1. Replace the two-level structure with a single, statically
> allocated, priority-sorted array of swap devices.

Thanks, Chris. I really like the idea of a flat, priority-sorted array
with per-CPU rotation. I'll implement that in v6 and work in your other
suggestions as well.

Lian
