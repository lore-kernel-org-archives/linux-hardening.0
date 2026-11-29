Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.255.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795931979;
	b=nrfxQyHIws/CXIlJoj3GzhsaxfGalwyktBTd2RLMz05wNv+U0/MMLRk/VeIkCaJzhW3e
	 32Qle+ewTTtw8t2jhQ0/9q2Gdah63Z1yizWuzv1z2t1x24AZT4De5oSHsUhJvfarC2Gct
	 3VdsODZ5dr7ltYHp/tsEIlSKBsiBsHfTxpuFJgttIVtlpFJH6e2ApAnqmTU/N80rgPyUQ
	 suwoV+8LT/arVN/o5OhBUl5Lu7hLYtP+k7cPaXeDsEN6UGHhZbtshLgTuc2TPAqZ6hu5M
	 DzNJW6jOb8rUPg4AC7sj2HHcjX2K5GS8CbC2hyNH+Rd0e+pJQOA77NphPyUpawqBvtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795931979;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason;
	bh=jFO6aWX4MEg/Iykix6Esrml35z7xXE3SJ2iTt+hKsUQ=;
	b=FXIjFhIdAwBHq+JgDjdfr09g3WRgwn4i2Jphe0go4qn6YvB1/Csqz+aYm8SbSuKdiz6T
	 MHuDkQmSA0MJybez2JSvm2FTj5cJI2oRqPW5madEVfGd6EcksUHjtzBBinqdsJgYjlsJ6
	 40oFHmC6g7hp8EwroSFcxpmnc/8StkOWUQ+ostMD7jldjkxKFqVxnMCKCIArA1twNTHPL
	 L8Bo7P+eJzPqqh0ZRpLBSlA1DQJ0ta+te2PhK5hsO3hX6xsr6OWNlwVllYZOAySIt07D1
	 MHXbxS0r5f0lZ2TuPqca8CvJPUUXaQD3Uq+gL4gGOnl3+qXS/f/zIlUbLTc50+AIjPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=nAfbwmb8;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=EcZtX9bN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.255.51
