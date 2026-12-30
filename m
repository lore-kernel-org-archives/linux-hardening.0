Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675013;
	b=iU7GfAcqxmA/qEA1/qfi7b9HeZsE8Vuy3v2TSLA7RVijVLHMoWx6SG9OYz70iTiRfFlX
	 j0aJkUOgUyVwW/xrFByGbjih8sQbi9s0UpvLWWQ6KKtK9ongk0ZEmW/im4yOnFCzOtIaI
	 LqoU9P0uDsqolNLt1RB2oiWdlK/WD3t946XWrCO1I71aFYqDA+0qWunarN416SzUgqjo2
	 ca9xQh7piP3ly28WQ4Y7E4iMAVhuc5eCAUgFXCnEh0sN6A6tLyIN3lIoT8100+aj65WHS
	 IgvzYsygvvXmUZF+Y28Uft1InWsq4TC921ThVcQaW9QRSZ48WxYJ1x0MpG2icwmVppw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675013;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=ej2Q9wZ5WHYgQDhECZWdkzTvq6XCcSFFcSUsvzaal54=;
	b=lsrD9KHmGwW+k1IVTyTU/qbsFK/3IQoEv9+TGCTz9C/a6/M9nSyFpwPj7CzW6y47y6Dd
	 Yj6sVDP9IJoYHCOhbvVCPRZtKtdys1Q+sMZPsluxUWEOJG5gF6SctJJLYGd2TpYVWzq+3
	 dBRR/KcLFYSpUl0EvPASerPdjiUC3ejWkbS9omVu8gohBjW7UXcmN4z++6eveAlmiGmPn
	 lgm1qKCSqWfsBO9CONdex3X1TDPFaocoskGzAXODd87g83CW/ygsHw5gOQAjrnnhBg/6B
	 RCCI90btNsJabMfDg41Ri/9jPzkHiZd/+heCVYXhtsMyXGxl2lGBpRBLX3dFhgjheZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=embeddedor.com;
	spf=pass smtp.mailfrom=embeddedor.com;
	dkim=pass header.d=embeddedor.com header.i=@embeddedor.com header.a=rsa-sha256 header.s=default header.b=DDw0dXOp;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30634606A683
	for <linux-hardening@vger.kernel.org>; Wed, 30 Dec 2026 23:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30634606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=embeddedor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedor.com header.i=@embeddedor.com header.a=rsa-sha256 header.s=default header.b=DDw0dXOp
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id itCtx4TkCV16Ij3XBxd182; Wed, 30 Dec 2026 23:56:45 +0000
Received: from gator4166.hostgator.com ([108.167.190.91])
	by cmsmtp with ESMTPS
	id j3XAxfTkLjY1qj3XAxQOMq; Wed, 30 Dec 2026 23:56:44 +0000
X-Authority-Analysis: v=2.4 cv=U9+SDfru c=1 sm=1 tr=0 ts=6b359a3c
 a=vY9Mjuda9oMEc2E4Cx1x2A==:117 a=vY9Mjuda9oMEc2E4Cx1x2A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7T7KSl7uo7wA:10 a=pGLkceISAAAA:8
 a=VwQbUJbxAAAA:8 a=CFGj1A3kTfisuSzu2REA:9 a=QEXdDO2ut3YA:10
 a=2aFnImwKRvkU0tJ3nQRT:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=embeddedor.com; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=ej2Q9wZ5WHYgQDhECZWdkzTvq6XCcSFFcSUsvzaal54=; b=DDw0dXOpujmY
	EDQHFtW/Ex7LuGV0xsn2Cowky7jtFxRx+GhcnvaN5FTfsuvJxZygKIurIQZet8OSZn3PQLOLTxWA9
	hEGAtSgxot9qEWu2LHYkXyRprfr6/kCACNk6u6NtGEgWh2uzPGhXDijUJetf91Ip3z/E+S5p72dkj
	/4ZiZEJIkbeOnrvvjMsiNzlAn4mLF8fkaRSJyKvqp/h7rcR4vA5smsdDmHGwFpJBTAlWZUp1DB31q
	QbiRsLqDQFPUis2Jkfk/wj4QQPWteIQoDThZQgMik7HxhQg251tLg5kSE+o6xyDxrhMt0xZSngPDG
	j5L7N/w2Zo0dApFkXM3NoQ==;
Received: from [116.44.51.189] (port=51376 helo=[192.168.219.102])
	by gator4166.hostgator.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <gustavo@embeddedor.com>)
	id 1xj3XA-00000000ghD-0qrA;
	Wed, 30 Dec 2026 17:56:44 -0600
Message-ID: <cc20c320-d608-454a-9cae-e16ec5485a54@embeddedor.com>
Date: Thu, 31 Dec 2026 08:56:33 +0900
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
Subject: Re: [PATCH] misc: bcm-vk: fix false fortify panic when appending
 inband SGL
