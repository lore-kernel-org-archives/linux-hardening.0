Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954509;
	b=QNLrRTkmTFZT1kw8+PEZxqjO1G937OCmMdLZe8AW65kcTCBEZzs+tvtYk7kHPuRRCVzM
	 9/Wbjj1KyO5OvSoe6Gv9EhC6nFo/Xp9HfP7BFepR0Ik51eaOyWT3RfAdo8qN6oss7biBv
	 2NP6QdojQ5K+xa6J6rtytiTNnTtMlc6NcNdMDSrjUgwq6Ta6WEjSzCknHO18fGozBe/9M
	 5SYMM/ArPNfTpqwrNmTGqVE+DN7Gd968HMaSOc1g5LS88GL7ZI6xPBbudGb2vPd9JueeS
	 JEt/uJL71piSjgtCCMRG72hHzy8PSZsVXc67ZCt/YqNAo0miFvhPmsZN+oTFeJy4vJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=c5H8spxkoUniNfIGO9I/x67bKjc/ejEHqANxwEdFcdk=;
	b=XkVdp3cy5JsXmawHdyvJK5wFf/BwgYqfVtfpYP2GJoGiUcZFesmpZ5U+DDPY3vyBI2D5
	 DMBt8tuNrJYxJUjyCXN5WKSEq7LKcue0iiqdLvzsnLiPT3tOV1kY5QtxJjN9mOnNuIPPa
	 qhLucae28BLj+Uibhbt9NhHdoiq1GiobbJFFE7CDpLE0Nz0PDgszm4iiemHXL4rmftCs4
	 fozu65Cstn7HgLVtOKfFWE7+wWzwjliXQJnuKSgGkBPjQ4+4aERNabe06en43XDnHTAM+
	 i/nYvdwOhxBQCi+/jcwNBavJ3aVUWMRl8Ic5WPEV1IGEd6HbQkZS8hHU3kiGA0x23BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DsACpf1u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAmZ4Ksa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245A4606A334
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245A4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DsACpf1u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAmZ4Ksa
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELSnw1303997
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=c5H8spxkoUniNfIGO9I/x6
	7bKjc/ejEHqANxwEdFcdk=; b=DsACpf1u7xg3GvWzYLIc1qUFWFyYbRP6td3Tkl
	X0BB871iM8qBYHLa7d/RHYOrnKYFG27bLc/VzygxRd5deiScwxsLkWnDaXCix0nJ
	AWD3H976W9N+yN/euqAnKwEwhKOgT4n45zhOaQGyoxlE3jhPDkwPkidH+iJm6OCy
	r7DnCaF4jvepP3vmt49ylM1LMSA2PK/1hcc2p7ueDWtv3XMUH0vyK3lTKxziO7T/
	Hwo0IKKYpQXbynUpIYZ8oP2san8dT4F/x+NhxNZJ4K8zjh6LYmM49QsfvdH+qqpN
	7U8SX2jVqgD+woACYdw1C3VAjJmGiBzCBZoklixBAtxwI5CA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta944-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 15:48:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9538d0fc59aso181985785a.1
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 07:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954506; x=1798559306; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c5H8spxkoUniNfIGO9I/x67bKjc/ejEHqANxwEdFcdk=;
        b=fAmZ4Ksa2pgLACx6gqhiPVZboyZEjEgeCeHHc9Y6ilO8cgALP51jFAsxDBs6tD+/Sn
         GoxnUohV+ZzhmK64fQJ56M4oVoSKxXUJbskp9DxZOsto2PYItwPv5FX7m4Pf+glDYIX/
         DUWUMzYf02K8PHY6YkkMxsRuCQ7/5nsRCimjbj+/+CLxDnoVqoUeF8TxHl14btiNC5vl
         T6+c197GHak2nMYv4UH+8KqB/GH8RdqSrgj4qlek1UQhCmkPDI3P7VmSk0pvn1pMPVW3
         9A2BJFK1EiBKWu0HscO8BAVu8p13IvXL+AWnDEY07Qwh3/JpwH9yNjnXePLi8KJwpOj6
         wGIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954506; x=1798559306;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c5H8spxkoUniNfIGO9I/x67bKjc/ejEHqANxwEdFcdk=;
        b=z5ETicQBrcB2dXGObosEQIfDq1XM+ox/Ea/KYSBYgwoi6cvA1RYE7z2MNb//FvRW8R
         +XBu1qY0iXpWSgcr+YZvs60BAuM7OIUcGfC/+oR4SEFV2+XCE6zhhPysowi1Evgymovt
         JBAvjzzwOvQWT7Jn0qaeX4lFUko3B2ldwf3Sb3HYqfBaIL4FAIfLBfHVE4ORH1uVppP4
         nHzhEjOUdYko4GLi5xMVaplfUxNe8XyQjvaQv2h9DL7vTOZNwGZhMFgH3IM5hB6GrgmI
         uFg1TFFnZd6aHYOVsMSpr5LQZXLmBldS54zgFc+ECsJG+DSfXSuJrFRWGNFqGRKZABPd
         AhZQ==