Received: from mx19-00a35602.pphosted.com (mx19-00a35602.pphosted.com [66.159.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B51606A32A;
	Sun, 29 Nov 2026 05:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4B51606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=nAfbwmb8;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=EcZtX9bN
Received: from pps.filterd (m0510869.ppops.net [127.0.0.1])
	by mx19-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT5YtSG1660741;
	Sun, 29 Nov 2026 09:59:04 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=sel1; bh=jFO6aWX4MEg/Iyki
	x6Esrml35z7xXE3SJ2iTt+hKsUQ=; b=nAfbwmb8HhPdi5Q0dUS/5Kkw8Qy4C4gN
	lAHFB3uWLf+JYxyixkrtS13ylWslzw+DPv1blAXoUD4W/qQUCPmWsvNYmMd26tZi
	wSz8D3MiOzRm2RvCOYJb/RZZwxHbo9TGBqQDmXNPaxmA11Qo3aXeHtbuukfcV6Zt
	478vTp2p0QumRYtShMidRIWquddhH6OiB0rvZQ4F9TkbDEMnWM/rGUXBM8X2EJvL
	2whO6488EWi6+AeVzviBK/erau99+MoljdM6yjvVmkBLReWULPTHEhJFpyeDMMhj
	vZSoEGvb9Ct84EkLcGqEK4wpSxkUVMm5ZDomzcnkQD9NX9FkESGm5Q==
Received: from dx2p273cu003.outbound.protection.outlook.com (mail-uaenorthazon11022111.outbound.protection.outlook.com [40.107.55.111])
	by mx19-00a35602.pphosted.com (PPS) with ESMTPS id 4j88h4849f-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 09:59:03 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D8PDeTIAT0+gAyvkHanJGFvbq2AUXl9fcWtKohx90s1sIB1fW+68Hs8+heWZcA0d0TRGJPBQoDfymarMpWrp+ZfsCbXOc2PNUXeNbZgotxkJ7UyKeRZV7DeuN1TeM+09W/CUmenTGQnyd3f9sGVaRm/jJm8q6V7CSz5YGnjZdJOzbwXOiBiunr116ftRKAe4fvxnQCo9U2GEM53ewzoBNRZ6+1aUjwOj88GTRVlR69bQDgA8H3LTxXwpvsgPnUlQThkzw6j51gxXSAEQ9xgOPsOEhZKwbtjKRrUHmD0eF4PfP8PUuBHf8abETZxFPkimvLEieK2SUopZ3VhwGDiIrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jFO6aWX4MEg/Iykix6Esrml35z7xXE3SJ2iTt+hKsUQ=;
 b=Tvgv7k8JooP28kghZ4KMwe0W/jxFGN4fXwvVjRPp0v9YWvZEDcYvQqQCiAj411yDR26FPWBz/2KmAU4YMLMhXkcqrP0OXXISjVMQowdFGH0Eyj03KMZj+IF4DNeBh/YUBRkLQP2loXUGbdZHmBi9wLtCkDXZjlIY4AEffNvSc03Iikj3Z7reS24VnSFALYfQwm8KreW9kxVObYn9F8AVIYNS3DGGTlBoHf+zMFSb8jFT3gNYWMt99XR8liLHwMtvv16mv/ed2HRqmx0lR/pLsQPd1CAG7WfTVJ066rm1y869F0/FahGQqrCw3D+i9F3Lhol41OBbdU4Kq2w46HNJJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jFO6aWX4MEg/Iykix6Esrml35z7xXE3SJ2iTt+hKsUQ=;
 b=EcZtX9bNnOBtulq5YgEyGrphozsw8s1g6WJPtTGsMr0BIrR/oChFlMSndsAP1aKJgcRpMXekgaxyCUWU1LkVBmsULhQ+PgkRd40asiXi6XPJRCxOPMGRBtG2Q3gsCgUHAfCp4lGHYYrQfU0LlKFHHF8LkjN8vwMjwD8YCWqzi48=
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM (2603:1086:300:3f::7) by
 DX6P273MB2439.AREP273.PROD.OUTLOOK.COM (2603:1086:300:cb::18) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Sun, 29 Nov 2026 05:59:01 +0000
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711]) by DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 05:59:01 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: "harry@kernel.org" <harry@kernel.org>
CC: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>,
        "cl@gentwo.org"
	<cl@gentwo.org>, "corbet@lwn.net" <corbet@lwn.net>,
        "gustavoars@kernel.org"
	<gustavoars@kernel.org>,
        "hao.li@linux.dev" <hao.li@linux.dev>,
        "kees@kernel.org" <kees@kernel.org>,
        "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>,
        "linux-hardening@vger.kernel.org"
	<linux-hardening@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        "linux-mm@kvack.org" <linux-mm@kvack.org>,
        "rdunlap@infradead.org" <rdunlap@infradead.org>,
        "rientjes@google.com"
	<rientjes@google.com>,
        "roman.gushchin@linux.dev" <roman.gushchin@linux.dev>,
        "skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
        "vbabka@kernel.org"
	<vbabka@kernel.org>,
        "workflows@vger.kernel.org" <workflows@vger.kernel.org>
Subject: Re: [PATCH] slab: fix the kernel-doc of kmalloc_flex() on counter
 overflowy
Thread-Topic: [PATCH] slab: fix the kernel-doc of kmalloc_flex() on counter
 overflowy
