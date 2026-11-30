Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050087;
	b=UH6hDvOC0e7O0z0lJtzC7oNQJrzQ+/2iPHD+ezrh+jYL63c76ur/JgMtJ2m6ZQdljbtV
	 A9m3787h7Q1JVWcIA2W7s92hrGfTj1jVqWhhSjf38wxtfApEAmKHjs4G4DWqG5qH+wSH0
	 MdgEvJYh9n0akir9poUExrMqizf0/xrNhvn4p7IRy519PWXBO+zJNx7Tx1C7F91G8541m
	 vbnEk3RBSTxjvkvLU2EoNwR2wbLqdPFCK0UKeXQ/+3LlIh4xiIubYIByjin66+MXf3Vi5
	 HgYFXlVo4blffiUeRV3nO4To9pQve4zqY2PE/ucCGtleKoS/0cDzmCexDhkVFfOai2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
	b=FN59rHMeShw845/KG2udXMcBrgMyfCOFpSVgahnLoiiBTGn6YEAj3bPoXapEuJ8sFm6S
	 UErPRselbM8tAUQZrW119AFsxqcCOKTfm35w/umx2f5NqT/lG9znhgrdHYVGXg+UQvwVs
	 SO+sp0ra1L2WCbVVWo98SjQuh+wWHshXRE8S9yX6B3F2SWY/HsXUAvx7gdz8i3z7sIZRe
	 Emc+CWg97xThqDYvb3bxNEnmgDQsV3jAvB3QcSTobct3Cxa8ITCFHXY/p596HWyHqIm4J
	 RgZCvCH1Zr6WIZe330enRuMsr70gNY+sj6Wo8Q+xpWlIXz8jzSyyZPFrMYa+BVEee2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WUK5P5y3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cL/Y4MMA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91205606A6A3
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91205606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WUK5P5y3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cL/Y4MMA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8CFq1056827
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=; b=WUK5P5y3RR+hjCfb
	4vxMjJx54gw9PjvWh1yNPZYzs+0D6n4FmdVxIpXSOPHT1zhhXtE8QEgm/ZENAAKa
	+euoYrB0PMyWPtvAlB83Xv3DNiPKCpxw2gDrYe6+DKys3qAqGiWZ7CR/xVSpxUcV
	+w8vgVRtPbT7UsgOxLITyloefapM/DF8cl+ZkjRzLmkOcR+kcGmVweWapP7YpfLP
	GNCtck8+jN4aGfsRRNqHJ07+4g1p2GCj1LshjzgUep8+jai7vrpoJci2q2jONJWO
	wf+UwwbzqIOD337NmY9/SI+MKVlWwkvda6dqSOhmZJXy1S3m9NqBv1TVhYjlEvxM
	TP2fag==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhs9h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:05 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b51464f007so127177227b3.0
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 06:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050085; x=1796654885; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
        b=cL/Y4MMAYBOJ5cREmLunBHN7Xh2eu/NgP70P66Vzi6metmZVXKSicRi7NhOC7GqH9J
         WDmz3k4MMhCP5C/vlYz6TLFTqyuO8dnsHOrywc4Al42dQAOgRh2g3R9TmkV9MImJZkm3
         F5JNZAbDrydP4y4ZwLg2gJF9y8f/VittTI2Tpkrw36jmJacECobuTla8p8Z1Jxy3vqsY
         oWskMYTH4HzOSkBmat5lQVIKrQDMwVyO8Fyashn9PPwGx1Xjfx/J8Si6brSfdkv662a3
         xILrvB/587pkmnIHq9z3U24nvMbbod4LCJJslK5pZFv/dl9Lccmgrzlpt0aHYpBwisnR
         tRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050085; x=1796654885;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
        b=lppA2ZUaCSTkK59jfOInIwmglvXlSrxRgj14k0aLym77o3yXj846PKm3prkPqnPuS2
         JNDVuXXRvAPkB0SCDKskxIpD6Q7lUOZBrLr0Ua+ZLN9MtSLRg0mPD/pqlWezPQ6zLd0c
         qdk8yClFmrD7ocEEjEP9DCqvideIPCQW76Kq64Cx1ls0EWEMKJyr01iKwsEGke0z/+Lh
         k6CbUWobOXcuouiS7UqfEpzF5VI2xNI63pn8uzDCj7P8gr7uqSRoHV7DKpzSeBeT1jnf
         6RcStlfaV1CMvzSfIHiFeboV5Z+gyEh5t7Ki3ZVooCr6drJyLASiS8P8obLIiEOi5n8e
         mFXg==
