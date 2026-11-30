Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050090;
	b=eYJTzSBdK7X265yz4zrg35GAO1mo1YRfZ8n98n5v7TU33aw8wyHVPoEVobzS9rJurwQX
	 WuMcW0VFAXgdm/fheRTVEQ6IzopE9YBXc8mLNgjihe40rT/hkVXcc0u74O7iUlbvzXTwv
	 m8rJH/qJiZ51ecq1ofcC9ZEpbPGF8StCn+CvoZSl27a2KMqsakKP9h4RxZkAthSdbnt+K
	 +h/MD+W0skoah9vevlivPOusTpJc4r69gbjFSRd0kFet4/DynCM9ipe7X7XhLDQXNX2u5
	 LTcTwpY6OYhtwjMUj58xMsaAfB7zct63fIvTElBrqgjWASgGA/RxMF+4cEAYD6LJA0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=atdlMJC718oiXxOA3shV+YAISfMbUz1k1EO95SNFhwM=;
	b=eew5fhVEBKkMDXckcNCqvlw5Cv+lNMn9305LfP88a/fXKBmsXKNdTh4BjV4ilnS20oUQ
	 Oo99w8dIwvWK7eopoxf6ZoEk3r0Ty5wgehW2B0yj2I92DrPyg8XIcDVE9eFcTmLJYb6cD
	 /8lyd6qg4E5z0KOa2p9M9WQZDJXAzZoFSciTbVN0LxJ6DrW4Pkk6bFh3AzFfi23fhqJKV
	 AcwGNmNM3tHRGNxsx9PM8sZAcJxji9P44U48Qa6EfAypKofPBFBGO71Ds/RfKrnyEaJvI
	 WaUzuZgQ+IsdUxbYD/xcgS6ouLZOolPBgO1hD+f6/L7MiPIfB8cLk01lAcQDSyP+wEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K0TD0OFS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NI1cpyWg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D66260A2600
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D66260A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K0TD0OFS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NI1cpyWg
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD7x4q3702126
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	atdlMJC718oiXxOA3shV+YAISfMbUz1k1EO95SNFhwM=; b=K0TD0OFSZIPzL0RQ
	CiSbRjAl3XuQiA75fWYNwtrDXJVt7Z9FKhViDtcs+q1GRws4Tz71vgcIERtZ6lp5
	b4taORMk5hRtloe+1f8Pe/NKIL/9OZ+mMVRi8MmKRRf60SS+b3d/eifj+cdfnT1Y
	gIK6I5T/BXeb2MceCOgL1DR+kLEwrA7XU8lio/jc79IM/myMUZu0EGtTk9BIpUfD
	XnyfNgpLkZEZrFar+mPEu4tuV+wvBjgHwZlKDErsxPchC1j7SMKwT8cfs5EbIY4x
	XxT937EBDyWJf+JL0XKrC4s9pgP+idwD9cShoVU1jI4iw8dvg3CxJuCPDflOk3rP
	1Fo6Qg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygur1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:09 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b50256700cso148698777b3.3
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 06:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050089; x=1796654889; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=atdlMJC718oiXxOA3shV+YAISfMbUz1k1EO95SNFhwM=;
        b=NI1cpyWgMhCNnMf7jafATGp9xsI9Oi/f4KS8I7se12JTXaZBADqdQMjg2HUI8Sajec
         zQpl+FiIj8Lgane3UHSYTwPvPRqbnu8hFztF/OW45DtQTNZ2lRNmUHmES4JTE25K7Fmi
         lacw/JEMSNiIRWXCpcAr5apB7YQO/n5bia1n22chaLKPu6dQCODlE+B7QuoyKH1DC8GV
         Mc2plGHVQiDtYzEoaymL7pwArdf55u3iu+LL+VuYM9uj72NfnoI2+9DtFI+nMQYr19fA
         HPPzmTnfcGalw2WLYf/lt28kDf6KwWaRJsYqDpDytncTajNq/jf4XuwdlWJhwUfxUNgT
         TiBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050089; x=1796654889;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=atdlMJC718oiXxOA3shV+YAISfMbUz1k1EO95SNFhwM=;
        b=SIWN3fBLdGX3MGjX7/R9Ca4+OT/Ga3jXznpk5gYL17YUclncyb+kPcl3e8C1fvw0lQ
         3jdQOHn45ledCRXH8ih+XPTTWe2h9qiKyRAPKk8TXSYWofACzqfWbog5yOjZ0FbkD35m
         R94psCA+iYVWQSbFD3fhRN8CCa8c3Ks5+O27zelmnh/okLXQ/XAWXt4qxMiYQRzQKJwH
         FmPJaC/xbYgucod1+1uGbtXSphDtu2lxlB4nT5h5tDtHDnnJ+sZDc3Wu7bm1gFALdPz2
         raa7IyKK9yZydMmglS0uB33GDU92gDt4DlS1aIO+aDIW64r9oqXwxGIebyxan7HbEfzG
         T/2Q==
