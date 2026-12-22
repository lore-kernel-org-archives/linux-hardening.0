Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954521;
	b=bhVENxsrv+UdmDX7YfAbyITswJf8nXFQEftbeQoRpW3w7UcpdA5L6XARLTSmC4HhAPFC
	 CNqyWfuMsHskXK+AVMutuATxWoO2IZWQ1btPR4Pc6Jgu1smVhboxMyuXqtCF69WeXhMVk
	 1yF5+nj4chvwvbeH7Wd8JLwBqroXrjbPXlOnvtyk08nLGRTQxPhUsTgcgAMDgLIy9DTEx
	 9v5pCMAD9TLm/jivjvMc8oJHS2lUqVxctU0Zf8E24PrqAwVEMlURL6Z1OafgFgoxDdqAN
	 CcM9ZRv8dfONZokxdXmN6rgq3NiYX+cV4FIP9J2C0zpzqS0p4GCKjJAUXbVwpwOg7fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954521;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=;
	b=2mjYahCbT8ogNi1uTvW0iXA1ASB8o4a0q8B5zi5/is473ailZ5M3OPOXYUsbJ/wWApXg
	 Hjouc4GD9YxSgE57up7pvZ1rA5Hkad12tD7BIHnx8AjuPRosPNIvXHsO5kiAjZbquyp4D
	 jo/enVg9WKvQ0HGH+WM8F6FOjYs7Kj5OZtpPTLKa5oPEHN+x44Ixl0KBE2LcabIIBsdKD
	 3EtgK+W6fmsn5wecUtw4yH1wyA3TSBcoqMeK9KrNNtUhKkTlWlv5/UpGY8PgSRchRyxQk
	 OmbNR0ZCneENcE6mYMzy6sEj4E4YWstcaBLW2fd1tpKCcO2rJk/3R7DFRljYach7qrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KqMuYxOv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOWo1ROv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74BB606A681
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D74BB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KqMuYxOv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOWo1ROv
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELSo31303997
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=; b=KqMuYxOvW3gxvwYp
	4ZYWukSnTJzrBbTZT3qI+BdE40dSx/zPlCcO40yWJY33KUlXlQTNCkVQop2iAyTs
	HQmNNZiY5WGwH4ablrvUB9E+7Xf+SdvV6b50YGrJ5RYEQgsAYKEuG5WhqPBcYXvc
	NI+yE0W2BwVtOAIUSb2HFy06OXxKf0y1fBBNlzou8bWSpJW3+mcDtKpPdUIPqprN
	pAULd/BIrLWm9RpYggd7p00uJuofozYkNy7kpMZFo8MEHxJxcoI8SCkSMZhBO/zJ
	SJ9mVS2BSJ3GgrfqOCUBQtXzEXlvUL/bpyjX1Gw3ELgVy2c29NARQfgfgN51W7yt
	iz52HQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta96t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953fd87160fso160529185a.3
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 07:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954519; x=1798559319; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=;
        b=GOWo1ROvPfB/NrJ6x7uCQiC8ysrs1/KUy081CTyNnEMSVkaj/z2Pie+SaA6UmPIxzt
         nJW+wE33ioLtOaTZEN2ZIy8GN89HSiMiFGCQf2ls2c9bocPCFOaKQfBCQ2Zdd1GrGdss
         kUWTBiCjVpq/4t2Dxp33TGvwhv1cVTAeHbr6bCa/kvBEexs4YhqcMG21iU8WbKiF+wxP
         5+9fIW4m3ORlJy5Is6afhSyv8yx+8LH3pVVqQgZXbSvCxd2JKi1pHyOIjMnToJtZwYYr
         gRseLlM1rnEheVnzZb/jjI/bZEEgU7Bp6b7KIsuFqw/sPJmO4eyBWHRpUcIecFBU6GTg
         0cpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954519; x=1798559319;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=;
        b=KAjQIy+E397twwf4c5tVzI/LU5TwQ94VnXUGuKBmwxK6t3VRPiaFGGV7Ew8oCx8kPL
         8IzxOPQiy+InJEvje8DuGy5lxQCjd48hivqonGRvTfW8uQfpYazJe1QYoSXV23/ccgPM
         s5maj7mmj5hVeSPJ5ibUxuc6dd2RDZ0R9NZYWHX2xL/xFtQpdWXx9adrId5ZzFZVU8+b
         g246IOvKr+dq0hOvhK03KOLEjDCTuYJrH4g39vRI6kNwISRB+t4HM+CETAaVyjBuK8cv
         b+vJeHyF0jouOPee91YtcjMMjyJ70u2RE8oP/XplAfsmmok53AXDpK4SH/R1VqRw/oQY
         qZ5Q==
X-Forwarded-Encrypted: i=1; AL+hErGMjBeE/b5upDI7YEGicQLGhlC3DaPWI3biYp21S35OnufwlRLT5K1U9voNhqin9CY+EO2K6Iz/jPAtdAoFCKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkmh8r2Ukn1yERD0wnWnhxNURxN3KoobNIph6DE9pceO7IoASK
	/HMo43nYyRf0cNdZAR+f/HXBMVrUsa1kgIAgGtpkyq/7D9qj7tEV3NNcNybzb/ujNny79zN8/Ma
	b5WT2eYdtLN2Tz0dMrqyLqhMI0+LTJCGA1TKuKVVgSoAyS+1858ubyz3VH3XYuwiElYG2o/E=
