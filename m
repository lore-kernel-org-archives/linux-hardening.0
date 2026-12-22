Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954519;
	b=koONcv4CAC5EI1Hu+blNYJaN2mWwe9nOBtOjJyBH6i43flucMMrLlBmqq9Ra28ILMK1s
	 m/iwAWmDlF54osqGJRkQd2JHM+mMOtFqf9LdHOdJT8tNVKbzMkygmiw7PPAsMnBHvz/Vo
	 genU/bYhJaH4CLKxrtN4/K7kkx4k3AYFt34nmX4hcx2vc2Hj4eD4PvMTAM4VRfTSm14ix
	 rsDqk8SDwV/QTuD5bXlbW0FQ44ur5DouvLX9m2liWj++YsfnRQwzASPmV+VZajgLFM7qz
	 io3wP8fnkkAEaNHCK5Ag65jhzqLSS7NAJhRuKEoEHcWqfLeHVWLs4OY2y2CG3OeAWOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=;
	b=FmhzK+c+PKZjK7zeKeJ/D/Yg6lXhjRkAdmPYjawxWH7e85qLteihz8+oBjd6QdDMfpa4
	 +NQe7K0lPUWRLj8QTigpLgX5ll+6zBQmVThsKDUUslTIbpRUyJ17ARGYvvW5Ln1A2ko+z
	 4mBU05l7nNJZA0OrvqTUXsPl3Fq/w6yoFH3PPaNoQR5K+GR8L61c7P1tyLH3i6zWRh3g9
	 S5zour2oVOdt+gjolTQGandxmWnTOlcqQxRaC9rSqRl24alS/tGq3hPy+bWw1yN5zpNnl
	 4J07f2lj/9CwJ9D5oIRkas/c8x268UVgH3p31Ct7gbg7iNPOQ2tZacPnPkLQnD/nNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="E9/JFg5G";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USdGl8oX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA1160A260D
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA1160A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E9/JFg5G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USdGl8oX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELeTr4014844
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=; b=E9/JFg5GKIda6MPS
	XsKrh1wBL0xIN7J18BFETi4T79uOTkXKJAWMQbjhMO6PDq6zGlHRN9Vi+TrLeI9y
	WMrUtYpSn+N6NYSeD1b57FKk6bCQdIAs9zJ6HPboMZv9VYCrcmnu7Td2LBKFub3m
	89m/QVNCiwQo/Rfsdl3H3CLEBhSMhmrnMUVOZEIGZ1rQ89eCuPF/tBK3rshm4iBA
	1cZd1Fkvw41b8hnuJegdqKvTj7RbjcImStC7fJf0likn6RKkxezwLjIuobEy5k30
	G8yD4sVyi+KNZNO+7sdXrfm1D5oEfopWKkM7P4Ltr3AZj62aS/7+lD1Hrm/TxlbI
	3MNryA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww14da-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9538d0fc59aso182027285a.1
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 07:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954517; x=1798559317; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=;
        b=USdGl8oXrUGkoTWchWY3BB4aZ1tat4wP8EE0gBFnX+594yYMsO/yq3zutDttOOp7Mj
         taQSIcyv8CXCh/rV4ZWgjTD8geYUrUfkvpz8uaLPPJJUjWMhxdGLlQ2iJ17CFjrZD8IW
         EhC3ye3q0zeLojm/VxlQ/J9NGPMKgQKn66EUNYN0h1GW/4SAKV3f2/OSxex4p1FGtmrl
         pnmkurB4YhyWrnJW9aJXmhLiwe/MK/uIi2zzKfaVg0eW77Ocyiame3DsUTPXJs1wXmto
         wsg1pHi2AtmD/ElKSCHeMCHeJe+df/ajcT9XTu6DUNMTdnSZgS8BnMWyBKZRasNkFzZk
         MBfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954517; x=1798559317;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=;
        b=sevWUW+qrxbHjcwzZ3dC7x0jNXMHjqN5BcAJ864dKkBIXhIMxBkPR153laZBycjuXt
         GVTUCwEaKbfd4mi3dMdbqL8r3fdQ84R3EfWemO9UzGZwVigLO4HQ5S2VkHqDncV2njNl
         Q7dsY+PXp9ql6Z7KZJeTjF6kUdoKrTud6d2CJpae9Gi8ryiUnGhgaI/zuR3HY6n4wial
         tC2VMhD8dpf0xd4vx5kWJ6w9FuF83WvPggTk9ImAuroCHv57ydMOKvcwCO2cW7Kgkhe4
         DGtM7qCZwpY/bzzQl1xSZMQp6S6WCXOjJWfJVyhDYMh18bPqAiSdZ+LIMakx+5S72qH8
         Z99w==
X-Forwarded-Encrypted: i=1; AL+hErGw7kv9lnz8uxWn08AC2V5dKyw4e6Cz/06+I6gczfl76ZYiDxHDCl2NVMEOQ0uskkpVuEf4L3lOOZK+nw+4sEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLv/sdmXHckHqPVnk6sLiF+/QptYyVLHTtgUYzzAjJvPMpVRAf
	PwqF2oDlhB8tJcRuU8t2RIejuZQpyAfJb/JnvPuE91H2sse9vc7OyK/ywbtPz1QklgocW4F8FEL
	5vyNSGi8r5FV11pJDo2Y+jENUsW0VJQG8D61ypWQInu1Qd0FqGI+BoH8C5QPzPg1cCZxHLmY=
