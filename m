Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050081;
	b=QR6VfYXMhr+znE3BSgsnvKf6okb0sqUp2avnWeaJwgqkasCULdoha5NctoOtNZj5gs3J
	 PP6tegtnsh34le9BnZ2gu8aT3gQgz+I2n2OiQqYk5X/8of/vNDajgiGqtEaTFRBmAEzrw
	 KV7KiMpgr2wbo2sXG37FZ8xs6smYNGOgDu7aL3tSAChKC1BRLZp4EUcGRrjX5KrINDaQu
	 Q4oTUkPGcdoILG9lAXgDndxVD1hMdDdcb4JVM6/2MZ8tnAcBXTQ+RRUVSTUXmwbp2NY/s
	 QPwPF+PLAqOc87oaPxWsc5W/adGz5BBQo7WQ/veK6qBvDD5hfviZrQ3Kaf8vdE8nBjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pSijwnVmUzmTayveq3sX41oR/hrbc9y9iPwQvNbCDmM=;
	b=sXjtoYFJGW/BMH31Tsu+qC3Jcx7BfRmIP1NXtB35h3qu8AllhKGwNA6e+Vk9SpcOmmgz
	 upOcHzvNH8VS+DNzGnG5d4eCRt9Ol/kBjXYsre+7S5XkCuT9nFV5Elj9z15CpNTzNvzd3
	 X/q1HSdXAeunLXkbcO7ukB0ZGu4aTylxFlyXMMEyY4o3vmNqJchaspaMX6RsY2x4trLjX
	 PozKIJrrBvPh9zAEW82U24iIeL7oOmK4sME2SzwE3lsSZJ1sHDgLMRat1cpe114O7JvYj
	 7d5APEM5lwanz7HwaULKlVkVz69hZXLoC1W6UMlsM87HbdbtXxMgxHZhNgpK2QkTDhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T5Dw2Ihq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeZZhogv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE944606A337
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE944606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T5Dw2Ihq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeZZhogv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8ItX2764080
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pSijwnVmUzmTayveq3sX41
	oR/hrbc9y9iPwQvNbCDmM=; b=T5Dw2Ihq49t7tftD2ppmE+IlkoGnVPOkzc+37k
	cTDmEktz3jgEJm/Z0+L5t+JYxVXmYRvHEGASVmqYd2lVL/S3nw7F0DgZ585ymw2q
	5jVHSy3ab61ICT/pSm9Wa1j1leHH6I0y1jLjTJSoTCmnEEKzTWXyDUqpx3LF+BAK
	RUrw1l5PO4wslF1s/B0c3aQRxwuB8Esc8SowTyQFDNqMRWuDaK2SN156X4r5WLpT
	fsv7akjua8ruGmHJ5rG+p8b+rz7k21u9Aiw/ikFe3rqYXfuR3TshUekgqGwGA8fz
	W58+r8z+zyB3HKO3sAW496GyInBSDnROBtM6rOJxl20rU/2w==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsgy3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 14:48:00 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4d9d2e261so155263037b3.0
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 06:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050079; x=1796654879; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pSijwnVmUzmTayveq3sX41oR/hrbc9y9iPwQvNbCDmM=;
        b=IeZZhogvGFmY8PD2i1hEB7gg9Q9c33llvILzIb8EvEONbtEN4Kl2rKzyNjFGGtKXIP
         BjseoOy2CWHYNPo1MInsZyUWM/Cse+bR+w4VOWpiJ/SSFuw37UUqZnNzKIAlsS7E3ns2
         6akUvgj0ia/Pjv5coxQ7Abp2YqQtP5WrnUgPh70yipaKI/mX5+JIsbvnQtdE5xdhN424
         n3kcwIuKE8SgM1dd4qDyIV1ERXX5rB0tkuLPxwzt5zSq//oLPw8+B9vH3HCwuzSH2fsM
         DFnZnWCmJK4FXYw6UJLR1Ctp4dfUlE9W3Z55x3uYV1oog9mHZGK2BoAFzOHWYfuwX+rv
         2cFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050079; x=1796654879;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pSijwnVmUzmTayveq3sX41oR/hrbc9y9iPwQvNbCDmM=;
        b=2ZImxGU01Slx6C7KHUWcOWBYEJedsNVyYPjZKTbfdzqGOvnDCGBcZJhhmTuJdXxwIq
         pq/fbMLh6kS+MCjkPUQYXyDO7DPvT7W7OdrIx+BdQXIb9DFmjE/z6HYzkExRc3IQ9nLT
         amKoAYxjpXWfwbFXd4MdIK+sWv73GiGWZj4Gi4SCD46NjG0V+sXCnrrlMw63K+9IekTx
         xKdnbfyUxOHZNGyZhg4jX7xq49WbBBb75ipqrvGE7C7NJzeJMaM/A5cZad1bcukB9thm
         W+BemqqI1mK3DkUPOr5Z/pQm5BN8xU8LzQiMHVYPdbOsjFZ8YFfnUsH1/4XZE/KtFoRp
         S0MQ==