X-Forwarded-Encrypted: i=1; AL+hErEDg7yVHqRUE/uoJviF2dueT7os1XzMYJE26IPqfEOA7Z5KGgiROCd0+XsOfKCAfIZ5G6A+FNIKpM62Fidqj5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uElbBjAEakTDRV2YWzMS7AFJc4ncG3slePib/saDtlgUKg5g7b5
	iobZ79B9iCaHg7sy1xBXN9RywcYsXAGyuAbxif8SFsrr4jsbBq81rjG/T1Mt/I0zYhcD/CE0VzH
	PPn/nelNHK3XE/Zq01vvMTc4Tu/vvELFmsYPZ8Rxqp6X3OjEY7N+yAvYpfTgPGImPHD4dsWihJT
	ZMllrFHg==
X-Gm-Gg: AZFdTZdTxxyERDIEGzqRcKj01L3xjhug45n9sFEdZtrTO8HdkedoTVe78bxiPo6xZ19
	MOVKL+dVYm7RWtWlO5AKkXD8YCkDiOtpauYm0aWlJfsh7/0bOOYpbSTFDk0/9FPDwkTruK6RtBA
	pgw5VwQtn4ctfQv7oT6r9jecD8J7dbCF/+rkCsuonayHVqqHvcoIIoFmOgMbt46DBc3kUKI3QsJ
	8w29bzbHC0YFO1cfJJuelKUWLYVUVU2IcgIPnDXfjUIrU4FPxrRnlR3afYDXRNwA1pM6ik4u4Hm
	ivspcLNowELe0MByvBI1HcMo0zEndhL5heGU7hp2Y8dpQADQ8GOCzxxzO4vctxEVqHl4dWRJuQk
	qBkwqH6dK4eXN9thcZ6Hpoyl0amixfS0ogkOWBEUZCX1QoaqVLIMDQYLBdba6yMpzTNLxCxI3UI
	HkWKJ+STAnAD1AkCPBwrOeM3CgC5apAL2tBYFgfwHJLHe1ZougXhO+BXnUAlVSpiOq+pIgW4aj3
	aHkoXHmvtJdmg==
X-Received: by 2002:a05:620a:44cd:b0:952:8cdb:3f72 with SMTP id af79cd13be357-9562c4d9455mr424274285a.65.1797954505832;
        Tue, 22 Dec 2026 07:48:25 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:952:8cdb:3f72 with SMTP id af79cd13be357-9562c4d9455mr424267685a.65.1797954505109;
        Tue, 22 Dec 2026 07:48:25 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:24 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v15 0/8] media: qcom: camss: CAMSS Offline Processing
 Engine support
