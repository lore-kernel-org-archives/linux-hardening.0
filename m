Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050094;
	b=Tk89S0xVfZo4ZJvTc4eFHFB+KgmePYLz/hn1RA0EfKSopIubtVOZvRRFe9NrTRGJnVcq
	 KFniDJfOliBZpKhbMflSL40qII4oljkWaVEJZSWCe2Y6poHRqVjXnOV1PdxZ3t1ISuAAS
	 xY18qdJyjurrLdMDkdWsU5+PsK06r6YzxeKiV6FxsXGBugr08g3BOwQN7nYrO1IAVFvhX
	 KfXu6ZfVgpo1X+m0kgIqicfqwy3278AoOxsYV71JWw/g6bA/60Hyi+dGd3FkiSwYIl1Ax
	 xlEQs8YE40NkgSJQX5YDdU6f7MnLUIP7jpRzennUKLqWYTGQEYcNa6bFRHs+iR7tsQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jtFIzlgOEebx23419ORbkGaVKdw/QUmNIZXOZQ5aYjM=;
	b=boLYjBgw/Ca8QPtx308C9zv2JTr0UcbXJrAOTpbpNo/Bfg+nCLInaoa5QBgl/KfrNfj1
	 Xuon8Fa6UveweB1eR5gjBLp23NRxzkyONh3iuXulVT4gWDzXdKpbUrNsU5rhyZaSDMrnz
	 VDJeBfuy95DZV/qUmPsKwhnGTVXfFO7yxFi7b4uIUSzWKAPbvFykO51z880ESIHKWHOW0
	 gWFfeC0JZvS2OS33Dtd/UrsR7/dWbnPly9iDW4y6G+Y5dcujJkaneUVNNAfIRBm0fvmdx
	 ir44v2kyP2a+XYlSyU7BgaMv93ETZMSGgujJ9HqGjYfarOKuXGKd7aBWiHFNWtGhEPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBjKzlE0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PRvINhnk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A686606A69C
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A686606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBjKzlE0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PRvINhnk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD82Mh3096661
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jtFIzlgOEebx23419ORbkGaVKdw/QUmNIZXOZQ5aYjM=; b=PBjKzlE0yDMzhFr/
	PmghpUgbNf48skbk6Mlk+jy8eKSpo8EJI+AZHzkGy+ZbP7bkMqwadYAxw3p57O5p
	6axPR5D+S3O/I7uqfYWdBcBGEGg59jAUpjks+iQqqmdBfpTObJ/L9K3NKRDys+iS
	gCT69ZOrzmshi8JvSF96HJ2KDFXqaFiifHaVYbbD7RXD37T/SI5KyoO+BSKKJuxA
	AYYgVoBh4I+UrkL4DcmSxG2NK1pyLwJx8gOFc/Tt5JHeNQRC/5FNkJfMA6qQ99hp
	xZDTF2Y9SyQOlQbb6noGxg0d+JrhDmH9VremH3IA7eMH2M1mhUgq7hR6j3E8Hhb9
	xc8B5g==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8mur-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:13 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4f7d6b98eso155005877b3.0
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 06:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050092; x=1796654892; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtFIzlgOEebx23419ORbkGaVKdw/QUmNIZXOZQ5aYjM=;
        b=PRvINhnkVg6rxb+yhBbTTH65cb6m0u2T4xyTGIdeshiTu52tIdkq07zghX+VFo8h18
         ZsDoN9+nyLE7gqAkN/P87zkD1Laa85qJhu92f/h9hnlRpemfT3YGiKpRL1nyxWp9t/x/
         xzEA2PxqVMMrBSewPVzXzSYpTQToc3Ia7l+9910bx3jRzQruAAL5axLTSOKb5ZX3tqxM
         XP/QG3ozb1J/6CA0u9N4LubTpn3YM3msTjEDOO+/1htcewGubebJoFFf6WcbICyfpZz2
         lf2txI0NdWe1ZzYuNf/TYzN38TND6vDT26Sz6NuZ8GtU2AUojti38fXdr0J74pjSPphf
         uLeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050092; x=1796654892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jtFIzlgOEebx23419ORbkGaVKdw/QUmNIZXOZQ5aYjM=;
        b=akP/9Q98uwJxwN1jMmayM7fwSVDNjE53WMGotCknYceCve1ykZ+ELm/xj5VX59eSgV
         OOHCclpWt6qEfU6zMqI1Lnw9Kpsad6SO0Ky96DxUBOoedHQE7/n5AEFEMyi4VISG2vSQ
         yLuM8DPx17hAPUbr/RTcnny6iM3apf54Wzq4E0gz6e+0hnGj1hIB8ctQL/H50JBPNHvC
         Mo2WsopWO6nmuWheSoyHh0cphkJzPwmwWlAlUqiIdewnKRuzqFnqn7yC+WDU595+rOqF
         uTbqBMPrsqs6bA9vtKyhQOSVtjqZHZV37nCPXLrMf615L50IMA4GVmmSETRLSQzSTTh7
         oSkA==
