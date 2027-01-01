Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790417;
	b=eNtwKxJJji/gyxbHqyoZgbE1eX34gcs1qMMzDGW03AbSnqI++Lge83MhG5Sz2GwbJn9r
	 Vm3S5QEQOSA4h0No7KVALskWP3me0mizoR639FmI6jJOmfJ0wJ00c8uWhh95kor/Yn985
	 KEgIEN4851Qan78OavEDybjHYqNL5vXp/YKScdLUpBG/+V6b3vfGNev2rCznO3a5Qc+pT
	 02XNvMeofehe2HwdsheXpYCP4pqLiQTmRPgTxjhxtvdlaPHeasGx+4bFGEqrncBZGbr3S
	 cw3ECxVQ6aOIm0oR8oDr8/qdAXjagI6dT9VSIO7/XCmFXYJIm8uZEBJeX2ctxb//jKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790417;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=5e+DY6+RId3VGSd7BjJoFv9Uryz0heuDGm7LIrGNMw0=;
	b=AC2nqckv37BZPNUnoYCeon/ksGwD5hrJ6qCfVIwCM1iadiQKKJG+hwXLtlRRtcNaRK8Y
	 Rf2S/l4v4/NhOurbtUV1q0HNgMtjSnSozP1VS2MzhletVbkbi5Ine8hzG/2GF12DIiR6F
	 SrsaCYW95SuvkHdk8jxi80kFSh364mFU7IaC9iThwcQRwPtx7l5tEd4WA4dZcbyDq9A1O
	 ujJjRSk4z8cI+8bI+31t9tak6E1WdhgyUuAcVoDHm0Z3LoBm4r2/WVWNKzuI4dzI6o1RK
	 oLjj1Czr/MxV8mLyPTV6bfX552sviHBnFTnAiHWo8IyXg4yBI35+7pD0w4c8dsXlNlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=embeddedor.com;
	spf=pass smtp.mailfrom=embeddedor.com;
	dkim=pass header.d=embeddedor.com header.i=@embeddedor.com header.a=rsa-sha256 header.s=default header.b=tWdgczzn;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CDA606A683
	for <linux-hardening@vger.kernel.org>; Fri,  1 Jan 2027 08:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9CDA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=embeddedor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=embeddedor.com header.i=@embeddedor.com header.a=rsa-sha256 header.s=default header.b=tWdgczzn
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id jNFmxPmzSL8PEjXYYxYZ5Q; Fri, 01 Jan 2027 08:00:10 +0000
Received: from gator4166.hostgator.com ([108.167.190.91])
	by cmsmtp with ESMTPS
	id jXXYxVLLCVw3ljXXYxh1hi; Fri, 01 Jan 2027 07:59:08 +0000
X-Authority-Analysis: v=2.4 cv=Y4/4sgeN c=1 sm=1 tr=0 ts=6b375ccc
 a=vY9Mjuda9oMEc2E4Cx1x2A==:117 a=vY9Mjuda9oMEc2E4Cx1x2A==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=7T7KSl7uo7wA:10 a=6gVrcd9FczAA:10
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=wEwx9QN23dk9q5LcE9gA:9 a=QEXdDO2ut3YA:10
 a=2aFnImwKRvkU0tJ3nQRT:22 a=NWVoK91CQySWRX1oVYDe:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=embeddedor.com; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=5e+DY6+RId3VGSd7BjJoFv9Uryz0heuDGm7LIrGNMw0=; b=tWdgczznUsis
	BSB4tBcfmZ1QGLHVglklFI7xBwCxmsCo6LwzJ5Nc+63bKFhpCKpmK8hbL5d5DunUTcKzp8EKGZ0jz
	jLzne+Jg8UiN8g5FdO1A1FW2lOmK92pAKuIziYhBe+Cw0x5YR+ekSC1lYefF/8TA0EgocGyYoTSMG
	CTo7ATYmEASJf1YPJTQYdVh5Omt1cbXe9hdrhkHHcmyBH958hyg5Kfh1/OqKQNIOQab/vm5uPM4pz
	k10ccfZNXbWrjG/GQJOjeRwi0RZbk+MoX7oOCbq65ummO7HZI7KqvhzGjSSgA+2qvX0lvc+g9SlVX
	grZ5f6j11LnfFY+9Nm7yig==;
