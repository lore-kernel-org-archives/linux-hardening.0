Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486775;
	b=ta6/MdqQtBEM8WeDmjDfsV1myWw3S8mjwEPhyoY8aEUh0KSr2f8oE11/++kF2u18hm9l
	 iig0PqMDhb+/G4AvT7I/r0rhxr0PZ9YuEbT7iTNXfa2Dlwd/f5AOdE57Zsih7GrKb+p/g
	 EFeia2s3q/hpyCuQ9RnDG67J8mCpoS6fq6Crf3Axco2r4d3mwC7J0Ts/THUjfLXuZuV0p
	 6lNE6d5kynm/gc/wo/Pr8bg6njqhzyVemiX/UA/5A32OtLxud3AqD02JpGVpToyCJKBi1
	 fETr2TydBmZaghI0LbL93I2wS57p3e/J/t0YlPoCGgY07qLbgJhM5iIYvj4Hj55z8eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mnMvsjMWlzrIjMmMF6UHSCHaH9OaFp9eG5iEK57p+8Y=;
	b=rUfU8QRgGdkM2+MklrH4xTwCjQhblEB5ERUKYJacajIX6fCZdouWYHdZTANK7Y+68vPZ
	 ZACTKGsemUMNy7Hs3rBwKiSY2+FG3W3ObxD8i9VxNwvLWf5wZkYuDG9IEkmS0JUz3raHe
	 G04279SuzOPnONVUfb/zNfwTTHftJ2pjDPLvhgm0CH/bmDl9qXXUVx6Mvrr+gk6fZpeHd
	 HLHYNMuPPUyCiUyRNAES/sLTsXL44lTjMzeXr6BKLWAnPHLCCJkz5pzrJBHrL6hNs8/AY
	 EURdfrIERBFtNdk1PIaE3JHmGlP0SqQaiuHR/xJNd4yC93iIHl5Z+py+FmZhfz8wMxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OECS6O9N;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A46606A31D
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 05:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OECS6O9N
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f156ce1844so196560b3a.1
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 21:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797486774; x=1798091574; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mnMvsjMWlzrIjMmMF6UHSCHaH9OaFp9eG5iEK57p+8Y=;
        b=OECS6O9NEqPfnZlCnDII7DArqKrhyt4MFr/JaYlY/aiGJ2sVfzNTv0Rm93xSTZ6S/6
         Za3YdPHbLUubOgb4AQWj08BUAvD8Rv+maMjh6/tyTHMmrWnI8R8cPUqNpzsIzTlVmwfn
         chyu12I+cjyi6+dDTqU83zKNvcfvEBejGjO/2kkCHKz7Th+pDt58XW6hAiQL9bV5IsAK
         1kcJOKyept3DCawrvYEWamqH4oKH6mfIrHENrnjwTyyhVXv3jW6oEzU7/cu5KOYiIOAW
         G81NJvcW20rdH2YhQLZp1eT0t5mKYL/zhvfYW+DexXjEpD9f0Auah08sNXwfkKfhLwqn
         f8tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486774; x=1798091574;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mnMvsjMWlzrIjMmMF6UHSCHaH9OaFp9eG5iEK57p+8Y=;
        b=dFx1z40Bn7RsfmlyT7RTBhqc3EmQ71EZaVVawmOceMDzM8BolLO08BSxyJTsbHpDRc
         mrALMWEnSXWc4M166tHi3uhtXJ1S7njdcu/3xUsH1bUmVRxqldAAdpdNKNXZIE6o2APF
         acKZle9fStHjqa+a9jCWiX30yW1nn87eNAkvDzxjdJwGFxFeSj2RT3/iqKm3ytJ1Eml9
         JVvtIT0uxHGN2mQubI5CEHMGM/VjZ6KsJBVMD3vOg6VmSuXBIqTWm/lmFciYDTye06JK
         EwdyIzE6y9I2gCrBS5L+CjZSJXZ7cdKu5NMii1vZf4c3ACT+KLAraYPjBWTgKiftK+FI
         ZKJg==
X-Forwarded-Encrypted: i=1; AL+hErH/Z6Cv4mhpevh2VnSDOqVzmxlvwFwUxY87ja4QfrFX7M3kwTaUqMgqyIKgXHZqTVsFwqIYuhxJkMumCMX7gYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQoobJhEbbN0Gq1ASBivEop3X1vzNwZ+/zgGgkqbFzT3Y6Rw+M
	EcYBS/aAE/5U0VWw13WeJ32BORqIMP/H3uuQ8KNB6Mvn1oFUfkLYE9pV9S0cjy5s+4x41iwhbup
	7RT7L
