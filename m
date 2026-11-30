Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050089;
	b=XBYICfU0FIRYcDPMzMueh5QuirXmYZFJQrFmcbkrCqxWMUy2kousYCr85jXEjNQ0ZlAh
	 Ha7lLxio1ikanXH2cA+zb86f450ArcRRscn2oYE3G+45d+61DjXDzAdeeXpE+/Dxd9hw0
	 UesL7H/rRWURSOk10sf+AFesf5duMPQ0dMRDBZ0nxjWDn70WwJG2GTgNMm3fCAJ347mIR
	 iIzczFaaYAkJiVy4bQMu3Mmf8TOzRdWbxIjWn7BjzakJ5uo0X+E68Q8EporSchiKEADsU
	 hqnypdb3ZNAottpBXNmUqFAdGBZ7PADcNjClUSz3sNmxLh0O09UE8mWQ/FXEIEbwjdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xtXNYn5qOziu83a/vEmPVmEJco6kq7n25RZMNy1862s=;
	b=T+pl8gVFSFsEdqQ6n/CahE2Q7Lb9UGlr8IKFPOvu7xaBuhDmNwnYK3Lb12wW9mi7WNHd
	 2vwtlim9gX2WVOeam+ic8QpKLs2IFtkFqAcHnK6z2UPWZ2Kg07gGYaUXdXJavstgPJ0jo
	 7mNGTIZwmFY8soRjUe4SkFO5eiF+N1gg2Z3xOnBbt7H8kFu//VyvNpIkIT+aSdwEU6Nbr
	 +Q7TKCBxOfptW9VTGlHhUd8VooDfqc32f0GjxgWgrN27g09es+3+CLZQI2gqRG4Vr3rst
	 NqZq/cRu6MOoDpYuJU8lv+ecD32fiErKlcuhaY9GcdCqm72rUu0hbaKj1kSBs0xXRqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0ssO0oN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BbEn0WIV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E01606A689
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E01606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0ssO0oN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BbEn0WIV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Owc2205957
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xtXNYn5qOziu83a/vEmPVmEJco6kq7n25RZMNy1862s=; b=M0ssO0oNMNG0wsuC
	s7ZpPqL7oZkBSl878Y5upLJwl6yIDiH2D272UxZSsg+IrE44uenFM/gjK+b6j2eG
	BNZzSYS1kSkApVSSyxpiHZ6VNVkmpLDFTbvX+cVBDttbUWZxyfid5lF7IWGEGcWk
	qIjbSpLIqPSpeC6GiuiS3cAHuSvhxI96jVraMZl9lzXXWrePlxRJ70WF6ykfks3b
	DDpueoq81R3N0Yrx4T+nLc+Cbh508MgRqo9s0PD27cfyL6+viSyiBCW2XZ3jTJDK
	XheGRVES5LVNNAeQP1VONi2sa2JD8KeKIIynlTSysqsv9cJnol/2JMydVV8wTXDv
	72eOOA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfsqns-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:07 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4d09fefd7so92399287b3.1
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 06:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050087; x=1796654887; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtXNYn5qOziu83a/vEmPVmEJco6kq7n25RZMNy1862s=;
        b=BbEn0WIVPT5mwsHFQFpplNk889JsPZ56dXhbjLjlAzYKB9GEtdhBAdkbV2nTlxRpNx
         FCvQ96/rPPBRY364DV4+5i5l17V2Rg69H5ll+lOJOE5zIBB62Lso5EvfwR3o2ZW9liCy
         G3c9ItTnQgWpl9Wf3DCYzWahFbUc11KvnRD0lez50AoWTj/7hRUv73FUDIlCNVo+Mw1R
         HosuEqpZRnrxb35YhYZ2H0ffaoAxghlvj/NgKh8Jf5UPOCuPWSCqFVgABdeUHv55At16
         Bveumlh8vt9FjOLaO6L/IsfJEdWcyxR/QbAGorqsltf+3vAF/m8aA+niqkUSWHMI4bCp
         Z3Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050087; x=1796654887;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtXNYn5qOziu83a/vEmPVmEJco6kq7n25RZMNy1862s=;
        b=R8ZkRoJo6iLAVFejsU488NeFZmq2KSsbENR4fb32NHmGgb1jJunKBqIph7q7PLwUim
         z/B4+UxddJd0YqvnWzx/3Js/KvfFTTcLI6nUdW2dVj+HTYH1hLp4/R0k9Q0nKm7olDnm
         vRyeq4BjIArImcrwZNWitFkBnQmKxditufFsvXXg/WKaHXgluaQPwkHXTmt91qbOh5So
         YmbvaDsm1VrAT6jF0w7rKfQcx0B40MivpAZez98Xobr+X9U5K7cUgOYpoT29KMCo0ygE
         hvSu+L6/Z2fcc5cqFEQm6+Whzqb1ZhFf5yXf+gHHdA6xPshhj+GfDAoOj2D99TFAgRxx
         aEYQ==
