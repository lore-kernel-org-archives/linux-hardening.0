Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138895;
	b=sjD7F+8ZUbBo3Hyy9FdGKGsAgi664VlINnN6oJCc4/LwT3HDDVzAVBorxDjVIVgh5SPK
	 pKbHmPx7CBIrmTyENS3aTUpqNTNjaKg6IVplrX5A6lBvCBU/as1HrLYoZOMUAstjBzh0k
	 PiiNrhWvRFwFqHK9saznmz8gfSYbpNVEy1Rjxo/PoirTR1TKYr7kCGLXKDjCMdFz23H4I
	 IzvoP+bobKyFO6CJQZ2Mym83lYN7ctmi0hgCmjOIQ2LS9EiXCeDnP84vsOiIpaGsVzetU
	 iJCW77NW95VP5u1rwGoHk8B6cT47njpHak05iGHt9bp9hvLyVjLg37gzzCneaeP3Zyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
	b=VqyBuawout1gtfY8v3vSgN71mtvMNu3dLLAxV+8JR8Ca/W001RpsE4aH9Y9I0JfSMLmU
	 PTdgsZk8Tdekcnm9bFbfBOptxEfSGK4glo6MGlXfbZlwokeAE+Lc2eco96fXCzPSpSH+o
	 /YPrUR56f+9SoOgfWhM4tQdEAyDo0mQOxjR+6EDxoQLzwVg6yGr46FuG4R4BZjfqH60mG
	 DBBVpN0poDk7X9AXNvAns/ifRqnmQfHICLkUxKtA9rzUYzdMDLOZtwAgcHrn2nxDd69Kl
	 JZMUhfj8JFpUUlLcN0MGXLTThprW4nLVAxWzNVPfZwvk97lHZdkjJn5t8fHoYaduORQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aVn8vLyV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38C3606A325
	for <linux-hardening@vger.kernel.org>; Tue,  1 Dec 2026 15:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38C3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aVn8vLyV
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso7726102a12.2
        for <linux-hardening@vger.kernel.org>; Tue, 01 Dec 2026 07:28:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138893; cv=none;
        d=google.com; s=arc-20260327;
        b=TJxr8tpvNFaA4e7B1jFuOkJRJ/M9dCqYsK7ENQPx2fzZPXsZbKYWMsA9GlHD0iZ185
         Kk+fAZhyPcEYYm4XO6TRKKrt4B/aX3g9xhaZd7hbk0wmGGuMjnPCdq1Ru9xjlVQ3nwbY
         GU0UB+3242eP+JmZP1TVa9b9aKfbJKKxa21W1UhkySLZ2qXfmUgjm3ybGAb+p//HaIJF
         xgO6rYyaW0tQIv0tiO7GMCOaJYNIRQH8/Z+AZ/8VSvSPt58fgSyfLBpij4r7BfOrCzr6
         QBdnpoSKvQvFD9mKZwlh3tBz1X8pb/PHE6SkoM/DaKFDYWe3RViYxATFOkZ29F7VPYMg
         F1UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        fh=I1U9Uj0ueFmt4CRFOCnmvkJG9xpyxanG2aOSK47VwUM=;
        b=smvQ3f2+QKrb/MBIQwR8NQR53Q0RLqNBRPOy2VppwFstfIYLv7QPbQH7QVx4t0zIaa
         C19RLC0q8iV51WEsDgUND5vJzk4gOjwXIVO6pMeacxbHB+OZTemD6IOId42u2Nbvm3Hr
         xCWb1VOJAa+lQidLIpv6+mW2NX1ke4wRrIjmy/qlqBJHkMzLVfY8NS2XN/wudpaqPRAL
         JeYjDMUVoxWUHzwFGogb4FeiTfu2RxmXoj7uyeZ789vWSufpdj3kvdwN37jgfsv/3QoD
         bgga3VucpxnbfYXM7sfuODZwlM+136vFTTx4kwaRl5kF8oK0yaUfxGHCuhuhcmqABxpp
         jLzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796138893; x=1796743693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        b=aVn8vLyVQuJO9B46hwxs6531FJp90Ifbw43xak8lBp/aMXJFsROvy2ffb5WMcmjeqt
         tv5eNobrQMUuu3jmpwfywBJ+aDDKmVFsuPCp6mbaKkg+WKeQWgqWfelTtOkrejcBdKtH
         YehtNoCulTGgx962kxfq6flIMoLNo3kvCzWi9gwl2D/irSa7ek29LwZ/vEZW0u7g5Hdd
         u7REK+UoA1hLvfg/NBqSsrUHopgIlaKMmE2h0dNXgFOnQU/fCWnYN4mEljAXzwIPXRik
         xAu3MOLIwVUWJ3H4yE+oQ6T7X0inGGCj3xzMy3cUcoKKV4dGRitDWxWHLop/Y2qt5UAX
         l+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138893; x=1796743693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        b=gDEAdwJS0pdFxNxWN2EDY0ZE57C3WEnCrVbSiG+GHH3qWZF+SBhNMQZn4bM7YcWD77
         vksqbsbCTfkHkpMRO2Vypd1E+qmxhBFRT7iEpI4VDJSdu1bZ1vxiLBejZop2WHhknH5u
         Oy5AGDx3H20iSs1ESbzh2dceKhPsEsjkgOiQhamGOZc0QwzK48BVgK4fJjFQNGalJEcv
         QuWtJNiH6DIV8jcVVp2wdIwXY5FBUZpeOXhZTGKWgMDQL9X61LWWcWQuAjZ70DoCUTp6
         gQIsujYZfhzYhBXBFT0FMIxSDlWQLn9WCWFoUZ94XgCWUZhDBLij4cf3iDPG0PT5xIwV
         oJtw==
