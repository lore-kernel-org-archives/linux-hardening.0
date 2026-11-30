Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050092;
	b=OcYL9axSjzAlQzB/ZjmRJeLEWEI9n/Q4P7NLJ3FJf6Lmi984FlbDFu2JhrlVHEfCsqCy
	 sI2sKOvtyp0OJviSTME3zWKDSOMFa+DJZnAfeaBs6rdMtey47lyxQ8ZpjWLQ99FSJnyjx
	 w4O2863+uDFJjzV2tc/IeJWwWFb/TQLKeW3/cLKl7FS0Rwt9vukP0mEmxt0HXSpsW4G/N
	 0XKR2OCZ6jL9+vseeen3UmfDn2VAucTY9qpHWb4xQRDLyKGHlaP37ipBbd2zyTqpOnMs7
	 YmkI083oqNND8qJPBsTKhxZw0HrjdYvJu427LD1J/1f+pOR40/TJ5S7TUnw4G81dZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=;
	b=kVJt6Dmkq9qbBpycsRub0qpKFa+Rae7NMfCAhIlpSriH/fihK6+mszOohfOB29mg3sJk
	 zQ2udFJeqsJRf6eXDhXMI+zn7uxv7kzwqKIL4D7jSx23kZSb6Bf12zba8SltVTrXRCzz9
	 AS3EQTQmOtXOxTsJz9jX/Wl0pkPFEJMieWAMkw+q1F6YpgjG8EfAl8Gi4leXspJx0fikl
	 /YunHBGHGJFM9rX6KESKCj68+otMhFl+c05JBU6Sk3d+/ZzEF1liQihGWqIBsI6Pv7HJu
	 CwEOBfRAE8jHwuM8UnbMWRH8UH7FHJEL8PGKJJvpYStZj9nCO/tqlYL4BmiBkINDh2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LBjvOAh/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iHTRR22D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7B1606A6A8
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7B1606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBjvOAh/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iHTRR22D
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD7xel3096610
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=; b=LBjvOAh/dcOtPpnh
	1ACx31FzuqU4BRHuQBtnTTY5pvZDJq00B3Yt6ywjMOhS+pFVx/S+q4klLIy1B7S+
	ZCO3KsV0jJjgY/H79qFH19i9WO1KItFbqGew/tKUuJcILo65VezzPnFtEqAaYZy4
	QKj1z7LsEH1Up3LZRYtQq33/3nrLoRiGueV9ZDh9P33FT9f03Pxq8PbInJjrfrXn
	SmLxOPZza88hW/7q7IUgf9Ak9QCjiUB8oiWuqDwDmk5PLk1tXfyV84DTuLJrMvCO
	ZU2fen8BhyMbWd3h51ZOMzeCaM1AnehzqorVIlor4njR0LvABk2YRl2O6p8p2wfz
	ovLbxQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8mub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:11 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4d9d2e261so155267477b3.0
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 06:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050090; x=1796654890; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=;
        b=iHTRR22DlBI2JTh6wKjlOq5lz4TTzMURD7n+61ByCZ10RbIG2Y5/k+dwhe55WBwu2f
         jcyamV9+e3u1EqJa3zOG+5c5SOZdQXHgilGen7DY0NyzrbAnZcRUeMgJJkenkBQbBJAx
         cuU4lBa+et0S7Ryxxt25PpFb2cL8BMZlpvEVB8brWKY7o0irK3JxkR86evDiK5s1zssP
         V/txlhz0nqX4BEw5/7O6+0dHG6rYT1efhudRUaKMG4Fj44CjdA3h+iY2qOLjKXpRT2Dd
         R8cQXw1GAbeGPr9NUFXg499DWZFs8X9QNGalMKQhnb0hR0+6c8JHkgXKMQvYVMogFcHf
         g+0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050090; x=1796654890;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=;
        b=poQebHwCPPDW8CAXtQ12eiUXkJn3OJhBiMFVHSavO6bnCrGli/DH+yMZcWrf1SRJ/h
         Mq+yMKE1gSfccP+MbEvP5t/vYD9BDWu9DYv46lyVzZ9v4Mg9gYv4WK/RA2+2MnAWKDdp
         qEwVQuDydOs5M5kjUVv/XWh1PvFVek0UPjWZmvTd03PqAY/jFdoWmfiZ+Hp1LzzCd2f/
         1fnE3/2fiV2PBe1uTSVlxp8YZApJsP3Ie9gbOG82HRtrM4n/wn2aZ/eW3oWMGcEc07Fj
         j0yzadx2I/4zYF1gJmKoP+Kh3r1jdiul1FcY/NLg13fEqQFGpzJzxnzoYeMiX6qEKISw
         EJ9Q==
