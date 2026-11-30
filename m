Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055330;
	b=irTmHZM+h/V9FJlgNhXQnqLENQugQPspnsqlOK+GTYZW/YOC5F6BJUJH40P9hpGlFbkf
	 kb/ysfZ+DtIDK04jToivi+3/fJTcHr1RqMgefDUklg3ngiDyamz3GSMYKfk9MpIwQ+bn4
	 h9LmcPBuSOrYhwF8Ga7t/BW4/BVzLB+syCyXX6tGC0JJJ2RhAWn4V/ZLxgEH+se0IXUPi
	 dBdMYRq/cpEYyQUX2+/gY91YtCXV6tx5wH2/jroIC7eHmM/lf7YyYKR9ieY6sqvbqpZPO
	 rtyj2dY3AfrXZrOD5b1XfnCNUHD1Y9xezo6dGOWR65peKydNhAlIHpV6vcOMTyRaCgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055330;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
	b=UsP1H2el/kQXj36SY4dJpGBYZFX6Q72hkGD9VFo0QOIuRmUgbIN94gjtc1Ce1AkuEzDg
	 zlSzB1hgOBUB+B11rPvJvWRkYECtHonCKtyujdvGeK07gkiq2nmNNVgmPsMY0tRF+t7kK
	 VhnKcvsY1jhkIv2eTQlWT6UxwCKe576BUx0Cy1Bz6OrByaZRhaMnlc3QR9vVoIAQgRbB4
	 WXCy1qzuTUZPjw7rBDDoXB0wiRJltyVb0C5bNUl+PybW0A4Gco9eJjdNidDqB1C04ZCJ3
	 4omA7ovXu42LQMpyEay96sfC4PNX8R2/TTLhHQtSNpSouQpdDC29vtat4eVCBkhiuHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlvVUahl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dCtUyWXQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B16606A685
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 16:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B16606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlvVUahl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dCtUyWXQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkFHR1407049
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 16:15:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=; b=AlvVUahlTfuwK7mx
	Y5wKWIQFPbRKMM+wdvcpWdj4K5VhI72DxyCepiPhdF4awcrtsDHa+JsL89qBvcL6
	wYs1pY+EcHGPHv1C/g8ERFgXrDFAbk+OIgTNql8dEMohhq8karMpvKUQSiiMXSao
	35PJY/ANzcmpHx4jnJS75MK0k0fs25GHljjEC29FpD3o3CO0Jngn6KsnK96QSowx
	PWQv55lnaB4RZOb4MIt6M4ufEfR2hV28tMrn8t3R84MUmpcdTVX0sZARq43MVLDQ
	Mc061JYPAQTicRX7iTT+OlkoowbHfocJJqaUki2aMPHjcs0TIqH+yaZJzBzIza1r
	rR8nQQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrj5mn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 16:15:29 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cddc4bde4adso6114518a12.2
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 08:15:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055329; cv=none;
        d=google.com; s=arc-20260327;
        b=ocfFuROJJeLVhQS6JiY47znm8AqZs4tryL7Og0MO2qwLdjUxoOpslr5W52UfpJqOoA
         ZT/YP/2YCuhBRHgqsmKY56kGOBuGRoS/0pZ8D8haQl3S4gm14ELnrO6mPWOXwz8XCft7
         8rsPi9jQNTwZJK+6QPzLI8oNRSYcn+3A+JMHIlzdCo50vjqUEInWHvNtqSJklX5Dxsn1
         8IkhLTMXZtZqPoLVg4iYtUCzcpfPav1REDNXWu7iq+1WUsqHBGjEe7YjtdiYQl0M5bfP
         u9jGK8QuegIX9yoYLKG47JMt2SLXrMgxfZ79RywARIJvmJyTZ2lSLWQHiywQjeOTbMc3
         zpiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
        fh=SfM3ig4Eam7ZTdeep0pGGdWY9bSqPzxIGKdTkrLtL4Y=;
        b=mDh8BQMvOI4njSVxP/Qj0JUyc/WymwAkZsP2cxatvGLmu65Qo7n6P4cmFThRGuF1Lo
         sgd9sDC+KugZnoQPXLPjfgCUr5LEEiS9rq1cdzS5mSsC3VBl9ovo/qT4xb40UgAu8TK8
         nUkahWhr5Bb4g5nMt7NoQpEULW8bx9kNHHydm3RILBPEbi+3eKOcnhXkSnk2IwOvJPDQ
         Qp8892N/weGbJm7oPtwC5ymfjdMwrOmky9WzOn3AeZGJIPtXIKrxPIYWA4yPfrO43UPy
         6rseDU8TfsK41ic9/v6TOzC+Zoigm8D8Y+OgKtRxGhMbg028iUfK+/UfLvLrSddC2hNC
         SDIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055329; x=1796660129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
        b=dCtUyWXQpR2AFLrqvkjipLzyzt5O5H4EVRfHgVhSGEW7Wh58+lvyOBhejmpSZzqgvG
         GwFtYw9y8DRUGxPCVYLb6nzNd/nXJpDAKO8YcDwxfw4dH2CuYDCVrgBVPdWi0WR573en
         m91JRqzcJuF+hxvYL2GyH6OOEncSMjHqYRWq0pxD8rMBQK39vZW7Q8WparEyomAw37UL
         MwTDduLcyqCfJUJoAf8g86RxtWvQNY5+hgEQQ+pGPtg3RTqh6Y25Lkt84kWh6aik1zRW
         AWdKRXg1BD6KCRST/bDSsqq0akFh4yCr+DkOhElP1c7IeUemh3aQo91nieZ47CfR18/x
         4lYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055329; x=1796660129;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
        b=UmD2Hqja65d27cLd9SVBRPKpVDD7GBFxCBt5nLTWgtW00mHaId+76fYEb4/AuSeGPB
         9HE+bygCiG/Mj303iCx0xJt+HWC2aFSYDdK5MoTIWp1pbCw2lCLMozj2UnkCbx83BcFX
         WJJW3EQTHIWiDU9v24JTQqcEvimHATZzOwga4kWG7hHwJyjEthSJoYuDPfaKZSbELmt/
         JhiGpulN9in+sOQfsOMoBxAzYhkVz12zFNTvMdjzRpItOd/OdXmLtARb0wd+fq2WNqhY
         X2nZUJcs1V+uylfAnztwUdbh2sGxtM3ngg/c6YM370QY64azwc+FYMe6EYDTNX82vEbF
         Jqkw==
