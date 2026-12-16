Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416623;
	b=Q+tEISeSIFyvUbZm/k+MrI/lEO1OcndiJE7SHdSONTPYKfSpCuib0lsSxra61QqMsiCC
	 DXIPqgbZUesSES1ivEqLNig4/eXR99v+9MLnyJkyEtREM5FOtr/rYm8nWz4g5LV2+hgMc
	 XoWnvLCOS3jw/i1H7SPZBCqBoTXCYqberBiLb+1jfEnuy6BdwiRiKNCdpCmahjZWxWqHU
	 CNqPc5lZmrnnLG+5TQuuRlg0jFDGNAK0gtzej/Iz4nI1LHzZmLW4hksiz7dGCCXTJoTni
	 VpSA7iOp/+SHQaMXzlK6WwTbCczq67Vd6z1YhokUHn6nTRnVAGYW6ekRf5kMM1Hzgfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OiF9Yz4NR4BDi1picQLIVTFfCaOx720qKPMh4/BxCLk=;
	b=DkyArZu2IPJjmdHyHundYRA7jNizu6O5dNmoYB13kAHvNJKzMDyNzqSirOQlGWG6gbnh
	 eEStNth+bQcudm+bfOmOHl5G5rtzigXbsmWCq+2IWwcld89auRiaP3eOQmMOhcDeeBywg
	 j9zfrecLDX//XklkoPcKapSJEp0iDmqG14UkwvUzadv/CasHeZkgj0qn7ctREZkEdA3Iv
	 NvxSU13lmNw1Mh6KU2euMromIJWUm0Rc1R+wyAtEqLARlmCli7c98xQhFOmwAYU22tkjc
	 weqcXpA3gPxovxvhNXZgswDFWEQNRIYBHOCTga0y7ppQO8FoKh0x9pz6ZIo8B/65PjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aKRa2g0b;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71805606A338
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 10:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71805606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aKRa2g0b
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-544019b1831so30503861cf.0
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 02:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416621; x=1798021421; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OiF9Yz4NR4BDi1picQLIVTFfCaOx720qKPMh4/BxCLk=;
        b=aKRa2g0bfha5sTT86U4UEvBeHKTgqz3ixOl0KAu51eC2ZbPEU1/rnqVBlr5GK1O9n0
         upZIE+xrs+9cmBXwb6tY69Y+EEmnlpukNwZxmFQsNowfxg5UIquxcC+pF9/7hrbxI1Bc
         9Sgwd0vtC2meqaeaWNk8pBuhaGJyo3KRmHN8GeTGbIh3e+Fi0cUZWbmU/CkIiMqWB/xs
         9j5k+Y1VFsXFGRj6tiwzRoS9/V8DVDEAOb402y7kwzZiZmLWCvP8ZlWGOU1aZVQjvI1n
         7rVgo1dsn5fsdRJtqyS+Jl+vKjHVNRBIhOujQAR8tKiPQRADP3Be8vfnQBhgsQeKfU4s
         ydXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416621; x=1798021421;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OiF9Yz4NR4BDi1picQLIVTFfCaOx720qKPMh4/BxCLk=;
        b=olQ0UKQgKSOyfdjw8DDY3GM7fPsuS+n8KRu1J7on39vJpGFfseu/WCxadfODoM1Cm9
         XGMhNac75ER1ReBgrM/61Hip3P9E7jwm+/iS/AWD5j/epiTZ4t6ZwmnL3ds0ogOsBjLK
         SYQgIuGo9wE+v0LWQdMIbKCSkJZNyZ54C7wzI8xDWmRyDmRlrDzLazxuUNp1Tz5WMovX
         ItBL7Rmm4pkfUP5bJTAAH7P2He7FLbMnQSu3wK2BdGu/N854pEToL7EyIyQIF8GQb8gw
         /oL1Q5u0MhD4NuP39NHzCK1++Hwk8VxUTZhNqUt3cGtZJuWix4T5hDBQDgd2OHW/AYnA
         5lgA==
X-Forwarded-Encrypted: i=1; AL+hErFcxC5Mmy7LHpNwi/4LUlrjtV9zp9/LnvBLnHZA1wVGADZH1XQGYt7a47L+u3YpTsAawS3vGxeno8n8Cqja1zI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxEX0kN8snQlAw6Ksp62LK/YqArL1OirRi4n38P3z/zu5x7Abu
	YnsO0Mi1WSwhpQKR7VNkxg/7VSz6F0pnf8S9o/FfxEXT6EMcYqNuNi9lTIoooRBXG0OcLBpHpGc
	BlA==
X-Received: from qvbdu8.prod.google.com ([2002:a05:6214:9a8:b0:924:28cf:e289])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:251a:b0:560:2bdb:187
 with SMTP id d75a77b69052e-5603dde1a34mr34347531cf.41.1797416621195; Wed, 16
 Dec 2026 02:23:41 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:20 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-4-stani@google.com>
Subject: [PATCH iwl-next v2 03/14] idpf: make the mailbox workqueue visible in sysfs
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Daniel Zahka <daniel.zahka@gmail.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add WQ_SYSFS to the mailbox workqueue: the workqueue attributes are then
exported in /sys/devices/virtual/workqueue/, e.g. to inspect or change
the CPU mask and the nice level of the mailbox workqueue while debugging
mailbox latency. This is one of those cases where, when the need arises,
we wish we had that flag enabled, see https://lwn.net/Articles/967016/.
The PSP workqueue added later in this series sets it too.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index c855572c5315..566d5804c8c1 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -319,7 +319,8 @@ static int idpf_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		goto err_serv_wq_alloc;
 	}
 
-	adapter->mbx_wq = alloc_workqueue("%s-%s-mbx", WQ_UNBOUND | WQ_HIGHPRI,
+	adapter->mbx_wq = alloc_workqueue("%s-%s-mbx",
+					  WQ_UNBOUND | WQ_HIGHPRI | WQ_SYSFS,
 					  0, dev_driver_string(dev),
 					  dev_name(dev));
 	if (!adapter->mbx_wq) {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