X-Forwarded-Encrypted: i=1; AL+hErGCa2r8BPpX1HjdDuMaGe33XoI54HWTXqp/teqotAytxAG/fkVSyp/fiKkVAeFsy+TIbmAdPBRE+QuemXHhX7Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PonjWzwQbDDvHDWFo6aafbpJwvoqBPDVM3KnvOZrREsUwkdYL
	+fwXvd9SMYkrB7sk9my+AXcp7MN4zXtMLNYkxd7rVvyYdRbR5nvNpS8iSb4HjhgoUzTtin0kAJF
	wKU8kuvfcE1UAu6aJmci1B2moBI6o0NLBdLoF1pgp2RZHEjTkGTuite3wGGcYIt2NVfIx9yg=
X-Gm-Gg: AZFdTZdMTk9tbeSUnvvNRCEHlI1/cZqgN3zwoRbUVJNzXLIIG1rdRJcPWRW5nLfbqJm
	F5weUkeowWlo0Y+0S+cJtnoga1iydXbbcVUF0HMawCRO95mwPF8g5ZpRtLx90yV7gx7Q5kQ5ppJ
	KwDVSDdCyZKRF/lYwv8SO6e2r5PXVeI/jAb1PJDHo6R1i6IBxiqIvpGRveB7NDHPWS4n3lRQc7r
	+NbqE9Y1998U9J8vSTVnCWoQu9fI2+JXwygkjLZHhFgHcAJp369kIGY+cYGD8c9ajse8svdLu4o
	0+Nj2eoQs6RkRuqtVRj6nzi91bO6r6hLUUSI3sdblMQkiSCYXMQmZYISXaeXjQ5VMz0Bef8Qq8B
	seE3NE4xoE+M2HMRCp+jVQ1qhcbWfcyJZJPE+xDsXORXo0XuYX+8iyM+d3NTesGGpWUiXTOsU9A
	fgAoFd9KQK4HKnpntnl81oEs/FDwsHyfKEe5fx0QhoNiNG09/zs5J6bXZZSdeR5Go=
X-Received: by 2002:a05:690c:c04:b0:8b3:2d65:2c80 with SMTP id 00721157ae682-8b5204f088cmr129364827b3.54.1796050088447;
        Mon, 30 Nov 2026 06:48:08 -0800 (PST)
X-Received: by 2002:a05:690c:c04:b0:8b3:2d65:2c80 with SMTP id 00721157ae682-8b5204f088cmr129364507b3.54.1796050087973;
        Mon, 30 Nov 2026 06:48:07 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:07 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:54 +0100
Subject: [PATCH v5 05/10] of: property: implement the .property_get_names()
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
Message-Id: <20261130-fwnode-for-each-prop-v5-5-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2356;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ibw5HEOCbadsSXgAKtwPHfm2q7CZNZDKyndC4A+/hUE=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybzNnr4q8ioWZu7ynS0eaRe3IWpaQFBagy7
 Phe3L/ICimJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w1n3EACmwryXX69eo/nDUiXkj/18xo1s0EBSo4vEIZXNuMIxhjI4UumKkf9aeVY9Td8aur3QSev
 /QNNo7iQ9iazAQeFbyCe8+G+SU8hzI3EqKUhEceb8vbpoTm1ALH3hRq93xTs9ukG1+TPBhRiMfl
 W+hpI5rXkddmx6JBK2Vo7qGOnuaO2riTN3Un1RbaO8+VMgsPQkcH4iiBIVs0r3VPxIPkNU3xwif
 3reXLNBWbCHPOfdWg6NPwVUra5/D+1fVGFpPtEpRxClBr03oGcaUzGTaFM4mdgrPEeV7SGjvBGB
 wuaoGZmcW3O6PJs8Ro34pKYxs2NVe2JCDxONTOaXqCOWJcljrbi6OJoBA8JVeyFdSFrQXwOnzUO
 Qnw4vlBkzE3bFofJL/I3WQ+SNxwrJf7VnMxhMdAg4XOb/AmA2fxfKtZja+mgZZGvWusNbJXs10z
 Uw4OYBy+/dlIecCEulNCQFmXh5lan3kRnQ3tW1r4zYBPUYU04ZtDjYYc2LdEzpslOM5zJLCtuTN
 KXxepnawrkadja8X9sTVXPtLyL3RYkiUC2wukCAtJQiej7800Ie5JFMGxpx7HBc3EIxrhArESNJ
 pJpOIVhsYx1TV0nSb/ojCc4KClrNI/Pdy4O2E/rhIIqRpIoA9jRUlnbwVaNC0jMV0XrxLPJPkUt
 cmdu8niZujtcTbw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX+57/P+If/l4x
 EoU4KoFNUZPmfvn5hVMR7v7xOSLEc8iQ+aw4PuzY7UibuyDLkSXJ4bYDasgA9oFT4fbHKa7QzOG
 XTbWQ/nHzfEL3E7Wra+hLeeuPNXrJwwbpwi05ZI+I/ncWgxDm09pafU9uSL9/T4K6t5spAyv7oj
 42Qetbzb6KfcV3gNJAsran/9mA3F2GrGYRMI0B1Gkt7rYKQolW/5ZQyZ2/EIWG50uOPlsXIQiPD
 XRIQ6mykPF4jQcFrl9Ykdqk23NxBZJI0Z4TSNRaKVPCJB2rYo2IvEkl6PrjtANHhvx+GLZthsqb
 hA7GTFOmYE0wBea+XmA3GXd3K8pr0Upct6mXuYYz8ycjf4/Nbf8/upANAdTO0EjEr2ublJmLKmZ
 gGk2SdWjJl1A+2AvYb4//dAz5RZ3uNP67UeVETkA3rnRfyOMToX7TKzNK8+CwrYS2NuDY7rf0o0
 o/o00Fwj5AtBVJrS1bw==
