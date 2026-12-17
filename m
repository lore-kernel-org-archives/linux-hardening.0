Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527500;
	b=BNQL5qWc9320/huYHo1QjPSsPikQmtZF/faQ+JBYue129NZTZc64Rs0yzFbEhMMVx7n3
	 2OFSDTMqpSe06d6+hAxcE2PNRGb7MvNGJR4+L/gRIoIt0iRMzngL7LHnkHKclteWx6ubE
	 DH/Pai3yx8qqhod4UM9MS3EsdbOZL7oZ7RMkoRQhpf7CoRnzXe2uPsqjBS/qQxDTZNJ83
	 eLbVNUAfwXI/ObLQuF79kuID1HeVE3DMkA71b60pwkBuAYkX2rPy/v1gH9tQ3t5hr5l30
	 67wGOreQsQhR4FIhEAag0pQt1IEe+671GK/gBgU08Z2TX7DZSL4akI2uKf40//ciyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=35qXbmEf6RDm8Brxx+9LrjQUcsp0iIFA/uK7xY7EgC8=;
	b=4MaqyO1Iz9SJ024jtfGZaS8Tj1cXrtnZpUr+67wrmWvQQSsBQ9EuKcdr4r5RoTv7gtj6
	 sgzPLKSMfQNIdoLvrhccZHup+uld38riShbZekCvRTDZs4dMCbsToirTfy3b4ASQh9gJz
	 jLL8C43iCU+iPZwnHzAelIP8nFBu3SvLHEvC1w+vssToUUNQ4whgFEURY2eb0aXBgyqnX
	 dA8/66Dw7EE+2hfhvAPkCRsdcO1IfNq8b4jxvsmaTH1VbqCsWalTaKHth+KyAIYViUTHi
	 4Wt7FHuA7rvL6ORp8E9qB3vuy3u2KNX6zwTlb7eqR9DrRGDhV/WVd+wyxQM4b2b+ZEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qC3VjMP;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110A960A3807
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 17:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110A960A3807
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qC3VjMP
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa5103so580123f8f.2
        for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 09:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527498; x=1798132298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=35qXbmEf6RDm8Brxx+9LrjQUcsp0iIFA/uK7xY7EgC8=;
        b=0qC3VjMPRZA1kvoJT2tl1OXwHBR67/BGDrBz042U+xeCZbHZTldBH1zA6XLnffHO7x
         55lTlA/4NMyjCuQf1xKb0yExsUb4mSl2DJFlsvMYJINffoiUDjdFoZufhGwoOTMxU8ak
         W/XkS/Wi8zqWwTtIctuZLzGJxq6gFJpOy4sNm83p4KsR+bgycxbcgqGGuBGzUozXeD8R
         u1R0QvuLXVFfG0iIj7SpyHB6vvdgZ5GegjheL/OpE/sRIaZ9AXfKxvHhSK59ei6/uFCU
         1OpBgIJ7ybuDrqdMyah8/pdtwAR7tHOKlPAkfrFWQE4p6p/jdRrKRdhz7b/0d1ADYtZQ
         0hYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527498; x=1798132298;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35qXbmEf6RDm8Brxx+9LrjQUcsp0iIFA/uK7xY7EgC8=;
        b=PvVeEyimtibKBjJKDZkxG1XHeRz+jSckkJ+hkUEJduUUS/YnAH8Fxw5r7Be9pi6sWY
         MxaD/8rt22Oo+HTgbQghDG7LuyT8IGXTeE5yjtrhFSSv2cwfj28LhTb6hKoG5oviRPsX
         vylDwUhGo9OvSe4Jl6Hsi0GgGafYc3gOyEAYzPTxzy7k82tLK4dLvO2NtX758is3K5wg
         OtOga/cb4j+9fmWSbf4djCFbaNOKDh93S7Fm49UU9lepxrwSs6DyZV49hZdletm2Hn5s
         hV5HHRbXlXaeoD5cehb0XFrYmfcHg7Xo6/AUfcAGp0+eOmNx2Ac34icSxxCOtHIsQX/Z
         Lsmg==
X-Forwarded-Encrypted: i=1; AL+hErEKN/Nkz0MbKCCxkzgAj/VsPJnB/eY6SYpMoARiR+BgzSQYfkSWY7ZA4UX9owF4ReToSnBrzfJ+el4jgyAdA7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPv6oH3DLlo8mgFGonqZT+DQ+OnmsM+aT1iJ64mu/9N/ciTAuP
	Pd0Qcqp8i5CVlBQmN/4IKRST0G8/hhaX+1jZYzm1V82j2tai6HRnk9z+uxEezYt1