X-Forwarded-Encrypted: i=1; AL+hErEF8n/WT9ZnW4w8nb3elp8pviXLL9lUl4GhcRbjAovq2juPa1cqXtAHxpSIQ+3jNJ0rA5cE1bHEum4/LZoLoQc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MhaH3xuBlzqNqYgOYLcmkmn+OyYmVVbZWFDIJHJURFScV9Sjm
	ewmaL1kL40hUQ6BYEzJAYhoeDLP1z5rLj+VOfodP1xro3yI82kRLTrnyt5P1eKr6fKROf//4jCA
	3jAgmjm4NNHA3LR8RZc8jcQsciYI4ogcr/4pRMw0Q9m4TGyQaVzRZxix+sFZP/OxCX82QDyI=
X-Gm-Gg: AZFdTZer6AQOs2dQsXBADoPjPh/CruybCFEwzOCfROq+FrjuUioqu1BoOfWX91OnTpU
	JWIhUBhUcoP+rp1H9/2sWJhXS/b4wzgrX5/6yqK/zscv2Ic6h+ZPqh4fWG0AkuLcWLDd3Z7wLCf
	HR7ZdM31qZqs83dL4j4gIHvEeX27iUUrSD8gIoJ/HnMXZtBgvZZT3xbv6mc8zcveMWAMb9JKFWJ
	pkdmK1q+VQyp5vpaqopdxIzdgdd10GKMqn8ECudRoFtGCJiPCZNXr/IV4f4KZf4TaiT07uS14Xn
	VSYqkAQlE06X5VcoOrA9kogSK5YSY1Hafvwh45g5dOy+LpJmOZwm/fUkJLPhlJM0T9AzO/MKlcu
	F4HQMVOD10AwYac4WfrzhvIJTFSRszgAq6UvpHJbv/X574o+1OORwTIOVNZ5Lx6nRKzb2/g4PDK
	WpQknb6ZTshDzBYgyAiyMLpRd9y1w6zuI/QfgxShH0SZsyf4pi25v7T2xTcYHezwg=
X-Received: by 2002:a05:690c:113:b0:8b4:d982:9239 with SMTP id 00721157ae682-8b518ee8b03mr132244537b3.20.1796050092344;
        Mon, 30 Nov 2026 06:48:12 -0800 (PST)
X-Received: by 2002:a05:690c:113:b0:8b4:d982:9239 with SMTP id 00721157ae682-8b518ee8b03mr132244217b3.20.1796050091859;
        Mon, 30 Nov 2026 06:48:11 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:56 +0100
Subject: [PATCH v5 07/10] device property: provide
 fwnode_property_count_references()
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
Message-Id: <20261130-fwnode-for-each-prop-v5-7-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2812;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=IWhmsKcvh8BuzZQVsLLZJjEG/Zh55WX8DZJrw0Tnghs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybcTOi9aewH6s0BrSIjzJEw50nN6NUP39in
 V4Uc8eL6vCJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w0F0D/wP3RVy3UKUEPSWOdHdnNyUqT35LnKjCWreWPys6c7Vc0F/mqkDvZ6YxzC2wDjGHDVPNWs
 hwL3JwLOMvZxLpDBolkkhl3cKBcmSzXowVwOfxQWueY6mO8HevPWHtR8tLiccG/TXS1pho0TYor
 EcqDr2JRgoeIt8G21++gsYZ6TsC6zE56sIcvyf5Fh9QfPu18Hp422561OOjZujMma0xnvVAt13P
 CvNUFlXzQs31F21RhZLTtmVPZylL4S5mxjUHccEyEysNWrYnRG6ARZEpoC4aJyGBIJGjYnPu9Im
 BcH3HyxxSsKeI+1K1ADxW3unCoWROlLIpWFD9eunUq3fvf5eEPpD5dV5Cppj8Pf94U7lSd9gAOc
 f35vQsY1UrZkTxIiwJE5uigPABh8aIyNpGHMGoXKbRnMdIuqLCDvxHY4A2dWHIepc9vSi6wp7JC
 ZrLWuTR3DQ0pB/ui8LiagDZKG0hKiOtG69/gr5RBRlZeSRfm1JX8S9eqz1lO55lVzRZxE1REqJ5
 hKhQ9xxXzTivsxuaMhSwDk8C4sH/EofndWJaxc/l7g+0H2rnkSjwvoc44ZjZsU8vq/ADjJQK9Tz
 ynPdgKmJ8y1Zoahi5AvcUXfoSYdJgANEdlZYRMJuXYj51iMP1Z350XRPFiZFIjrdNYF57TulvD2
 QeKFWo80UX7DLGA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXyIYCKqWMshXl
 xDiRNwqWGpPo2WdQnbOofUIfjizezEwp7S4QKyEVBiM0CSVgHFhcNl1Y6r2XKsHXLc2JN+fDUYQ
 AgcEGO6Y4hi3tZWSgZbc0LSVJLMpMDQ=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d8cad cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=SSMJkwzw4Xnz0fcc0q0A:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX0L6wJTfsPDWx
 Ov1+spexarwCKzRp8jxuDxMtWD8C3dymGq8zlZLGDTRyRM9tIlDx2JuvIprvP310OI/nkQkiWOU
 cUzUeJnT8fx5ug7jHqFzGHIz57TLTi+5E4p6Tw/+i42TkcsrmVE7mLEA+V6DBg3hYUHeL+tXkXB
 X8iT47No78uFpRRy14NYze3qyupJYeacqpDCrcmehUywai7cDJ3aPvDcgyd2CLvgZu2aEbRPscP
 m2zTYMDoU9CdBNCPeztLq4wi5ndzBZYpZZeSSZzZa2Pqw0w+hAAVBwn2/sDDbbRADGODIhO8SUq
 pz2JmG0WRyJVFpYt0BnQAdN6aMT9G3PDjzJgCxIK2cdJ7rYUSZn77ltcM0zhYLM3xceD37RFoMN
 yjs3RyvRM7ZhT2fLgZ600FOsQkmm9cvkctLVRaxW1Pq9AwO+NdN5F79lWCFPpyOICMtfr/xuerj
 8irpCflmV+l+mGVAF8A==
