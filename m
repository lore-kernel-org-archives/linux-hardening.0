Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805540;
	b=uLVG0hPzM24Z68AtnwtDnn/NdLuxRs19pLPO9ugxgkCZ+eKkOghQTItikcrNvk+dbHjk
	 ZFMD/peTw1IC7IvaDmh3gv1Kjv0AO7JFtSkdHPMspMlDPM0uhzJmSTS+UvZCsj1kxIjr3
	 xf8Mf8M99cKCDX4tbYG7ApjHXD9VwSazVAShOq3SD8+SEgo2MK3mBHfSVoXroAjNLGhTv
	 AofP3C0qEg3kbdVIRwbYi6j1Re6JCq277jdBHuqRCIS1iWaLDTHOTe71YpSXKNYsOba6e
	 xeZSCLGroyZllWAW1OhXZtUrn77tEU2UTLQzGq85Z7Orc4BlvRw0s9hoYYg52WkTMLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
	b=i0AnDY1nvypCQ/LacjQxobj8qtB8CDJwSFyS5LYhk2BAjhQQu91wIR3tmNKhiZQDe5Mu
	 b0uE+F2/3fQIcxlRE1ld79Fh7Y/HPgLP3n3UlpTUaLjs9f+JqOsNlshebtQhaPhnKAw4C
	 AuIPeSQyGBJoGNGfB+xyVYEqOODcSue4DCWrPAKsTzRUBTL8oWlaWlG1HEWe1jDj4V4t+
	 o+Df79bT7f/JfJ+8PHdmiZ02chGO3M1/wtCc9vc4+t277B+WhoGUY0vVAtLLOzcyD1UJR
	 JAlvA/B2a+kCY5gtE6q3CW+vT/LhtGwEtLY/kZk6wtrycrJ3PYY0Uf/Jo+CWLpyHufA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L35fSEop;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1PR2VpE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7650B606A334
	for <linux-hardening@vger.kernel.org>; Wed,  9 Dec 2026 08:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7650B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L35fSEop;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1PR2VpE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a8KX1842173
	for <linux-hardening@vger.kernel.org>; Wed, 9 Dec 2026 08:38:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=; b=L35fSEopk55bG2t/
	1iqgYti3gQLD1Vs/aoktbNLNnQ9E47KCz3WW68o0oiDLC+pkiu5kK/rEC8RhB+Ni
	1FfK3uODBwBcLFaA3SXhbhwoSUrFNGCGoMBN9Zcx32XeeQSIC9BItuGH+A9DcrMe
	tP/kEJKSj0n+SS2xp7M4pcL6p24iHccMwrKv/ZKfSIM35nSHZaCAzuURN+kUxsaS
	/1KzoLlHu+Qx6nLSVcguy64FH2hu4StaURNERSWenWJgDjOnrNuk1XuSfkqHjpuG
	zfLdNFQRpNMh2KTwJ0PjNVuskKdQir7xPrzMfQhz/bfX6xODddEaZvGXxoATQT+B
	sOtOdQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcha49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 08:38:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949dc497896so93816885a.0
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 00:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805538; x=1797410338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
        b=R1PR2VpEcvQlCsp8cisM470cJILcy+rLlbN3DOU2giLJJ+VEedLuIJ/ZZlkkH3Ncd4
         63Qce6tJ+EQX2GMB9virpbiEcTGqI9T885setzaOdKcrLVVBC+AxNBHAqc3cdmgvrQHj
         G+5AcqqWuy89v5I8hbZCC6jJMGD5po+yPQ5Ur28LjgMksBCbx+Ju9/FkQScsVkMcTNGs
         mDJL8q2BKK600ipJtFunZfXq+MrV7NLJIHtRIUUhwwHb770K5iDQp0jzklmR95H0tor8
         AqY/COVgJ/WJVDly7cEK0tlIKzukLHcXm+ZHStTapRZwARYSGL1UQUUAAG3BM9ypBI1u
         xSEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805538; x=1797410338;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
        b=mT9P1pM7P/evGPSq3p0C4gDCei5UN3Zs9phM2r8YleIPr4sddWQ8pw4rFWYXfaeres
         b3B/fyj+MKQ3T6jzgUXGUpjVWxnn5RqOHTZfWmBG9Bhl9NTOWKjh06rVfeUOqz7P84+h
         CGKyc2B0ohxVv87scwqA70F0Jpc7Zlxp/Ly7ijaBV/c4cSPZ8FceTax6+093BAicM30G
         5ZUDDQIgO9q/LeVJLux2MYTnXkpZRRBw9QC6K3kVId1AWShOzisOfT7R2hWu+AFO06NQ
         3Fyjw/gD4OWTVOxIYrMRVM5uy29rg1NSlReZNUBb62Br77UzjgrmS/JRO3amaaXQxITL
         4dEQ==