Thread-Index: AQHdf8a7/P2juLNt2EyLt/hFhMH/MA==
Date: Sun, 29 Nov 2026 05:59:01 +0000
Message-ID: <5D9788EA-3C7B-4174-BB43-049C1C774804@mbzuai.ac.ae>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX3P273MB1075:EE_|DX6P273MB2439:EE_
x-ms-office365-filtering-correlation-id: 352b04f5-0f0a-46cb-924f-08df4dddde00
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|786006|10070799003|366016|23010399003|1800799024|11063799006|261009223027099003|18002099003|10067099003|56012099006|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 PPVkNhtvAsmifd6fiRk3uxjFutAgDCYkFf3SsAb39c+MJ+s6YmXw5kD1c/Vfg5kM3FK3BYFcuT7MF0ReBUmElmz+5DIW+TxmE6B7IH76hglBIUSa/5gTwqq3UHNh2v9luQPWuvkrjfDtTRYVp8aUIEJV6ityIfmVhFdzbAhCP2ZGWhP+P5fojzXuJH+xi6MW9qqSZJEmoDSRp9V6b51vi6EnyRertJHFHfdMttXt/sPlgC99ntIxosYvS1RVO8jcfGRr3uHLyziJjgkHyviGeiSAY6WbSkR7L/EbhgvLd1/2Tzxlm8yEccKgfnEkYGr8Fn5ePnQ+XA4O9wnsYlhlM/s5vBAoaF7zdV8sahCicX2cNBcGxuV+xqE9eCH9nTGRTqhkshsCEb7E9zLMshWMst+C8dNHKxQJa5Koha6uINvENn9+XKkK2nqVLGlIPqHwfOICW1fdUnSBu13Z1ZHNi7/A7W3a/JVNG6n5GoWWCiwhtM/BdzvESslCcJiqQlGHMlk3lsdVGQUsPyqCYuA99XKQfPluvmk8L3AAbUERyO7aN/esV7fjUPKcuJxQzx3TFndZ5JSuhdSAH1AOvutsCf8Gdp3nnux896k2/80xYSXzEHSTTzeiEQqM2ujC19QOnaEZ75mRu6vblpKSEpdjLl9AGDeP6sgkiJOr/8W9PkUmLK/ORv4OxBem1OT6NpWqLRBwMkc9t0+MBq9aVbWoNw==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX3P273MB1075.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(786006)(10070799003)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?JBO0A71ctjTwqrfbLh3TRib3q96AA+40Bm86qZryszLH2L/iyELTt+Fa9zWP?=
 =?us-ascii?Q?5XNfJ61WXbD92jhb5RjaVAmje1e2YwBXa5cuXJRi5KxvOO9SMuAQuC/7zXds?=
 =?us-ascii?Q?Js7lJff2VeUeTi9i6tM+etME9ZNbEYL5Nn+0eSp/MmA0p99DLqNWrWETg7Tv?=
 =?us-ascii?Q?vNnRpSHvzfVIOFcKPi6I7/eAOWHTrNDmnXC6yDLbNBp2ubKqb1/DICGiutLN?=
 =?us-ascii?Q?mm72/eymNa1eArLn2peu6uTlelxoTqj7WDA6NkRbzc6KHGwo75iWNt8CaaKJ?=
 =?us-ascii?Q?N/nBLja4zKdpSnrAxA5nDzWpGozV2SkkVnqaK1Y+HTVhOOY6BJ5Y/MtwPQS6?=
 =?us-ascii?Q?yU268Um0NCIgfla9vvG6s7+LXRF/ffPwvr/3DWu+CblJCyeQi/5FIz4A7MMG?=
 =?us-ascii?Q?uWJvcYA1TIh59UvdNQnC0WuWO0lQscIZU7aiL0BMD7/YIxNk36DnAAhhhaXM?=
 =?us-ascii?Q?sEWTSUBJdR1GyoQxc3rv1+G5gtHFRruVItIGBy7XgdssoZkCb4uy/JkzX0Dh?=
 =?us-ascii?Q?FGS7IkYNu8Ly2UvOu5VCJVPn7FrFxUFsSWx8WnOKRX/pnclul7J4DNxbL83w?=
 =?us-ascii?Q?NqJZGgkcT+tBiKtuh9l+hm5+2drbPQ49qayjmIYueJDwqg84XXPT4rcdAiXJ?=
 =?us-ascii?Q?0VfmGQqcPosupqXpxD8xNJ/TJ3X8qP15e9pH6yKnz1rjP8FmhQ3hF+90vk5v?=
 =?us-ascii?Q?w/z34AkDPnmjJvZL11LYUwIqpR220YsTlG/+bzlFZNNLHhz+zo1KHzVYGbYN?=
 =?us-ascii?Q?ZUTQkPCVjT+oNQVjj21soLNUUKEWHTcdvSJYXr0CxzxbOa9BOukB+4d7Gbfw?=
 =?us-ascii?Q?cQ5RLWRBFknH/MXA8mCwhFllHKVs8bJ/0vbJh5MIauHoYLbed7Hegv3g80EK?=
 =?us-ascii?Q?KwMdAIeqPLX3eIhKKjV7DF5wgpOGmm++oez+isPUop1z7iahHB7dWCDOrRnd?=
 =?us-ascii?Q?6Uu48JFtPFyGbPrB0EvWl3a0TiT1G04t47CURSQ0kxMT6qZphtH1Odb1TXlJ?=
 =?us-ascii?Q?DSUINlp495wAgOOjKUuKwOivPlSGZxId+AdC0rK9Q2g9lhQiReM6rVLYDmV+?=
 =?us-ascii?Q?fSX+BYXETXQnPkPpwyN4jDf9mn36UcSwnwnO1Ncg76WrXp2+bDX73NxeXQI+?=
 =?us-ascii?Q?wc4HegzAV9YFFJcoMgV8xdDNjnvrjcQ/4AqPUdTb8DapMQs4TtkSSJncMioF?=
 =?us-ascii?Q?ByMOApLZcE12wMyrXPMgMBh0GWiO2P2+7Q4wzwt37pn6y54SVlTEshZCN0Uh?=
 =?us-ascii?Q?y+0dbXNgwxgPuwn1P6IUcE+azbaEnggTyUy/HqlXLPhCF+UJEpmAE624D6qg?=
 =?us-ascii?Q?Y6Sejki3b+NSGO04t5L6huFfVVdUgNm1uLn0QU/2n+04kqLQhEppS3eSWXkk?=
 =?us-ascii?Q?YRz6D3huVO6NbYrZufu12S5w8FiJnGSGgiljfNTuqtApJTEkXESPW2VhAs1W?=
 =?us-ascii?Q?fmStUH9mwK0+HXxQWnk5D8rBTtuKJR1oWNpf+XXXxbTtICHbRZ+QFxLn5u4G?=
 =?us-ascii?Q?EMHsdG+5Ws31w2Kn1xKQn5/Or1/WglvSGkrA+h5WQflMbdqB7r5OtZ8F3FcW?=
 =?us-ascii?Q?s/+Fl//DPGv/vBGQQ9d4vQHTsLVuKjxIrMKOM4+WiUE5/Zi2M5evdlglyhxU?=
 =?us-ascii?Q?pi90v9hVg0CxLMbhl7YA3Gs4oVfPIgt1mOcvzFQcCVoqsfbIetPMXUOVve7+?=
 =?us-ascii?Q?E3brTGgLd7JHr+6szI+Hd0aV0Yk/TXEudfqpexQhopugMdhTIxbfqb+r/5Bf?=
 =?us-ascii?Q?LjF9+aWun+hS6tJuZBdWOgJUVVTGBHw8VILpG3vlAt8eu3YTjL53SWtFEYHX?=
