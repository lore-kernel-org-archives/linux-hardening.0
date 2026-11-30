Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050100;
	b=HorSl4prLQQqGwcKN+lwGWrd/JXB6pbAkbrl9B3oZDacWOS4Z94C3/Jw+ts9onrY4FLT
	 aScUGX0dSwSX3mk6FUgGYRuoblxhmDMWoXkimzB7Pte8M8ZxRh+naM9M0XQ4mf0NiQpsT
	 3IC67f8Fc5JAItEdaB6VhjyIk+/i/F6uy8Q89Im5OMUP73INV8W9nqz6uWxatQpU0Fe+W
	 YE3Ed+JgquNMHz5ZULJUVk25yppUIvEzb/U3JKgW/N56Feeu6NUsswQiL7nxi26kzgpt7
	 UxYOT//rBIgyseeVmHO2UoG12gL8CYbrk+sqHjMnq4k2CKc5rEII654L23R5vknp4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
	b=WYKQu0zwYQJlDHLDyD9vjGNKXBmzZ1JIOiNFWyRBvu1FszDMyaAiZ0zXrRJhw6fT46ky
	 sMaugNrNqi5Tk6ZAFalurnXt6pXGxEW0Zj41U54CJN/vn/7VVatOYKbhTDuGzGM45bJFS
	 4Hxhs9r2x+JxylOeV/BWBXyaBUaNi0adn9wPNKcSp7InZZNCVg+AdDXr9suNt8JbMYXjN
	 LXM+E+ZmSSNeyeOLcwUt9xyAT/YVV9+V54AT6SkkxxSij+LYNZd3QRYe+OjQIpaIlo2/P
	 CGt5TE/vLwjYKBIJ/EcAigrYU7/oOmhNMFwBcZHDOaL9XVducEpn8V1pDGnYnzzC4xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpREWKg5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5KUTdw6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190F5606A6A1
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 190F5606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpREWKg5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5KUTdw6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Oag3703857
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=; b=cpREWKg5tan/iflj
	Khy1O9OAbhYJCwpd2KVLMgcA56RGEdZ7q41LS+SgUBIVUtmKIhdXQV0KqBp+iERk
	E4ceIcJyFi4YU/WihxkzQo+eUCZqAGgSi8Hls7BK41r5CmMIgLaGrwQos+sXkcWD
	BcRsC6OK55Q4Ej7ZxcHgB0BhlWjcNQghbhQPwL/e6N1k3enKs3iXh5SBEsAvpLrW
	VCmXsv6NQeJriBiwcbvuh1+QWbeX+pwQWctN527huYct8IfTyw/HWmRPDArJ1GS/
	jD7V+TWurHkAdq2GnBctuFxSXlPNP+Wjl0dgyMAyg+czCgVmAs3SR0Ms6JnF6Wtn
	e7Nr4Q==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygurw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:19 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4ed72293aso147817267b3.2
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 06:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050098; x=1796654898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
        b=S5KUTdw6EE0xvIeuANY1RbOhwSsRuFklMOqxG/hhS3aAlh6nq17EvdA64RIkU5pJj3
         fid5CyYFEBqXHDPV9M8foGxKe3kgAdULvrBEJavJEEZA+qrZY8qEOyPIfWYCbWFLNKOJ
         4HypA2ZbgjzxC5fSRB36+wnzWTFu7WMC4yH07oFCj+8eI7b0hAsBSKRt1aEAVCzn/fH/
         ESjEWG4ZtaybNoWKLcw4Msp+1QVrCFMSOSR6RT8/NjKuctDk4OzlExZ/og+Ze4inycyA
         nkiICUfDZH4vzXkZ29siOJuHSSVgAEF5z+GMPBJJrB73aD44WzSBajoxwNDvSMACHRS/
         195Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050098; x=1796654898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
        b=nX1XaQy4Y23ttCXcnMJjpkc8OlLNI4IJB6U3sknUdWyjPsHQ86akFEw0W+7lVZv6y+
         1nELQKo6xpFHQGiTcnEXol6EnUf5ZNZN1zx59L5z419TxMYpueXlRZgbgBO117V6nWKP
         ABxLKj+U0O+DgRO+uT/wKPGGLvPVY16t5xnEIhaLobed0i58vfgfemr2ZjHUUL9hNFD8
         +rTr3GOxFbxiBEJWW45QovbQR0GUYX0RkB7kOQc2MHFPcehZtOBjgupfaJopOt3XqzAG
         0BtekvUUXdFHdBZwa25aPDIFxnAsw6WJKxukT/WGFFZFuQdmUuvKDA0XkSNcX9h8OACy
         UBrA==