Received: from [116.44.51.189] (port=49172 helo=[192.168.219.100])
	by gator4166.hostgator.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <gustavo@embeddedor.com>)
	id 1xjXXX-00000001iDk-42JP;
	Fri, 01 Jan 2027 01:59:07 -0600
Message-ID: <df82f3a5-f086-4ac2-a154-61c6a6fa9081@embeddedor.com>
Date: Fri, 1 Jan 2027 16:58:49 +0900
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
Subject: Re: [PATCH ath-next] wifi: ath: dfs_pattern_detector: count the
 detectors of a channel
To: Rosen Penev <rosenp@gmail.com>, linux-wireless@vger.kernel.org
Cc: Jeff Johnson <jjohnson@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-hardening@vger.kernel.org
References: <20261227012046.1241497-1-rosenp@gmail.com>
Content-Language: en-US
From: "Gustavo A. R. Silva" <gustavo@embeddedor.com>
In-Reply-To: <20261227012046.1241497-1-rosenp@gmail.com>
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
X-Exim-ID: 1xjXXX-00000001iDk-42JP
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: ([192.168.219.100]) [116.44.51.189]:49172
X-Source-Auth: gustavo@embeddedor.com
X-Email-Count: 1
X-Org: HG=hgshared;ORG=hostgator;
X-Source-Cap: Z3V6aWRpbmU7Z3V6aWRpbmU7Z2F0b3I0MTY2Lmhvc3RnYXRvci5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGLGjnXZJbAJINAD78K5BaTY8+qwtgRH1g703S6TPbRRknSW5Cac9U+lmlWTSTgX2tW8JYz9d47pnTIaOiWbYveq2EWpOO28My2VyuGNLpGqftp5ij3T
 LgxiwhtSnERqzDDV8r2OgmjnwpCilPC6OcGY/C33KTJtFIFOHT5U+9czG2cCf/G1bpCGMlDO4+7dK3IQYpbISCHsQB2Sjasgp8Z6Kvctkc4jGVhDlUTocedO



On 12/27/26 10:20, Rosen Penev wrote:
> The number of entries in channel_detector.detectors[] is only kept in the
> dfs_pattern_detector, so the array cannot be annotated with
> __counted_by().
> 
> Store the count in struct channel_detector, where it fits in existing
> padding, and annotate the array with it. This allows bounds checking with
> CONFIG_UBSAN_BOUNDS and CONFIG_FORTIFY_SOURCE.
> 
> Use the new count wherever the array is walked. channel_detector_exit()
> no longer needs the dfs_pattern_detector then, so drop the argument.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

LGTM:

Reviewed-by: Gustavo A. R. Silva <gustavoars@kernel.org>

Thanks
-Gustavo

