Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974636;
	b=5IY4vWK6o8dSowPGarlx+KD4F7Pz3UIc7LIC5tJFTgySc+sPI+ydLaQ8ME8FIRjFdgcg
	 00jGguhMfk9+bH+MuP1YLynXnWh7Z4le2kDfWoQhPHsPUu4XbBYtFIqn3Q/F+V+HXCWKv
	 8Idxlcy5bWKuf4NWMio0ekwEPTZ6DuK5Nbfz8EJWH5YZPX+k9ZW5MUuemw1oOgEk5ct3l
	 ue9C1LThZV+J2ryod6b8wjroSTbsm88orktjO0UmLVUIGJjVLqvPip91Yj+bL7VRPGeJc
	 u19IUKUYrw46Rxnn6kmGzMhd96iicnpdXlwcTH0cnxMdARuCpOJ1qT7YQb1QTIlCr3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
	b=y6A4fYjvl4qOeIvJFR93u4EwBwepbRSZVZzoOyWlkNIvLRmzQB7EwBJdlBitJORDrQSO
	 z666xSVxVOjhTcxupOMPV5OaBT9McY/GDsgPsAwriHzpVcOtDC0JiG1LOiGLRO7lU8etY
	 7sQzRQ775q/gIxE07yoZXzJ6CcJXeYv4ud6CH8LDNPvPhpN650hNgO77iEKBlzurR28IQ
	 MDnJlhVzvuvesgUB3T/ubNsCh90rJC/JhmS2i5sjO9lvFvXsxmOJbon2+KAIud6jfZC4f
	 PhjuR9tr38AavehMEq/hftEKAn1Osk7aSi47meRKLZYpFWA94G/PfdDMa8n5U4O1zYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEMgwFsG;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876C3606A333
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 21:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876C3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEMgwFsG
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-560203069c7so11259991cf.1
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 13:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974634; x=1798579434; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
        b=hEMgwFsG4XpcBzwZWrn5zXxxDKNSItOGuKccyGulgDSctJyHduaXPxfobZaSM9BxJ7
         c4tF7cmVQx/Vsi2W/9cXC7mtl+lxYBwQNmxg6n7htt9prd5vUtiDEDr30XyG48nHt2jO
         GgHuMuV9Wu+9McYj/S9pDJ6WF4qFZ7ZtEXPmdYY/gpjWUNPwYirb148W9RmGy5+ltbS5
         8ARXagMV/v+RtfYzCgJE5saymhk7bNHhIKf/QPkIvur3luzm5VrGN4zgqfxmYYpl4L07
         qEjGVEmCnHBq9LzXDKjHdhIBYTRP6VqRTzgaNCEXoW6Hm+F333Je+mjsmIhi0I/zb/Cj
         5qNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974634; x=1798579434;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
        b=KE9eRYuzoZNnKZQLkTjtM4SqOZznJNzaVIQ5MZGyKrNz/0V4xRJlB5fmKje6gnYLLQ
         MCuJMTSRlCFKW01Xnwmu9ZRGEB+itgNP14FzBfMOO3Dev+HXysUEj0ZoGcl0d+a/xn1p
         ewv5r/FX1ZczkqQXBwmUDUZKjFcMywGBzcnLg+NNemQroiXowGqMX0pxIKCGcp4rBj0s
         qVFh+jgaNG9ZKLR8/3J2GCkKUaaETyeeq9bVsaqClwVKjBWRpLXHMKKG92YH1wNRgrEg
         O7xzw3I6UE8ccCh8TUJvJugvzAKoAfv07m0RizOtixrvDdTxohzV+jUO02zqN1QmzHZp
         rnng==
X-Forwarded-Encrypted: i=1; AL+hErFWeePeU0XaGLTt3OLTod/N4dFTGNrMjLWCBa6Rowyw2e7DJ9qO2mDws3SawsbIKwFBaMzRTSJR6JLr0g/8GV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX7RY1mgtWvCASTACg4kuHib3Dvg7ezRwpz4an75IOlDtDzCSr
	v/2uJlar9vBfyhtNW03hahDz5hykJU0z7/f+94eU4O9yxOiTy0R0+tl1
X-Gm-Gg: AZFdTZc36H6qdpFGbA/p8pRhz1wwbx39OYl6HWXHcdD5NOFb+qdBzxoZqD8bDpUCIH3
	jxVUwrqn1pVh5UsxwsdIslcVUxN3pDj+H1aWoyO70dZddfxKvN4QCwHPMVeNMQhupOXyU1AbPQh
	EBU3nhpenswuJDJed/uxc64K50FeR5Gix1Z/ahqf3/JouxoyjQ59v65xUtqfI/rpYIWYbhv01SC
	jDyJvVKocUa7k9H0+sIPAFgRFINjPOJR+ot4NGyYY9AojwW0OtZczJ0gcT3HfF7QJ4Dbn6CHoY3
	9QtneqfoPTtllk+Lyn3J4WFYFDssY1/lmAgBMegb92XicNmYC9WMQi7BsPDsDiDntaRHNIUS3zk
	4jw7IyBggcUvsxvhQAD8jPmtVL4qEKY7Foa9urg0pQUb1C/9nnxpdv9EsQ8d2/us8GhlENIUvcw
	GeijeKOe4lJCDN+HEAipoTgcdKLNf4OuZ/wthipILojKSMGNZgWfsBZx17QgvDzGg5oWzY3QfKG
	9XBIxV69dZ3bvF0ZWPPfqskT5ykLp2cT7n13bX9NzVc/kzg7UwovWok6v/RgCRrz5HDC3kIWtbD
	PHKo3EPWoz+BJmYbF5Ai+77g0Z/1Vd/TVi2u
X-Received: by 2002:a05:622a:8d19:b0:560:288f:baca with SMTP id d75a77b69052e-5608f3d4c3cmr47858431cf.8.1797974634491;
        Tue, 22 Dec 2026 13:23:54 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm16296936d6.31.2026.12.22.13.23.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:23:54 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:23:52 -0500
Message-Id: <DNRKTBGM795L.2IUDG625IU1SR@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 13/14] idpf: psp: add support for psp tx key
 insertion
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-14-stani@google.com>
In-Reply-To: <20261216102331.1525250-14-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for inserting TX keys into the SADB:
> - Introduce struct virtchnl2_insert_psp_key and
>   struct virtchnl2_psp_insert_keys_request.
> - Add the insert queue, a list of the TX keys to insert with their SPI
>   and key.
> - Implement idpf_send_insert_psp_keys(), called from the PSP work,
>   which inserts up to IDPF_PSP_INSERT_KEYS_MAX (101) queued TX keys
>   with one asynchronous request. A request that couldn't be sent puts
>   its keys back in the queue, they are sent again after a delay.
> - Implement its response callback idpf_psp_insert_keys_cb(): the CP
>   inserts the keys in request order and stops at the first failure,
>   the keys without a valid SA index in the reply are failed. The
>   callback queues the work again for the next request, so the work
>   doesn't wait for the insertion reply. The deletion request stays
>   synchronous: the next pass of the work waits for its reply. The
>   callback stops the insert request timer under insert_lock, so that it
>   can't stop the timer of the next request.
> - The keys are wiped once the request completed, the request buffer is
>   freed with kfree_sensitive() by idpf_send_mb_msg_kfree().
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    |  16 ++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  12 +-
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 194 ++++++++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |   1 +
>  .../intel/idpf/idpf_psp_virtchnl_def.h        |   4 +
>  include/linux/net/intel/virtchnl2.h           |  35 ++++
>  6 files changed, 261 insertions(+), 1 deletion(-)
