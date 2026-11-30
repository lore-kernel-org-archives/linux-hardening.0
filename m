Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050097;
	b=HQwTY9D8GABXgel7LSiUPy+DvoOGZH3w4O6zH2JcTOD9h9dNjnkGfqyJI0JEq1EsDe7M
	 0Up5LQvnGtiDOlT7g+SCSqIhDmFfxvjn9L7Te0gihJvYf8sVcj6HT8QfvjVJg7EPAW1Jh
	 Yg6s83WmqX8BeVSf5lIFZ8LLfHWVyKT9SRlSV+c1o9l7ntzlZjiYE1KGVkh7xkY7vW92M
	 22ifLAbOh+ru+QCSz2cDoqfQLcvDTvlCrccHqKoURV1gYy4XnDgBWhTDOQQEE2TqfD8SK
	 yn2FEzx/QoUF1AhH+4maZv33u55ICOLSHVBm9YeL95qTvJgpLv+d4iQCQHgGrOCfA1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
	b=s9hqKLZu08+cY2hPJEaKqZVRi3KNbhMdQXAq4x5iiiLThJnzs8bKS3pElEWwkZ/rMq/M
	 5JdEynXC9GBu3amNuoaDgiTr+1eexSNovnWbaE2oZmSu7hDnUm4FVAWNrXmUCmCzoOqkA
	 a5ilnqiJauUh7IaRp91ZvfyBdLleDqAYmpGf/FPmvjRBO/UMg2lvJXr3uJiS6eHjWk+g0
	 3C9BCV30OVTW8HS9nv5RUfWHyYqwuUw1Rcfl3cgly5fK70e9SMzAz/XbXTXunBKBO2Sxj
	 a5y6yzaiJSjFe3p7ZBl/ww+ACSjYKOSUC8HUONaeQB/nUQPlDSwTMpXRYvHY8w+KIZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aD2sv2Ga;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kG22P2HE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43AE60A261C
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C43AE60A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aD2sv2Ga;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kG22P2HE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Ica2763966
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=; b=aD2sv2Ga4qym0sn0
	pnUMEGHlmGZuvasEgTIGPIFbXmq84bNyjVf2bamglAwMIpp4pf2rw8NuYrGaAIQU
	6LSKvRgVchNYnGOA1LItHjNrBUON3KbGajo7uOyg+n96ipSKI0CJPqrFX0JIqyRL
	RYueAIl8jPZsGzpJe0n0yLojzSHsQMmh4fGNLWnjgAiI1O1igCtz9y0m5bF/s1z4
	BHwXjVVqvqA97OsblOKiEU4ttF7zYDstJLThuekfgheybizzSlUGJ7Gteb7Ceusd
	Dlj/9AWFdPvEnGXCsf0eYuSl7LH+sqPkwyVyOm9n/oReU45n05AO8FB01dXRFhKi
	L58OKg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsh1q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:15 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b51464f007so127180007b3.0
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 06:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050095; x=1796654895; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
        b=kG22P2HEjo1EdPjbkMGjl8peLu0V+jfSJs2AdKV5o2oIrgiO8Il5vsDIf7abb+Jl0p
         J2NH2hWONZ8D+svwEntsUdr7mp0qBZMPuMCV8anOAJiGXehXqLzMXqqWoze8MRa/UcMt
         rdcnfJPOjcau7qyVsnfPs1kOSFFg8uX4AP+TqxOo4KL5b4F1I8siCK/mUoffbptXcoI3
         evWz+mWhSalcGPPT4cDgVwPp+NrAO5ZNxUakXsYfsiGs9WLx5o4huzSb8V65Ad0xaR1d
         bgvV0Pe+QvUQC4dKEjMNYUIQVoHf9PfnJCST0NSSHmou4m7NJbw3ynMj0PYJBHBW94vS
         Olkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050095; x=1796654895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
        b=DangpMWXPJjioe1tY7411LZ8oatSKMSXOxsa4UG7nLSSm3nKzVddWRhPYEsbwEeDxK
         Y2ns4ikDUy0E5Q9FnSjiTcb5gqRBj5eYF6tY2ozFIKrrCY2a0U1m0fMIsmFgbG3Tv2Ha
         rOAB//rIlwrDQI01BWIhQvcSGZXU3b86KcqzsSZj0g908t0Vsr/0cVCfKTXLDRawBegK
         2jh1bAaFzVYX6oQrlnZDatF+V3yRAJPeRX+Jq+BMcA7+4o188gK8koHKJ2/QIPqPA0yU
         ylz1JW3oePeLpkjczAx42m1kJ3v5lj4kqdIuIbaVLp0RMwC0Pj+KFCXIWLmBIuYnUBpw
         cx3A==