> ---
>   .../net/wireless/ath/dfs_pattern_detector.c   | 22 ++++++++++---------
>   1 file changed, 12 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/dfs_pattern_detector.c b/drivers/net/wireless/ath/dfs_pattern_detector.c
> index ce5a6a39c0ad..cc8fe435c03b 100644
> --- a/drivers/net/wireless/ath/dfs_pattern_detector.c
> +++ b/drivers/net/wireless/ath/dfs_pattern_detector.c
> @@ -152,6 +152,7 @@ get_dfs_domain_radar_types(enum nl80211_dfs_regions region)
>    * struct channel_detector - detector elements for a DFS channel
>    * @head: list_head
>    * @freq: frequency for this channel detector in MHz
> + * @num_detectors: number of elements in @detectors
>    * @detectors: array of dynamically created detector elements for this freq
>    *
>    * Channel detectors are required to provide multi-channel DFS detection, e.g.
> @@ -161,7 +162,8 @@ get_dfs_domain_radar_types(enum nl80211_dfs_regions region)
>   struct channel_detector {
>   	struct list_head head;
>   	u16 freq;
> -	struct pri_detector *detectors[];
> +	u8 num_detectors;
> +	struct pri_detector *detectors[] __counted_by(num_detectors);
>   };
>   
>   /* channel_detector_reset() - reset detector lines for a given channel */
> @@ -171,20 +173,19 @@ static void channel_detector_reset(struct dfs_pattern_detector *dpd,
>   	u32 i;
>   	if (cd == NULL)
>   		return;
> -	for (i = 0; i < dpd->num_radar_types; i++)
> +	for (i = 0; i < cd->num_detectors; i++)
>   		cd->detectors[i]->reset(cd->detectors[i], dpd->last_pulse_ts);
>   }
>   
>   /* channel_detector_exit() - destructor */
> -static void channel_detector_exit(struct dfs_pattern_detector *dpd,
> -				  struct channel_detector *cd)
> +static void channel_detector_exit(struct channel_detector *cd)
>   {
>   	u32 i;
>   	if (cd == NULL)
>   		return;
>   	list_del(&cd->head);
>   
> -	for (i = 0; i < dpd->num_radar_types; i++) {
> +	for (i = 0; i < cd->num_detectors; i++) {
>   		struct pri_detector *de = cd->detectors[i];
>   		if (de != NULL)
>   			de->exit(de);
> @@ -203,10 +204,11 @@ channel_detector_create(struct dfs_pattern_detector *dpd, u16 freq)
>   	if (cd == NULL)
>   		goto fail;
>   
> +	cd->num_detectors = dpd->num_radar_types;
>   	INIT_LIST_HEAD(&cd->head);
>   	cd->freq = freq;
>   
> -	for (i = 0; i < dpd->num_radar_types; i++) {
> +	for (i = 0; i < cd->num_detectors; i++) {
>   		const struct radar_detector_specs *rs = &dpd->radar_spec[i];
>   		struct pri_detector *de = pri_detector_init(rs);
>   		if (de == NULL)
> @@ -219,7 +221,7 @@ channel_detector_create(struct dfs_pattern_detector *dpd, u16 freq)
>   fail:
>   	ath_dbg(dpd->common, DFS,
>   		"failed to allocate channel_detector for freq=%d\n", freq);
> -	channel_detector_exit(dpd, cd);
> +	channel_detector_exit(cd);
>   	return NULL;
>   }
>   
> @@ -260,7 +262,7 @@ static void dpd_exit(struct dfs_pattern_detector *dpd)
>   {
>   	struct channel_detector *cd, *cd0;
>   	list_for_each_entry_safe(cd, cd0, &dpd->channel_detectors, head)
> -		channel_detector_exit(dpd, cd);
> +		channel_detector_exit(cd);
>   	kfree(dpd);
>   }
>   
> @@ -288,7 +290,7 @@ dpd_add_pulse(struct dfs_pattern_detector *dpd, struct pulse_event *event,
>   	dpd->last_pulse_ts = event->ts;
>   
>   	/* do type individual pattern matching */
> -	for (i = 0; i < dpd->num_radar_types; i++) {
> +	for (i = 0; i < cd->num_detectors; i++) {
>   		struct pri_detector *pd = cd->detectors[i];
>   		struct pri_sequence *ps = pd->add_pulse(pd, event);
>   		if (ps != NULL) {
> @@ -329,7 +331,7 @@ static bool dpd_set_domain(struct dfs_pattern_detector *dpd,
>   
>   	/* delete all channel detectors for previous DFS domain */
>   	list_for_each_entry_safe(cd, cd0, &dpd->channel_detectors, head)
> -		channel_detector_exit(dpd, cd);
> +		channel_detector_exit(cd);
>   	dpd->radar_spec = rt->radar_types;
>   	dpd->num_radar_types = rt->num_radar_types;
>   