X-Forwarded-Encrypted: i=1; AL+hErHdJCZzX3g69/EvB28ZpgQVtUsFCa3kEwbIAmj1aIyQqDnAQAUgwKf5QnDaRMWlfqEuXRx4KaZ5VZjTFMCxkR4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oWsEURZiitadH2XMHMCeYrKMtWoc0sozgkUvPW8oRhSD9wyVL
	bW5uiDyN/G3l4HNMEo42rORTwQRwvxJRYVF5nOIWbB+L4bi6OWAbzVtH+WAr64IFQJuGpSVteFx
	2e6Dy859AgbddMa5oRUHWiFfO0ogGfRc8JhYm4+PVm9RcG24ztY2DhdMukxIek/GT+l3CWe8=
X-Gm-Gg: AZFdTZdKi797Ro9BeX8eSkxH7JN9UxWex9FJ7ldP5gouhlMBHC6xoMKaOaigSLnmwil
	/yFbuoXqjkyH31Lie7yRMWWdkeAicsIpNUhirEhtjh6BU6MiRN5HUL7ovG9/W60lK47SMKA35Wn
	8afmw+nAdwFgNeWOiepNXs2V+heL6zclA4/yTONjGPyJmHsNdO3nAJH0fRn7MdOpf+33GgF6zUW
	IlcwawTTXe+/7Eb6dGaADPxO7XkuPsZoj32ac5EWYu9J/f0V9tnXKf1JzmaCtRgjqWM8hSGYi8B
	hd/CVgCaG0iJo0xkvyEQj5HqelmPGXDbI/r8P4W2yDUw8sYMnFLzF3ysABX1dO6xBGVarr9yg/h
	v5mj7lmURBKUXigsoBm63f2aPek3pOOWyzaMhWGShzHl3pK66s4qp0BFdy5hn/F4vDKXPBaYALT
	9HLLyBEwevU26UCI26/b782frDrbG0bUe7mlmYvhLqWbu+tb9dWIkYdnns4Em4exI=
X-Received: by 2002:a05:690c:9a09:b0:8b4:c2c4:bda1 with SMTP id 00721157ae682-8b5205201d7mr141508067b3.67.1796050086700;
        Mon, 30 Nov 2026 06:48:06 -0800 (PST)
X-Received: by 2002:a05:690c:9a09:b0:8b4:c2c4:bda1 with SMTP id 00721157ae682-8b5205201d7mr141507947b3.67.1796050086093;
        Mon, 30 Nov 2026 06:48:06 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:05 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:53 +0100