Date: Tue, 22 Dec 2026 16:48:20 +0100
Message-Id: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XS247bIBAG4FdZ+bpEzMBw2Ku+R9ULTm6Qkjg1u
 1arVd69463UWHa5QQKJj5+Z+RhamWtpw+vLxzCXpbY63XgD9OVlSOdw+1FEzXwwoEQjNVqRwrU
 1UdtdTPcidCRL41gSljzwnftcxvrrE/z2nffjPF3F23ku4akoVIDkUJ8QwAAJEJepptN9er+Ee
 vs6tXb6+R4uabpeT7ys7rm2t2n+/ZlzUav+1yLpdokWJaSIESQRWs2vHb012KKfiAW5RzQjBCh
 tkAp8dh2ENgjqPUKMFCtD1mNQPpUOYp6Il/sCL4YREz1Q9IlAQQexG4RLukMsI9ZGUJmFrHIHc
 RsEYY84RnKG5ExQyQXZQfwWUXvEM8KApZzARdfrDsitcvgPN0wKNIgaQCqdYo+BfwzIYxgAZmR
 Cryx4Qt9rM+CTYefA4FpeiUjaOD+Wbhq1ZY5p1slNmOIIxPMSe60GvWXMgVlnV/uk0aSMFug/z
 OPx+APu74I0+wMAAA==
X-Change-ID: 20260427-camss-isp-ope-4b575ffec2ed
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a9bca cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=NEAV23lmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=YhuJaQ0T9jPcTDh6e3cA:9
 a=MNzHe0nF5vuZTgz9:21 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: gPrBiaTwybHN7jSoFycHV5ScYM5lcTH3
X-Proofpoint-ORIG-GUID: gPrBiaTwybHN7jSoFycHV5ScYM5lcTH3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX0flgaHQcl0Bc
 6S8X9pMzqyKfPDr3spgzcJa4LQF/msJBzcehaMdy+hKGI4tBeoGDPmUWSVvEtcC2cNBzNCOLpNx
 z12fgExFeqJkx3Kj1aukMHUh7+osJ1A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX9FKj4rDCWdMC
 RGVoaSXOUU2FTNl5kykubtA02YVAxCH4KHwNEZ6ztPiE+2+nG5QfrTFIk+os9DgtcDYEKkjJYFx
 sJxkRen0Q08GT9kps/d9SG8UonoxNxhrQg0SnJFL+1vmP5YduExWOiZmcPteCDbfyRtjQrAQ9bF
 Xk+I0pNSYuFy2JYHe1OLkGxTYndMTyeXVSZFPFrMQO/CpB77iMszyUs4uyaoHjWbl1Ft0oBqrRE
 XMmh0d9tAdXMljER7a/4AjgHtu39poProrLHT+hbWSXaLb0e6gaUMS+EEcKqH+M+7L94tjckB6+
 28XCtFlwG6n21kgyjL2Vadgh/Qa5Iq5B8PNmgtUYRZlaF7l64OJU6ZVociT7s914fEpr1w00mCI
 r9LHEzyBjY7G0DxGcjE55MCT8JMyyVH0URsEla+tlVRg5t0ehRl1fCfxwHr2gdeA5axOwfZ5j4e
 KhzyRlLWuU9r396+s5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

This series introduces support for the Qualcomm CAMSS Offline Processing
Engine (OPE), as found on Agatti-based platforms. Boards such as Arduino
UNO-Q use this SoC family and will benefit from hardware-assisted image
processing enabled by this work.

This represents the first step toward enabling image processing beyond
raw capture on Qualcomm platforms by using hardware blocks for
operations such as debayering, color correction, and scaling.

The OPE sits outside the live capture pipeline. It operates on frames
fetched from system memory and writes processed results back to memory.
Because of this design, the OPE is not tied to any specific capture
interface: frames may come from CAMSS RDI or PIX paths, or from any
other producer capable of providing memory-backed buffers.

