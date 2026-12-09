Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815189;
	b=mbsisZ5p+CwanGLk5mT7zHxPkNUt+CqqZfaUmLYNpuQ05hBF3NSJUlxW9HaWoVLTuh64
	 vVtvwfqy9n5I4DvtTdbw5Mu7FBmsgPMlvCczrE67T3Z5H7GHFsaupHhYpRimqMuA1ak9g
	 pVg8GL3h9oaEnElp6pDtdHQxTjOSnobH+rZaomEmPbal4apqkNWDlmv0qazDk70Ab7d4C
	 3Vq/DkAngcMZEUuMU8qi/WTJAim5zlVAJSFBJIJ9U1oxlGV/VoQWBfykak6zyB7x8WLEe
	 lvAz0rrtNhmzo0a1yIBSLfvNMASOHvqRBJW7Mn5SUg7WhIko524CCBcDF3Zc2UCKKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
	b=Ssqo6sYYO0wD6TUTR+dSj9VyPxQO+ug6ROYwQT1hXaBdHw+AdQif8zG7M6hHsvevYx1k
	 GIiIe4LLuaQtTrT88/7ZA4C3YxQUdGUGJsbM3Qp0LiHfUkGp33ZWmCBl82KABU6MhvKSh
	 J6ykbwwvX9+zSZPWqXR1ys4KYOyYae0uoh8nP1VoS2FP81gtZZuy87Ac5sbDo6i0nEdlU
	 1BnoEH7lRN1x596qyaHXmW3s4FxF/bH0K5ZnmALi6+k2ucEkQzQ8bBsscw22e/CDM9QC4
	 Xf3pStY50UjWxRXOLDZd30BonhGmmCAkjD2NPH6WRDS3oNOBZR1kHkmxXSKBlgUmr3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBCFWS97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+im3OtN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F22606A330
	for <linux-hardening@vger.kernel.org>; Wed,  9 Dec 2026 11:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F22606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBCFWS97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+im3OtN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASHFM1863773
	for <linux-hardening@vger.kernel.org>; Wed, 9 Dec 2026 11:19:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=; b=IBCFWS97+Dqa6A57
	kWcW8CSAfLelj9G2kk2ypT79GTvqeCoigzEFw7PW+Zxb+yM47iMO6r4kHJlNgUNy
	Ff659VFKfeNsjd8kWUMT9qQViuPY0gsdlZNMj1nzQ+3mAmDaZadAOmWMu5Rehc3K
	e6YSk43ozmhStlASrsYNdfw0cYxvBM5YoRkSygO0lYoRWLW2RGG61EptDIqZc+y7
	aTThynbVmoOs4uPGj2+24s4js544l1Ob4wyHg9paapAu+Es1u9XLxyOqJ9QFvl1A
	zz5NEnm5WFLXPf9RTk075hsfNUXTF6Bk8w9Y02b0S7sbwdin0oDFuRKWKmH+XpLi
	35q0+A==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererb6k0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 11:19:47 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so532732241.1
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 03:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815187; x=1797419987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
        b=R+im3OtNfm3f+YvpKtYx2NerpAaBXodd/6EwOlDfOXbVjaOyIQgsyGRFFWgYL78RIz
         3d3HSDy0qz6rMhFpzhM2mH6+TT0KbXQnCbNYZNA1+vsby5VZo5JMIjCPeYh//PIhfDJV
         5rlPGiHrpSalJvXHzRpYj8jCy9xfSR1zyCndabpNa+UktZ0uFNrvG/Q18sPsHklqxYU2
         +0zc925zrgMA+j7ufi+IDSR1uwCEaH+y2eSWwxa1R5JANn6ddFtk0xkY4VMgMLQMcFL1
         VERVRFN2601UhjZOr1nzLYZC95IPFvKOwNkp61Bae6zPjpSrTH/UQO5JW3uTsJWzvrGZ
         qaxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815187; x=1797419987;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
        b=oS3wMDVI/YxisOBBASojSgzdWazhlodg/6UQPGCRkSwOsSwBOjwEeqVZSNv2JRXEFc
         LFfa/04L/7q9RRiJkXgHjAbv6adK/s8zjoCmemk6S7uqBllThGKzVFz889CHmXZ7tjgC
         Ed9H+hLB/jtnATFjyQm4yjfbTrpl2ExAdkAoWREWoG7EhOd+1xCEkUcEDsozJbD2FoYY
         OEa4C6RHeLkgxeLRlWsmgZ9xzT1y2xBbkbZF5dcu+qPBrZv/wW0yzL8XFDqz62fximJz
         r0eEXYa22fvXCM/zeFJXRytQt8mpT3jbCAAHsnV2brvAsHA5kBR4J4hY6vBLHaPUAG1g
         +w0Q==