Subject: [PATCH v5 04/10] device property: provide
 fwnode_property_get_names()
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
Message-Id: <20261130-fwnode-for-each-prop-v5-4-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4357;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=BOKAH6uQnL3Hy3RP009JSojVIdLqIpkazOf//WNib14=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybJWTpCt1/DfQw9m+DvcZMhKoC5I7WrI1vq
 WaOItUaRzeJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w5F5EACmObVRy8Yijld18EIfHmoPfVgH+MTebrgfOSRSJKkHh2QlgZGag7UM6Owj69FjvS2IgUG
 8WtNw+N99BrixMElIeCwKSbiCoMBAoSqM52v0IaXLGksRs4bssEEzuOlqAlGC68H51agIz1nc0r
 zzbwskMKKSRCDtD0XzlPSxYjS6Tv3wvxvZG2UFybmfL/yKxprxTsbWrsOqzak3KelfQcZAQpPDc
 1W267KfpFKMaSQGbQTW8AGuRjLUEfKEpy0GSHHhc1029w0xc3o0Y4KTxfmKJ2Hohd6qiYGqbqcS
 jN6JiCH+mm3tFpcBTwcpFxngnAYo/qSOR6hkPDlLw7zhSGvCS1NXB2iLCzxiDs8HKsStpw6NOvn
 kJgFq9GCgPUhfr0s/8hnVFtx1GgSeZ6L6Zaw9H0apfB/cV0c4Zajw3yEbYjzsYsdmayPyLktmrB
 yNC0YSNjPWxiMIYyUIZG86cMA8v7oemk9TClqp7CHiZOCb7fKsRJr2lRhEZnSrSIlL2GGwRM+KS
 DMy2zJm1FVP4CJDOt+h8mNETJavJ0pYxlsEcqdMtpEKebMkiA7+1AWLxOWs7wocN3Ecove27FcX
 C2UZKLU9Ctvmd+QZZNtNfo45S0tfiLOdD7H84nsKQfKzwn4iLvLxgGY1ivuQxYLaOup5SLGOqU5
 vQnVRMU05APV7yw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX9KqBaOZ4xpk5
 lD+e7R6Eo9vO+tQiFaC8l68gCh+y1lCnVkS7zyppPpcGldxf7CbgZWB7Mp4haaqcyUVMWOSBE3P
 K0cuJGuTYRMyzzXuIVbEuml94Z48ZJY=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d8ca7 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=kmiii08LN68srmAI8Z0A:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: DSYAwABLUT-5F6mBbBXzXEOm3N3UK-Ma
X-Proofpoint-GUID: DSYAwABLUT-5F6mBbBXzXEOm3N3UK-Ma
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX6K8jZwZxPyDA
 oJUVEJ2TZCOW8PxjaadadteJsLy1dsC2rzxjksH0TJ3R4z1eCsFm/OfgWBS+uN2UiYViCOGxxBg
 jSiUu75eMX8aDqBBL+GaBOLvIHqbfNIqNkMsCZkCEf+zM+ljV0UeEamypUwEi5wzcc75HREh6Lj
 UgZuZLlFqGJVqo3mdnj7VXmJty2LNuhDein7MCnzo9Wbe3SaBMuARQcG+6ov6gXpD73YEpiL+l7
 CpRvnZUQ6PCu/cvT9ILnH6gKqdnUgnrghFQYW2pWuRlroeVfhk1ICQhY3AfmMaAoZBUOLikN57d
 P/51mm3zcVbejVjO97mxbS4V+Ekn/jSuqNfklZ8twTJb5SJYycVlNvouIxaqRKKotX6xgQ8jR6B
 i3KGBMHLI8l5k6LVPhrXG3QWB1stXlzCcExrAb9H0CvrL0D3EDFY5voiKJPxYcIkhnnKI2ZN/jQ
 5XEp2ecRVyZ0IfADw5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Provide fwnode_property_get_names() - a new fwnode function that allows
callers to retrieve the list of all properties of given firmware node.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/base/property.c  | 80 +++++++++++++++++++++++++++++++++++++++++++++++-
 include/linux/property.h |  1 +
 2 files changed, 80 insertions(+), 1 deletion(-)

diff --git a/drivers/base/property.c b/drivers/base/property.c
index feb9d7e64d63e4800bfa56f935a9a072d6663f0c..0cffe085648f4317ab491db6fc9ae495d597c474 100644
--- a/drivers/base/property.c
+++ b/drivers/base/property.c
@@ -11,11 +11,13 @@
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/export.h>
+#include <linux/minmax.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/property.h>
 #include <linux/phy.h>
 #include <linux/slab.h>
