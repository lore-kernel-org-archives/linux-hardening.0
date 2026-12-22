Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973422;
	b=O24rEm1LzKbZs3HHokCjg7P/TMD1NTpabNoJEEU8fOKupqL3I9AM17xAjAz9hzntjThv
	 pt2192fCRimp8PmqZPN7//2hq9jcH/TDbV/PNcTLHKzAbl9PYkAx2UZLbleJhpY1iA0ik
	 q/W9McdSI+IOVyoU/ZdkxP+8zaXKbO52I5aZ1mr/jXGKitRZl9R01+flP0VBdKWISwI2T
	 rlDA5K/gK8wKE9jDNBhmk+djqZnM54CF8eCPf2y+orGuSlc67KtdxUSDJV5ySiATGYW2y
	 gY1NeaROzDKH37vg7Y32mVqB6DW3uabhXWFZixolNohublW9RYIz8QsV34vVpuKDwNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
	b=ZihuZCN48VaL/xJg7ezTBBtQ+4zxbqjIpxqo8dJwAN3jvTA070fhKBDfirk3mbbFt452
	 V57/bvtwOTGadlteBKxTc7QFH+k5Z3Hq0FXTfhfY0iyo3RZ0bIau5yF4H4CbuJ8iXpO1L
	 tCBvUyy6Er/vIlJEo4RcxH65eXYh18GAC87Cz/b+hjoyXPQJEE8fHB4X3mh0OOLBEh0zi
	 gHLpn/p4guqt99XhHFDjz3CXFUfx0slGvJnsXZmb9ttjbHYaaXiflDFqWJWHaTsur1/Bk
	 43aKJp875R3Q9aKnT/ObRvlDzLm6so1Q3L0+VLoFlC2IZsoF8seZFRbdTvMkO4b6AKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iH8VI2WP;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0FF606A337
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 21:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0FF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iH8VI2WP
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55eba406428so13071611cf.0
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 13:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973421; x=1798578221; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
        b=iH8VI2WPTJr1N2he5T97Jqsex1pIfJYxIkvs/7lBQEs7/Cul2fAu7FhoBI6MURWeFy
         sUfldEP978Kz+OMf4oEolOrIfxSHbfT8mHQMKmEHyg+32yf/LwRAuZ8bSnRhMAXVxDgA
         Z5lhv8Do+yuwbgY01yiFsH01Tr5dyzUk28KjPcI3XeTWYzvn31Bjqu5hxw9Nx2Elas1Z
         3ch486XsU2t5aKWXmHDTZHIvK6APP48DsZ3GXxajlM5AzJYYaFLMUMVmXBIOV7RpxrxG
         +ieL46pshKljpNGRv3V1QDU7/8/ZnBmOaFjpEhS5c4PpZnAl4pCLk2vVNGIeYlCJ4DSj
         uMOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973421; x=1798578221;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
        b=BLAWEihymqPPiDGb4xvNuOQmUAbE6IiNjEWIaPQ3JB/YYosqNmNrfXNzPn/ogw52WA
         GROA9Em2jDK/IsDa9NDoG8iLrAqz21eqXtTex277l+ntk3vdFWjz0lgkE3IWFno8r5Ei
         SxWVp6nLAMrUeEEoMx1otusEO2Gg6AqjFENXeDzl2alyrFJYbMQZViTCMI0MhjZpnPaW
         ay3NJ78+jblAXT+BCuMwLEJSLKlBgKDLhDrjxZUn3DO/GQTqP59XZE/N3eBIz209ENMn
         a6e6H42ziRlWnogJu7IMJQ22foU51sBrH+B8ymAMF/yb4Qit/Ocd5sFqcAF4bby8Hmko
         kxPQ==
X-Forwarded-Encrypted: i=1; AL+hErEFd+gykBO1XZli7UP3rw00GgCJZx7LXG/ecy9eOAiiZz8tOlLACPW1uygpg+1IUwS0r5aiD3RRNTC2XyZEbsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFveqDhZAkGFSQTDpMzHEwsHg9D5sdScF3VRCXfu5bcwU/fMhkI
	M/ORBObC1NyWj5ZlK6zB1hr6gDzCqSnM0Ss/N4R7X33gmFgMBrtVvZK1
X-Gm-Gg: AZFdTZcnC15EoHpzLSYGFUp/p7Hj3hDvAIAQ2EEZN+M33srBuvVlbN8dPx3CAzTMTB5
	f0BILoklFsEwZlxSJvMMmPDajG/58CMW3MP+pUTq6eJEm+FxfQwZf+Xil7TLlBw8X781OYL119C
	0urRF/RCEYsD0que/teKc9qEYDvahonUMbmygbW3+JVSNkI9/MkVQcXeXfuf2U0ljqIpsrztgNE
	uMbOrCnCkZY9yvBrr7zv6wVz0nVEM6nsn1NINDbIZPA3MBNjclOVlLLUN2zNRx//ESrK2cvyRir
	8wWnH/BL9QfXC+kJ1bnUW0m3Iy9KDptwxnJBETYVXRq7r1EsgE6gdx9OQIc0+59BX3lVI5lBi15
	Zs2zHlcqN3FV7kbNYHPKbgzbwsoJCwTtavjkzaZ75bD9KoNpyHPDRky+5CNZ7/V/ffC29Zf9KSm
	c9k5i9/FfYPqwR2d58qk4EdvrZBMnAN3T2pF4qdEciW3wa+OLkHiVRrDvEvnjLKASuO+fRCFt43
	VfZOFO+1H5hWj/WYgeyM5phqf0DtdIGoEdGeTpquCvEPHqJK0L6KK/SHDblwmz6gun4PSgdC46e
	5ppBn1MWSo1yS7KIW0CRQzHHUDY4yM2Visp+Dg==
X-Received: by 2002:a05:622a:506:b0:535:2283:20a3 with SMTP id d75a77b69052e-5608f4c3932mr66143871cf.33.1797973420693;
        Tue, 22 Dec 2026 13:03:40 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm100060011cf.2.2026.12.22.13.03.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:03:40 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:03:38 -0500
Message-Id: <DNRKDTO717TB.2VPZERWSJWF7M@gmail.com>
Subject: Re: [PATCH iwl-next v2 09/14] idpf: psp: add support for psp
 statistics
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
 <20261216102331.1525250-10-stani@google.com>
In-Reply-To: <20261216102331.1525250-10-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for the PSP device statistics:
> - Introduce VIRTCHNL2_OP_GET_PSP_STATS (566),
>   enum virtchnl2_psp_stats_type,
>   struct virtchnl2_psp_stats_request,
>   struct virtchnl2_psp_global_stats_response,
>   struct virtchnl2_psp_common_stats and
>   struct virtchnl2_psp_addon_stats.
> - Implement idpf_send_get_psp_stats(): only the requested stat groups
>   present in the reply are reported as supported.
> - Implement the get_stats PSP device op. The last statistics read are
>   kept in adapter->psp.stats and reported when they can't be read,
>   e.g. during a reset. They are cleared when PSP is negotiated again:
>   the next PSP device doesn't report the ones of the previous one. The
>   two stat groups are supported independently of each other. The CP
>   only reports device-wide counters: they cover the PSP packets of the
>   whole device, not only the ones of this function.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 58 ++++++++++++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 14 ++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 52 +++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  2 +
>  include/linux/net/intel/virtchnl2.h           | 75 +++++++++++++++++++
>  5 files changed, 201 insertions(+)