The hardware can sustain up to 580 megapixels per second, which is
sufficient to process a 9MPix (4K) stream at 60 fps or to handle
four parallel 2MPix (HD) streams at 60 fps.

The driver is designed to support multiple processing contexts. At
present, however, only a single context is instantiated, which is
created on the first media-pipeline open. This keeps the implementation
simple while ensuring the design is ready for forthcoming multi-context
support at the V4L2/media framework level.

The OPE is a standalone device, independent from the CAMSS device. It
manages its own clocks and power domains (CAMSS GDSC and CX), and does
not require any change to the core CAMSS driver.

Graph:
ope_input ----+
              +--> ope_proc --> ope_disp --> ope_disp_output
ope_params ---+

Compliance: v4l2-compliance has been executed without any error on
the media and video devices.

libcamera: Hans has been leading the userspace work and has submitted
OPE ISP support to libcamera. An implementation is available at:
https://github.com/jwrdegoede/libcamera/tree/master

Testing: A camss-isp-m2m tool is available at
https://github.com/loicpoulain/camss-isp-m2m-test
The tool can be used to exercise and stress-test the OPE engine,
as well as to observe performance and latency behavior under
various operating conditions (resolution, format, buf count, etc).

./camss-isp-m2m -s 3840x2160 -n 5

  Name                            Device            Dir       Type
  --------------------------------------------------------------
  ope_input                       /dev/video10      output    video
  ope_params                      /dev/video11      output    meta
  ope_disp_output                 /dev/video12      capture   video
  ope_proc                        /dev/v4l-subdev13  -        subdev
  ope_disp                        /dev/v4l-subdev14  -        subdev

Test: 3840x2160 RGGB -> 3840x2160 NV12  [5 frames]
  Input   /dev/video10  3840x2160 RGGB  bpl=3840  size=8294400
  Output  /dev/video12  3840x2160 NV12  bpl=5760  size=12441600

Buffers:
  /dev/video10    buf[0]  offset=0x00000000  length=8294400   VA=0xffffbcb87000
  /dev/video11    buf[0]  offset=0x00000000  length=12441600  VA=0xffffbbfa9000

Streaming  5 frames...
  seq=0      buf: in=0 out=0   14.833 ms  (67.4 fps)
  seq=1      buf: in=0 out=0   14.874 ms  (67.2 fps)
  seq=2      buf: in=0 out=0   14.902 ms  (67.1 fps)
  seq=3      buf: in=0 out=0   14.960 ms  (66.8 fps)
  seq=4      buf: in=0 out=0   14.896 ms  (67.1 fps)

---
Changes in v15:
- OPE: Rework job scheduling: run each job synchronously on an ordered
  workqueue, the IRQ handler only advances stripes (sashiko)
- OPE: Take a runtime PM reference per job, with autosuspend
- OPE: Fix PM, OPP/interconnect votes, IRQ handling and removal ordering
  (sashiko)
- OPE: Improve error recovery: job timeout, reset escalation, fail jobs
  on hardware violations (sashiko)
- OPE: Fix scaler/stripe limits, formats, crop/compose and colorspace
  handling (sashiko)
- OPE: Allow cache hints, raise the DMA max segment size
- OPE: Kconfig dependencies, misc fixes and cleanups (sashiko)
- pipeline/params: Fix unregister, buffer size and kernel-doc (sashiko)
- dt-bindings: Make the CDM SMMU stream optional and drop it from the
  agatti/shikra OPE nodes (Konrad, Bryan)
- Update the libcamera link
- Link to v14: https://lore.kernel.org/r/20261106-camss-isp-ope-v14-0-49c426cd2715@oss.qualcomm.com

Changes in v14:
- uapi: Move the parameter definitions to
  include/uapi/linux/media/qcom/camss-config.h, alongside the other ISP
  configuration headers (Jacopo)
- The changes below address the sashiko review of v13, except the last
  four: https://lore.kernel.org/all/sashiko-outbox-196002@kernel.org/