X-Forwarded-Encrypted: i=1; AL+hErHJY2AJ2x2Bb24eiUsB+UuLyeNc7qMgdeOxPJXDqHybPurH3/Q/X6E9MNaog9EhPZB6aiz7EKMxlJzmFVdz1D4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dLdLhAr60Os5AWKDsfL2K6XKwjL4bi0nrf+2vHPyHZF/OoAEd
	sktWDOWafOV4gvNLxaOuKJ4gd4JAMXb6uRKbfLyESpSd5h+sTC39JGuMSpGkxNXzW8ZUa6Lw5aM
	mFDneX2GOcw/GoPA4vOiQyxrm4U/CxocHYue77+KSn+KEGtvfK0QB98VO7cXMA8oLBw9n2Jw=
X-Gm-Gg: AZFdTZfj3wkcy9EM9RsBYPVJ+zsN4xzqWDY0ur3q48OCsdwPjxgh+EzZzywokHYADp+
	1rSCZ6IzvikdQOHWbuFzwxbsvIPfvyqWnV33TqXwpTXI4EABR659Vhg6wWLWtIeYMyMd+q6QaKW
	WWl28ZdePUj5oZ8eGlmYABH6hzPq+bdMt8NA/eY/JxiHwivDvxhqea2JFn8pY63lwNJvtae9Clk
	6Oz1sV/lccqqzLHImwAw56UrFipnZ/FztoCMPhgac3QrqRW7Cii/BmiEq+I7+JqpBcX0f+RKKO7
	hdzV0SCgmMpmw/7viiXwlYP/l3RR/gFbtre81+HoxwSEIiWSaPzUmeRcUMticQiM/5uT7j4BigM
	3oGXR6ifoyFRSFDV+FKoOCi+gfHT5iMtlPywxjh0xO2ZnDV6S/7x1zKw+0JFubNYsiEEHIbWApq
	/llcpqfRYbDn5Rnu9iSp3eh93le967IxDrhFlhiCy099D81mLi/v/bragoE7fSDdQ=
X-Received: by 2002:a05:690c:a08e:10b0:8b3:90db:a83c with SMTP id 00721157ae682-8b52043c59bmr93607537b3.35.1796050079223;
        Mon, 30 Nov 2026 06:47:59 -0800 (PST)
X-Received: by 2002:a05:690c:a08e:10b0:8b3:90db:a83c with SMTP id 00721157ae682-8b52043c59bmr93607147b3.35.1796050078527;
        Mon, 30 Nov 2026 06:47:58 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:47:57 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v5 00/10] gpio: make gpiolib-shared more fwnode-centric
Date: Mon, 30 Nov 2026 15:47:49 +0100
Message-Id: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJaMDWsC/3XRTW7DIBAF4KtYrIvFr7Gtqso9qi4IDAmqbRJwa
 Koody92usgi3iA9BN9Ib24oQfSQUF/dUITskw9TCfKtQuaopwNgb0tGjLCGdLTB7mcKFrALEYM
 2R3yK4YSt0o3rCCjOW1S+niI4f13Zz6+Sjz7NIf6uUzJdbleQUiJeg5lightgrQNqFDNiF1Kqz
 xc9mDCOdTnQ4mb2ZFG+YbFiCbCGcSuNk2TD4k8WIxsWL1ZLWuBEWKM4bFji2dooLYtiWbHnioB
 xVrIX1v1RZoTzpaxmfjSK9joBXh75ua8muM74f5Jayh8hJb0urq/eTcgQa6o62XSSSlof/Fzr4
 br7hjjBUId4+Chj7n+Wj9A6CQIAAA==
