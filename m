Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954518;
	b=ZIXOVzoA2wyW1XqXUWe6Ck48BTTcP2jOIlx/BvpDjD/jxcMI+Ze/ccfwpk/WYmkIj/sw
	 6LyoYsffnOLm4f+RQhncTwjWWzfdcOiv14gDVEaH7k6q2SsihR3G8hxr5n6A1oVft5iRY
	 h3BAb6PHWhNfFJKtwjALm69mTWTbyLdsj69kfAiXKupHDy7wfvtFlNUy667PpOvzPpVpH
	 gVZ3NoKVvRdCYi704lAJjlrj+LjBmdw4nXI4gwfJSL66rViDJ4hyfC3xMurMObaVeEQ3v
	 WNPmW0/uN/15Ej6zW3296HVg8JcJ5Rly7ZRoLEU385RpJVltdKwLY0zu2HeNOG667Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=;
	b=EzMYkP5PIb0EiPnPkC06NQgJDBTuXu+KJ3GpIg2+P9iTR5n12VMAbPE2PvG/m/s1pztl
	 cR2ostKE8htWw+ndUqzQhN6S9mncr6IjBGliJ9Xm/Wf2/J+dYnfrsJyDDsOIHU++6m1sk
	 cxApFGoV7iYkBYmcUemMa6Fq4RBDQ3ZklzYQcKPXHAVf9EZ7yCoHTkOnUVoL4jBG4T3ge
	 ACn7UhonsRh8OeCk5Kobj1vqHltHWvbJ2knSIpGe5k27vdeoczW5EuWgnunpB19efCSd3
	 yW8eLI0JxEWkiprEFsw2ry2TWAfubdclGejQHMJloDAIlDfr9W//tH51L+Laf1y6Vqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LxxexfS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NE46AfPf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562E4606A6B9
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 562E4606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LxxexfS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NE46AfPf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELbrb3716824
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=; b=LxxexfS6fdO2ftWY
	KsNNIPfvebwUKJZI5D1wbtRsUb35h3x0khyNg75OMpVFdP8iB+oHUfdRGDQSJcAm
	mflq2P26eoeL0Ds4bIviPk3yu60i5QWFvPwTCex79EjgKRK9j0WKXP6aLD+OLgGQ
	Oxe2d3JNv19royuC3Z7I4TLI566YyzW1HMoz/DqqsiOi4VbyNLDTjAVbzV9K1aPN
	J1Gji8i1eot3obcHL2G+ZxuXQFvpdtxuzfxY+sJvsDEZI+eJqTn4wQFeIwFOgZ53
	m7AWLWjl+iTgn5KwJbA5JTU7dMtt50bUs2YbUiNrsqzx0ZyDwvLUS9jzvq/gBu5/
	Hj0vRA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj29aa1b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:36 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9524f0b3854so222944885a.1
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 07:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954516; x=1798559316; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=;
        b=NE46AfPfZVcCpERIa6FH5I6SH2FSeZym2BLbiO1cxlpIzUwY97PSw9ZCxDLWkMsMkc
         +FZ1BLczzOeeSTL3tnERYmKc1UHG/oJV4qiHtcsjuI2pe3maOEoRfIAhjw/HLYHIgBn1
         dvKJpIRZ5dOQlftSwSESuA+a634K9gaG5gaDE/AU9ffZsVVxN5oYBWrkPZPOZoLL69WY
         4YtbffEWEY+eGXNkVG7EJmGzB99tmsGMn315BP+eeHyxQtoxJ6DZ7uVYPXbVhSZR07bx
         Urux82gfWNEOJzXZSLQq7grJaYHV83wXihRX5vbYI+ztrJcaFc3fkbVdmVVF3csiaADz
         1hZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954516; x=1798559316;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=;
        b=mQMJlUpkjg2aLXUM4F5xwyQ/F9OCEK8STWgtACzwPs4CwX2UpHX3AvhWdH1ljUqFl9
         MYxY2+bYk202SYe08puVUs5ZM3sNCL8VR/Dtfq7JpJNkSr3flKVi/rNIkzNO2uxONnfs
         DgYEn9S1VHVS5DJkveZo45JG+P3uW2cmjtfxJiNnrOT2ecutv8t3QvrQA1tMKdsXmrJG
         T3jTv4EgpfylovkNoRiltWjnizZIRhpZs7hNu7nxvbOP7whmhh8S70fCdkSp+eucVDbV
         uczL1lFxaAmsAXPyLVlyj9DLeKAI427KMVrGdCbzgg8D7viAoDmFAHpNnhD2IDRf7CsD
         9bsQ==