- probe: Request the interrupt before the first soft reset so that
  ope->irq is always valid, and keep the CPU latency QoS request alive
  until the v4l2_device release callback
- ope_unregister(): Unregister the media device after the V4L2 device,
  so the graph is invalidated only once the hardware is marked gone
- ope_s_fmt_vid_out()/ope_s_fmt_vid_cap()/ope_s_parm(): Serialise on the
  vb2 queue lock and refuse the call for the whole vb2
  start_streaming()..stop_streaming() window
- ope_state_is_busy()/ope_input_link_validate(): Tolerate the NULL
  sd->v4l2_dev that the core leaves behind on teardown
- ope_sched_cancel(): Clear hw_running under sched_lock before
  synchronize_irq(), so a handler cannot restart the DMA across the
  reset; complete the aborted job unconditionally rather than only on
  reset timeout, and only clear curr_ctx when it is the cancelled one
- ope_flush_hw(): synchronize_irq() before sampling curr_ctx
- ope_adjust_power(): Skip the OPP lookup when no context is streaming,
  so the vote is released instead of requesting 0 Hz
- ope_stop_streaming(): Drop the bogus hardware reset on the params
  queue, which has no job to abort, and adjust the power votes once the
  queues are drained
- ope_poll(): Use the exported vb2_poll() instead of open-coding the
  done-list and event checks
- ope_dqbuf(): Add the missing queue-owner check; ope_create_bufs():
  only enforce it when count is non-zero
- ope_enum_fmt_meta_out(): Reject a non-FIXED mbus_code;
  ope_enum_framesizes(): report the real width and height steps instead
  of 1
- ope_fmt_try(): Require a 16-byte aligned capture bytesperline and cap
  it so the write engine's 16-bit chroma stride cannot overflow
- ope_open(): Refuse to open once the hardware is gone
- ope_hw_reset_poll(): Restore the interrupt masks through
  __ope_irq_init() instead of leaving OPE_TOP_IRQ_MASK cleared
- DS_RESOLUTION(): Use unsigned constants
- Pause the scheduler across system sleep instead of relying on
  pm_runtime_force_suspend()/resume() alone
- ope_run_job(): Publish hw_ctx/hw_running once the registers are
  programmed and before the GO command, so that the work item owns the
  stripe index and the gamma LUT state until the hardware is started.
  This reverses the ordering introduced in v11
- ope_ctx_destroy(): Invalidate the gamma LUT cache before releasing the
  scheduler
- ope_apply_params(): Ignore the params queue once it has stopped
  streaming
- Let the ope_proc -> ope_disp link use the default
  MEDIA_LNK_FL_IMMUTABLE | MEDIA_LNK_FL_ENABLED flags
- Link to v13: https://lore.kernel.org/r/20261103-camss-isp-ope-v13-0-c2cbf15a39b1@oss.qualcomm.com

Changes in v13:
- All the changes below address the sashiko review of v12:
  https://lore.kernel.org/all/sashiko-outbox-193768@kernel.org/
- Claim the job under sched_lock in ope_job_finish(), so a job is
  completed exactly once even if a late interrupt races the cancel path
- Replace ctx->started with a per-queue streaming flag: a job may
  only start once both FRAME_IN and DISP_OUT are streaming, since vb2
  queues buffers before calling start_streaming()
- Read hw_running/hw_ctx under sched_lock in the interrupt handler,
  and treat a negative pm_runtime_get_if_in_use() return as "registers
  not clocked"
- Complete the params buffer when the job starts, where it is
  actually consumed, and return it with ERROR state when the blob is
  rejected
- Count the capture sequence separately from the output one, and
  reset both on STREAMON
- Abort the job in flight on runtime suspend and forget the
  programmed register and gamma LUT state; restore the interrupt masks
  and release the scheduler on resume. System sleep and unbind inherit
  this through pm_runtime_force_suspend()