X-Forwarded-Encrypted: i=1; AL+hErHwwYBWGThTnbJ2PzJmN4nNBPeA8yG2PEqqEKfCJR2pQgquQ1+VAeWl+AaOS6tM0hFjY9BLEhrV52xaFdYWDnU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9S6dMIJAuy/f+yJogoinKrw/3myeGZdez9G9exeeOVMOVMFRjD
	bjG5IFeADSZ01TdmSUyPIvr0kI7maAgQnt2Y1LxkJyvLAk2hwtQbnJfv/poc5jlY7bV8i3MPBDy
	bMyCNSQ2yprv0PcxJs8jJsahBYj8cXcfv21gu5YvouaRGGr5v9ZxAImbedmZMWXiz7JDXV58=
X-Gm-Gg: AZFdTZeHcizKhNT5rb6m8Nlrxp0Stf02IbcaSdmaD9k79R24TSTP+6PD8RDlPL4sol1
	xtMf7L2c1djOPxWZQ3TiZ3pPUk2QU04PDXhk3AR7Ia2AbkFhr4ks9zVkVtb88yD8aiGGesz68rl
	kH+TlQqBiSSH1DKEWWU3Q/E9Go4PY5C+s9tQnDlzJg0SHT4A2WTC4DlUnEVWM/1b38FCx5narek
	svZnGKQ0RCRuA8OLzUey2QFDmYxi/Nosbr+pKn+wJNUDzlnD4PMpsxhpay0K1LQKNhFKTHOP4tO
	Lv8P0y1e6kcNCBszyqCOnMDe4C+IeVAVag3Rje0UVJN0Ul5crS3XVpQSsGppl2ZEp0wYChuy5O1
	m42iUdsTb+p8rmrA1oG8jaaovMQzO67yvJha4JuaT9w0D6Tk6Hz0dG9onD4Oz2QeQcozBTVxNWp
	yLGMAsK4IsgqAJcDLfeaj0lXbovxOFJyH/J+SD4fiCW/2Hs8UU8idmRgyWaFvppUE=
X-Received: by 2002:a05:690c:9b09:b0:8b4:a39e:48a2 with SMTP id 00721157ae682-8b520436896mr127402447b3.21.1796050098379;
        Mon, 30 Nov 2026 06:48:18 -0800 (PST)
X-Received: by 2002:a05:690c:9b09:b0:8b4:a39e:48a2 with SMTP id 00721157ae682-8b520436896mr127402037b3.21.1796050097972;
        Mon, 30 Nov 2026 06:48:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:58 +0100