X-Proofpoint-GUID: UmavtYTFo9IRFgste5q7LH98fh3nkjkB
X-Proofpoint-ORIG-GUID: UmavtYTFo9IRFgste5q7LH98fh3nkjkB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Provide fwnode_property_count_references() - a new fwnode function that
allows callers to retrieve the number of references in given property.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/base/property.c  | 35 +++++++++++++++++++++++++++++++++++
 include/linux/property.h |  3 +++
 2 files changed, 38 insertions(+)

diff --git a/drivers/base/property.c b/drivers/base/property.c
index 0cffe085648f4317ab491db6fc9ae495d597c474..5576663aa2863779fe6b7e3a80157d2e56c24732 100644
--- a/drivers/base/property.c
+++ b/drivers/base/property.c
@@ -655,6 +655,41 @@ int fwnode_property_match_property_string(const struct fwnode_handle *fwnode,
 }
 EXPORT_SYMBOL_GPL(fwnode_property_match_property_string);
 
+/**
+ * fwnode_property_count_references() - Count the references in a property
+ * @fwnode:	Firmware node where to look for the property
+ * @prop:	The name of the property
+ * @nargs_prop:	The name of the property telling the number of arguments in the
+ *		referred node. NULL if the references have no arguments.
+ *
+ * Empty references count too, so every index in the range [0, count) can be
+ * passed to fwnode_property_get_reference_args(), which may still fail for
+ * empty entries.
+ *
+ * Return: Number of references on success,
+ *	   %-ENOENT if the property was not found,
+ *	   %-EINVAL on parse error.
+ */
+int fwnode_property_count_references(const struct fwnode_handle *fwnode,
+				     const char *prop, const char *nargs_prop)
+{
+	int ret;
+
+	if (IS_ERR_OR_NULL(fwnode))
+		return -ENOENT;
+
+	ret = fwnode_call_int_op(fwnode, count_references, prop, nargs_prop);
+	if (ret >= 0)
+		return ret;
+
+	if (IS_ERR_OR_NULL(fwnode->secondary))
+		return ret;
+
+	return fwnode_call_int_op(fwnode->secondary, count_references, prop,
+				  nargs_prop);
+}
+EXPORT_SYMBOL_GPL(fwnode_property_count_references);
+
 /**
  * fwnode_property_get_reference_args() - Find a reference with arguments
  * @fwnode:	Firmware node where to look for the reference
diff --git a/include/linux/property.h b/include/linux/property.h
index a70f3c4c087dd85390951da950c3632f89c6cfd1..9f0b9aab5920513cd468572fa96dbe3371609591 100644
--- a/include/linux/property.h
+++ b/include/linux/property.h
@@ -137,6 +137,9 @@ int device_property_match_property_string(const struct device *dev,
 	return fwnode_property_match_property_string(dev_fwnode(dev), propname, array, n);
 }
 
+int fwnode_property_count_references(const struct fwnode_handle *fwnode,
+				     const char *prop, const char *nargs_prop);
+
 int fwnode_property_get_reference_args(const struct fwnode_handle *fwnode,
 				       const char *prop, const char *nargs_prop,
 				       unsigned int nargs, unsigned int index,

-- 
2.47.3

