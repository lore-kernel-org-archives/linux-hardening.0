Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000940;
	b=boPiHslqSwHWCroFvLagGy4ZusJ8L8l2KWET3umURmMoEWPBCziD3RWjlNl8ik4GemIo
	 lfB7UAaK9/LuMzV/WCBGaJ7ZmERw5q2MPZiX29wCWsMGWZaTvuSemWMdG55ecPAbjEDkl
	 aRYX8K0VGOct/Fg1Nl/ycne67rvPYF0AL6AJN4g78hFu3N+lkqxlhl4cquVVkTr+ObVKr
	 +sb6Oe5RHLMElVYLTQYYmlePS4j3lYrHO8k3PT43F24vJ0kQSRk0o72XA0iGclgaRa0V/
	 VtFPZyHKmzAfXhSbjHHjdXnr1eaNTjdp8msuet8w8VMcPzxC3ViI+oP5OfX0FJMly/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000940;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=gky4PsKRpSzhx8Z3cM8D4lS7q9FSM2pNd7FOhDee9Yo=;
	b=qMzwrZuv7nen/XsNuLWQfaLqr+Si0rggvfAnJNBvEYLPzXw1FPnOdgLbhaa/mTJOeYr5
	 oB8UZR+LgTLwKVHnX7VcGC3FkMWqaaw7Skp82iKqpbrwM2NKWTdW55dhOlKMp51iCff2i
	 NqZ5IaF2uvUxXwS6Vv+gIZkEC9ODJ472ZkKc22kehy+WowilJkRnsh39+PF3zeGUMa3Of
	 2ZfEUW0rSiERrHsZpwynklH4ibj44jfltzqEo+GzXSJBSKzmFXdsLfd7t4Qm33KRywHKL
	 T2B0wI2iGQggmoocfmvfen+7x4FMYtPz4i1atNytlOG92jua3AgbhdsrcWzUx+F1I9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gMcLKZwg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.10
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013010.outbound.protection.outlook.com [40.107.162.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D750F606A31A;
	Fri, 11 Dec 2026 14:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D750F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gMcLKZwg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rTioDCGwDlGXhJeCbwE2gQ9ZV72ND1tW/QG2xzc+SQzCpbImW3ZDEiDRwDPTtro/e8TYp5Ouu3F9HrA6NElEdFeNIRnrIfKRJn1nhPa0XheL1dJJmpe+onFy2LSOF+8K8LWORyS7baJJSi3hJBiQ1t9ZK/kyFNLa5cZjE2pq3USTCdyc2JmCdrkY4pxJUtrOngQEwFUYVUFO373vRkrwgSLPAMZtK6mDrtP3yOoK+MlVx1pcJZF8EuXvzttpMRqSCaHR3mwKt9cmP5/fUVwSBIQIFLWmzuX/oFNSTnvFue6bH7I2JmfmSjgi1Egrn77dKxZSV+wW1nwbAEue0LbA5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gky4PsKRpSzhx8Z3cM8D4lS7q9FSM2pNd7FOhDee9Yo=;
 b=auMx6irvGZy1g+780QE5xmx44aZI0pyfYpDlF0WspXo3V9mDADYVT+3GNAQqqoqot5GOqVBzZGEBlA0QIlsy+mGpCwYbwamVQOpLZ7zwA5hgNfLsVCT8OjrshRuZ+A7dvfAPcko2VhhrRFWs2/tcEqckRhwSQitMAS/EC/3+orB0vA2TLUsiI185tbkA15fXN1cWY/nTToRh6b6K8xLt29FAfd0fC9VqICIxtY5X2KUjPpOg1FIhJr1jjqXTPnEQHtYHZBsUrLJp7gm6pn/ZxFZVFLSuWIDR+DluHGJY73bCTRM31avYaWBCRqEWlFfat6U9OO1K1idGrQ160u2sFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gky4PsKRpSzhx8Z3cM8D4lS7q9FSM2pNd7FOhDee9Yo=;
 b=gMcLKZwghC2STyhl1bBS+ITTdeeDGnl71HKqrpuvDcKXs7HCHStlmt2gX8hbQu5vMe9pMKRChiSgu4LOLN31njA95a7F2K55ryPM63dkeh0julcL+/t4ixtrnCFpBTXELnHj9HZuTA2guNN6fsM6u56S2rUes7mWVuqCSANLpxRgE4kFBJNGIWpYvpxXpcfl1Hs7q9BlRd/B3RnTvwlYviFyrMnYbWCSAk5S/vbs7z1BWH33FjxDzS+w8cEWs0s5epF99JQhEjoNsbRbhWvQ9g9bQXzF0UVusbMXIjqtLz92skt4vkhEkec4f+a1UgWHMXlIN9+dwgxXRMnHSzQq5w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU4PR04MB12152.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 14:55:37 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 14:55:37 +0000
Date: Fri, 11 Dec 2026 08:55:25 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Shan-Chun Hung <shanchun1218@gmail.com>
Cc: ychuang3@nuvoton.com, schung@nuvoton.com, vkoul@kernel.org,
	Frank.Li@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, kees@kernel.org, gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Message-ID: <axwO3VAzfHwQ-dp8@SMW015318>
References: <20261210000342.1841100-1-shanchun1218@gmail.com>
 <20261210000342.1841100-3-shanchun1218@gmail.com>
 <axoRR026LGVD4lkw@SMW015318>
 <a904ced3-67ec-4fd2-b018-f3d97b3882a8@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a904ced3-67ec-4fd2-b018-f3d97b3882a8@gmail.com>
X-ClientProxiedBy: PH7P220CA0033.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32b::33) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU4PR04MB12152:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3495069e-8a42-43b1-b7c5-9597f6d825c8
request-id: c2d9f2fa-0dfe-4507-cef0-08df5796d0f7
X-MS-Office365-Filtering-Correlation-Id: c2d9f2fa-0dfe-4507-cef0-08df5796d0f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|19092799006|261022105027099003|261028144727099003|56012099006|261026121527099003|10067099003|261022075727099003|261026140227099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	1VCXTz1UCGgh4BXZlf8RZsGe5Vr/ZmF2vffvmylHzU3ohNo+g7UIExyOuMoqXpNcBo05QBC4F+fIdoqEY9hR24A6aGh78pg1kZkt7fOUfbWYJRIiFslQp8vRWOnADeO7NWPJyu4q8lxwaWvzz9S3XuBTwIgR2MYYujB86aBBekCrJhTkv/WWyzsV8F+K+FviELy3oU1rPkmoqojxpPo69ubyOsXwPm+RSxAXvHYbcf2vNGhuIwRHOWXixyY5jHIZ3g7bssrNSlKtMkrTAboCmMRc1JTgiVxHnc/VF9a3ncQSt/VD9nQ9b2FfyOoplzqfKvBuQIRfx9ixPB0ZRCIefxy00NunFJve5QsOWN8DQ8DacXq3U9OnRFxZqMB6mgmS8u5mpRtFRgP9c+vT/W/tXgfmtxVJBQw9A0Q6z+h4YhVqZHsdPIlDgS/IcYQc/PK9kcoLzv3G75RIytQpltJi3Vy6SxNVir0E6KNPUslfZY1qai6Hwn03kYlV0XMeYgtbEv/CKwBR13juRSv6DwbRFoHp9mohao5jxj9ZQPDH9NN5orO2bUxCt3vUM6JPJfBJN7yblIHpOtB+05IsvGK8k/ruQh5rtCAVvln4ltotguHTwJo2hKJvnKAKoVZL/OxOjwA4h7y2w+ADvJslOPmaS9mI76Oh7kHnDZWT7NCptsI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(19092799006)(261022105027099003)(261028144727099003)(56012099006)(261026121527099003)(10067099003)(261022075727099003)(261026140227099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KNA38dV9FgwZ06+OplBLPGCiejEDpWu5Qc3VGnB4mKir5IFzKxIypl/vWAkj?=
 =?us-ascii?Q?oSUGTcR874zG2Pr3fmNO9tTrZUKGAJm2a6ZZmAHJ8eA/qNleK7MQzRsEPbk7?=
 =?us-ascii?Q?udWWrnVSHJxsfscYpLE01pBNtBTsRLfHdsqhzsWQSYvNsPvuDLPbVqnANqhF?=
 =?us-ascii?Q?p3uka12AtHxfuFK+/dWxbXgORgwHsETO7oPqGirKgKRwpAqA1hpUsvUETfUc?=
 =?us-ascii?Q?oJ/yR69NetU94goZLdn15cDjrgOPly/oKFBQBSTpnpmLH/wlyzYsaW8ioL4U?=
 =?us-ascii?Q?69+6rRa6DiSgVeYFBvYi51UPUw5iA/WIMHaLG/YUC4Zz6KAjbmclT73OWb7c?=
 =?us-ascii?Q?9PFE+z1BVGcUte+QXuDmPy404g0For0P8FkuutdC/93SNofz3ksRG/AAUwEF?=
 =?us-ascii?Q?+l3TUsulEN/lWDsVhsU0WhX2DE8ZNoAiS6F6yI8/XMh5EjLe5c/RZ2U8J9NW?=
 =?us-ascii?Q?H/HmHjSyjxl+WuJ7S+dkjm5NcMwXXxpC+ZPNKO20EKmsPYFrDPATJqwgr19/?=
 =?us-ascii?Q?68mItMqQbudiTk6Y0zHGCCaGRgENrUB3xj2MZ7a3JxiYl1G3H0pbAhFiB9j+?=
 =?us-ascii?Q?qXCgyBg1ct/JgzrgRgnuop2GLRxhrTzN8i1EvTBNP4x5cuIozJWwGvcmlnGA?=
 =?us-ascii?Q?LlRMh8yUAIzBQombI6/YXuspBKMT6etaX3IxeFsAE2BVlZmvabN4FEwGAhhs?=
 =?us-ascii?Q?I2GNYPGkj+TEeWpPXBYOzNMXk4Wkt89yN4Lq8t5ul3Fy/QKG95Vvd5UtI6Rj?=
 =?us-ascii?Q?L0UvpmofYPbsG8pFz/+vp+jFmNcxa4Dv3UtQMCeCfcB3MoG5IX/O89OWZrnk?=
 =?us-ascii?Q?0EGvseSlDB7b4HiLxXt3Cj+CK7pyf31QiNt8zaZFmBdq2QZ4r5FVTNBdYZyc?=
 =?us-ascii?Q?90FCZfMb3Fd8dJnUxLaC6vXTwqQWXjV69BR+XJka6CIXhAAol1f5a4QHkugc?=
 =?us-ascii?Q?8LrNwyLJv32kYuu1EwsnteD44/kWDAHCf9/5fMOoP6AgBE565CnwI98Pc0bu?=
 =?us-ascii?Q?9l0khUQMv7pV2PNk2SSwFGHAxkBaYNV4hb54+VO/vKo0IXWVKQq0YOVVpqTI?=
 =?us-ascii?Q?Qx7XDg0pRDMfWd0tYrCzSNlCO9CXbiS7Wt19Fp4egwfX/bgwT9oTMI11/sit?=
 =?us-ascii?Q?0tI2eEFpxtw193wItyvh0KHtv2NyIfjjp/iJN8o74jtVui0kRlgF2xbSMhVJ?=
 =?us-ascii?Q?dnPOSfVEvDdwQA8K13x+6ahqXlOkbRu5BNUAATWrAJO3F5k7Th/DMNFoaG1l?=
 =?us-ascii?Q?2APW0AQyaHHgQbwK2CuyA0U8K71mVwJ43Q6s6LZRQbve7rPJE4yNCX/7WU0o?=
 =?us-ascii?Q?DR9T0/M2vsWHSmmtzcdTJN1S7FQjIyYOlVxnDqL3TQg5R6sCstn7CyTLGZD5?=
 =?us-ascii?Q?ydbfSGpdMJisg6HGdZJcCkRxumnbtIFT5VtdaqsDreIK5cOeKuoZfRX4Cuv7?=
 =?us-ascii?Q?MCX367uNgDCKBS7cnQKTV2/GYXedczyJsI4PtZE8GerX1kQ9PIF7VatdrP/6?=
 =?us-ascii?Q?/uKf6aRxNwUpv6p8FEZwdJNWtB30kucfTG0jlu3DGuqsYddTnJNh1wKHRWvi?=
 =?us-ascii?Q?Lt5L7ovm6gipfKz8MAf80d0O51SPQVYrW3sQhytb7+1pBu2aUFaMIMSHT7Up?=
 =?us-ascii?Q?qbMe0grGd4GM0iplEG6zbGvWXsvNO040hpSkRqF8ciEql/epMdmfmmL8pSiY?=
 =?us-ascii?Q?HImjFgO6KsYmg9OeVD3opSvGxyLlsv0qpEZ84BA5ZjSYTgl4iKIgceUngE0o?=
 =?us-ascii?Q?EDdCNaqpggCuNWq4GgY9ap+BO9eOyFcgKn/QTQbDkhetprKzusBa?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2d9f2fa-0dfe-4507-cef0-08df5796d0f7
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:55:37.3253
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: agJOBEdrMVOM6JfoENuYXMnf9ra1HIhc5PkogAXxYf/Kk4li2ehALzLEvsj/6mo1aq6Grqc8fbkBdUdwUZVJIQjietjVQv895n7wXywe8YLoy11uU96Rb41rRdV8mlm6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB12152

On Thu, Dec 10, 2026 at 02:17:25PM +0800, Shan-Chun Hung wrote:
> Hi Frank,
>
> Thanks for the feedback. I will address these issues in the next revision.
>

If you agree and don't need futher discussion, needn't reply it to reduce
mail list loading and just do it.

Frank