X-Forwarded-Encrypted: i=1; AL+hErGQ8sTnGOQuiMx9te53lv3UkodzpfUjraAa/4R0euYVadJIxlZyHizF2r0avxEYj3lTKiL7XmKyrSjggxqYgRw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+x1oH6L22MzKq5Q4ibQw/Z02MlXFlqR/TdCHMzYMEszgzNG58g
	L48+ncEK2nlRZRJpvN8WFpyNMdBdrr2033MZzXx65AaBVtgMXv82I/e+lr+loqivNBjnndy98OY
	J8yigiT92F5Tc0mGDuQLMH51ec8irOhKkhlbLWwfbMA==
X-Gm-Gg: AZFdTZcg6XAabgD0d/PGcWiUGWCyUqmRn7XMZFQ3TjblDkjBBcmFdhpP4arNBdQOCMI
	tbBNHKVqx05jJFkTZ5hX5oopJY2P3bYaWdJp2sYYgNxXETshj56qgESOO5gWfvXux55UNl/fGWi
	Rz70OkRNjzn3quOKeXDs81iFzJ6LBHa1Mb7IgPMqMgamttKY96LXheDSunw+xle+lUAZ2bndNJ8
	1CLGY6tXwrM8s9fO3THAxo33tmglfmnrxT0RUUHodGKNFspfLNUvzm537UT7FCbkId45SqtRadF
	iigNXVqDBoEYPLCdAjTzXOkXhNwsRDlGFNEtMdPPxm/hU0K0E4HTB4Je2u8kTlTqAQh3K63Nm4Q
	otFRM4UOdccqXJO9VCAc3QMLcKAD1HpKyck1KNZbPeeZr4vPntk8LBnut/p4EBJmk5prNkow=
X-Received: by 2002:a05:6402:400d:b0:6ba:7ab7:b44a with SMTP id
 4fb4d7f45d1cf-6ba7ab7b952mr23247094a12.20.1796138893087; Tue, 01 Dec 2026
 07:28:13 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org> <20261127-gs101-ufs-phy-oob-v1-1-144b0e04c3a8@linaro.org>
In-Reply-To: <20261127-gs101-ufs-phy-oob-v1-1-144b0e04c3a8@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Tue, 1 Dec 2026 15:28:01 +0000
X-Gm-Features: Aa3M54pxbxQcbnRE7MGmzr1WmY3px18z1ydVQxcy4qXzSrVj76vKdfCLI0nGHu4
Message-ID: <CADrjBPpzvtujE2PBEQgQgH1x8T3jvZ6q+Ot9RSHz7gsjvudKyQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] phy: samsung: gs101-ufs: terminate pre_pwr_hs config
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 27 Nov 2026 at 10:40, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> Booting a gs101 platform with KASAN triggers a global-out-of-bounds
> read during UFS PHY calibration:
>
>     BUG: KASAN: global-out-of-bounds in
>      samsung_ufs_phy_calibrate+0x144/0x530
>     Read of size 1 at addr ffff8000825a894d by task (udev-worker)/179
>     Call trace:
>      kasan_report+0xb0/0x108
>      __asan_load1+0x98/0xa0
>      samsung_ufs_phy_calibrate+0x144/0x530
>      phy_calibrate+0x70/0xc0
>      exynos_ufs_pre_pwr_mode+0x280/0x2b0 [ufs_exynos]
>      exynos_ufs_pwr_change_notify+0x208/0x2b8 [ufs_exynos]
>      ufshcd_change_power_mode+0x58/0xd0
>      ufshcd_config_pwr_mode+0xf4/0x1f0
>      ufshcd_post_device_init+0x2fc/0x4c8
>      ufshcd_init+0x12bc/0x18a0
>      ufshcd_pltfrm_init+0x200/0x3d0
>      exynos_ufs_probe+0x48/0xa0 [ufs_exynos]
>     The buggy address belongs to the variable:
>      tensor_gs101_pre_pwr_hs_config+0x2d/0x40
>
> samsung_ufs_phy_calibrate() iterates through each configuration table
> with for_each_phy_cfg(), stopping only when cfg->id is 0.
> tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel,
> so the loop reads past the end of the two-element array into adjacent
> memory (offset 0x2d is cfg[2].id).
>
> Add the missing END_UFS_PHY_CFG terminator to
> tensor_gs101_pre_pwr_hs_config[].
>
> Fixes: c1cf725db106 ("phy: samsung-ufs: ufs: Add support for gs101 UFS ph=
y tuning")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/samsung/phy-gs101-ufs.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/ph=
y-gs101-ufs.c
> index a15e1f453f7f..d4af94f3fed4 100644
> --- a/drivers/phy/samsung/phy-gs101-ufs.c
> +++ b/drivers/phy/samsung/phy-gs101-ufs.c
> @@ -98,6 +98,7 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pr=
e_init_cfg[] =3D {
>  static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[]=
 =3D {
>         PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
> +       END_UFS_PHY_CFG,
>  };
>
>  /* Calibration for HS mode series A/B */
>
> --
> 2.56.1.839.g22a8290db9-goog
>