- Validate the crop rectangle against the input format
- Enforce an even height for chroma-subsampled capture formats
- Clamp to the highest available OPP instead of requesting an
  out-of-range rate
- Move link_validate() to the ope_proc subdev, where the media core
  actually calls it, and dispatch both of its sink pads
- Return EPOLLERR from poll() on a non-streaming or errored queue,
  like vb2_core_poll(), instead of blocking forever
- Destroy the context only on the last close
- Add the CPU latency QoS request before the video nodes are
  published, and drop it on the probe error path
- pipeline: Allocate the pads of every entity before registering any of
  them, so a failure half-way unwinds consistently
- pipeline: Allow entity_ops on subdev descriptors, fix kernel-doc
- Kconfig: select VIDEO_V4L2_SUBDEV_API
- Link to v12: https://lore.kernel.org/r/20261102-camss-isp-ope-v12-0-702254689feb@oss.qualcomm.com

Changes in v12:
- Switch OPE clock handling from pm_clk to the clk_bulk_data API (Nihal)
- Add system sleep PM ops (pm_runtime_force_suspend/resume)
- Update pad ops (set_fmt/get_selection/set_selection) for the new v4l2_subdev_client_info parameter
- Fix probe/remove drvdata ordering to avoid stale drvdata on probe failure
- Update libcamera support branch version (to v2.2)
- Link to v11: https://lore.kernel.org/r/20261023-camss-isp-ope-v11-0-0c2937195298@oss.qualcomm.com

Changes in v11:
- Rework scheduler pause/resume
- ope_sched_cancel(): synchronize_irq() unconditionally
- Add reset_mutex to serialise reset register programming
- Re-run __ope_irq_init() on RST_DONE, a SW reset wipes the IRQ masks
- vb2_queue_error() every queue in ope_unregister() so blocked fds wake
- Take a device reference for ope's lifetime (ope outlives the binding)
- Collapse the three per-queue rdy_spinlocks into one queues_lock
- Use div_u64() in DS_Q21()/DS_OUTPUT_PIX(); fixes the 32-bit build
- ope_run_job(): publish hw_ctx/hw_running before programming the
  hardware, take a typed ctx, drop the redundant resets on error paths
- ope_release(): take ctx->vbq_lock instead of vdev->lock
- Drop ope_adjust_power() from ope_s_parm()
- Adapt to the renamed v4l2-isp API (v4l2_isp_buffer)
- Expand the locking documentation
- params: switch wb_gain coefficients to s16
- Link to v10: https://lore.kernel.org/r/20260925-camss-isp-ope-v10-0-2622411034cb@oss.qualcomm.com

Changes in v10:
- ope: Split the input line evenly across stripes instead of filling
  each one to the maximum. (sashiko)
- ope: Reject VIDIOC_SUBDEV_S_FMT and VIDIOC_SUBDEV_S_SELECTION on the
  active state with -EBUSY while a context is streaming. (sashiko)
- ope: Validate the geometry when generating the stripes.
- ope: Register the media device only once every entity and link
  exists, so userspace cannot observe a partial graph. (sashiko)
- ope: Add the missing MEDIA_CONTROLLER dependency. (sashiko)
- Link to v9: https://lore.kernel.org/r/20260923-camss-isp-ope-v9-0-86a75dc18b83@oss.qualcomm.com

Changes in v9:
- ope: Release the vb2 queues owned by a file handle on close, so
  buffers are not leaked when userspace exits without STREAMOFF.
- ope: Clear vq->owner and the queue private data on teardown.
- ope: Align the crop rectangle to the input packing unit (at least a
  Bayer pair) and the compose rectangle to the output chroma
  subsampling, so 10-bit MIPI unpacking and the UV plane stay valid.
- ope: Factor the duplicated format lookups into ope_fmt_from_mbus_code().
- Documentation: Fix the userspace example.
- Link to v8: https://lore.kernel.org/r/20260921-camss-isp-ope-v8-0-dd1c86a3c8a0@oss.qualcomm.com

