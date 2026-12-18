Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596618;
	b=1wMvHgGvuxJW/ikTMi2D3CnEI7UAzNokfMgFjouylKvKQ++H6MjNU3QU8CM9wSn528QN
	 X544h9PG4gmk9giBcttqZ6gYUTNfubT8oStX/owhY9lrnytaxtv1vMgEzgmRtFuIgCFPv
	 G7odixYXNgeHJnfd1CLc/9Vj8naripKGdAOjTY/OUsxxbMANGnX0/kroys60UOMw2Nedz
	 7wGUhmBAxV3yflaf4mgfiXD/3inG1Tu8dKfZ2F25b4lYiQdLYBZ88t2Q/OCuEVPX7DAuJ
	 sW6THjGc9bwN5VKuPdL84cWDYhiNkjRb/8ARdZBp5BgfW03WuHhHep1hSvtHmA6P+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
	b=a/MtUwMnxHDFA6v1Uo8aGV9E5y1ld5XWUZl/oSpN7ApLkcdfnT0WTiH7onU7YSn1LnVr
	 brBjrTZ+YPo/KFTNdWz5SzIt7j2HWAEdhhBfnDK+6ngeuY41Me9RtQF/ixO5jvR2nxOlz
	 q6tqv/x+0pfoywWEqwjVhAVxmMtg04yDg54SdrYknW4ZW33b9qvnfXM3jVl6AxYRFc7wI
	 GfOkKSJkxQBpSJf2IKNZHhGQZNRqzICnA87rswXRgA/1UB0nLof3nqaKNZ6LLfzKFzRIc
	 EPdJRno0fkL/6FAKtlFsXpSPlrgnQ6e4uhgC+pfHlEZ66x5+SqyvhAdROXzatiMQSiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CS6tn1nu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zy3313sN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFAE606A32D
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 12:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFAE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CS6tn1nu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zy3313sN
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfm5x3460797
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 12:23:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=; b=CS6tn1nuLrYoeyyk
	oVpnduEHt9PLLimlBYmOgo39MxY8OJ0Z1YyjqzYbS16cAwK2UuwIWhkAUjX6ysmQ
	U6YbzPFz+jxyoxkSqS2BaAROtgZH5zMa8FPcWC8IYg9njYM50M/a+hEeVSJLXNep
	uXtzQakhaWLDKuaiA2GIVcqvfdgNATPlzlRfn4LjmbM4dmeeviDIiYQNYSB48CIr
	CA+Ez8GswQQEgVqck6DjNmcWWF01NrKIeLqbHYZNzEWcOd8AH7dmFdCyomB9zbXH
	VfcZ1wcJzS4a65pebxj4vTiozvgbQhSkKj2euoamY0NDtLUKLyx2AWmIJYQgJffr
	kVE2Eg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9ebd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 12:23:37 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921de0e4f44so4935916d6.0
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 04:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596617; x=1798201417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
        b=Zy3313sN9mDW//VFmO5rPfn4SbVv9eGa742XKN/Kw8f03J7ESGbRvcmBFW1ifdsJty
         JzGKhjz0nai4D3QkgSCvc4XjJNq5S5lRmcDyzgbuXWa2d1EftW1dPjm+/4ES0Ick01Jh
         RQCpzlC9LOSJanxAPrxqC872tdj8p5hFh54RtKL618pmx8xcYQOeWi+4SlFJFblK253L
         ceH43OE6E1TYIqFtpllQOeZ70fDmPVngs5nciJR+jH6XHpdO0C0NR4CyMXHjnQa2HZWg
         MxoOtgqxkUSz2kFFR3ie6WNpRyEAHW7OBpiX3hZHjsu7oA+HJMofZHzHSZxmt3+OYDlE
         eWqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596617; x=1798201417;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
        b=kooOkKQZyJ8X6sWor+aHjJhmUiW18MsVUspdp+dwz3e1fLGcMNRabYlZQXqWyjzSsU
         sEpwXr6iEZylIrRIRJvHSS6iWYKs2gCiBiSUh86hfjF9qQdmU7DQ5opechTsm186DtOh
         KaaHZpQ5svr5NkWVXmKpXbWdXCae9ATUO0TWEgZEpFOgQp69W1KhNE+xi5WiG67NH6WU
         jbqIybskqf+z04d/wghWOgIXX2gKd/ZFDjNdMdkdfLNqWZGRpWS9XX+nqNX7GEQ+A4oL
         RaOcXnakdOL6qhARHHk0Ry6Jo2UwG1CsugULwbq6W+tGK7Gi7PAYHQHQ57GdfJ9lFs2t
         itmQ==