X-Forwarded-Encrypted: i=1; AL+hErEXXDPrlaCrqoK0AUwj1altiNFA4298aI19UdFe9ZeqUkHIPfDzkNFR5r4mloyTbRRMJgafHpHPdDPpwDKyIvY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/v87AqfQUMHQEON1hPf+Naltwu2/5Cip/bx/OKRlpQNzeoAsxz
	jg+tHyA6QBRMgdRedaUPmn6opfD9J3Gf5XPTXScFoWFal4xZjeapnfj1Fner2bhTKOz2zjQ1F4q
	UIV2rOLfZI5wawkwh1UJoEy024qz6aZmnRB6NgQvNqDc0qk0CQe4yuCNZSTQGWcU09q0CbGM=
X-Gm-Gg: AZFdTZfQYbVTPVXWQ3LwIeRvt6WFicrT3q6meHEoaDwYstNM6TN3JhU0xT2mTTey6a4
	le70zuen8+AEPcBpNMrYvzYZiFw6ajYgCV0yTBeCG3h0z2AYdqIflMoqjpruh0KvN+TYlKDamI7
	faaTYq7mnY5+AMnvY1NtiAV9qHhpptkOmzlia9RYOvKnYm3prcBHBxaGmNDyVILJdJoHaKPrIqI
	BeCodhOCfC3zJ7AAGIhr8SBLGhCyt0a+dso/7iWbR4lC1uHc46zEn/8iZJr8pUbhku37U+1iByD
	GMrSgddtqNPpLI+59Y1/v0KTv/dxUBTrcrFDam8juwqg8vY/O8Rpe47Ig7l+qH1WliwWMyZDu2M
	yvKfw76PWYOagnMFrZawNnWS46YpQZENM7lACwnk4tkYNdL15cv8cya6S9I3vNUNEiVFeSrNEML
	tX8nUhqdUmn5vMhhh2mHY+vwZx4Taktn3pkVClUQ68bqijSd0Ov6LijIMtebBeyKs=
X-Received: by 2002:a05:690c:442:b0:8b3:47ec:b206 with SMTP id 00721157ae682-8b520475ec7mr114225437b3.32.1796050094685;
        Mon, 30 Nov 2026 06:48:14 -0800 (PST)
X-Received: by 2002:a05:690c:442:b0:8b3:47ec:b206 with SMTP id 00721157ae682-8b520475ec7mr114225167b3.32.1796050094102;
        Mon, 30 Nov 2026 06:48:14 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:57 +0100