X-Proofpoint-ORIG-GUID: 1GzqttyTNVAwwmXn_Try-YWB0toz2P0a
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d8ca9 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=8UjnoXlOBITzfPZmpVgA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX2CCrrNapH4Ek
 XM+I1pi5PAr0mzEYd2q8LTiIXNr3AXq7/iAkXfiMPOMMAolhQEZhGYejBR+CIGSxbwH91WEPEJY
 HD8PhggMLD4VF7KHMOiZ15JO9Hc/ICw=
X-Proofpoint-GUID: 1GzqttyTNVAwwmXn_Try-YWB0toz2P0a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Implement the property_get_names() callback from the fwnode interface
for OF nodes.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/of/property.c | 37 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 51db25cbcd4e8bb8c7066ce6223dee8a85e027f6..f8f78b26a4fff30be9a76537161b7ca3792b37c8 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -21,13 +21,14 @@
 
 #define pr_fmt(fmt)	"OF: " fmt
 
+#include <linux/cleanup.h>
 #include <linux/ctype.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/of_device.h>
 #include <linux/of_graph.h>
 #include <linux/of_irq.h>
-#include <linux/string.h>
+#include <linux/string_helpers.h>
 #include <linux/moduleparam.h>
 
 #include "of_private.h"
@@ -1120,6 +1121,39 @@ of_fwnode_property_read_string_array(const struct fwnode_handle *fwnode,
 		of_property_count_strings(node, propname);
 }
 
+static int of_fwnode_property_get_names(const struct fwnode_handle *fwnode,
+					char ***props)
+{
+	const struct device_node *node = to_of_node(fwnode);
+	struct property *prop;
+	int count = 0, i = 0;
+	char **names;
+
+	guard(mutex)(&of_mutex);
+
+	for_each_property_of_node(node, prop)
+		count++;
+
+	if (count == 0)
+		return 0;
+
+	names = kcalloc(count, sizeof(*names), GFP_KERNEL);
+	if (!names)
+		return -ENOMEM;
+
+	for_each_property_of_node(node, prop) {
+		names[i] = kstrdup(prop->name, GFP_KERNEL);
+		if (!names[i]) {
+			kfree_strarray(names, i);
+			return -ENOMEM;
+		}
+		i++;
+	}
+
+	*props = names;
+	return count;
+}
+
 static const char *of_fwnode_get_name(const struct fwnode_handle *fwnode)
 {
 	return kbasename(to_of_node(fwnode)->full_name);
@@ -1737,6 +1771,7 @@ const struct fwnode_operations of_fwnode_ops = {
 	.property_read_bool = of_fwnode_property_read_bool,
 	.property_read_int_array = of_fwnode_property_read_int_array,
 	.property_read_string_array = of_fwnode_property_read_string_array,
+	.property_get_names = of_fwnode_property_get_names,
 	.get_name = of_fwnode_get_name,
 	.get_name_prefix = of_fwnode_get_name_prefix,
 	.get_parent = of_fwnode_get_parent,

-- 
2.47.3

