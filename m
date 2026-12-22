Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954509;
	b=vB/F7guQ7uzlD3AEJbhVz6rTUX8Shr9QaluU/tN3W5Bn6XaFUf5A7kRqZh2Ke0Rmbx1u
	 rO1l3pa2m8ga1LHBNpbVO4mAszoW/MoR8iCZVd8bMlKQaxQ+ZptV9f+JZkSkYmgeTDb1y
	 n6wSDJYaouByXN5sj3EtR9mJWQXMUtQumf13L4b2EwbCU/A+LoE9ajGwGmspS43bpIf4T
	 eXK//0Dn4yjp82qhG0+NyLn2P39F2/oZ85+lMRn15BT3HXSA/JifG/AjzlxLdJKQrJNmi
	 VNuaviMg4XZll6vyn8CfpxhilGGXYvYoUgPQD4X7010aIaH+HRJ+758Eph8SK6qaE3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W4p6bEHJV/mHl0j87vd70m8rrHfdqfW+BAa2MrjxpFE=;
	b=DHOLHU+/WJg1FNPbllIaOQ+EXikyWr6PmJN2GL+HrxPy0gCNAbedhRMleDPWDLXtEZhv
	 6NMnZ1gkRJX1dzqY9oUiGL52b2QNoIihKmm+RTxu9DpcylPoBvKQ7oL6jdjoikoreoP+7
	 IVOwWeYlCDL6IQhFq+aHyroXpiU/WWVI+0sFn/RmIQBhepMFhwOr/l3Ywrtp4GYMdEqVE
	 OmszcgD+6tzqpkUcMimBpBE80ph1MkJPjf11Q/4CMU1SXjB3e50Dlo0PGej+LlEwGCFiy
	 T40JRXA5DLJXq1f7PNN3vTGuF9qvQ/TzJGgRn1nw+0EFjXzi6Rp5D6JAepf0UV+n+9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l34IYHHk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZTFEeEK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B70606A33C
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B70606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l34IYHHk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZTFEeEK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELnVx4015034
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W4p6bEHJV/mHl0j87vd70m8rrHfdqfW+BAa2MrjxpFE=; b=l34IYHHkIl97bplr
	8BX6UREywj3bnS2w1lymomMJHqI5vKp2sZ1E6ZKHtDr6HQJhB2ZbPeq+/fEeXagR
	CB4TowFI3Gd8HIfRjJwNf+/bMNGo/HUXDZSlhx+atdYv3RpJtc2lSXHQYD6e/gE0
	oiCXtg1Yx11OL0sdsfTF7s1Jx3piOLg2XEH63r8oJbzXUssjaxcW/rT5nCmWPKxM
	mYYndGk0Kr8L9EnJHwukD4GJvAe8wZDpwxNxJ7zSZmW3SIwBnWEJ+MN1GM9CDBPL
	b72Nun9OANeFEmpdL2lG4yqX65KpAJ2nOP8hnSwlKFkakPrd7GK1LanRSkZlYGfK
	DuyQtw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww14bj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9531089004bso159686285a.0
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 07:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954507; x=1798559307; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W4p6bEHJV/mHl0j87vd70m8rrHfdqfW+BAa2MrjxpFE=;
        b=bZTFEeEKDzcwOyiuanyqqKqZkXYpCMbyNEggEuH1Bj2Xo1k0pY4oVSimMkR13l95Wn
         qVi98JXx9z6ZmAcYgB4WZETavN8Ga82+Jo1nO+rjmdkKK1Q7aXm0o9TecEj7UVuiB8Ic
         HEcT2A8F8uLB+oYwhSa4YYg/z4lww9mR4VZsmpMgY6JWlsSX9FE1deq8ol35nbySSVqk
         D/EQT6bZ3KYrFDct/9RaHJKJO5ady6jSyhv9xDEg9C/wFVNdClRmPREV+k/pYsoN1sPw
         ayMp2OMHpewXCCZGpVjPyoIGqmv2FhW2x4g1wHIb0r99zm0HEY5lDUU9zI1J92h6bOFW
         uWaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954507; x=1798559307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W4p6bEHJV/mHl0j87vd70m8rrHfdqfW+BAa2MrjxpFE=;
        b=wCraMFYBvNo4iHIMH+KYzENweFoXD12dmULgYfdT3pVrFjtvgE2+CzjHQYPOhPHVfn
         cLD+DQkXK+Zss/i4+TfwbUEarI/qMfundMGGjrMVve2bqbThXxKpiQtliydbwSxXuNhm
         WTsiubUE27GokwVxVh7ZlM9f/CLxNfyJIGuJGAXITQtvFCxY8xCDF5WC/uWsewjCm3lK
         2GUESeydWb7lfOHoX8HaXY6/5JL32ImepAqVVTY8W8JRne+xmC5a3lbCB7BZ0aTWLvWX
         THJ7Uv3ky/ZjnSMRha1y0IBxpgP9JW184xKjby0IKxsbr4u8/aIjoulE4B4cTuikTSLY
         bnKA==