X-Forwarded-Encrypted: i=1; AL+hErEQlAG6fJClozVq2VzIoFz5QyyegsgfzFSldXtOZgg+C/s7aHGfj8/sHxA0o15I6X8rwBzzIUWxaH8gN+fRxtg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9M48TphNoQHwpbNI8DdOlVb568M3hdAP6Ejl1r7nSmuq4AtV7k
	1dgLzolUSZPUBOqkbV8uboR7GPknCp1pvoa/9T6i05e8JcXHBlf/ZHwGynYCIbPUa3afe//mk64
	sL6SJp3AbhuRh2o64tO9/c3cNqUXr4LX0UKl8bBy6U1SDuzg8KLN9Od7ZHD7YSmG2f+Yi4q8=
X-Gm-Gg: AZFdTZebvmOKf19fndE+BWZyrBZsekuapTQMt/R1xQ/yya2qzQI6bWv95VE+T9NU6Fa
	amTeLvjA3Ahv9vSs1loYifN54IGQR8YtzXw/6cFWjNMh5j7fEpAGkm3lNgQWFjt7RHBTTDEd/pl
	mZoptF4g3M150PcNjeIkBnhChh9NXHrWpfOxGYtGrTJRcYbexkz/6NnE01ffPWIWh/mm2ZT/p5O
	MrCdRj7iyekKCLyWEp2JReiksBcmSR693IouRmL4G4maLF5296oAMJD2bREwipt7SdPOTJkQ/sE
	xYrXDhouIk6VXQrB9jwn00DHmjXfqmytA0kQX3dZoUEaQpYNETXOVGnSz6/3TYTESKVG+0J2uLZ
	eSAAvYJ7sgt9viaIsZ7IWrOs2/GYrl2iGnqIgNngTHXtdc1thpX39QSMFOQLrbSISXyp9Vyr5vW
	qDRSAXb4kz+dxKuXO5PzMcdC81wlfuDP9HHL3fDJXc5H2AvuT476HpLz9ygO17zAA=
X-Received: by 2002:a05:690c:45c2:b0:8b0:a252:77c6 with SMTP id 00721157ae682-8b52042b76fmr97408637b3.19.1796050084751;
        Mon, 30 Nov 2026 06:48:04 -0800 (PST)
X-Received: by 2002:a05:690c:45c2:b0:8b0:a252:77c6 with SMTP id 00721157ae682-8b52042b76fmr97408427b3.19.1796050084335;
        Mon, 30 Nov 2026 06:48:04 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:03 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:52 +0100