X-Change-ID: 20260916-fwnode-for-each-prop-d7a6f90e7338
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4714;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=r5H4GZsdygFa8TBs/fw7hSdX9vofIg5/sx0u5NT5HY8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYyaYel+22ukmQaXGQnl0ygx9vjUNamCziGq4
 bi4BuI2AkOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmgAKCRAFnS7L/zaE
 w/B/D/9AI/AYeA6w5VLG7y3rM40gOc6c7kAS00dMzSULllPBcf49Y2pjZsVt8+GA0F2zmg+diu2
 Nw98xy+4eSy3YVPDHN5QhGdllpFGyjN5GDp0eXUaiuI+ElQxuNoU9z7HJ7/SjdqqLcuPykmgzRs
 qurwf8pLPDC0XeswcPQZ3O89H4Av8S1m+nq31yOC9xlNbHQh7X5xL0vjzGSHn2U3manxtRPSoQY
 k5H2aq2u/P+r15R7qeFAWU1SAriJf748t/IcjNMBY4ZDxUvUPsuaQtgCYzaqv8p33R9TeWBjXVh
 jfzr3OfDANChPiLzcAUQbav/MprxqRGXLPyDWC+NoNAbAxq51XOM/xcJKHLPozWy10P8gZSXATI
 Mg1nkE59V3VjFPfhEuCW/LDb4q6+vDbVH8R+x/YBRxqrBtxERiNlZYzeLblzf63NcSej/GoNNCY
 ce/QJdFJ0rRnBfSZ8IvJVikeDKS32+PUU1mhPInXL+Ml+E3G3PB58mELkw6zO6GykAQ+83wjD+g
 FY+VxhR/HStOdyxA75fPnYr7PTa8PWoSMUWYnOsCzFuiNa1UIxG17iExRKotAGMRKkxnmwjILfd
 sHyV06C458PSNvU6c9i6LwJfuQ9HTB+WmI7l8X1b/lzU6QKBlrfUG2aGDgPpu4RkgjCLke9otgx
 GWyhEOEsh5wKd0Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d8ca0 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=268TmXAmZi7PCZOmIe4A:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: K1Sk3pID6FmCNFErmMjLMh1gUU0LKR0U
X-Proofpoint-ORIG-GUID: K1Sk3pID6FmCNFErmMjLMh1gUU0LKR0U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXwyLzgjcOmbp5
 6QMHT/lh3szEx3OOPfiHtKFLK1eqgiUqfYsbJLJf2LTXl+WqIq/9l+oowfsoCUpObvGA9afY8wU
 bcAmjgHPrAaP/MzlSWsFJqoV8aX3jpw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX75qX3N56+OJM
 njDsxsDre/lo5uakiwflTJwP77rzBGLoo1LIMwGxHsS+Jg89R38zc06jVGU9EckEN+gITYqXJZD
 Z5j8Lt/63fqJFm8L0WKGxp02EA7HP+jkr6+L3SbYfVZNyYlMIDVQe7n6B0XoGlWctwu8rxrFAc1
 gGWQHq31dTGmiroBlMA3JNt9r/rtS1ZNUDiEjZ2LxpC+NWiMCm4Nq8NHhWeJkQ+pTPj6Td2POv5
 /of8GipLHRe196/sKgDA1FNTjExFXY3rXZaYhttE1+a05YVQaTiCMTNx+BJsQuqmEkLZZg1z8AB
 Xp1n2EtCHcXW7yVXfWLDHCwyF5rvOjfjzhxOHmydPrC5+kyKSS7lTV8hatL6NNYiamHjCjSpjU0
 NHAWDQF9BCbIKscSwReYEGugLhbC9XE6MzPEg+cw5xKajSzBc4gn2+aKVALFrnK51gFjPdUrd4q
 nhsjUhVXmGqIy/aE1RQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Currently the code in gpiolib-shared.c only supports OF nodes and uses a
lot of OF-specific APIs. This series attempts to make the code more
generic, ahead of extending support for sharing GPIOs to other types of
firmware nodes, by defining two new fwnode operations, implementing them
for OF nodes and using them in GPIOLIB in order to limit the OF-specific
API usage to only a few places guarded by ifdefs.