X-Forwarded-Encrypted: i=1; AL+hErEGturlrZOEujtT4i4Khkh4qRi6KIAQiJBPzrcQJbaM6TJpGG8OSomsZl6FaCEBYY0uldpKgZsQOcq4GJUWQaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWzVp5hCh2YeceRagbT77oTrw1eKhWnsLBzxcH7TPDQRl6NGkF
	0Jj06rk1BTBogM8d5qdeCa6Cg9ty4zrKyVPGGPuNUVE6Cyg5l0zRUA+gcQkgBuEC6wzjekBFXWN
	MWSs7yRjxdvt2h6NdnVZd46HRsh6Xlhj3u4Ro7f+urW5xFkvlZKQsZBA8/gsCta9HvrdeYHE=
X-Gm-Gg: AZFdTZcTiGJgmE/YW2hNLM/2TiWlRnpYAaRStIYZ3dQFDuZYsmGb8Ex8avMMmJ6hfEW
	9QDxCsG90FTMJu2RspdyMvY0P6uHmnXKaTW0zcwlTlx+H0iKotjdubW5Z8Xww1y2P0k4TYV6zAp
	8JRCZCwzNCNft3aLM5uB2v4yNlik8IkONQg2uSvrkhEj/qPiZAYiXBKg1MwRZdu/pOQyxx63VSs
	6q0x7A5l2+JmBEZao+Ui+6We6z1Srmk8iz3AvDgdSaMJLuknf+eNFQdqzzSzhK98yys8vN1A7t8
	ENkHZAe4nmGSXg8WJlUjk2mC9C4yBS7norDLnDB9Akv5njkVSinSjUhh/qVADLrFpocW47I/e2E
	wPl0mK69SvXBw9177qE2TPXjPrLjNqhhVBOaKr4/QOutWxnrml1Jn36HLkO0OIKDrd1OzzLdk6D
	ivQSH9w1Cii1RcejRzz6yQdLnyWGPmj4/LOX7poojxRaZZKthqPq4ymH8OPlRhgA==
X-Received: by 2002:a05:6102:26d2:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7db4887a12bmr1003189137.0.1796815186861;
        Wed, 09 Dec 2026 03:19:46 -0800 (PST)
X-Received: by 2002:a05:6102:26d2:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7db4887a12bmr1003157137.0.1796815186221;
        Wed, 09 Dec 2026 03:19:46 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm5733105f8f.44.2026.12.09.03.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:19:45 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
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
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v5 09/10] gpio: shared: remove unused field from struct gpio_shared_entry
Date: Wed,  9 Dec 2026 12:19:42 +0100
Message-ID: <179681514904.54133.11469910087885381930.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com> <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX6ULotDUXi5hC
 4r3Ssv+9Ps1QdlxKAhNOJQ8rkLArRq/XvJCCyzv9WTRYer6/R0/qlZhyZX5QgkeG80XzpkJeI3j
 GoLMOZs36380iPvWk66d93d6SiN9MW8yRO3TdAhXgquMTqeWfX+TfqdKND3sW765SioCUORSjMb
 1kNhZOSHXN1wuEJN7GjBMLYMxlrPqdr2erLxEGmgnRa3RobOEuwVKqcvu5csHgzgFGXneaxOU4a
 FOykoS1wJ9/8DKS03SmmIXvi4g7XoGN/1H/DekmUESlPr9mV3WyZrVaz6x9ynWNzGzRn5Htx3Uw
 N7s/BEOsaAYcS9RaE4j/svwjsKb0uK+9xIjCrj7v5K7U4r6VVsDq26OoCSfaZnRZ+Dmk6wGhqof
 46JmWWvYRGtptomiCEkcPth4i8B+egR04kqhTtFdqp3ZZQVBcL//xgbiiAI+j+F8X+1y5zTM+yH
 tyRprZde6tyFO+XC1ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX3zNA6XuQip0i
 xFXzMUyMPfrZ49Dso3eMHZfGi8VCNfIN4PoxomHOa458iQM5sOjj4eXCKFMXULH7QXhUXAs/QAF
 VJ32Flbl0Tl/M7bgA+POYJTsZDMUpOc=
X-Proofpoint-ORIG-GUID: wRusE0kbKSOfD1GFzVZzLyNAc3UnVSg1
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b193953 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RlthYGfdBLm5Zfim5RgA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: wRusE0kbKSOfD1GFzVZzLyNAc3UnVSg1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090041


On Mon, 30 Nov 2026 15:47:58 +0100, Bartosz Golaszewski wrote:
> The index field in struct gpio_shared_entry is an unused leftover.
> Remove it.
> 
> 

I'm queuing this stand-alone patch as the rest of the series likely won't
make v7.5 anyway.

[09/10] gpio: shared: remove unused field from struct gpio_shared_entry
        https://git.kernel.org/brgl/c/4e35a458f32e59e22c5a0b3e13f418e3e5122852

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