To: Muhammad Abdullah Maaz <krnlbash@gmail.com>,
 Scott Branden <scott.branden@broadcom.com>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Kees Cook
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261227080718.350-1-krnlbash@gmail.com>
Content-Language: en-US
From: "Gustavo A. R. Silva" <gustavo@embeddedor.com>
In-Reply-To: <20261227080718.350-1-krnlbash@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator4166.hostgator.com
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - embeddedor.com
X-BWhitelist: no
X-Source-IP: 116.44.51.189
X-Source-L: No
X-Exim-ID: 1xj3XA-00000000ghD-0qrA
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: ([192.168.219.102]) [116.44.51.189]:51376
X-Source-Auth: gustavo@embeddedor.com
X-Email-Count: 1
X-Org: HG=hgshared;ORG=hostgator;
X-Source-Cap: Z3V6aWRpbmU7Z3V6aWRpbmU7Z2F0b3I0MTY2Lmhvc3RnYXRvci5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFsuItitmgrPyUAglaivc3II//Hzn7tbHEec1fy6sqruR0MxskqWfHc5O/zuzDQaCn/pVBoem9Bi0lUO2RVFXkEiqo9kRQR39F0SLw3O4ScM82vKTkVg
 OZc3X8LiKZz/pALA5BX5xE2ITlE1lTKWGpSQC5ZyCCmkLhgY6N9bDqJ5q4FZwxwO1cD2MpEu3DlMa+cB9HRhu5c3yII26uQ+41kzibYLjR7t57DF8wfdm294



On 12/27/26 17:07, Muhammad Abdullah Maaz wrote:
> bcm_vk_write() allocates room for the message plus ib_sgl_size extra
> bytes, but sets to_v_blks to the size of the message only.
> bcm_vk_append_ib_sgl() then copies the scatter lists to
> to_v_msg[to_v_blks], and to_v_blks is only raised after it returns.
> 
> As to_v_msg[] is __counted_by(to_v_blks), the space left at that point
> is computed as zero. With CONFIG_FORTIFY_SOURCE=y and a compiler which
> tracks the count for this access (seen with GCC 16.2), the check in
> memcpy() fails and the kernel hits a BUG() on a valid copy. Embedding is
> enabled by default, so sending a buffer with a short enough scatter
> list should be enough to hit this.
> 
> Raise to_v_blks before each copy. GCC reads the count where the array is
> referenced, so compute the destination after the update instead of
> keeping a pointer to the old end. The final count is the same as before,
> so drop the update in the caller.
> 
> The problem was found by comparing the fortify checks which GCC and
> Clang emit for __counted_by arrays, with the help of an AI assistant
> (Claude), which also wrote the fix and this changelog.
> 
> Build tested with GCC 16.2 and Clang 23.1.7. The function was also run
> in userspace with fortified string functions: the old code aborts with
> GCC, the new code gives the expected buffer and count with both. It was
> not tested on hardware.
> 
> Fixes: 3c69d52e3e12 ("misc: bcm-vk: Annotate struct bcm_vk_wkent with __counted_by")
> Signed-off-by: Muhammad Abdullah Maaz <krnlbash@gmail.com>

LGTM

Reviewed-by: Gustavo A. R. Silva <gustavoars@kernel.org>

Thanks
-Gustavo

> ---
>   drivers/misc/bcm-vk/bcm_vk_msg.c | 14 ++++++++++----
>   1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/misc/bcm-vk/bcm_vk_msg.c b/drivers/misc/bcm-vk/bcm_vk_msg.c
> index 17114092a284..bbc8ebfc8907 100644
> --- a/drivers/misc/bcm-vk/bcm_vk_msg.c
> +++ b/drivers/misc/bcm-vk/bcm_vk_msg.c
> @@ -549,7 +549,7 @@ static u32 bcm_vk_append_ib_sgl(struct bcm_vk *vk,
>   	struct bcm_vk_msgq __iomem *msgq;
>   	struct bcm_vk_sync_qinfo *qinfo;
>   	u32 ib_sgl_size = 0;
> -	u8 *buf = (u8 *)&entry->to_v_msg[entry->to_v_blks];
> +	u32 msg_blks = entry->to_v_blks;
>   	u32 avail;
>   	u32 q_num;
>   
> @@ -568,9 +568,16 @@ static u32 bcm_vk_append_ib_sgl(struct bcm_vk *vk,
>   		if (data[i].address &&
>   		    (ib_sgl_size + data[i].size) <= vk->ib_sgl_size) {
>   			item_cnt++;
> -			memcpy(buf, entry->dma[i].sglist, data[i].size);
> +			/*
> +			 * to_v_msg[] is counted by to_v_blks, so grow the
> +			 * count before referencing the appended blocks.
> +			 */
> +			entry->to_v_blks = msg_blks +
> +				DIV_ROUND_UP(ib_sgl_size + data[i].size,
> +					     VK_MSGQ_BLK_SIZE);
> +			memcpy((u8 *)&entry->to_v_msg[msg_blks] + ib_sgl_size,
> +			       entry->dma[i].sglist, data[i].size);
>   			ib_sgl_size += data[i].size;
> -			buf += data[i].size;
>   		}
>   	}
>   
> @@ -1201,7 +1208,6 @@ ssize_t bcm_vk_write(struct file *p_file,
>   		/* try to embed inband sgl */
>   		sgl_extra_blks = bcm_vk_append_ib_sgl(vk, entry, data,
>   						      num_planes);
> -		entry->to_v_blks += sgl_extra_blks;
>   		entry->to_v_msg[0].size += sgl_extra_blks;
>   	} else if (entry->to_v_msg[0].function_id == VK_FID_INIT &&
>   		   entry->to_v_msg[0].context_id == VK_NEW_CTX) {