X-Forwarded-Encrypted: i=1; AL+hErHshT3KSfVShQjHF8qMgzWyViHaxORNx9eyHGBuLTWCV1ERnQuKpDPo1AN9C6uYhee+hzcSIgKbP5RKF0X5ULg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOVGL0/GPwwBZXS8cMyvHd6jDfAHWcQY95WgCGGidNi+zQW0To
	5H1N9aAgCQI/MyMZt48M3wUUFxUvTVUnHk9lDiTXGzCGIi8Q9ZwiaHbG0OIYAsdDxMMO57on5dv
	pgR75dkGahxeGLsArdYE5MYm6h4CKCPgtO+68AQdE38K39ym+fA/UGq6kgkOq3k120LBI1Wg=
X-Gm-Gg: AZFdTZd8CK1HMSLOgU0WbV4mP2sXvTUQAdq1PFBXZPah5Q7p2UZW5Y/d5x8Ugo9O6vs
	Vsj5TS5/7o8sJYsLiljkWkP3rr66Ijhp7aZy2NsushOaOzfn7JaOj59xgzhGgxiMDijfj+YdN1r
	Jaoo7BkmISCjaFAQ/XT2Xhmis8Oho19fHD+r58bO4c2B91YZgo+3doYwicg8YevRJB67cmn0WOW
	fs81XGTKdf9/QwqiA7TeO/Sg+fosuQvDE5fOCCJHpZRP0qXRTIih6o0dBh85SLHT2vzfG6GaKH9
	Drj7DKH6NiAu6cS/vlfwzzbTfFWnW99IDvG/Me0/qmdi2KF4Mf3zmeU9spxmwk1LnMqat6/CI94
	97geB2HoVMNVNDRSElbstHYsUJR37ONw0s6KjZRYgAxi05v1ZzzXSmcSzDc9tWVYfgWPjshspQ3
	BBclCmtCzzvRinv6OsgoGvX4ePv7AjhwDdfDgke6OXOBWnUSbQS9LP8IkpNOIpNAIltmWfs2uW4
	NupXlXgzgmoFA==
X-Received: by 2002:a05:620a:4109:b0:94c:919f:7867 with SMTP id af79cd13be357-95627c1ecbdmr420581985a.1.1797954515626;
        Tue, 22 Dec 2026 07:48:35 -0800 (PST)
X-Received: by 2002:a05:620a:4109:b0:94c:919f:7867 with SMTP id af79cd13be357-95627c1ecbdmr420576485a.1.1797954515106;
        Tue, 22 Dec 2026 07:48:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:34 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:26 +0100
Subject: [PATCH v15 6/8] arm64: dts: qcom: agatti: Add OPE node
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
Message-Id: <20261222-camss-isp-ope-v15-6-ad8c9aa52cef@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX5UsZhb6BEYYw
 yM89zz99+giy19ecJulegrjsUty0Yepp/vcZZpyoGn7rHPIBTzl/t9T6YLTkarQg+m3T/oK8KgP
 JH1jmajt9L5xqb7ic2uEIAHi9SwxNSQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX7Vsc30BI41si
 FZEez/WEXlTL4otfkYw2jaliu61DeFeblYZ5N7o/3JYBmN9TqtElpE5SJdGu+y3+mY0A/fYtPOG
 axGScsj7ijnlgrn7Bb3VrvjM4uwIrQUIsVkZ42CfLui11fXizQnrYe9TjyEPJGKYe0AVdn5RHG0
 scWnYAHFp+JC1rFSFKJbzQqB68+OQjFReAh6K7ZrRQgo9Q5huVXK2aE+Dg7XoRN+s4V9qhKHQ11
 Zj4XbEjMLXMewWwzF+yjHdx013jRNUaqXb0E4WLfp3uKvb/6pc6d5GZmIFYGZU84BGSRVX86QV8
 pDhi3Ft7VAu6/vksVFre+V90Y9QVUSyJGrAiQF8UK2DgEuE3DbS7/3sGDN37y1LZITL1U+gMqU2
 Nl61Na9P9M1E4ySZ3Ne1A00IWArsOLW5L8SykMZZDcZl78S0v+0OkzHKDqxpjlxxqxEYc/0poHF
 Z4gwYMXYU0E87J0X9IQ==