Subject: [PATCH v5 09/10] gpio: shared: remove unused field from struct
 gpio_shared_entry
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
Message-Id: <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1175;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Gyj/ChOHQ3GV+pAQrZI7Aj+LCmcubDcyu6k27uxVWmY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYycxyv0Oq3poF6m+6PIq6Y6wiOK7SxaAjn8n
 4s8Z6UkUn2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MnAAKCRAFnS7L/zaE
 wwljD/0eA40NfMyBTEb+UbjJWZpkVp/g7NFGdb1FU66u175qd9xZqxSe10m9+58LFBDEWwilG8k
 1YLqreq3dtT/UJ2ngQT4xeM8PT6hXJeAtU95ABXHuQIKuss0LfXB4vulVrW+qq2yEWw/KDwnU4k
 ryciNl0M3CH0a3hyeZF24sBVo81KVpe00QQL2DYg45M/zT9oGkp/hI1V45W1MQV257ozXUbcezi
 qoGIxGPCLstSoGPgfuoW/1Qrvkd7KuVbWBx5VRuFsgxAnpwGJNyqDcqooYM7QqmNeG5E3108fr6
 Eq/N9MxdMtimebSb/zfODeiIPnLCtWzGQSLi75Dq58czfa+ki1dq6QfuuWEExDy58KTKwEqlVBH
 0PXEiPyzI1eHGT3uP05qS/iB3Sbie/+q5gwP7G9llgUYDnyz3FkjwIEC5fjp+7TpmxNLYtoXWwU
 5kOePEzlIhOLFtCQ9ZeAI9lUu3fufE/yE/Jd4Ca2xKoo6iFS0Gay87/fRWhYKFcWVCuyrXL2ofQ
 +yHFNn+3BzHis/G1c0AVj7mrTRnX5ThSJGfb0HutiI2JZeHKB3KZu6OREID5ugiDbGy4Dp08MDu
 RTQnFtIoHTe/9tDP3unDFiazKOEo1wZFxF2crrfBpxXlG0rVft+T17pALxtmlNPdOTA2uUvOODf
 DnTcxncRnPxs1Nw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXxRdor83E6s6i
 QB8uLOWxYPCHumVO/ImEhwFOwJnGNb29Rm4O8w9gNeTDGboVmuMXW1FH4dN/ek45h/fiPqWcVeA
 jq+TXrRB6Ol3d057Ivm1L1ijD44WNywcKQVOCbmJVKDmDpakoMR7LtxCqT7bFwxbhpROCaR4sx+
 Rh1ocC6X6IbbvWi9/eb6HvOZ50o2lOpRVUVYzna+RHdYp602qLStb10DWqeJ38tyddqX+o6IRMT
 RJWhoVmm25BIooI+wWqBSW4u7tgEh464ZaUiiCjJkfVZp1Lmpc0vlpnm7H584IINGEL414B1HCO
 1nVjIOxtg8ApkTTZyxkAwNpq9/Ghh5M+xCDDmeSEPhPB7zP3o60WIPQU7c6pwuBM93fB3etqbjt
 ho+V4SqGRK/nb5TPGEo8NzEEB1xnioa5AET19CnuehHaCsz/cOXnsF5n03ClcsTidRojkwrSnHM
 HWlqqF4jLktr47gaGVg==
X-Proofpoint-ORIG-GUID: vR-fbw4n-TiDvK3oAZCG_-Z__ks_CRQj
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d8cb3 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=AZKRSRgWbs_cT9JdyuIA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX9OGBKDcuNOXs
 QHEk5txac1FdrBCBQJDPyKgEOAkhPBkWBA6TaoiD1Xf5fhtI3W5eSje3tTufGbsX5jv8wLzV7CT
 O0K+WMtog/4qlInl9Se5sJWByFkN7S0=
X-Proofpoint-GUID: vR-fbw4n-TiDvK3oAZCG_-Z__ks_CRQj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

The index field in struct gpio_shared_entry is an unused leftover.
Remove it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/gpio/gpiolib-shared.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7f8b31ce4b9ecdff8cb8e34bdd546f44a21d9ed9..610d4b35d37c512eba6e8feab58dca2d9da0a152 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -50,8 +50,6 @@ struct gpio_shared_entry {
 	struct fwnode_handle *fwnode;
 	/* Hardware offset of the GPIO within its chip. */
 	unsigned int offset;
-	/* Index in the property value array. */
-	size_t index;
 	/* Synchronizes the modification of shared_desc and offset. */
 	struct mutex lock;
 	struct gpio_shared_desc *shared_desc;
@@ -228,7 +226,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 
 				entry->fwnode = fwnode_handle_get(fwnode);
 				entry->offset = offset;
-				entry->index = count;
 				INIT_LIST_HEAD(&entry->refs);
 				mutex_init(&entry->lock);
 

-- 
2.47.3