X-Forwarded-Encrypted: i=1; AL+hErELffBwuYK/RQLYA4YNat6FMiM8hOkroMCvhWpS9vTVJKyvHOFl/rhDugYou4bpJs6pcH7FBJglWRzAqsR2oPw=@vger.kernel.org
X-Gm-Message-State: APuU4Z85JAAKKBdXc81RDTtAeFtSfe4Cp9hDNZ+cJ67Uc4H9WrE0/HHQ
	HJD+N2S1nyd1zFtXujlFATAYgANpuKq/6Nf+2bJw73Vrx626KJDgMXyvIiK9YygzJLsnEWhWtaC
	cE/9xIpJ+4qpi9kbbLH9uaujT4aWR/EoXtcry1vY2z6l1Y5aN7KM0m0O9svmaKHHfpJBd6Fk=
X-Gm-Gg: AZFdTZec+RJ/v4PyyYWySZWFXvQVPWIOfbIGZ6mYq0tcPt6jmMtf8EPzsMsLpv4Cqe4
	jv2MKn7OYhww7RkBUVfxM7F9PbhtWFrRB8esxSTn57Uh8zDTniMGLAZZJ0dEHtOKRuU/AH8HxlP
	KoH9fIiIeoH2C+HyuoccEOFcZGHo6UZcnn4QzlTO/dACfn8WIKIC0r9sZGKHdbp8nZvH9HvhI50
	926ohm0yITLq3i5vx4teWQQdLaLN56tb9urBNMlceuWIubJ1hUOaDhvw5vjlg1OmNq2aEbi2wQ1
	ad0Lzw4W+DxYpDvyVD2MS4d290FpPBEnSRFq/PwLilWpAhTHerhtIc424dLRVV5cWVDf06H/9Y7
	HwMk06+Xed91L2Bc0bZdfRrCK/Hi31guHgRLqYzII0CDYyuH6IkP7UTd9T7givxeHXveYpucnrD
	1/
X-Received: by 2002:a05:622a:8b0f:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55e7da5ee3emr24602911cf.69.1796805538405;
        Wed, 09 Dec 2026 00:38:58 -0800 (PST)
X-Received: by 2002:a05:622a:8b0f:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55e7da5ee3emr24602321cf.69.1796805537611;
        Wed, 09 Dec 2026 00:38:57 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11db9284sm16173835e9.15.2026.12.09.00.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:38:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
        Long Zhao <longzhao@ambarella.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Linus Walleij <linusw@kernel.org>, Michael Walle <mwalle@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Mika Westerberg <westeri@kernel.org>, devicetree@vger.kernel.org,
        Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org,
        Conor Dooley <conor.dooley@microchip.com>,
        Chanho Min <chanho.min@lge.com>, linux-acpi@vger.kernel.org,
        Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org
Subject: Re: (subset) [PATCH v15 00/14] gpio: add Ambarella CV75 PL061 support
Date: Wed,  9 Dec 2026 09:38:54 +0100
Message-ID: <179680553136.4962.13902875440366903540.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
References: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: HkMqyHTPNaibHOciUvtvD63LZmibZH2C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfXy35Mu+p2TMB5
 ZFpB2JK92WIq+bNUNkp/5e6KS1UAtUQz3tw/rdWoce/tyoLQ7y9LPrgOc75aizuFltGFN+mDroc
 cPAfLfsg5/nG6ySrYRBc8ZVztQyY0nE=
X-Proofpoint-GUID: HkMqyHTPNaibHOciUvtvD63LZmibZH2C
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b1913a3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=aD3tmixSahfXdVE5_dwA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX5/69n9nyXJ/s
 FLn/jXqaT7zj9WwuBQzEuBVz44tx7P28p4VpyKlG57xaO+vCDlldiytZzMroA4GpuBUqp50QYop
 gAknkpJ+VBVtshUXq5zXR0x9drOsygl/zHbkPmpRohF1RwW6Duqg1qtaWrt13OXO4Ecs/kLba9I
 sqopczKiOVAg9gJzTTaC1rRZfry/miQs7Am/mm5RNouNyjOLR+P6QqHOjTmPGEQqrcvglvwPiVd
 i8zfmzUOuemaoTC3rey8/7VOXrBpII3inIaCHihsuUE5hWlNAl0zxrpPqrrXvjHK9roxWucCO+I
 k4+OUDAKuPBCdO7fR37mCKdGdTh4vSdTJIHvy98xCH/rDV7og4OwfXdx1ZngukJNXApJENl7FoD
 ZpDoIwsb8dKlK/n9MPX7P+lA5SL9kgrFQr+/DuKGTlR3gI8LjS+ySlOswakQx1Bv3gf1c4qnxGQ
 opJXTCPs5tsl5GHr8Qg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090030


On Wed, 18 Nov 2026 15:42:17 +0800, Long Zhao wrote:
> Please take this series through the GPIO tree. The quirk, the PL061
> conversion and the Ambarella layout belong together.
> 
> These patches convert the ARM PL061 data path to regmap, then add
> the CV75 layout. They also request ACPI GPIO events for an external
> irq domain, and remove the gpiochip before tearing down its irqchip.
> 
> [...]

Applied, thanks!

[01/14] dt-bindings: gpio: pl061: add Ambarella CV75 variant
        https://git.kernel.org/brgl/c/c60131b775b56b770cd7704210aaf788cc2020f3

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