X-Proofpoint-ORIG-GUID: PKVNiBjCdTQ7Wc2niJM65Ukx0xwun-MA
X-Proofpoint-GUID: PKVNiBjCdTQ7Wc2niJM65Ukx0xwun-MA
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a9bd4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=1BEw5LmG3YzgyHxDt7YA:9 a=_whCzp9ykyTPiyYt:21 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

Add the Offline Processing Engine (OPE) device tree node for the
Agatti platform (QCM2290). The node describes the six register
regions (cdm, top, qos, pipeline, bus_read, bus_write), clocks,
interrupt, interconnects, IOMMU mappings, and OPP table.

OPE is a memory-to-memory block with no board-level dependencies, so
the node is left enabled for all Agatti boards.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/agatti.dtsi | 76 ++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/agatti.dtsi b/arch/arm64/boot/dts/qcom/agatti.dtsi
index 5c45a644b270..35301002ab30 100644
--- a/arch/arm64/boot/dts/qcom/agatti.dtsi
+++ b/arch/arm64/boot/dts/qcom/agatti.dtsi
@@ -2061,6 +2061,82 @@ port@1 {
 			};
 		};
 
+		isp_ope: isp@5c42000 {
+			compatible = "qcom,qcm2290-camss-ope";
+
+			reg = <0x0 0x5c42000 0x0 0x400>,
+			      <0x0 0x5c42400 0x0 0x200>,
+			      <0x0 0x5c42600 0x0 0x200>,
+			      <0x0 0x5c42800 0x0 0x4400>,
+			      <0x0 0x5c46c00 0x0 0x190>,
+			      <0x0 0x5c46d90 0x0 0xa00>;
+			reg-names = "cdm",
+				    "top",
+				    "qos",
+				    "pipeline",
+				    "bus_read",
+				    "bus_write";
+
+			clocks = <&gcc GCC_CAMSS_AXI_CLK>,
+				 <&gcc GCC_CAMSS_OPE_CLK>,
+				 <&gcc GCC_CAMSS_OPE_AHB_CLK>,
+				 <&gcc GCC_CAMSS_NRT_AXI_CLK>,
+				 <&gcc GCC_CAMSS_TOP_AHB_CLK>;
+			clock-names = "axi",
+				      "core",
+				      "iface",
+				      "nrt",
+				      "top";
+
+			interrupts = <GIC_SPI 209 IRQ_TYPE_EDGE_RISING>;
+
+			interconnects = <&bimc MASTER_APPSS_PROC RPM_ACTIVE_TAG
+					 &config_noc SLAVE_CAMERA_CFG RPM_ACTIVE_TAG>,
+					<&mmnrt_virt MASTER_CAMNOC_SF RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI1 RPM_ALWAYS_TAG>;
+			interconnect-names = "config",
+					     "data";
+
+			iommus = <&apps_smmu 0x820 0x0>,
+				 <&apps_smmu 0x840 0x0>;
+
+			operating-points-v2 = <&ope_opp_table>;
+			power-domains = <&gcc GCC_CAMSS_TOP_GDSC>,
+					<&rpmpd QCM2290_VDDCX>;
+			power-domain-names = "camss",
+					     "cx";
+
+			ope_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-19200000 {
+					opp-hz = /bits/ 64 <19200000>;
+					required-opps = <&rpmpd_opp_min_svs>;
+				};
+
+				opp-200000000 {
+					opp-hz = /bits/ 64 <200000000>;
+					required-opps = <&rpmpd_opp_svs>;
+				};
+
+				opp-266600000 {
+					opp-hz = /bits/ 64 <266600000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+				};
+
+				opp-465000000 {
+					opp-hz = /bits/ 64 <465000000>;
+					required-opps = <&rpmpd_opp_nom>;
+				};
+
+				opp-580000000 {
+					opp-hz = /bits/ 64 <580000000>;
+					required-opps = <&rpmpd_opp_turbo>;
+					turbo-mode;
+				};
+			};
+		};
+
 		mdss: display-subsystem@5e00000 {
 			compatible = "qcom,qcm2290-mdss";
 			reg = <0x0 0x05e00000 0x0 0x1000>;

-- 
2.53.0