x-ms-exchange-antispam-messagedata-1: yLAuqxYKyPFRubqWWbPGspYAyEl45VFaPyw=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <F224E7FD3AF8EA43ACB7C12E56208E63@AREP273.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	ZqH4WuJFhyLW3qRRLCsOyboM66PqJbrrrBdUx32HwYintukKM/iawH4I1SSlqRtTaK/9wvlmyYkfNB7jXWDGeZ+1qInyf8MHb/oPMXFuQ1huQSfSHUaBwC3xTEOPsc0YoM4Katarh41hgCWhFLFbBshIzp/PHVotNnLNzwGjOYpIvIMic6gOuifMLhbmqVXMqHg9QNT9zSmPAS7WLAxyDSckz449NahxKfFzW7AaWoOsS22zu+2flGr+jMM6SsDf2nYTgQ2NE7M43CEKTlvD0cgp4jsSgr9QqQlAymE3K0ao7Uq/6WV08uuex/3jveRScOXqsroOrRPRUerLAtbinA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	BuVzANTAJLTbqMOhxe9rz73YO6mKZ1ANKm5BFqe4Nu8HvX2RrkYWFE+vtjPbvSim5pwa03fmkpiTdGI5UDwU4TEksjipnVbsyEOHg1cn1IPB69VNcxFoKYvYlsRDISFTEBpXyT6/LjGeI+rLXcZZtIJQh2GY4r7tPP7cqOmaUP7cS56AaAHPBuJPpLShtpap+VJ/nWAygTVg4z3q9INAEBGU/wjXoY5iUvsEkDAOSK10kvAOvb4vyqhJCzJtYwj41DqlDAzKIZOf3Ef+5BhBH2Ra6woayLIL09qOU8jXv1LxWMXmQUNkziJvDzZ0683KbJHNWfwVrWU4hkzLi1oK1zATa4fDw9mqCb0keUQj2hVtj+PgOBITARfkeHGIFOQdoLZlcvIrMV6PKgmEex2LFjzOSGb7I8t0Y2jVVc1lhPsr7/MUoR41ozYQd1EMfyzgJxWQ8P9OJG1up3OVP5nFjqF/Fannb98Gq1tfkIA0axSYGpicTJTythMVCgDchAxor48Au1498nqHnI0OypyYSoHkgxdTEu7CQg5LJL36+pYAe+weml0ZaSkm1/ytXttU8veU24YPchF/RayNAwhpgqTeIc49SBNu3bs3U67tWD1Rs95KbqqFG1iTBAAJ4Fz+
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 352b04f5-0f0a-46cb-924f-08df4dddde00
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 05:59:01.7391
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oBzaA2pXu4GzLO6rXs2C3riz2dcXMC2KYyz+abql9oNKcsfOl7y26/cTbqJFayCO4wPPaYtwMc38NTcLK8OxGinXlR3lXNyFRxFzmlvOduE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX6P273MB2439
X-Proofpoint-GUID: eylqACZ9mW3oV_lgHyddNdCEVXc3yCuW
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b0bbf27 cx=c_pps
 a=PbaFWNdCd89er9XDWZi1Tw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=zJRp6_cAMcgA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=1OPiFu0_GU543GzHaBlU:22
 a=3NPr5dsWNDvtOhq7reAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAyMyBTYWx0ZWRfX04xwqu085X2c
 SJMDb7xfsW9c8BuMTY4o+BtiPpZiFptQYVe41r7cCXwKM0mrry9uON5OPL117eg6o893wcFcN0A
 wpdTsCubyyluP+Wvufpa3w9XKBZ/LBw=