Changes in v8:
- uapi: Drop the OPE-specific infix from the shared parameter. (Bryan)
- uapi: Describe the gamma LUT behaviour as a property of the block
  rather than of Agatti OPE. (Bryan)
- Documentation: Fix the description of the block enable semantics.
- Documentation: Fix the userspace example. Zero each block before
  filling it in rather than OR-ing flags into uninitialised memory.
- dt-bindings: restore the blank line before the reg property
- ope: Keep the OPE interrupt disabled until probe is complete (IRQF_NO_AUTOEN)
- ope: Rework the scheduler state, drop prev_ctx and ctx->first_start
- defconfig: Reword commit message to explicitely mention Qualcomm
- Link to v7: https://lore.kernel.org/r/20260915-camss-isp-ope-v7-0-77b13d131d3d@oss.qualcomm.com

Changes in v7:
- Tie the driver context lifetime to the v4l2_device refcount
- Free the MC pipeline from the v4l2_device release callback
- Reorder unbind teardown
- Refuse to start jobs or start streaming once the device is disconnected
- Fix a permanent scheduler stall
- Complete the job when a cancel reset times out
- Make the reset-done interrupt terminal (no ctx/job rescheduling)
- Drain the ready queues with the scheduler held off
- Invalidate the gamma LUT cache when a context is destroyed
- Factor the reset-and-wait sequence into ope_hw_reset_sync()
- OPE node enabled by default, this is a pure SoC level feature
- Link to v6: https://lore.kernel.org/r/20260907-camss-isp-ope-v6-0-6b915b9c5131@oss.qualcomm.com

Changes in v6:
- uapi: Rename include/uapi/linux/camss-ope-config.h to
  qcom-camss-config.h and make the parameter enum/format generic.
  (Hans, Gjorgji, Bryan).
- videodev2.h: Drop "offline" from the V4L2_META_FMT_QCOM_ISP_PARAMS
  comment as the format is generic to CAMSS ISP, not offline-only
  (Gjorgji).
- ope: Add gamma correction (CLC_GLUT) support: new
  CAMSS_PARAMS_OPE_GAMMA block, camss_params_ope_gamma struct with
  per-channel 256-entry LUTs, and double-banked LUT upload/programming
  in the driver.
- ope: Remove stale .wait_prepare/.wait_finish vb2 ops, which were
  removed upstream and caused a build failure (Nihal).
- doc: Add Documentation/userspace-api/media/v4l/metafmt-qcom-isp.rst
  describing V4L2_META_FMT_QCOM_ISP_PARAMS, the OPE processing pipeline
  (block order and input/output formats) and the uAPI data types.
- Copy the params buffer into a kernel-only scratch buffer before
  validating/parsing it.
- Add locking around ope->ctx_list
- Fuard a NULL/out-of-range stripe pointer
- MAINTAINERS: Add the new metafmt-qcom-isp.rst doc and
  qcom-camss-config.h uapi header to the CAMSS entry.
- Link to v5: https://lore.kernel.org/r/20260724-camss-isp-ope-v5-0-e70ad4fa39ce@oss.qualcomm.com

Changes in v5:
- Make params definition ope specific (Bryan)
- Add pipeline/params helpers to ope driver/subdir.
- driver: fix COLOR_CORRECT base (0xa00, was 0x400) (Bryan).
- driver: fix DEMO INTERP_COEFF lambda masks (G [7:0], RB [23:16]).
- driver: map pipeline blocks individually, dump per-block HW_VERSION (Bryan).
- driver: disp subdev is pass-through, mirror sink format to source
  and make source read-only.
- dt-bindings/dts: map the CDM register block and rename node to isp@5c42000 (Bryan).
- Link to v4: https://lore.kernel.org/r/20260710-camss-isp-ope-v4-0-51207a0319d8@oss.qualcomm.com

