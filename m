Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954510;
	b=fzpkQbN2STmFMuIBrGZYzJTKB/A3t6uLeVR/kyI2DO8B5MHVixOCXSZ0unj2tv4GSwFn
	 58anyArFXcC1Yd3qm7K8gQTTmbpZ+V4+sJS1o+ZywrujV+hTU6ZZrDQmd6jZbgoCrlHO/
	 W2CwVueRQn8gQXalF3dYZBLb+TxL347oZ76U22b/Nm2tkQiTMvOnTK5cVfRHRGqJ6GLka
	 62YC80Jx4umLBiS9hVtAVZo2DfxJP0aVE+34kTtwrGUUJsOnDqnM46bITO73MuVHCN3xI
	 VxXaECsO+t7ylfysXlPtPucdT23f4h0aCGNcx2OvuSmEvT45nW9jqyPWWFWd6Wnm99Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954510;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=;
	b=Gbo2Cp54cY789e4XCUzJVzxOBzDvkmCWuaIkO9D6GazONfFujvZuDVrAw93OMswHYVXe
	 WsP5UcYh0PSLfFsOSYWTLjEkRCunt2BY0iDFatCBpmGuS++v7U0yjUvuxQch2NDc/kGrC
	 T/QJmI2RyAMM4ZgT/ZpOWNIlSfQyvPtZjW0LjIu3nHbOnTlR/QpG0AdU6vMYfoRDC0iCF
	 jM90wBSRicmy2hKLRiIRk/3Bt/vPiU/25KXfhbmLrBKOlYUqqHM22wH1RqBtNiRpyJ/nc
	 3Z9tKXVy8muvs/i6gASUxnaptghGRq2zFsfoexzD1G8LJtf/tQxp4XYawLhYSobGL4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bOn2qKDt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IA+7t84o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA57606A682
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA57606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bOn2qKDt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IA+7t84o
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6sex2820347
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=; b=bOn2qKDtvvImqL+i
	2gjPNHO6PsVN0RrqUBspUt4FaQn6MttLMf86uATfJNwQUIDWcObq0Ig8A0/8sg/H
	nJECf/eSv/loqIQj8gaTwTEF0OeJe01vLmpsN1AV3XqmfdkvGpaX5suo/78Nc6p6
	dLmoZLnoc/5LqgiNEzpdHWV+hrQrYilh8HzCHq5yZ0N0Zbtanq1PyAZZg/SqlsHT
	MQ+iB7zzVTO350merVXg2/5FsRpEEmPh+vcOt/7/a834TJhZ4RTr93WKMFrMncVi
	SGOW75644ImutCfybVt3pOWltiFX1xHQRH2Smzx368W9D/rKEQf2UpPSM71Vxdo9
	9EQQzw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj053g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:29 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso206763185a.1
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 07:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954509; x=1798559309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=;
        b=IA+7t84odIcpTl3SojyxuXnYE7W7yuaxt4WzWsLprqVcivJWgLYESBR+/W5/ti6P8m
         qcqaOdOnBkoYcOPoEkzph0/aZb0d/9GVsrKYbwek1dAKd7ENCYQ0QbzvXM7JImqN18u8
         goI9GH/ULIbdxjoJoAwfms5njCW87w/7jBM/pQGvmicopFQTLQ7uLcMWycJJPiVVFGW5
         arzMZQ1Q5R2QbzIM4DuDG44R74+FrW2ZzBa2yFXv4+MNwGeakqIFSQzvshTHhlaFLAe9
         X2MKEXhok07RquqdAEfuSu/EzEv6o1uYK9xSfG2QX3vdX/9iFhU5EC9r6SO4Tc9o42rk
         STxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954509; x=1798559309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=;
        b=O9YfGNQ5A9NTOqawVTifswvScbgJqudpzUob/UG9Cq5R4LMLHCCnOAxzMpeNleY1tj
         MhUEYDAvIr4Jwisp+1uFLo3i8nz2DbuanShbYwpurjkPw6T85xx9s5WAgBEd44xzKXJP
         /0A+/pSdUZ0WE08o0pZUt/eKMoSZYaE0fAL6UbibcoLdZXszsdmr0i3DaOkwCa4YhyQF
         v74m2hJgL0pCwSWbnvd3wTE7b7mSLpzVJh9BD8Q3gZsaUQWwWIAQmf183eVHLABs95BQ
         9BNtb/OquYiXvBETCUlA3Obyp2hI8GZ7A4s/BFe6KgxkQRFzVKXPsXKOX4WZ7bQg4D5r
         /p2Q==