Subject: [PATCH v5 03/10] fwnode: define the property_get_names() operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-3-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1855;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vlyXEW90tuaHwDARKd4JGB2+R0K81QD4UYSlZBasTXQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybmt24zafbfGBA9cyRmsI/g1eVnCV6d41N6
 Yqd3flNpIGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w7OzEACbIoDIsBnEiu+KdJj4FEQyvJjau9b/BnkR/kSJSvTun8enPoADQuYVEeZPlmjQVTQoiog
 H53hujtn/6nrfPcvj1hVJSIhlHOU2pnEp0Tp/wwaS+ZHVMrDaXQ4k57oMwzlhf1MV9ROMjIukjG
 ZdD2+xV8A88edlKjo+acTAXIiypYrFkc67HH/0edo4EqARegpdQLOlmOLgoa3mNqvevm+kNDjts
 GMoCDHMGd/XHI4bXUhz99sAqTO9myHp7gb7Kc+iODtxQEkFQpIVO1+db0N6BhPsGAnuZttgvGFD
 ByWtXHnOrWkKPpnzcZRKUlai37UTSnxNgQPSTFh3Ncl+HPq+++pz7c+SMflyZ4JpoXSL1exuh06
 xvVuohtLub+Nx00hJ7uTdlvz1EQhO/xEeAoMA8KexGKsj4lKeSqXu7YFfSYc2kBWdoJrqvsPbHh
 Mq8NMVCcFA8CBr7rVVW3dCD7FLRMwXQNcWquP1j6g4Q5b4hUVOK1bOZmSbiEmFxjhVO1vFaIfYm
 bpKnLYNQHqndMtdqSg0RUp5jLlJRz/6ANI3E+oiTozniSNaZzkeqoTd87wqIBDMo1V4n5cVS2jL
 zHEPOIl4LyZGXc7eoE/5AdEv1jk2VTXtoS2QNaJw2Bl83rgBMy6wt4V1+WG9iYfBOetDJ24VXdu
 w58+LOeFT9XpwVg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX19E2zRIx1J+M
 1MCmlMb3+FeAAF0DFEwRbkz3FVTKNa0lVJkymXw+liZpi4Z00CNd220/EOxTwBurMIQl+89cXep
 jaDJNe080lChw2LK4ggWOK42fTFNH2WqGtH1/inYvpOuC1tTDgG2JArJ6jTI1OTJWQmclzML334
 yxUH1kufMvUD8sl5pLI1e/Q8FM4U99HQUzyp3FqVFtGn8xVvv0YkXt7fAOm/SaX9L/OpHYsuzQM
 LqVakvcwLbxVZ1xIvrQ6ha0K3CIcnIR1gcwogXyl982noYU6HM/tosOUw/Jl6JHAsE8AElq8fkz
 xBhDS65KGZdudegs9omMsNUUh6CJv1aOghfo+Pez/Q8R0G+AAI/F0gWVVu7HMouklpvOc2a8jEf
 m0nliVUNB6b/A+X7hf8jyJESUzc28CFU/28FlDNs4RmxkzT1k6mukJlW4TwbRafsC+Fou7ID4p1
 vk1B6dBvRWU9r3DC81Q==
X-Proofpoint-ORIG-GUID: O5ADq2d76epWyC4ytm_CHaBNxsN_uj8f
X-Proofpoint-GUID: O5ADq2d76epWyC4ytm_CHaBNxsN_uj8f
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d8ca5 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=jHVjgif8OWDE08c-SeEA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX5hffXaWN67X/
 Hvzli426U5WviSlrW7I26OzDQgeAsV8UsycMRiu43LnuOGSFGPMHm5KbnzP3HK7FOemX5kXWViA
 twtUJzy3bnL5GiLK9R0+tXMb8Aid2gI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Define a new fwnode operation allowing to retrieve the list of all
properties of given firmware node in a dynamically allocated array of
strings.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/fwnode.h | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/include/linux/fwnode.h b/include/linux/fwnode.h
index a9dcaf7e70765637a0c33af2ae0ac541e15752ad..2d7e0b9245d445d473c7317bd27058abe5750b40 100644
--- a/include/linux/fwnode.h
+++ b/include/linux/fwnode.h
@@ -125,6 +125,13 @@ struct fwnode_reference_args {
  *			     success, a negative error code otherwise.
  * @property_read_string_array: Read an array of string properties. Return zero
  *				on success, a negative error code otherwise.
+ * @property_get_names: Retrieve the list of all properties of this firmware
+ *			node. On success: returns the number of properties and
+ *			sets *props to an array of NULL-terminated strings that
+ *			must be freed by the user with kfree_strarray(). If
+ *			there are no properties, 0 is returned and the props
+ *			pointer is not changed. Returns negative error number on
+ *			failure.
  * @get_name: Return the name of an fwnode.
  * @get_name_prefix: Get a prefix for a node (for printing purposes).
  * @get_parent: Return the parent of an fwnode.
@@ -162,6 +169,8 @@ struct fwnode_operations {
 	(*property_read_string_array)(const struct fwnode_handle *fwnode_handle,
 				      const char *propname, const char **val,
 				      size_t nval);
+	int (*property_get_names)(const struct fwnode_handle *fwnode,
+				  char ***props);
 	const char *(*get_name)(const struct fwnode_handle *fwnode);
 	const char *(*get_name_prefix)(const struct fwnode_handle *fwnode);
 	struct fwnode_handle *(*get_parent)(const struct fwnode_handle *fwnode);

-- 
2.47.3

