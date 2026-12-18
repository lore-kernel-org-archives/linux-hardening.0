Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599622;
	b=NvGyseSw1Ko6Riai/U3CGOtKZfJ7zNfY8Jt8PmGfQ2Rn3Qkk65RHJ1IsFvY7X7faeWKy
	 dVTMOJhjjzRdmEhFY7oScm7d7IzLHR52jtimTovfRpKVf2nQP8780fnIpdQKjd4ztfNta
	 wqKVfApz9AyX/Nuzk2+2DBTYHsb68AbeBDMA70tSaG6TgbfonzG0NWVZ38AQR4x6gR/AO
	 Lo2pJBE8IUN7SalFqjByWwU0KgVCNUs18cGlFYucMqgQPB69pGS5FngNDHtezZFJrfDju
	 +ZEkzrJGoMjNOub6jKJcB3Yt+ntjQ2S77jZHHhVDTpmELQrmwaeMGWT1jRLZrYOLG5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=L8L7LxI2faaQ1obquex/hWhSmvhSu+iUnedSR8DF480=;
	b=vBNFJqeqxjogYa3pz4FRR6txHPO9BlrEyn+mNc0G3vpAmU9ms/qqVRcI9sw9zbgK7aC4
	 B6TVQ4Ml1Hz5hwkjDbIgT/P5UU4DCBp2MhoqQZYUlHCHVLZY63E+OWbeN3UtSlvxDFvZ5
	 qN5UlQrqlSk9wvPOBAood2u0dW5cM1Gz36akP2zse0dqPgTmoybxoQ470qYaNrqXkgEuu
	 FrH4/gUDmCATFw+mpf/sViux8XwA9wBkxBS++44KZ/2Uk6rMmVjqH9WtLF42/uOYbVHKo
	 GGMjOeIvIPIKCZ7FFFIAzbhxuLr9uX+rPEQiQtU3xlZcIpQ9AxhhPUYXcgXSalFoPoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ov1dGnqP;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360B7606A333
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 13:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 360B7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ov1dGnqP
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1582038f8f.2
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 05:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797599620; x=1798204420; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L8L7LxI2faaQ1obquex/hWhSmvhSu+iUnedSR8DF480=;
        b=Ov1dGnqPbRTy/KhpzG0u9iH4C85UHnN/oFCyVDVjmSTTINq3J4I1HjlqnI5bXe6569
         cte9JH9V+FRC1+i9xq6F0ZHZxSvOJoynMZr6YukyYY4Kb22sPjnqmgb5wtsEF0QkQj1c
         iqOwqQvaK4HyeMCdQd89XYNYZDpti2N7FCzFdEzkOI22Wmv5mTHYa7ybJua93r9KkWjt
         a5m/n1Oj3DeV8HdGJeTEwYm3+jjFbBPI+xfg3dLTp1QExuwBoM5aljvIZer7qQCDM7XW
         Tyzpz0x8xejkAuv5swWFk3Js45N1An3Ee6ZJwDYbMTd8YpY30S8ea1KshSeY06FTlLYC
         PQKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599620; x=1798204420;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8L7LxI2faaQ1obquex/hWhSmvhSu+iUnedSR8DF480=;
        b=fmXTAUQrG5Sme9kTKGvuOX3t7oqf1kHC/IxxnbaryIAgMqeK1j0FCpqOaNYDiKI4Uf
         4a9a/qTmLWllfN3o90A2GtYKtxBLembCQ7zHl9iZvax75hDKuz6vGQe1wAqt7yPjfe1C
         C0Xebm7JnKaCOJYO+dz+579p51OPctGBM22Ba9lWKZP/nXc8powssRS1sAuVm0qrFCdK
         32lYNOBpZf6LGaPFqD9yQ1GeFag9S6GeKSB1ERG/XyZ/S+Viln5dWlfHmGy3l6GRc4kI
         Hy6vDFrNxb91RWxLSUFwCLSk71slYEMTMi/VUgLIDE52j6rG38iwbHbYRD0NcZmZ5yLu
         FGLQ==
X-Forwarded-Encrypted: i=1; AL+hErHblSeR/ltHQjVBTgsjaA25Cl1mpglixGhR4BTs5QotuHEepr15zDdKt+NIFrecJdg/eF5HA9jEO5MhtIjcBaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9v1bs1jOJIK84wgEbJfNoJ9ZLFQFm9VE6P3wayxeO5vtOmKlJ
	Em/SR25oQV91Inkf9oIJF+IuRh4H2eq1D+LKei0nMCSwdTJSke5F8hvzBXZLmPvRnmg=
X-Gm-Gg: AZFdTZeGIpeXN96bhpSEyRui05P3N9Bb+0HyfvyN38pFj7ZkWikb9u3FSOlfSMGoWGl
	dBZnFHZtH4OQPqb7rPf79T6yvfeWGUR4U2ur2epZkSIJ4yhoznXVwRu22QHoFTqfCNO1/8Ni3uN
	xy6sjCkwbUntJy6XVL0dW+EE04FGxxscwaNXKX3T43uNdumtBhk/Tq7H7N0PWp1DatsOFNco0Be
	+GM74XvcOZ9zZHhraE7Fw6GcpieUgCQA5wpl5LsqVWnfCDuTTW2Co+/JSIv6AqgCZjPkUXrVMeL
	vZQ2uYXAyt/KOsSNngeZQdubfn633SFBInL4Bnhfxya+zvm90SVtccahGuHgAFC0L9rv/IwZUXb
	dDtXpO2xqeAq13hlDvAuqvUCIrzRoc8J4ddqjm6VAO0zlsGcsWxBHZUTt7Njum17RAbCA7KllQX
	x2Hx675n98B7jwHFRIzbXouM/+RXT46ER923unqVIZp7cnVZK+VaX+HJW8yKSav8X0bxSyZZAE0
	/nr9SygUN/hWEB0ZkYbKd9UX+jqzLWaEXdmhexSnPpHkKaEGmmDcM5dEdmXYFkyzKltjhz2UAII
	ruY/IhmvncV9WQDF+Rhhs7DiYHJPkZ0JD2nxVi1ek28b89nbWkeSkJ04RTzLlQ==
X-Received: by 2002:a5d:5d0c:0:b0:4ab:f5b0:a7f9 with SMTP id ffacd0b85a97d-4ed6e066f05mr3096260f8f.4.1797599620367;
        Fri, 18 Dec 2026 05:13:40 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ed325d63a4sm5395658f8f.29.2026.12.18.05.13.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:13:38 -0800 (PST)
Message-ID: <dfec1d22-1fd0-43c7-adaa-771d072982ee@linaro.org>
Date: Fri, 18 Dec 2026 13:13:37 +0000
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
Subject: Re: [PATCH v14 8/9] arm64: dts: qcom: shikra: Add OPE node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-hardening@vger.kernel.org,
 Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261106-camss-isp-ope-v14-0-49c426cd2715@oss.qualcomm.com>
 <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
 <e90a7ff2-ca28-473d-b31d-b29a217b1b28@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <e90a7ff2-ca28-473d-b31d-b29a217b1b28@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 12:23, Konrad Dybcio wrote:
> do we need some sort of a limitation mechanism like iris is
> now fighting for?
> 
> Konrad

Not for the writes - Iris has the problem that firmware generates 
different SIDs depending on the IOVA address for reasons.

That's not to say we don't need our own device / iommu domain just that 
"ordinary" upstream writes "should" be fine. YMMV.

I agree though its safer to exclude CDM for now.

---
bod