-#include <linux/string.h>
+#include <linux/string_helpers.h>
 #include <linux/types.h>
 
 struct fwnode_handle *__dev_fwnode(struct device *dev)
@@ -542,6 +544,82 @@ int fwnode_property_match_string(const struct fwnode_handle *fwnode,
 }
 EXPORT_SYMBOL_GPL(fwnode_property_match_string);
 
+/**
+ * fwnode_property_get_names - get the list of all properties of this fwnode
+ * @fwnode: Firmware node to get the list of properties for
+ * @props: Pointer to an array of strings. It will contain the address of the
+ *	   string list containing the property names. Must not be NULL.
+ *
+ * The list also includes the properties of the secondary firmware node, if
+ * any. Properties present in both nodes are listed once with the ones from the
+ * primary node taking precedence.
+ *
+ * Return: Number of property names written into *props. If > 0, the caller must
+ *	   free the array with kfree_strarray(). If the node contains no
+ *	   properties or an error occurred, *props is left untouched.
+ *	   %-EINVAL if arguments are not valid
+ *	   %-ENXIO if no suitable firmware interface is present
+ *	   %-ENOMEM if memory allocation failed
+ */
+int fwnode_property_get_names(const struct fwnode_handle *fwnode, char ***props)
+{
+	int ret1, ret2 = -ENXIO, n1, n2, i, j, count;
+	char **prim = NULL, **sec = NULL, **merged;
+
+	if (IS_ERR_OR_NULL(fwnode) || !props)
+		return -EINVAL;
+
+	ret1 = fwnode_call_int_op(fwnode, property_get_names, &prim);
+	if (!IS_ERR_OR_NULL(fwnode->secondary))
+		ret2 = fwnode_call_int_op(fwnode->secondary, property_get_names, &sec);
+
+	if (ret1 == -ENXIO && ret2 == -ENXIO)
+		return -ENXIO;
+
+	n1 = max(ret1, 0);
+	n2 = max(ret2, 0);
+
+	CLASS(strarray, prim_props)(prim, n1);
+	CLASS(strarray, sec_props)(sec, n2);
+
+	if (ret1 < 0 && ret1 != -ENXIO)
+		return ret1;
+
+	if (ret2 < 0 && ret2 != -ENXIO)
+		return ret2;
+
+	if (n1 == 0 && n2 == 0)
+		return 0;
+
+	merged = kcalloc(size_add(n1, n2), sizeof(*merged), GFP_KERNEL);
+	if (!merged)
+		return -ENOMEM;
+
+	/* The strings are now owned by merged, only free the container. */
+	for (i = 0; i < n1; i++) {
+		merged[i] = prim_props.array[i];
+		prim_props.array[i] = NULL;
+	}
+	count = n1;
+
+	/* Properties from the primary node take precedence. */
+	for (i = 0; i < n2; i++) {
+		for (j = 0; j < n1; j++) {
+			if (!strcmp(merged[j], sec_props.array[i]))
+				break;
+		}
+
+		if (j >= n1) {
+			merged[count++] = sec_props.array[i];
+			sec_props.array[i] = NULL;
+		}
+	}
+
+	*props = merged;
+	return count;
+}
+EXPORT_SYMBOL_GPL(fwnode_property_get_names);
+
 /**
  * fwnode_property_match_property_string - find a property string value in an array and return index
  * @fwnode: Firmware node to get the property of
diff --git a/include/linux/property.h b/include/linux/property.h
index 9143fe4f5c05179e595ba875aafbcb006a740824..a70f3c4c087dd85390951da950c3632f89c6cfd1 100644
--- a/include/linux/property.h
+++ b/include/linux/property.h
@@ -77,6 +77,7 @@ int fwnode_property_read_string(const struct fwnode_handle *fwnode,
 				const char *propname, const char **val);
 int fwnode_property_match_string(const struct fwnode_handle *fwnode,
 				 const char *propname, const char *string);
+int fwnode_property_get_names(const struct fwnode_handle *fwnode, char ***props);
 
 bool fwnode_device_is_available(const struct fwnode_handle *fwnode);
 

-- 
2.47.3