X-Forwarded-Encrypted: i=1; AL+hErEUJKZfsCKpmF7euVHghH9nC6pEWp/CuKOQr5FcYHhgymwAYz0DN0+Ujx8JBVC57yZSdcTqlY8CX4pborwMvRg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZHcXnHp3L+1gEGdx8oWLie/N2xL0nMl7aFxUvS1+RerL4EC2C
	pOU70HZucagM09XfS44MIv4yIlpIc6vQDuhdmFKPNiEXSH2weJekzQPR5PPeMbUBqx1ej8LYUVA
	obQ3Jdy3LAoo4ZKlz5TMiJAA1TInQM3yrATuUaLc8GdRikaRNey/2s2CoM3sFbf8bwUpHl8vbkI
	LOc7E=
X-Gm-Gg: AZFdTZeIfhzY9d1ngbSx3e3pv3I/scJ8rhbbfsHoy7N13KrOmwSguPMO1gRA+Trv5Dy
	FuK2LMR7pxU0OjZ060y+rrzUerHC3/FOQGXdUizRjKH1xTKyQVUn/StclPqTHIa8LgqcCgF3pi9
	lyOyhfLKNlJX62kOj7bSDjRvdsPrjdrD0csRUOWchXSGKCIjnlsJZ0BkaC42l1rhQGDVIMywkLu
	dNwMqjVaMXsgLIK1D1Aq6qo8/ouuZWOuNOe85hdICmdJ7C3t0DPKJ+ZDazLPVip07l/1v4I4SeZ
	bfVvefno1ojpC8gvvlDo41SgDriuTbaFA0H8+wzsQ3FnuhSKF4L1GpWA29BeYwHdQkyIxMiEPPz
	1DDW6SR+IU6WO1k0S6Q2oOrR22wppy78PzS9ueSDXGhZO0a/vIjG2O/ZSfVyrqHnUbkJmoifiNA
	ov3ut2ar7a56LREx1GxHt5hCqg6SDX5rdXjlADNB2oTY1Z57TMyFnEbf18w5xIQBk=
X-Received: by 2002:a05:690c:6986:b0:8b0:a30a:7f05 with SMTP id 00721157ae682-8b5204ef015mr128619777b3.84.1796050090372;
        Mon, 30 Nov 2026 06:48:10 -0800 (PST)
X-Received: by 2002:a05:690c:6986:b0:8b0:a30a:7f05 with SMTP id 00721157ae682-8b5204ef015mr128619547b3.84.1796050089899;
        Mon, 30 Nov 2026 06:48:09 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:55 +0100