Changes in v4:
- Made OPE a standalone device again, sibling of CAMSS rather than
  a child node, following maintainer feedback (Bryan)
- Aligned params with ones suggested by Bryan (when possible) (Bryan)
- Correct usage of subdevice states for configuration (Hans)
- Removed the bufq and scheduling helpers (now in ope driver) (Bryan)
- Moved generic pipeline and params helpers to camms 'core'
- Fixed Green hue with some downscaling factors (reported by Hans)
- Fixed ope_enum_fmt_vid_cap (Hans)
- don't hardcode DT assigned-clock-rates for AXI (Konrad)
- Link to v3: https://lore.kernel.org/all/20260508-camss-isp-ope-v3-0-bb1055274603@oss.qualcomm.com

Changes in v3:
- Simplified camss_init_pm_clks()- no clk_get, no rate setting;
- Added Assigned clock rate in devicetree for CAMSS AXI clock
- Add Kernel Doc for camss-isp-bufq exported functions
- Added description explaining the 2-cell for CAMSS bus
- Reworked OPE media topology with intermediate ope_disp subdev
- Support for crop and compose in ope_proc sink/source
- Fixed Write Engine violation with some scaling config
- Fixed input/output custom-stride issue (Hans)
- Split uapi header (camss-config.h) into its own dedicated commit
- Patch reordering to respect dependency in regards to ABI/dt-bindings introduction
- Link to v2: https://lore.kernel.org/r/20260427-camss-isp-ope-v2-0-f430e7485009@oss.qualcomm.com

Changes in v2:
- Not an RFC anymore
- Move from v4l2-m2m to multi-devices design
- Support for parameters
- Helpers for pipeline, job scheduling, buf-queues
- OPE as a child node of CAMSS

To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Kees Cook <kees@kernel.org>
To: Gustavo A. R. Silva <gustavoars@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Bryan O'Donoghue <bod@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-hardening@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Loic Poulain (5):
      dt-bindings: media: qcom: Add CAMSS Offline Processing Engine (OPE)
      media: uapi: Add CAMSS ISP configuration definition
      media: Documentation: uapi: Add qcom-camss ISP params documentation
      media: qcom: camss: Add CAMSS Offline Processing Engine driver
      arm64: dts: qcom: agatti: Add OPE node

Nihal Kumar Gupta (3):
      dt-bindings: media: qcom,qcm2290-camss-ope: Document shikra compatible
      arm64: dts: qcom: shikra: Add OPE node
      arm64: defconfig: Enable Qualcomm CAMSS OPE driver

 .../bindings/media/qcom,qcm2290-camss-ope.yaml     |  155 +
 .../userspace-api/media/v4l/meta-formats.rst       |    1 +
 .../userspace-api/media/v4l/metafmt-qcom-isp.rst   |  154 +
 MAINTAINERS                                        |    2 +
 arch/arm64/boot/dts/qcom/agatti.dtsi               |   76 +
 arch/arm64/boot/dts/qcom/shikra.dtsi               |   76 +
 arch/arm64/configs/defconfig                       |    1 +
 drivers/media/platform/qcom/camss/Kconfig          |    2 +
 drivers/media/platform/qcom/camss/Makefile         |    2 +
 drivers/media/platform/qcom/camss/ope/Kconfig      |   21 +
 drivers/media/platform/qcom/camss/ope/Makefile     |    9 +
 drivers/media/platform/qcom/camss/ope/core.c       | 4395 ++++++++++++++++++++
 drivers/media/platform/qcom/camss/ope/params.c     |   78 +
 drivers/media/platform/qcom/camss/ope/params.h     |   98 +
 drivers/media/platform/qcom/camss/ope/pipeline.c   |  408 ++
 drivers/media/platform/qcom/camss/ope/pipeline.h   |  228 +
 include/uapi/linux/media/qcom/camss-config.h       |  226 +
 17 files changed, 5932 insertions(+)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260427-camss-isp-ope-4b575ffec2ed

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