X-Gm-Gg: AZFdTZe/D2KAx7Kb6F8h9RYFd8RBjbAZERz0Yllg3Dnb/9A5Vi0LSe5cRixziIe0IR4
	30JJwkuwHmFHj0zqtyMWU45FzzGQ3qmG9XjdlgvJ0YhSQKj843z/4j1NFwsprAdjtNPHAUDFhb4
	XzsbkfeUuzcIVVXrJ9YkQEdhqeuiXJNWYObftfRPwWWg0ehjEX4vKSqUnCB4OBxdxz5NLpIf5D4
	MCRK1dy/LaI+wiYF7jZ6DX8t09sOrt5ilmhevy1UlALjHHARd4ol0nS7A+0sLlO0HXxeQKKk0L3
	413rD+R7acYU6AWbLD5LQsMETwh4qkFoNxSX6lFGgkEfmif/bJivDRElB9vtCOthaJxGa3jZPds
	OA9OopydKKPaOgYtROgC3ZLsE1G/WkwuMa0V5nBaJW/wSVGqBiy2SiW10CmVQsfvmZSqWVg7M69
	4iFL0nnIVfNmRh9o+9OWcRjlKARXYZXKMcq0WG3zw4FNxPl9DxQkk4ivYQrRdRNG/jQgOhT6+lH
	jv1/O8P+Yf7Yw==
X-Received: by 2002:a05:620a:a8c1:20b0:94a:b576:ee1e with SMTP id af79cd13be357-9562c6cc0bbmr287064685a.67.1797954518944;
        Tue, 22 Dec 2026 07:48:38 -0800 (PST)
X-Received: by 2002:a05:620a:a8c1:20b0:94a:b576:ee1e with SMTP id af79cd13be357-9562c6cc0bbmr287058885a.67.1797954518354;
        Tue, 22 Dec 2026 07:48:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:37 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:28 +0100
Subject: [PATCH v15 8/8] arm64: defconfig: Enable Qualcomm CAMSS OPE driver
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-camss-isp-ope-v15-8-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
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
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a9bd7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=NEAV23lmAAAA:8
 a=EUspDBNiAAAA:8 a=MWvNLhr-pL88feDBzY0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: InVCTco0Y05XC954Xp30XQ8o8ejzrbZd
X-Proofpoint-ORIG-GUID: InVCTco0Y05XC954Xp30XQ8o8ejzrbZd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX7xH34aGb/QEU
 pQ83oh9iNFUI5z33mytDYovzbUVRu6rDdOrROl9+t4x3/3IGbh5T5bJoiXq1+T/OWHrJNqWo2n0
 Qd9DvzjWQg9ps8sicfnun6ycz67YW94=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX8dXx4CbzsrH9
 vZ1ZRjS9GBRVFi2n10Rhni+e9ZEfaWpGoxAyd2zc7YFy8ZVWW9vqxPpFM5pnBNG7Tr6gdVBX2ge
 MGBW8tAJ9yymiyjRlFIjbooqrgRHWykKfyH+UG0s/USJ7Ki2PpsPViffvTOBWB0dE4g1x/PFqkM
 lNhLIyVZwc6SC/7pNMlePSRoqrduYeWkAYJbaJ4Ruewqhj53HcPyJwe5xrlynGZJfZcLLYJ9Kfg
 QPHrb1DK+o8lhfd3jEKBwDzS3wb36Yx2+XTk+6xLVrodfQZxwpbh58IWv7aJcICuNvjEesSb36x
 TRczu8iR9xKjURPOqAr3pqgILt1dHzR6jz2ph2p0NRZ+oug7/uvVfgeamLRiTvPIzZ6rAxCbf6O
 8F6LlKnWX2Xj/KVRrr2QoQ4oFEC2MtDei+gk4lAj6dh03W2DGlRlynIQdROwtJ1LumY3floV07k
 L01fVSKDTkpTR2JHQ4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Add CONFIG_VIDEO_QCOM_CAMSS_OPE=m to enable the Qualcomm Offline Processing
Engine (OPE) driver, an image processing block available on Qualcomm Agatti
and Shikra based platforms such as the Arduino UNO Q.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Link: https://github.com/jwrdegoede/libcamera/tree/master
Link: https://github.com/loicpoulain/camss-isp-m2m-test
Link: https://github.com/jwrdegoede/libcamera/commits/camss_pipeline_v2.1/
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..270895231544 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -948,6 +948,7 @@ CONFIG_VIDEO_IMX8_ISI=m
 CONFIG_VIDEO_IMX8_ISI_M2M=y
 CONFIG_VIDEO_IMX8_JPEG=m
 CONFIG_VIDEO_QCOM_CAMSS=m
+CONFIG_VIDEO_QCOM_CAMSS_OPE=m
 CONFIG_VIDEO_QCOM_IRIS=m
 CONFIG_VIDEO_QCOM_VENUS=m
 CONFIG_VIDEO_RCAR_CSI2=m

-- 
2.53.0