Subject: [PATCH v5 06/10] fwnode: define the count_references() fwnode
 operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-6-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1638;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=uLLErtVyyBCCkNg/MASZUF+mZGiOHH8LUrLC/RKjXs4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybO+jNymqH48z4XQYfUmMrJKVLriU9ZfZ9z
 6sC9UXVcWyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w+v+D/9224gn5P42CAWURgLdRxFkMPxN+iRuD+QwfsxJpd9nQy0HNJm7lG2klzDV5Tc8xUCFNLR
 uJry/GCbsJ46IAv/c3Jnp3RvR4t+MhiC/wEo+jmUGTfhbSKH9KDtZWYcQjuqN3nJ/svhQ/W8YLZ
 4dv3j7HzENbC9gM9lVH+iSriIkRNBa/BmRUsXloGj7aNoB6VCJFGpUBOTlKsipmbd2emgE94+Io
 0SL6dXousODGJIeNmli7ClNiVke1N7/GO6EvQoVYGwhgr9klWa87uv1sA4Hj7QxfRV8MGVKEGuB
 4Qo/zzJL1yWN9NSrfAXfKlLHN5G5PcDlw71s1/YLpcjcVZt6IhYiu9MxpKyBjNCYa3qPkthPx/2
 RxSwHE4uMPcFfoqpZvxh5rM0mg4Zx4S4vD5xO7j+lhvP0a2yyMBic592hM9Skr8nESZW23PQd9S
 haZ2eldAnl+aYqNX4qDA5nwPhogqGxdsZDxipMJeU691EhovsxxvqPn+Sx+Euh+3D+qiBPIiEjS
 bsTWJ9VOwKFh0IcVJCMD9wVB++qONdNm2BHss10iA4HQVIUC7iPF4S47s/o++l9/iVzZCz1+Hgg
 NkhRg1BYptJVGotBKFb8lRp1TmP7JPFrN4my27C04t2R9WEKHXJUu7Mxz9MCylSQP9x+JATZFay
 +I7Et08DbtWtLJw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX0S6tAYv7/WYb
 Uoy3tL0J9VVAMWmpChu6qwGPtPde/NFMEc/njAdTP91+hQb8XUpZzM56qPvafW5rieRoPF+qolO
 tclQWZP38Hm00PzQ9MVr53EllMkEExM=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d8cab cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=pu8Hlg4PHyDR7New1bsA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX1X92ObeVJS9I
 Y7TJvXOSwuY0w3GTNfJyx3zkYMpG3AdSmTErtfDfwgArIuw/K2Tym/c6k0cwkwxSJO3BvYqUAMw
 VCYwd7KkVb5Emg0rYAefi+GVg/qJw43nBg+fxsFvLtoQqpTV9Bg91smSvMWi2pv/msg971dEs7H
 HAXjHf3tQBq9/tXWaJpMUUU+bDLf5tQ97cxSPD2VFXeicJ4BhHOO6diQTU6NjBnTGNODhAjtePr
 gXVdC1pfaOPxCmSD2pfYaIZgQLd76sXeXO1CRSwk5/Tzdpl2xUwFiGmMoJzNiXy+TOF5IPPBvkS
 5D65mwSFFcoWDVDvg1VrP7ZTxVBHKcqQihhsHbNb5vEA8LazRnNkuJ6bkRU0YQnLF6BYvkEHtx0
 +gx2Oz0LVmgiBuhmflrfCl2FBGuAw9jIWYfR5x0AvywT9wsdSMNRVXAOgQp9MMLchlP9YQLV7YT
 kyuwqvUDNGPYmmhcK6g==
X-Proofpoint-GUID: J6WZkPaP48-Q6kTndMsBChcTBufJpw5O
X-Proofpoint-ORIG-GUID: J6WZkPaP48-Q6kTndMsBChcTBufJpw5O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Add a new fwnode callback allowing to count all references of given
firmware node.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/fwnode.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/linux/fwnode.h b/include/linux/fwnode.h
index 2d7e0b9245d445d473c7317bd27058abe5750b40..15acade60564ddb5f5a48f2235b626466d77dbdf 100644
--- a/include/linux/fwnode.h
+++ b/include/linux/fwnode.h
@@ -137,6 +137,10 @@ struct fwnode_reference_args {
  * @get_parent: Return the parent of an fwnode.
  * @get_next_child_node: Return the next child node in an iteration.
  * @get_named_child_node: Return a child node with a given name.
+ * @count_references: Return the number of references in a property, including
+ *		      empty ones. @nargs_prop names the property in the
+ *		      referenced node holding the number of arguments, if NULL
+ *		      the references have no arguments.
  * @get_reference_args: Return a reference pointed to by a property, with args
  * @graph_get_next_endpoint: Return an endpoint node in an iteration.
  * @graph_get_remote_endpoint: Return the remote endpoint node of a local
@@ -180,6 +184,8 @@ struct fwnode_operations {
 	struct fwnode_handle *
 	(*get_named_child_node)(const struct fwnode_handle *fwnode,
 				const char *name);
+	int (*count_references)(const struct fwnode_handle *fwnode,
+				const char *prop, const char *nargs_prop);
 	int (*get_reference_args)(const struct fwnode_handle *fwnode,
 				  const char *prop, const char *nargs_prop,
 				  unsigned int nargs, unsigned int index,

-- 
2.47.3