X-Proofpoint-ORIG-GUID: eylqACZ9mW3oV_lgHyddNdCEVXc3yCuW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAyMyBTYWx0ZWRfXy1d0kqvOjucf
 brlV0q6sAphcHSYLrm2OiLths1MW9omKBG/u3o8rv5kNkjmF3EJTsIj9gOSkZgexR2FXo4BBIHu
 EnqRzqWEg8iT9BSw5lyqdTsBZAt3sxJ2ZAQLgULx3HtOHuBC/dxvxPzd3Bd2ErVvuZSjM+rh6JA
 xBx4H7RiJGccO2z1zyiMW9auaDYpP5w7CRuGC+nFA2ib7SMtDk0fy6kPYueCadnuy0CfTV+JLqZ
 oH51SJoQKmCw8mrLN3SZ/RNxVP9jn6oMTorr5N1FRf0aWrF8HALyVtfqPI4O7QrgGqGwK9tmPDZ
 lhsV+y4DPFYq1Azpx5tRlYfK6nJG1Exmj76ItrNBC227juLL+gVOFxDy1/f7LJ5BUUrTZk5MFrf
 J0j8Eh0R09xeV5viH7At0IlLWUu4lWJGOoEHAyoFd9hGLiqLzbue/8fv1ZuP4Qpzf8ZicjCjcEM
 5kaJJHIOXsCNmfK7nkw==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11980
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe

Hi Harry,

> Please consider improving readability of the commit message and the
> comment.

Sorry about that. I will send a v2 with a short changelog and shorter
comments.

> Yup, which is benign as the counter is only used by hardening checks,
> right?
>
> And they should be skipped with such a compiler?

Not with Clang from 20.1 up to 22.1. CC_HAS_COUNTED_BY is set there, so
the checks run, but CC_HAS_BROKEN_COUNTED_BY_REF turns __flex_counter()
into NULL and kmalloc_flex() does not set the counter. That is fine as
long as the caller sets it.


Thanks,
Arina