X-Gm-Gg: AZFdTZeUJd+QR3YuPDaiRpdHz1Bc7VRLtpusGHmompgjDnx2O4LcyuYIFr92qaj3qu5
	fFzAZLiWfF93obqs2R4TrrTzf0wEtUsO6PYHSdUy6uPFp8bKLrW/yv7UGMvhfVlRZ2kCcCa0QnS
	dxJMAaRMGnlF+ydBnAUYzvn5WiafztHG44A7KZ4aoWmWXkKs/zrEUyJ1g4+e0/if3kqm9t/07PG
	gMwj9WlRYkqfuu2wzUUpix13iZjGCt99kRjvg6yWvMUtCQiOaNAEdDvIW65v7/ZoNtll+tK1zLo
	AbB9ClZnM8S88j7tt3zVL6GiW346gtpNVwz2Ymw/3YpbB0wN8cOa8Vim5Ze4gviWiFerj9WbZST
	tqiJzlNLKZcz99n2zU2Fz5B2om28KzX5WOZ3W9fS4lJE/BNbGhXPD4OzO/Oiod9faU4PZzXtj7z
	wzHMQVFpiP0YQ+OA7QHpuETYb70dVR2zcsM6/Tyqhh9oBjP6JKQhAUfBSQmL5ewTQ/0P+m/KOCE
	eQa5aK7ALGwrA==
X-Received: by 2002:a05:620a:f04:b0:94a:934:6e97 with SMTP id af79cd13be357-9562be121f0mr391381085a.50.1797954517021;
        Tue, 22 Dec 2026 07:48:37 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:94a:934:6e97 with SMTP id af79cd13be357-9562be121f0mr391375485a.50.1797954516514;
        Tue, 22 Dec 2026 07:48:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:35 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:27 +0100
Subject: [PATCH v15 7/8] arm64: dts: qcom: shikra: Add OPE node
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
Message-Id: <20261222-camss-isp-ope-v15-7-ad8c9aa52cef@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a9bd5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=EzCDy3pf2FPqfMyO2-oA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: AGjUvpTSfuzl7DV7QCXHOv6RxgmtLrD1
X-Proofpoint-ORIG-GUID: AGjUvpTSfuzl7DV7QCXHOv6RxgmtLrD1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX9HmKrdST8Woz
 YcYsBBiM1lAF382FJb/inZsJxBnLIgAUIr8akhcTFZJ32oXJ5WyKg2HXTNgE+vA444J+k7l3MlD
 /zNObv5BWo4kB5r91OD7OLsIDWZAIa8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX1vX3WEfUG4cP
 8C+0oe2EPXiIbrGHkPpsE4HKowey5rzoxLMBj8bteF4CyUwz5fron2fyvHLgq05MNK82lwwjn0o
 K9z6qATs3w/Itr9+bavgph5frY7hlm0izwy6OdkCTHd4YHuy+OHW6KPkS29K0rsBHj48za3mKly
 GNaH8jVbAr2PwOAVP8YGHeVgjcsqfyhDGHE4we8ChDr5KIAWVSlUgpeNFpI3k3s8plbrNbTPcjc
 pzqM/heJlSL7J7UmT3dg6k9HIQUIDSUJgWPpyHs/kzP0XUZjF7IKnq6fD8mRyrbTfCFVn3jvTH8
 mGlxDuMh9ArIqtfP+OzQkmufQm77yd9RIYB/QR7ow2zz6CuOoQXCOt3il1GENH5RbFX7sMJSMux
 /iiJggYnge4j6FXgXQ2c+oefRkiRQAN6BGjhoCacLva2YnVaErxQv36tKsHFCu2lL1+eb8vNQbV
 EGarB+akib7YX50r0lg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Add the Offline Processing Engine (OPE) device tree node for Shikra.
The node describes the six register regions (cdm, top, qos, pipeline,
bus_read, bus_write), clocks, interrupt, interconnects, IOMMU mappings,
and OPP table.

OPE is a memory-to-memory block with no board-level dependencies, so
the node is left enabled for all Shikra boards.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> #Shikra CQM
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 76 ++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..9eea7c6e7157 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -2322,6 +2322,82 @@ cci_i2c1: i2c-bus@1 {
 			};
 		};
 
+		isp_ope: isp@5c42000 {
+			compatible = "qcom,shikra-camss-ope", "qcom,qcm2290-camss-ope";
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
+			interrupts = <GIC_SPI 209 IRQ_TYPE_EDGE_RISING 0>;
+
+			interconnects = <&mem_noc MASTER_AMPSS_M0 RPM_ACTIVE_TAG
+					 &config_noc SLAVE_CAMERA_CFG RPM_ACTIVE_TAG>,
+					<&mmnrt_virt MASTER_CAMNOC_SF RPM_ALWAYS_TAG
+					 &mc_virt SLAVE_EBI_CH0 RPM_ALWAYS_TAG>;
+			interconnect-names = "config",
+					     "data";
+
+			iommus = <&apps_smmu 0x620 0x0>,
+				 <&apps_smmu 0x640 0x0>;
+
+			operating-points-v2 = <&ope_opp_table>;
+			power-domains = <&gcc GCC_CAMSS_TOP_GDSC>,
+					<&rpmpd RPMPD_VDDCX>;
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
 		remoteproc_mpss: remoteproc@6080000 {
 			compatible = "qcom,shikra-mpss-pas";
 			reg = <0x0 0x06080000 0x0 0x100>;

-- 
2.53.0