X-Forwarded-Encrypted: i=1; AL+hErEaGCkTe4QhVfCP9WzCAdlIgrGuWqy5rXNmL4kFPdlEXtM6QrtERZ588s/O9jM8hNSbv9PAnLlsEyHRVKf6vi0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PHbdQrl1uzHPpe/K5BC7MVbU69NqojQrrfCK4Zt/TjQ7RLgF5
	mGWu6uVpaoZRfmNJPhnICjeRNlFx41mJ6jbMiVYCp94Z6E+lyUM5CdvCxjQAh2IjKsxXoqYmSXb
	3/v5PHTYgSVPW2uRJaP3UyCpWcLLAkXDOwZQZ57BEqsXw65y6N0XkpLyNUCBPrJXiiH4WbkC3kP
	JgT0iZQUHSirrbWUJq2kB6vk0wG553DJAfIeZctmYFfQdsUQ==
X-Gm-Gg: AZFdTZffDv0IEIXYQYWGHOcqOi/ix8ZN6rytlL4iWkSdS0QAk6ymQZnmYBwd+upj2ME
	QcOrsZ8SVB1Noa07oetSdQrEeuTFPiKG1B6oXyy6xhhvOsY97D8CbFOq1aHoPtm3uEO+MkHlSuZ
	Rmnkhpbj1U3wfTOQuNjd4QmppHnnBK9Dlj6PX/MEExkoqYq+dfAD+edOlcIw==
X-Received: by 2002:a17:90b:2ecb:b0:3b3:c45e:c715 with SMTP id 98e67ed59e1d1-3b41c95e7bcmr30980456a91.50.1796055327850;
        Mon, 30 Nov 2026 08:15:27 -0800 (PST)