The new fwnode APIs are:
a) property_get_names() - this closes the gap between OF nodes and
   fwnodes: OF nodes allow users to iterate over all properties while
   fwnodes don't advertise all properties in any way at the moment
b) count_references() - there's currently no way of counting references
   in an fwnode reliably: using fwnode_property_get_reference_args()
   does not work for empty references (e.g.: phandle = <0>, <&foo 1 2>;)

The first patch adds a CLASS() for string arrays. The following 6 define
and implement new fwnode operations. The final patch generalizes the code
in gpiolib-shared.c.

Merging strategy: patches 1-8 should go through the driver core tree and
be provided on an immutable branch to me so that I can pull it and queue
the final 2 patches via the GPIO tree.

This series depends on the series from Alejandro Colomar adding
strprefix() as indicated in the b4 tracking.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v5:
- Take the of_mutx in of_fwnode_property_get_names() to serialize
  against concurrent modifications of the property list
- Rebase on top of v8 of Alejandro's series
- Link to v4: https://patch.msgid.link/20261126-fwnode-for-each-prop-v4-0-d4b370ecfd52@oss.qualcomm.com

Changes in v4:
- Rebase on a smaller bugfix subset of Alejandro's series and go back to
  using strends() instead of the proposed strsuffix() which doesn't
  cause problems ATM
- Pick up more R-b tags
- Link to v3: https://patch.msgid.link/20261120-fwnode-for-each-prop-v3-0-808e304dc73e@oss.qualcomm.com

Changes in v3:
- Rebase on top of v6 of the strprefix() series
- Initialize variables managed with __free() at declaration (Sashiko)
- Unuglyfy the usage of IS_ENABLED(CONFIG_OF) (Andy)
- Pick up tags
- Link to v2: https://patch.msgid.link/20261113-fwnode-for-each-prop-v2-0-4edc23d5cf50@oss.qualcomm.com

Changes in v2:
- Integrate the series from from Alejandro Colomar adding strprefix() into
  this series as a b4 dependency
- Reuse the existing struct strarray in the new CLASS() for string
  arrays
- Make sure that props != NULL in fwnode_property_get_names()
- Replace string.h with string_helpers.h instead of including both
- Tweak the kerneldocs (Andy)
- Use size_add() from overflow.h
- Mark gpio_shared_fwnode_traverse() as __maybe_unused for !CONFIG_OF
- Return early in the OF variant of fwnode_property_get_names() if no
  properties are defined
- Add commit removing unused leftover code
- Remove useless alias variables
- Link to v1: https://patch.msgid.link/20261104-fwnode-for-each-prop-v1-0-6e28fe1c72c4@oss.qualcomm.com

---
Bartosz Golaszewski (10):
      lib: string_helpers: export and rename struct strarray
      lib: string_helpers: implement a CLASS() for string arrays
      fwnode: define the property_get_names() operation
      device property: provide fwnode_property_get_names()
      of: property: implement the .property_get_names() fwnode operation
      fwnode: define the count_references() fwnode operation
      device property: provide fwnode_property_count_references()
      of: property: implement the count_references() fwnode operation
      gpio: shared: remove unused field from struct gpio_shared_entry
      gpio: shared: generalize most code to firmware nodes

 drivers/base/property.c        | 115 +++++++++++++++++++-
 drivers/gpio/gpiolib-shared.c  | 239 +++++++++++++++++++++--------------------
 drivers/of/property.c          |  44 +++++++-
 include/linux/fwnode.h         |  15 +++
 include/linux/property.h       |   4 +
 include/linux/string_helpers.h |  12 +++
 lib/string_helpers.c           |   9 +-
 7 files changed, 315 insertions(+), 123 deletions(-)
---
base-commit: 7922eb284658942bd2414df2536cadb2a1d7831d
change-id: 20260916-fwnode-for-each-prop-d7a6f90e7338
prerequisite-message-id: <cover.1795695151.git.alx@kernel.org>
prerequisite-patch-id: 82777ef50a2bc99b1e6f163a2dfcb795093d391f
prerequisite-patch-id: f2667cbc4cf347427b2dccb23e19aefff373b3de
prerequisite-patch-id: 62b224f17ce0f2e68e8963de1180d9764dd24fe1
prerequisite-patch-id: 49110713d1b10ae2972ae738da383215d9be001b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