X-Forwarded-Encrypted: i=1; AL+hErEX30TK0uahZj3ATEKw91jTYEvDgLv1zMbZenI+h6/bPBq4oU3tfMZFqKgVQpHoho9RInocE2ZYfZ+DbPd0fLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFN4pwPTJZNuV9eJA6zJIUmpP/Yy4lE2QO4knBHjGMXSVMqqnkR
	2WnBLLRfoDt9OpIk+ckslKvjEkkPza9Wwn7YtCNB8SkSZ85CHgkS/l6k+teA70jgerOftLGHKzf
	mA/Sv5S+P+XFAXf/Q2L82uX8rCgIL7xQKc4AIRf1ngplcfPA0NC1nZKWax382YVSSFr4x8SA=
X-Gm-Gg: AZFdTZdMCvf2ncJmAJIWfR8SMjZ0p+3E3ZmuVSlhqLHenD7YFdDnTTHzGR8PMLWZCxR
	MOhvdKem1ZavsZEA9hRsGCCNjtsYjPT4/EvmgTHWH/KWsuu/qjgv6Nwnc8bjtqzK94lfv8O95de
	qCCaRdf45dUUYoS6VMKDpseSR6QDqI8bgJhrvhnIiuP3weSnp19R1w2fa9a8xi0OvwIXa36+F0s
	ciohUgPc2T3mcDTdYENdQh2UgHcYIruEHHhrS5Ag5vkshV+2UC+mdYJVEhT3O90icvLzUNr4xIT
	5kuu/pRl9QL5Aqn6TcH7t+XjKn41AmjHuvkm0rsf4Sone0wbetnrjRuovN1pt/OQqjMVNclJR3Y
	v1FWjNW+04Rj4mg/xWmuKNbDx/ueRm28SoY1nfyyxXPnMfnHI6r0HuBTDfrr5kxIYY5hrH8P95h
	q61QKUZw==
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr858639785a.2.1797596616583;
        Fri, 18 Dec 2026 04:23:36 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr858633585a.2.1797596616044;
        Fri, 18 Dec 2026 04:23:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e93546sm257995866b.26.2026.12.18.04.23.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:23:35 -0800 (PST)
Message-ID: <e90a7ff2-ca28-473d-b31d-b29a217b1b28@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:23:32 +0100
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
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261106-camss-isp-ope-v14-0-49c426cd2715@oss.qualcomm.com>
 <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: fuU5HLG5ojwsbj_sizO0U8vNKMEpu7nG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXwvLx8u/EgYR7
 R4h4UwZJ6BwvYni0q9I35mGFNqV/mBjLKqy5pTfgv1TGjHuL3VPx39uuOsmyDFqsFy+myqfvdDL
 VQdfn/Pa9tRPoqgU3eAecAtm+2mcB5M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXyhaHV6MWZM1e
 rA2RK6kf9ez1NfUilb9xVxkFjtlyBVbM7bYW5yIFANFWnF1AXLkzi8KdHZcSrSYvOSl9Hl0EG+z
 L5H3cnXvIwDxo9HV4p9fYP2uFQJZO5NshiE7U/npVzQsf6Vz4SVMX/t7ZiooPCL99uUFMnkAmqs
 RxJiPfCOak4jqGM1Hpm2AhlNAfYJiwHpHSI6Fe8H50eamaVnHlFevt/sWfx6420Usd/9qSIEP0D
 LAzWpX16oKKeY1d3kxsejPNDCZDPGxWrORwG+xbl0JqBXEVU2BSbPzYo1th6R2idi/bgjW0xTfk
 7iqa4UpwaYboqyLsjI5hqbaH0nWKRO1itrh5TTGAc7QJr3uq6lC5+iHziDlcLJTR++qQvit1pkR
 +VQm9GIdFPEflP4a7SQAmxHa78kdnGi1lx8pVwIGJdh+w1AtjU4iS7sFuYcxLpWfzOjWB9CQf8R
 BRv4Wmloq2JDl0Q2/Tg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2525c9 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=S8kDzppMmWJMqCPq1XIA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: fuU5HLG5ojwsbj_sizO0U8vNKMEpu7nG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180049

On 11/6/26 2:55 PM, Loic Poulain wrote:
> From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> 
> Add the Offline Processing Engine (OPE) device tree node for Shikra.
> The node describes the six register regions (cdm, top, qos, pipeline,
> bus_read, bus_write), clocks, interrupt, interconnects, IOMMU mappings,
> and OPP table.

[...]


> +			iommus = <&apps_smmu 0x600 0x0>,

This is the CDM stream

> +				 <&apps_smmu 0x620 0x0>,

This one is for OPE reads

> +				 <&apps_smmu 0x640 0x0>;

And this one is for OPE writes

And downstream limits the IOVA for OPE, TFE and CDM to

base=0x7400000 sz=0xd8c00000

do we need some sort of a limitation mechanism like iris is
now fighting for?

Konrad