X-Forwarded-Encrypted: i=1; AL+hErFBEQLbZkddDWvdMghdMYonHlY159YzHYmxbwNEAneNKdJ8HC6n3sEq9fEjS91yvxizR2TzCNtSPUgNR2yt8Rg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjDayWcTcFdi6/i5r6t4fyifruBcpZd+11+dpzGiid85mJCeUz
	0DkbWVmxyYvY6Tat2jXGqhU6hNTXQhCplEGGb8einEe9IPaYwNC7PLpSoD1/LJkxFulOsB9qN2X
	qWNthMvqqWfCESKlqFhDASce66BeZ60ivQVgNIZP1IodFlLJcCS9NzGXJzRZktSMhLbuj4Sk=
X-Gm-Gg: AZFdTZeybNeDEstynVJ8Q7oASX/MBi/dLKWoE3iHljMQDPRLdO/ix4+YBGNc3DTmtr2
	YqGtKfTUFznvy1sWAoxzN6vD60BDn4E3zK8/tyqEDiSBsUua24j0PmLBrVjRWLL0XMkUIcOnF1N
	71McbLFhvPm2mFIZkIUY/TpItxhwOiAtAYyBmluUZkVeEHEsJf+ndXJm9pb9rK4aoqLwFIXZQt8
	npbNJG2bjCYCw3FTpqvQy35U+M4eDsI+lLzxPRRfyYJB7++6TOlozDuZVLROSis323joAhDDdk6
	wZGwILY6T2bMxWqkWs9eL07FFa7m3t4/J8/npwImiIvWKdKN92jbOp1gwBPg2bD19VUSOhNqO5j
	ag1OCce/0qH0pQQ9wvaumjnPSf85Sy9R5jE5CavwerIA8JQhEgJzkTyhlhNWpZ/cPl1gP6rUkUF
	F4f+49OqqKxs+OUbmlq6FgGMN5FFqCqdrqFkEoRwby8k+Hp4K4OMio6MmhNPe6V/FigiBn7gIvB
	+z5y96wT2P/SQ==
X-Received: by 2002:a05:620a:3707:b0:954:9c09:1c56 with SMTP id af79cd13be357-955a225819amr706215085a.24.1797954507155;
        Tue, 22 Dec 2026 07:48:27 -0800 (PST)
X-Received: by 2002:a05:620a:3707:b0:954:9c09:1c56 with SMTP id af79cd13be357-955a225819amr706208185a.24.1797954506534;
        Tue, 22 Dec 2026 07:48:26 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:25 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:21 +0100
Subject: [PATCH v15 1/8] dt-bindings: media: qcom: Add CAMSS Offline
 Processing Engine (OPE)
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
Message-Id: <20261222-camss-isp-ope-v15-1-ad8c9aa52cef@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a9bcb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=l64rWm3OqFMOLA4dSg0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: Gp0gckMJ4uKFNm_DGIG0IoFae2iHiT-E
X-Proofpoint-ORIG-GUID: Gp0gckMJ4uKFNm_DGIG0IoFae2iHiT-E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX7SfjB6T/Neg8
 jyZOFcWX0s9l94eK+ujBUXEJYWiSGh1irBa6OAiAWKl+AqEsKOJou8VT2AAI6R+/w1QtVM94oYi
 OCu5k/LVeNDr3yYgklIvsGKHPINbQgA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfXyiJfuET6G/hJ
 zLu4z0IrcX43r87RIgk9rfmg3K+5X/wrg2T5wTJmKic8baopeVORk9QSy/2NkgTTbvsh37jbkVo
 cIeZjL8UeTDy6t22t0seo+6XHxNUGKxEPwPbmDxTIPfOAQzGKjFn5ldKpzPq5u68ANR/klEAaL0
 ELcFDWpFN8oTSi76Rn/6dQfMB5ki1RWgRp5m5M31skEtv925YfDC/41NjBuwX17oZ4rA7GkGr8+
 vKCo6upg3+YrmcI36+lpwLT6UsZ1gsNTYjCjtCBiayyH6KyrfN87jAg51T+696oiKFXi8aEHPBM
 dJYY9pvQbJNoTUkggbFUbqpVLsZtm0O+fMkAAiYmEKaLpsv5fwPNx3/k8NvUZwE5lOhDFvohShm
 24dGnReb3VcKg2Sx3eld/tY7llgKV1B/5ZyMxDRcC/HwttJpvxgAuoz1XvJMMAlXkXoPM43KVTo
 4HPjJWWXGnQQcy73YPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