X-Gm-Gg: AZFdTZcglzpWEeWhFixhpdlF+3R+cH3x4HaBvmuVU6f5rGGeXxYCJTyu6Ly4UQFgnIM
	N/3DTJaTsCzCEDG5Cig0xEuXTKE0EBTgsmNvfuCM8JrH6C/dLAc8jm7IZ8rvVjqUPTNWjPHSdli
	e9K06InnQIUuZZA7sb54WkuaUDhrXRFrOhctZJx17xI9pS7zKF8W37bZBOZTRP1qirKZUjPyktY
	HKxQUyNyhEKIA8eD3q6gF6wAfGPUzMqmSHDZTBSBu3qQcJheHM4L5LQSIGZTdx3RNIgbr+RUUD4
	mDad3CQVY/cah4MH7vw0LtK8UYQCCfshZD3ChsFNBqGoTjn0HO2NAkJY0O1WOWya1R2E7dv26Ms
	s5O6U0Ac32EcXaAFiwYx85ptLYxcWeVx/s+GL/rpYDagfjegbAWExW+Zoq5ZO2g0Z1BQmK9WfE2
	faAfUN/c3JuiOab3aNYCoc6tUPYpgBtzcTw5CmMmglUI0eOLbfqDPFBsjzz2olzQv1HFItnW9ry
	euRrcXC5hAiBgJ0h+BgZqzzJmwXHl//3cwd3kSZHdTnM/IL17gF7ueR2L6BNHlKwBofF8XfOKdY
	cPDTsXQE5+LyEXWPaf+rczLCwSkLFw3NxLot7dbmNuUMQ/iRUn0=
X-Received: by 2002:a17:90b:5284:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b9702562acmr587517a91.32.1797486774093;
        Wed, 16 Dec 2026 21:52:54 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96ac2119fsm1924865a91.7.2026.12.16.21.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:52:53 -0800 (PST)
Date: Thu, 17 Dec 2026 11:22:50 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org,
	"Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"open list:VIRTIO GPIO DRIVER" <virtualization@lists.linux.dev>,
	"open list:KERNEL HARDENING (not covered by other areas):Keyword:b__counted_by(_le|_be|_ptr)?b" <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH v4] gpio: virtio: remove one devm_kzalloc_objs() call
Message-ID: <ayN4srhPr6bl7o_3@vireshk-B250M-D3H>
References: <20261217051017.841424-1-rosenp@gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217051017.841424-1-rosenp@gmail.com>

On 16-12-26, 21:10, Rosen Penev wrote:
> A flexible array member can be used to combine allocations.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> ---
>  v4: use devm_kzalloc_flex()
>  v3: add counting field for __counted_by.
>  v2: add space in struct
>  drivers/gpio/gpio-virtio.c | 11 ++++-------
>  1 file changed, 4 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
> index ff4b694db9da..436a2049a727 100644
> --- a/drivers/gpio/gpio-virtio.c
> +++ b/drivers/gpio/gpio-virtio.c
> @@ -54,7 +54,6 @@ struct virtio_gpio {
>  	struct virtio_device *vdev;
>  	struct mutex lock; /* Protects virtqueue operation */
>  	struct gpio_chip gc;
> -	struct virtio_gpio_line *lines;
>  	struct virtqueue *request_vq;
>  
>  	/* irq support */
> @@ -62,6 +61,8 @@ struct virtio_gpio {
>  	struct mutex irq_lock; /* Protects irq operation */
>  	raw_spinlock_t eventq_lock; /* Protects queuing of the buffer */
>  	struct vgpio_irq_line *irq_lines;
> +

Maybe a comment here mentioning this should be the last entry ?

> +	struct virtio_gpio_line lines[];
>  };
>  
>  static int _virtio_gpio_req(struct virtio_gpio *vgpio, u16 type, u16 gpio,
> @@ -550,10 +551,6 @@ static int virtio_gpio_probe(struct virtio_device *vdev)
>  	u16 ngpio;
>  	int ret, i;
>  
> -	vgpio = devm_kzalloc_obj(dev, *vgpio);
> -	if (!vgpio)
> -		return -ENOMEM;
> -
>  	/* Read configuration */
>  	gpio_names_size =
>  		virtio_cread32(vdev, offsetof(struct virtio_gpio_config,
> @@ -565,8 +562,8 @@ static int virtio_gpio_probe(struct virtio_device *vdev)
>  		return -EINVAL;
>  	}
>  
> -	vgpio->lines = devm_kzalloc_objs(dev, *vgpio->lines, ngpio);
> -	if (!vgpio->lines)
> +	vgpio = devm_kzalloc_flex(dev, *vgpio, lines, ngpio);
> +	if (!vgpio)
>  		return -ENOMEM;
>  
>  	for (i = 0; i < ngpio; i++) {

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