X-Gm-Gg: AZFdTZdvzbkbUpKomtcgEJNDvtuu5C6VpH82fSvpIcBE6nMa/zFjBQ/QpCM8Uuj0+Zu
	Fj/oDrpOnZdMv2kx685+wAt34MbV0ppckspMj7ehNP2YRSm/mAzZ/OFBdBA8OESKACXGQrEJMN8
	4XY/5cWhDxrtmuQEiMdmmIzfgOAYuM7JoBo6ZzcE4FMQiO3qbbGyVNXMaO8A2JUVJ0XLEsb36vP
	1oak7WnNjjG+2LioAcIOnuuk113XawS859t+YtMeUT6qBZy3M/CMlPvbZQgftwaLFnWXEhJEB6r
	f1TlqpMBGw1062M9VJhgNEq6n9tL/Dwf5B0cBui/1vM2lp5i0LCW6NswUCjHlWZ4pJdMkBFCMnO
	XZwfqunlip6ps5ckDshU6O3ck5YkUPl0zZcHEFFcDJF+spBvTzAR/dopA11bq6Z8IxYK8H4kFx5
	EJd61bhs2OifaUTxHp62VwiANpJTm/Ul5nCmDwrA28QaaPDqi7qGgMlBIj3/Qj8TtZa40tOjB6D
	JACkO3h+EylVOJI1t7k5oc9OsCLLwje39IxU3FKVn4Kf3ces5efYYQGDLngVn9lniDQRzaKd2tL
	kaKEBcOcd7uav98epCOutblqldxe7XeknKjYvoaRbDvI9CaOjLqCyV9pHMJ4flW+lp6zwhvStXA
	PkUHg4+RgKmr4WaC+
X-Received: by 2002:a05:6000:2012:b0:4b3:e605:1654 with SMTP id ffacd0b85a97d-4ec1da7efdbmr4457543f8f.52.1797527498211;
        Thu, 17 Dec 2026 09:11:38 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm2896567f8f.50.2026.12.17.09.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:37 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next 0/3] net: Typed access to linear skb data
Date: Thu, 17 Dec 2026 17:11:11 +0000
Message-ID: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A packet can have enough bytes for a header while only part of that
header is directly accessible through skb->data. Kees Cook suggested
tying that check to the type of the header in KSPP #140 [1].

This series proposes one accessor for callers that can reject a split
header. It uses skb_pointer_if_linear() without pulling data, allocating
storage or invalidating existing pointers. The call follows the same
convention as kmalloc_obj(*ptr).

	const struct nci_core_reset_ntf *ntf;

	ntf = skb_peek_data(skb, *ntf);
	if (!ntf)
		return -EINVAL;

The four NFC conversions keep their existing error paths. Callers that
need to handle split headers can continue to use skb_header_pointer()
or pskb_may_pull(). No change to skb_pull_data() is needed here.

Is the typed wrapper useful to netdev and NFC maintainers, or would
you prefer to see skb_pointer_if_linear(skb, 0, sizeof(*ntf)) at each
call site?

On x86-64 User-Mode Linux with GCC 16.2, the .text section of ntf.o
was 5031 bytes before the conversion, 5063 bytes with open-coded
skb_headlen() checks and 5111 bytes with skb_peek_data(). The latter
also checks the returned pointer for NULL. These are code sizes only.

All 32 net_core KUnit tests and all eight virtual NCI selftests passed
under User-Mode Linux. The affected objects built with W=1 under
x86-64 allyesconfig and allmodconfig. No physical NFC device was used.

I asked OpenAI Codex to implement the KSPP proposal using
skb_pointer_if_linear(), convert one subsystem and cover the
boundaries with KUnit. It drafted the code, tests, changelogs and
cover letter, and ran the checks above.

[1] https://github.com/KSPP/linux/issues/140

Christian Sagstetter (3):
  net: skbuff: Add skb_peek_data() for typed access to linear data
  net: test: Check skb_peek_data() at the linear data boundary
  NFC: nci: Use skb_peek_data() for notification headers

 include/linux/skbuff.h | 15 +++++++++++++++
 net/core/net_test.c    | 32 ++++++++++++++++++++++++++++++++
 net/nfc/nci/ntf.c      | 20 ++++++++------------
 3 files changed, 55 insertions(+), 12 deletions(-)


base-commit: 06497eda6e95608178ea0fa6a64214e4936ebee2