X-Forwarded-Encrypted: i=1; AL+hErHsK7T9VBuPwGSSQp/ufNSDp/kH0rFEHCqNBT63nRhBXDXiprNNfWK4ohrXmTA6cCVhEjgDdKUxsaVhGVtnO9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkISncWTNkQtTA7eAJL3R3jnRpLfC1J/xvTXh/AOKU2xTU4BOQ
	HPlUVP06R8S+XAozREt+Ubjyc5sN0pnDfcb7LOWW6mMNRbga017oh5kkXMARwVKefMvZb5lNjAR
	YV4sz+8QFoqf2ftb/kCk2DNtOQVNr45YSzsglcDpaQOs5qbKhOIL2V3HxfNHWZx5SgaedJi8=
X-Gm-Gg: AZFdTZeItD62OSKfI/QdJzZnTyUErsPxHQl2jiNfDZTB3iELodTPzxB2KNri4cHC5pr
	7/rYidjK5OkJLgEyKIGTulrqb74noEMYmme/tltakAUdAe6xuHDRv8fATdR2C2BacqR7N3ewnCs
	dRUnfjD3DS22w3F4SNYPjNPifpwzTvSq0XGUbwsGh3llT8vL0Z+hEKCRV2ipw+1zP3s5/sQdEgo
	I6e9Lf0tjAJdp4fgF8dw+AK8w5a3V0GILNz7WhJjsMXSgqjgWDTuIs6WJ/RplvKX/b/eNXKawhO
	n8D9gJaI9y41llo0QfYvVJ2UtVHKPuQS1dc7bIHMVuVqfZ69ffxbGu6IJRUMRJIqeS3jm8PCtVh
	qkE2rNzfmvCW8hRCmNkwmMT9dXAcKIFUV+pe+FpmHhQWm42tjzc2bhjrwiyJp1gMIDTpNCem6f9
	2ji9+3yN4yoU6qoHqsfv8+KQkG6xwFDHUgmq5L3VwZPRisj3KBRktpmSwM00Q8E5PJPCP4n5P8y
	qs6plqwU8XupA==
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr682215085a.17.1797954508450;
        Tue, 22 Dec 2026 07:48:28 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr682209485a.17.1797954508009;
        Tue, 22 Dec 2026 07:48:28 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:27 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:22 +0100
Subject: [PATCH v15 2/8] dt-bindings: media: qcom,qcm2290-camss-ope:
 Document shikra compatible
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
Message-Id: <20261222-camss-isp-ope-v15-2-ad8c9aa52cef@oss.qualcomm.com>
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
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2a9bcd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=yPTVd8cUMD2GasGf7IAA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: CqbL02fZ5WXLit8ip2PyfJashCksNtSP
X-Proofpoint-ORIG-GUID: CqbL02fZ5WXLit8ip2PyfJashCksNtSP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX0SKKvkVFLkWZ
 k4Oqm7lCrlR6i+XjqWtBUdjeqOCNdIczDJi+i0lAKaW4vItAAP3PIgSDnWG2vm7NuODLGnnr+Rc
 LUvWMq+qQcBxDa46+5Dgsf+nE0sZQxw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX2O+Yp2zgJkBH
 2KeYy3U1E3dF4GBjMTv5YsDI53pxlMavoNkBK3sQx3Szw2qK8sn4FsnSglTmyO1Cnb93/XoOA1h
 D6RB5prhYQzCL0KT+SqYA05mvMOOjx8HACypkKcRTQZRtMB8PQtJpi7UgMzkk1WN1UvH+y+YpY9
 XsXak7svbzj5PcQCfOa90Pootqny4TfY8uEYXMs3CoTu9l9vZ12oPYtNdVg9xVEaxJPaya8SDck
 xbDavTkU4F39ancsheFKRga4ongMcAAPOG7R8qKRAmzZZj5l5LyJK3F46P80TCJxg548j2Kl6bH
 Kp3c5MReeHIacBY1l8SHCDeQ2Ql/6SWu7iEl7cVSzuOwM0fOePdM/vv19pwr1pAwb7LpuGILPN2
 YYA9K6KogY5eF0fYhlt33/oEMyHxSH9gzu50leYucfv427vtPRWC6E/wTEDTobbTv64ZVpFce5L
 lH3Ic3a+jlKA99VNPUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Shikra uses the same Offline Processing Engine hardware as QCM2290,
add qcom,shikra-camss-ope compatible string with qcom,qcm2290-camss-ope
as the fallback.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
index 97d37c06b0a5..16ab801c859f 100644
--- a/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
@@ -19,7 +19,11 @@ description:
 
 properties:
   compatible:
-    const: qcom,qcm2290-camss-ope
+    oneOf:
+      - items:
+          - const: qcom,shikra-camss-ope
+          - const: qcom,qcm2290-camss-ope
+      - const: qcom,qcm2290-camss-ope
 
   reg:
     maxItems: 6

-- 
2.53.0