Subject: [PATCH v5 08/10] of: property: implement the count_references()
 fwnode operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-8-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1493;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QGBZOXATPzvogQv8bRz5+cU8OtQXrKU5O2GztNywlBY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybC7QPgCL4ypZjcru2Zp1HicWYAymxhQVlo
 ryMdO3Zc+CJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w+GvEACmqBibZJ4wWzbGz4YmShn6SyD7sGuC7vXXA3w9rAxmmp4ljgRQFzOLF/405YRmhGhNg2U
 P1GImMeUZBaG4ZjHHR+IQhrRNQhtVuKKTuOEeUpvRPGUsChs641MXXhaTuwAIAgL5uKZPln266C
 WdI6djmlaHsrQCjtgLCClhmTCu3ZYm82GORKZ1i4YCdlOFlTNdbCMM2nVy7ZSlGbBZz1OBAi8gC
 coVjIQ3F0sG0f/CMVWstB5oxbRdCQGFCIWdzxKhcHxucAuuV6Eit9DCRtUZzNm/oOHSq1wnYc2M
 BiA17tlOfnYAUCkFCM5mBr2FhoPKVo5gsyKDTNfD+9bFl/6hAthnTHF6fUtv3LDyrLWyWNITfgi
 fNAvYqK03+DDvw+WJlNPkW23d/LSp/kYpENIHeFAPDsaI6FOzK8sJLOcAB1epyqFxdb2iiJswB5
 SJWXQps9GDlFAGUXPXKWcCqEc4eniWjXexUYRoLOAZnORvdT5k13cmQaxIMbnUWX2nDXair7XKr
 OXP3QvdcJc4hvtdhApHKy4W/+2w+3TCVO4wX4HrvyidABV8KyiG1NBFCFYxi/7jy4lUTKjXp8+z
 UM4yARaEKpWM2AF7U2y+uxbOPwPfwkvQhtepNaXdBAAX0NsrbGg0GpsTdXx39zzE3Mk8+Br/JSQ
 lSoaP9z1X8a6aEw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d8caf cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zSBz9IY8uK3Zdpgw7pcA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: 0b2q5vbNHmw95GXPclo4CrjFqpB0r0Gu
X-Proofpoint-ORIG-GUID: 0b2q5vbNHmw95GXPclo4CrjFqpB0r0Gu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX+ddCbc9VzXZ6
 ZlkoH0KOj7Kvq6uXY/UOEjEZdkS5DMo82a7Bex7dVJzyl8NP7vz6CHOaaAuuQuTUUpj8Ov1iTy5
 fMvkz7FpcUTNMAHoVVZpgHJE5+NaN4I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX8+R50WoCycVj
 tJbQnjV1DNiVHxTxBOgmadwliUJfItwbqMtYoSRA3Wo/Tg4QklOdl/HD3cFRvtue8Ns8W9qzunO
 TCvbzqOZYuXbw2hgMaTSe3JgrZqweTT0YEc8wJqCmmf4iFkpezHzyVa2YNrQGtBG4i3hwOdRt9+
 jjaQGtiD9Z42rpmz5uSgz5J67haDm4+aBeg7k80xtwEWt07qamws/cSSC7RYUmh7Erm8+zR1mRV
 ukLam3MaRrJXbJTB01lBZ9D2HE7RAwmjF63Rg4k5P6jMHIxh4558Amave6eRm4dirD+wTbDEQYL
 VT47Odh5FOHUd28lANv/z+ydwqj2GzLELkg/vJBFAW5KV447w0UvdCUloxd3OXyNAuVf16euQJY
 2vj/3s0HAhctfKZlAl2XzX2962kFW+/DSdYt9e4mtRyiaRAd7pI8yxNQ5macfhlb8NrQD8MNS0i
 sbfknBo2hEP9zOiF2WQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Implement the property_count_references() fwnode operation for OF nodes
by wrapping the existing of_count_phandle_with_args().

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/of/property.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index f8f78b26a4fff30be9a76537161b7ca3792b37c8..2ac978fa92d19c6768c6cfc846122af4d80b685a 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1236,6 +1236,12 @@ of_fwnode_get_reference_args(const struct fwnode_handle *fwnode,
 	return 0;
 }
 
+static int of_fwnode_count_references(const struct fwnode_handle *fwnode,
+				      const char *prop, const char *nargs_prop)
+{
+	return of_count_phandle_with_args(to_of_node(fwnode), prop, nargs_prop);
+}
+
 static struct fwnode_handle *
 of_fwnode_graph_get_next_endpoint(const struct fwnode_handle *fwnode,
 				  struct fwnode_handle *prev)
@@ -1777,6 +1783,7 @@ const struct fwnode_operations of_fwnode_ops = {
 	.get_parent = of_fwnode_get_parent,
 	.get_next_child_node = of_fwnode_get_next_child_node,
 	.get_named_child_node = of_fwnode_get_named_child_node,
+	.count_references = of_fwnode_count_references,
 	.get_reference_args = of_fwnode_get_reference_args,
 	.graph_get_next_endpoint = of_fwnode_graph_get_next_endpoint,
 	.graph_get_remote_endpoint = of_fwnode_graph_get_remote_endpoint,

-- 
2.47.3