X-Received: by 2002:a17:90b:2ecb:b0:3b3:c45e:c715 with SMTP id
 98e67ed59e1d1-3b41c95e7bcmr30980415a91.50.1796055327423; Mon, 30 Nov 2026
 08:15:27 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113065859.i.967-kees@kernel.org>
In-Reply-To: <20261113065859.i.967-kees@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:15 +0100
X-Gm-Features: Aa3M54pXX7vU9qouPiA63ImH0xIPKd4wyA9dMmj7_Q4AxJykxW_CGZPc44B14YQ
Message-ID: <CAPx+jO-ZjKeZBwY2kcU1Nz-6PrYZAfMUUwFbCUBAE75zuEhyZQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: mmc_test: Set "cnt" to the allocated size explicitly
To: Kees Cook <kees@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        linux-mmc@vger.kernel.org, linux-hardening@vger.kernel.org,
        stable@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX34l933b3mceu
 dUGPShAgsf1UYOBi0GW7o765nKMVQRXBdrOT0hg0aI1XApIOCAf9VNd04O/oSC8ROzujY66cSxr
 hu/7LODDgdCFD2PbGKiomHSsuxCqyotpffPtSlwbwRdI52NLDA5kg3KqAh6rFMrpWEjOP6ZQOdW
 VTivDKj6q3F1Rqa7IfgqJZ6t0Lz8iA049j5HEhWGzm2Uq2XbcbKVMJ5gscBV5f4Occ/o/qXc/dg
 rkdkZOZoWiK1MWj3laQ/5d2w8glKWYbR92am9TFVir8uuV8Yk76kQ+5LnNFdJCfUyQMLSOLQTjS
 6CYPy5+Ig+2NZwJt6a6WQZRDnaFvhflOBE7aFyn6b9Hjmy+xQ2SXqsteA7PsIQnY52HZ/lW5fQc
 LkYqODB3LCAL6d270m/RqidNqY+iuQx7AFnTQ8efYjjGGF2bTfMJEt4WzjtI28QA5niEQ9iPmIf
 O4yjxW2LIa92bCuwnsA==
X-Proofpoint-ORIG-GUID: HdL4TYbHXoztIBy0ZiGpuv8QCHGGTpXC
X-Proofpoint-GUID: HdL4TYbHXoztIBy0ZiGpuv8QCHGGTpXC
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0da121 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=ifahejcEFcTRDaEeqccA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX5y6Dg+EK5G4k
 n2Ggwpj5QE0465sh8b4Txe9JQ+Nyy0WSt34UWpBXzYlNeNJRctDBIrfrmErKKyj2zMjyd7v6xe/
 L6yZfIsqWQzQv3mvmPxABXuC3VH6W/8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Fri, Nov 13, 2026 at 7:59=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> Since commit c35fac6481a1d ("mmc: mmc_test: Fix __counted_by handling
> after kzalloc_flex() conversion"), mmc_test_alloc_mem() bounds its fill
> loop with mem->cnt, relying on kzalloc_flex() to have set it to
> "max_segs". kzalloc_flex() only sets the __counted_by() counter when the
> compiler supports __builtin_counted_by_ref(). Otherwise mem->cnt is still
> zero after the first segment is stored.
>
> Set mem->cnt after the allocation, as that commit's description intends.
>
> Build tested ARCH=3Dx86_64 defconfig with CONFIG_MMC_TEST=3Dm and W=3D1, =
with
> GCC 16.2.0.
>
> Fixes: c35fac6481a1d ("mmc: mmc_test: Fix __counted_by handling after kza=
lloc_flex() conversion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kees Cook <kees@kernel.org>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/core/mmc_test.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/mmc/core/mmc_test.c b/drivers/mmc/core/mmc_test.c
> index 4dc16649e61d..aa30df9d33d8 100644
> --- a/drivers/mmc/core/mmc_test.c
> +++ b/drivers/mmc/core/mmc_test.c
> @@ -357,6 +357,7 @@ static struct mmc_test_mem *mmc_test_alloc_mem(unsign=
ed long min_sz,
>         mem =3D kzalloc_flex(*mem, arr, max_segs);
>         if (!mem)
>                 return NULL;
> +       mem->cnt =3D max_segs;
>
>         while (max_page_cnt) {
>                 struct page *page;
> --
> 2.55.0
>