Add Devicetree binding documentation for the Qualcomm Camera Subsystem
Offline Processing Engine (OPE) found on platforms such as Agatti.
The OPE is a memory-to-memory image processing block which operates
on frames read from and written back to system memory.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 .../bindings/media/qcom,qcm2290-camss-ope.yaml     | 151 +++++++++++++++++++++
 1 file changed, 151 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
new file mode 100644
index 000000000000..97d37c06b0a5
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
@@ -0,0 +1,151 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,qcm2290-camss-ope.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Camera Subsystem Offline Processing Engine
+
+maintainers:
+  - Loic Poulain <loic.poulain@oss.qualcomm.com>
+
+description:
+  The Qualcomm Camera Subsystem (CAMSS) Offline Processing Engine (OPE)
+  is a memory-to-memory image processing block. It supports a range of
+  pixel-processing operations such as scaling, cropping, gain adjustments,
+  white-balancing, and various format conversions. The OPE does not
+  interface directly with image sensors, instead, it processes frames
+  sourced from and written back to system memory.
+
+properties:
+  compatible:
+    const: qcom,qcm2290-camss-ope
+
+  reg:
+    maxItems: 6
+
+  reg-names:
+    items:
+      - const: cdm
+      - const: top
+      - const: qos
+      - const: pipeline
+      - const: bus_read
+      - const: bus_write
+
+  clocks:
+    maxItems: 5
+
+  clock-names:
+    items:
+      - const: axi
+      - const: core
+      - const: iface
+      - const: nrt
+      - const: top
+
+  interrupts:
+    maxItems: 1
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: config
+      - const: data
+
+  iommus:
+    minItems: 2
+    items:
+      - description: OPE read (fetch engine) port.
+      - description: OPE write (write engine) port.
+      - description: Optional OPE CDM (Configuration DMA engine) port.
+
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    items:
+      - description: GDSC CAMSS Block, Global Distributed Switch Controller.
+      - description: CX power domain.
+
+  power-domain-names:
+    items:
+      - const: camss
+      - const: cx
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - interconnects
+  - interconnect-names
+  - iommus
+  - power-domains
+  - power-domain-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-qcm2290.h>
+    #include <dt-bindings/interconnect/qcom,qcm2290.h>
+    #include <dt-bindings/interconnect/qcom,rpm-icc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom-rpmpd.h>
+
+    camss_ope: isp@5c42000 {
+        compatible = "qcom,qcm2290-camss-ope";
+
+        reg = <0x5c42000 0x400>,
+              <0x5c42400 0x200>,
+              <0x5c42600 0x200>,
+              <0x5c42800 0x4400>,
+              <0x5c46c00 0x190>,
+              <0x5c46d90 0xa00>;
+        reg-names = "cdm", "top", "qos", "pipeline",
+                    "bus_read", "bus_write";
+
+        clocks = <&gcc GCC_CAMSS_AXI_CLK>,
+                 <&gcc GCC_CAMSS_OPE_CLK>,
+                 <&gcc GCC_CAMSS_OPE_AHB_CLK>,
+                 <&gcc GCC_CAMSS_NRT_AXI_CLK>,
+                 <&gcc GCC_CAMSS_TOP_AHB_CLK>;
+        clock-names = "axi", "core", "iface", "nrt", "top";
+
+        interrupts = <GIC_SPI 209 IRQ_TYPE_EDGE_RISING>;
+
+        interconnects = <&bimc MASTER_APPSS_PROC RPM_ACTIVE_TAG
+                         &config_noc SLAVE_CAMERA_CFG RPM_ACTIVE_TAG>,
+                        <&mmnrt_virt MASTER_CAMNOC_SF RPM_ALWAYS_TAG
+                         &bimc SLAVE_EBI1 RPM_ALWAYS_TAG>;
+        interconnect-names = "config", "data";
+
+        iommus = <&apps_smmu 0x820 0x0>,
+                 <&apps_smmu 0x840 0x0>;
+
+        operating-points-v2 = <&ope_opp_table>;
+        power-domains = <&gcc GCC_CAMSS_TOP_GDSC>,
+                         <&rpmpd QCM2290_VDDCX>;
+        power-domain-names = "camss", "cx";
+
+        ope_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-200000000 {
+                opp-hz = /bits/ 64 <200000000>;
+                required-opps = <&rpmpd_opp_svs>;
+            };
+
+            opp-465000000 {
+                opp-hz = /bits/ 64 <465000000>;
+                required-opps = <&rpmpd_opp_nom>;
+            };
+        };
+    };

-- 
2.53.0

