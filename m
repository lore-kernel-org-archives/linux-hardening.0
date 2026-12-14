Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267704;
	b=GK3rzl9Waje670trmBA8b7YR3vlO3W5F4GDWycywFWU0Jz7j//836sG2HlCxr/PWajnC
	 yBhRsTFMGeBu4eLavYETtwwJpuZoX4B6vS8Y3mcrci8fpcabp0Q8OtvZwSWOjB5n9pJir
	 15kyY46xlf1OYJK4Culr0+MeIDvhkUtqQktAx0jKgXWiMRRu3l9ZxGcJhiKt7oSa2zRag
	 7RF6SxJBIZ959bz/4NY3w3druxFvEh9pTu/mYYm/MTo/D6zUv/vWzBWcUhBoBxeWVJrsp
	 TDRZLJ50IPj5EyDs3+DqqgVrqFtDAufpfn49ZC9bCrECdGHeRIIlBROyw642CnWp/Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267704;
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
	bh=8igb5nXmTqZgA+JYeFDRN893MTaTS9gQqwsxWSUJ4nE=;
	b=kBqjkdB3xGQziH3Gtfc6THVkb3ZmBn7A6uN0RQ8lJ7oHeyMpotH04AOIiLLC5nGtAfl4
	 NagjzVGHeEdnSXo9pX3CB4sCUpwN+HZbgMg7NxBzE3txH/l9RY7LYE/UtLc8wOtJsoxvc
	 QUjY4SJBjAjeJnQE7okO8KKq8jN2Tu+1BYPIUhNUx92TrgaWGRGvgII4d9cCX9T8UKQHU
	 nuRP50BCcnvg3+XvLLUesK1qYuz5WIE9KSkXtq0AkKCp1AH6EGoVcy4tC19QGYILWC88j
	 GTdA6NkW7RDDU+wGC8aOtzkpv1+HesmbZx49Rt2m45DMg+IiH87FN2kU3K0Uudbenmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RSsWkfVe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.51
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011051.outbound.protection.outlook.com [52.101.65.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3104D606A327;
	Mon, 14 Dec 2026 17:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3104D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RSsWkfVe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pS49xtgqu98ZsLXTRpIUfcMIboKpLuB6niJAS3wsKecqncnH9wCH7tADpopoT2XsTfKKfxeDf/Q5XbrGF6rcuDaqj5UfCziN2qqqINw0irFGcWZMLFOuDS1r0Ex2T/rbr9zW7zqnEbW5qdmcB0nVKt4mYX3qGI5pr5Dng6LNjqH48sN+fg3fP+tV9vh+Hp6bUx33OkvuokOV4G8JjXxkeYMzkJwYbb11YlDz8Pe4q2htabZcr1i3mOMyr5jmrNdSxynMro0jdRDsrTIlfEbSHRAQe6w8FPb1M6CLKHUU4QFHaow0oVTYFnloCHf/PmU/Z6OOOfhDtW+9BaYWQfuvkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8igb5nXmTqZgA+JYeFDRN893MTaTS9gQqwsxWSUJ4nE=;
 b=Bp5DgNuJ6anmymYxx5YBtHm/SL1270JFiyaX9/j5AKodHgW/VT/EFhtxjl0I8LdeNR5g1YKbxrw/9uI7P4zMlUu4jNAGZ/7adNq3feM6Bahzt8XdeC1IkwkaSNQSkYwJxLi9wv0iiFAf/SDsjhSetbA5eu8oJ59fmJEx3FQyeXg8Fucq54BL+Bgv/H8Qn5JQme3a37XkxbGGc5FafTdNWyD25W2GvM7UiZhI3pUvliZh+qkxt1GkKIDhezgGBHcbJDD0TeYE8dnwXHR53oM55CylN2qmCLaCbGQQLHNa1ixXSqz7cH1s84brzN8tz5zeDPR5Pbz2+891MWS5rzohfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8igb5nXmTqZgA+JYeFDRN893MTaTS9gQqwsxWSUJ4nE=;
 b=RSsWkfVe0O1TpusR0g1kBn6GiAFj/ZJd92H/f9w6FA7Q5qyoUxr4E61+DxEZfQ09Ko8LNPBzsJr5zCIy3JHp64gGXQjyz6AHPGLkjgQ4Mp7kaJzq9fBTylZG7JU1ov3+PiGHrrqmGg3ecUgjWno+X4OXiJcKahTvERqso+bUn0fQD5w/TX7vWKxxnPZXpTJNQC+vxr56YgAKQfKMI6xMfwgr5p1H4PmeI1Uja6YWJH5BF2TrKGXMxfoHDke18selYu4zR3BAj9OhSPHolpfF4QjLH3GSPu5+tnsvVFTJ9kzOm6eaImojEK8Exie6+sVJcJFNjDrY0Xs2v47wwV2Obg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DUZPR04MB9982.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:01:38 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:01:38 +0000
Date: Mon, 14 Dec 2026 11:01:28 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Shan-Chun Hung <shanchun1218@gmail.com>
Cc: ychuang3@nuvoton.com, schung@nuvoton.com, vkoul@kernel.org,
	Frank.Li@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, kees@kernel.org, gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v5 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Message-ID: <ayAgt4UV3--_-jf3@SMW015318>
References: <20261214062306.1936887-1-shanchun1218@gmail.com>
 <20261214062306.1936887-3-shanchun1218@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214062306.1936887-3-shanchun1218@gmail.com>
X-ClientProxiedBy: PH7P220CA0112.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32d::33) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DUZPR04MB9982:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1756009c-435a-4e19-86b9-6ac690fc4eb5
request-id: 25ef6d4b-db9d-41e5-a035-08df5a03eab5
X-MS-Office365-Filtering-Correlation-Id: 25ef6d4b-db9d-41e5-a035-08df5a03eab5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|7416014|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|18002099003|22082099003|261022075727099003|261028144727099003|261022115727099003|261102123227099003|261021133027099003|261021130227099003|261026135527099003|261026121527099003|261022113327099003|261021135927099003|261021123027099003|261022105027099003|261026140227099003|261026130827099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	OlYABwwMSRtzCK4m7HIAwPVolX2yR7aZ0RMOk95rsb2AtWCxR2+1deORigYKDLrzE8Ed2CaGeCahh+6fcE54Cr3iT3Tr+cLLcrTkxMJKMYnJNtnLFGCxcZvO6fLb2HZjcRE9EQ62df38hJqPI/glOuqoa0oDWWm47b3M5aIrOwoDlfYBYddwYdojFpft4uDbBAfVqZdjwx3841/IG3TB0dUMtBLCwFJ04Fm3mdZHHdoFD0NyLE0pnFg9UMX7/BQyAGUVbBIzK+J85OAwKIXSO2I+8McpgT5J5jgBTHa2JjtOT36E72nWWdPKLcMp8wQtmuFMBtUAeQkWIXLFqwWYl1/pDy7IiS1YmKQh/o/UFnupk+MugiOUuYt+uU6GD/khyyGSAreTA/Aom8NYTxAUgqeAiEadGRE++4Jjmr60lBl6GU7ETi+NunsclCvVQeOz1yM6t8ewZ5ttSauKPIhnYrM126CDleYT/4Rr9CbL1QHXkoi0zdIBKurDkrinq9Z7CsZqqdmnfqp3gjGxgVwpwcEkY1uamiUwTjYBwJaVXuFolc0pKenPld3VRDgdorwLKS+0zg0c9aK5ERUf+6S3uPFG+i+gj1EKJwEZN8ayOjU+mts9BUC2kTLAg8CfbE5VcD0IPZgGYZQA8iSc1/Uw4MbVzq7zR5SOpjcoL4gIj9w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261022115727099003)(261102123227099003)(261021133027099003)(261021130227099003)(261026135527099003)(261026121527099003)(261022113327099003)(261021135927099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026130827099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MJ5tX68evKe1k5+3v6ARTpbBl4kEpbQzxET4eXy58x4r/DxntDbUWta+1FhH?=
 =?us-ascii?Q?XMw7m/n3TwHTxaT5KKH3FbEgUZV26DXawZJL6/HL9GtwuKxppjjd9nRYnul+?=
 =?us-ascii?Q?TMt8jDb8YXBoZDCCc/Ef79ivBTg7nua4BBALCe4aK5K+Y79T4bVNMJi7Xc52?=
 =?us-ascii?Q?k4ISw+Y5nqmPpZw1GsGClV70S7dmvEqXq6gf4XlbcOfAd536WC+hwYLu4zkT?=
 =?us-ascii?Q?Og8gMz7oisdb3SqDZc4GBYYL1+YTpt4WS0olPYZ5w5Wu4W7dFsSE8gRsXcxm?=
 =?us-ascii?Q?NOYGbZYzCr+en2E6SQBsFH8zihCxhhJGHplePwKpx9TGLVw5RM4619mnXGHg?=
 =?us-ascii?Q?tLVewzdMchlhWK2kTRZUhzPKSVuOC5h5/XWq3Z9OpxQg37Rwu5+DxB7cDQsk?=
 =?us-ascii?Q?jtghyIeLEwj9ZfUFkyISSMuwujlaz2POWtA7DoNccy8fdHw50RYVnzZogfOE?=
 =?us-ascii?Q?HC6q2HK9cnVs5JHvA09+OzM6qADeTd85V1/2Ccxg2PAcyDlJiWwizQmtjByD?=
 =?us-ascii?Q?lO1TGdrQzDJwMuR6x/9iTsU73tvXv/Qb//cXXcA5b85zUyIiwhvIOjLoOfkj?=
 =?us-ascii?Q?zZe/ZrvA8bItBgej7XZFtZ1WK0R11yiC0eGI0Z0wB7vCg7PcYpjFVMPn0jxf?=
 =?us-ascii?Q?Q0kWTamH58/Bk3cBV5FBlCRKWz5h7qU8nB67dQk3N39tl5yDqD/NG7biNDNY?=
 =?us-ascii?Q?A/RZ49S6pJkZEWU4JYNHWZP86P46FJV3qygWQc0tQGB9hi+RjOLGIl5FRmHY?=
 =?us-ascii?Q?mjG98GbX9XrIwrBdUrJRZ2e0s65+STgFvO5v9ZYsdlj2Bhja8ERUeMETMY9B?=
 =?us-ascii?Q?hJRMCs9lKKuyiDP7o0Jn9DtZYYqhujybuYPJNftF+mmKVcDX0tgKISuaZ0K6?=
 =?us-ascii?Q?up2XXTaK0Yd80+lCtK+NZ+4o0OUWlYQ4WvdQlRkMtMxvoD9l4rG2Lt2gTA47?=
 =?us-ascii?Q?2LPYNpu9Cvva/NQxXOvRUXKo76X0ED1jJAp+k2m8oXqIxMAzxf8RbJ2Nv5tx?=
 =?us-ascii?Q?zd+VAmGa2yaKGiEwEavFQsrQugzMds4m8LCMJlWzCFPKXFkAUxGC3T0aFP2S?=
 =?us-ascii?Q?l8DWIVzaciSQ5v0I1VUYfng8wDEPNNiG7z1rcBgOcTRdKBXA4E3xAUH1un0/?=
 =?us-ascii?Q?CiM6+evLbTE4WgQeaS5Nu+MD+zPnpDY3nDfQfxj3us05FPIilOu7tKpy54A+?=
 =?us-ascii?Q?oDpI5cDX6GTT9MReAVaOUWtv/aM5D105u8d10fsnsFjlgnQiTODg50eZNrXq?=
 =?us-ascii?Q?6puvcY1+P+xUD6T97QH6Zzy5rX4qGUKLn1SBiSwPbv1RN5kGAU39DfH82Hnl?=
 =?us-ascii?Q?+xYEJ9WUfIYLh7qaG81codhQghHmo5d1EXlmyCSh/bbme0LpELv8JHSnOfLx?=
 =?us-ascii?Q?e4ISAKlamRvYLv8dK7F7uVYMXfsDI495yvzd9gUfcwqUaEaLeAr//h9YYQWy?=
 =?us-ascii?Q?1tgPpr5HiEBCNPBu9Yvhqjh4FSapdIftgOE7LWqeVfjqtNQd1ZurZYl8UTZn?=
 =?us-ascii?Q?0NlMzfIQMTO3PpAiuiIAIWUFfvaWec86nWQuhA/dmddUwlxO2aAHvK5h8ApG?=
 =?us-ascii?Q?wSzLYr2Tdu5pB7SgigWDGjpBJHLn7x/16GgmKymNRNVWQxn6qdViNQdWBH0l?=
 =?us-ascii?Q?UG+3NaoOAXhK4FmV+WkN+DOeRmMfjRR2TA3pHHQeeMsIkY74aSLBPYgNU1id?=
 =?us-ascii?Q?wVRQJZchRr1noYJMc/20g6G5gIEdmWJ9eDrek2gAyhRC+/jFVm7q41FGNHpc?=
 =?us-ascii?Q?rbq9PGQJjEKrZQdeFn/kcpbi1ZWr0YwVx9seJVNueJg8BTk9KjF3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 25ef6d4b-db9d-41e5-a035-08df5a03eab5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:01:38.0996
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WoKDQwtGb54s63Ygv/m6M2GgtOasqWBCcmBBhiEuzf2xlskuV0Be5L/yDfauww0IZ7est/sG5i82cmeHicZX/8k/aO2w1BQVa6waOTnTft/f1Zl1zCulpA0O6Gfb9Dim
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9982

On Mon, Dec 14, 2026 at 02:23:06PM +0800, Shan-Chun Hung wrote:
> Add a driver for the PDMA controller found in the Nuvoton MA35D1 SoC.
> It supports up to 10 channels with memory-to-memory, slave scatter-gather
> and cyclic transfers.
>
> Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
> ---
>  drivers/dma/Kconfig       |  12 +
>  drivers/dma/Makefile      |   1 +
>  drivers/dma/ma35d1-pdma.c | 663 ++++++++++++++++++++++++++++++++++++++
>  3 files changed, 676 insertions(+)
>  create mode 100644 drivers/dma/ma35d1-pdma.c
>
> diff --git a/drivers/dma/Kconfig b/drivers/dma/Kconfig
> index 01f96a8257e5..3d4d09e459f1 100644
> --- a/drivers/dma/Kconfig
> +++ b/drivers/dma/Kconfig
> @@ -404,6 +404,18 @@ config LPC32XX_DMAMUX
>  	  Support for PL080 multiplexed DMA request lines on
>  	  LPC32XX platrofm.
>
> +config MA35D1_PDMA
> +	tristate "Nuvoton MA35D1 PDMA Engine"
> +	depends on ARCH_MA35 || COMPILE_TEST
> +	select DMA_ENGINE
> +	select DMA_VIRTUAL_CHANNELS
> +	help
> +	  Support the Nuvoton MA35D1 PDMA engine. This engine is integrated
> +	  into Nuvoton MA35D1 chips. This DMA controller can transfer data
> +	  from memory to memory, memory to peripheral and peripheral to memory.
> +	  If you have a board based on such a SoC and wish to use DMA, say Y
> +	  or M here.
> +
>  config MCF_EDMA
>  	tristate "Freescale eDMA engine support, ColdFire mcf5441x SoCs"
>  	depends on M5441x || (COMPILE_TEST && FSL_EDMA=n)
> diff --git a/drivers/dma/Makefile b/drivers/dma/Makefile
> index f62d12b08e15..dd99f7d12d4d 100644
> --- a/drivers/dma/Makefile
> +++ b/drivers/dma/Makefile
> @@ -52,6 +52,7 @@ obj-y += idxd/
>  obj-$(CONFIG_K3_DMA) += k3dma.o
>  obj-$(CONFIG_LPC18XX_DMAMUX) += lpc18xx-dmamux.o
>  obj-$(CONFIG_LPC32XX_DMAMUX) += lpc32xx-dmamux.o
> +obj-$(CONFIG_MA35D1_PDMA) += ma35d1-pdma.o
>  obj-$(CONFIG_MILBEAUT_HDMAC) += milbeaut-hdmac.o
>  obj-$(CONFIG_MILBEAUT_XDMAC) += milbeaut-xdmac.o
>  obj-$(CONFIG_MMP_PDMA) += mmp_pdma.o
> diff --git a/drivers/dma/ma35d1-pdma.c b/drivers/dma/ma35d1-pdma.c
> new file mode 100644
> index 000000000000..4b6592be22ea
> --- /dev/null
> +++ b/drivers/dma/ma35d1-pdma.c
> @@ -0,0 +1,663 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Nuvoton MA35D1 PDMA controller driver
> + *
> + * Copyright (C) 2026 Nuvoton Technology Corp.
> + *
> + * Author: Shan-Chun Hung <shanchun1218@gmail.com>
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/clk.h>
> +#include <linux/device.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/dmaengine.h>
> +#include <linux/dmapool.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/list.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/of_dma.h>
> +#include <linux/platform_device.h>
> +#include <linux/reset.h>
> +#include <linux/slab.h>
> +#include <linux/spinlock.h>
> +#include <linux/types.h>
> +
> +#include "virt-dma.h"
> +
> +/* PDMA per-channel descriptor registers */
> +enum {
> +	PDMA_DSCT_CTL	= 0x000,
> +	PDMA_DSCT_SA	= 0x004,
> +	PDMA_DSCT_DA	= 0x008,
> +	PDMA_DSCT_NEXT	= 0x00c,
> +};
> +
> +/* PDMA global registers */
> +#define PDMA_CHCTL		0x400
> +#define PDMA_SWREQ		0x408
> +#define PDMA_INTEN		0x418
> +#define PDMA_ABTSTS		0x420
> +#define PDMA_TDSTS		0x424
> +#define PDMA_CHRST		0x460
> +#define PDMA_REQSEL		0x480
> +
> +/* Bitfields in PDMA registers */
> +#define PDMA_OP_BASIC		BIT(0)
> +#define PDMA_OP_SCATTER		BIT(1)
> +#define PDMA_OP_MSK		GENMASK(1, 0)
> +#define PDMA_TXTYPE		BIT(2)
> +#define PDMA_TBINTDIS		BIT(7)
> +#define PDMA_SAFIX		GENMASK(9, 8)
> +#define PDMA_DAFIX		GENMASK(11, 10)
> +
> +#define PDMA_MAX_CHANS		10
> +#define PDMA_MAX_CHAN_BEATS	(U16_MAX + 1)
> +
> +#define PDMA_WIDTH(w)		FIELD_PREP(GENMASK(13, 12), (w) >> 1)
> +#define PDMA_TXCNT(cnt)		FIELD_PREP(GENMASK(31, 16), (cnt) - 1)
> +#define PDMA_CH_OFFSET(ch)	((ch) * 0x10)
> +
> +/* Each descriptor takes one fixed-size pool block, which bounds its SG segments. */
> +#define PDMA_POOL_SIZE		512
> +#define PDMA_MAX_SG		(PDMA_POOL_SIZE / sizeof(struct ma35d1_sg))
> +
> +#define PDMA_SLAVE_BUSWIDTHS	(BIT(DMA_SLAVE_BUSWIDTH_1_BYTE)  | \
> +				 BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) | \
> +				 BIT(DMA_SLAVE_BUSWIDTH_4_BYTES))
> +
> +struct ma35d1_sg {
> +	u32 ctl;
> +	u32 src;
> +	u32 dst;
> +	u32 next;
> +};
> +
> +struct ma35d1_desc {
> +	struct ma35d1_chan *ch;
> +	bool cyclic;
> +	struct virt_dma_desc vd;
> +	dma_addr_t dma_addr;
> +	u32 sg_len;
> +	struct ma35d1_sg *sg;
> +};
> +
> +struct ma35d1_chan {
> +	struct device *dev;
> +	struct ma35d1_pdmadev *pdmadev;
> +	struct virt_dma_chan vc;
> +	void __iomem *base;
> +	int id;
> +	struct ma35d1_desc *desc;
> +	struct dma_slave_config cfg;
> +	/* second #dma-cells argument from devicetree */
> +	u32 request;
> +};
> +
> +struct ma35d1_pdmadev {
> +	struct dma_device ddev;
> +	/* protects read-modify-write of shared controller registers */
> +	spinlock_t reg_lock;
> +	/* serializes a whole IRQ pass against terminate_all */
> +	spinlock_t irq_lock;
> +	int irq;
> +	struct dma_pool *pool;
> +	struct ma35d1_chan channels[PDMA_MAX_CHANS];
> +};
> +
> +static inline struct ma35d1_chan *to_ma35d1_pdma_chan(struct dma_chan *c)
> +{
> +	return container_of(c, struct ma35d1_chan, vc.chan);
> +}
> +
> +static inline struct ma35d1_desc *to_ma35d1_pdma_desc(struct virt_dma_desc *vd)
> +{
> +	return container_of(vd, struct ma35d1_desc, vd);
> +}
> +
> +static inline void ma35d1_pdma_reg_set(struct ma35d1_chan *ch, u32 offset, u32 mask)
> +{
> +	writel(readl(ch->base + offset) | mask, ch->base + offset);
> +}
> +
> +static inline void ma35d1_pdma_reg_clear(struct ma35d1_chan *ch, u32 offset, u32 mask)
> +{
> +	writel(readl(ch->base + offset) & ~mask, ch->base + offset);
> +}
> +
> +static void ma35d1_pdma_desc_free(struct virt_dma_desc *vd)
> +{
> +	struct ma35d1_desc *d = to_ma35d1_pdma_desc(vd);
> +
> +	dma_pool_free(d->ch->pdmadev->pool, d->sg, d->dma_addr);
> +	kfree(d);
> +}
> +
> +static int ma35d1_terminate_all(struct dma_chan *chan)
> +{
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +	LIST_HEAD(head);
> +
> +	guard(spinlock_irqsave)(&ch->pdmadev->irq_lock);
> +	guard(spinlock_irqsave)(&ch->vc.lock);
> +
> +	scoped_guard(spinlock_irqsave, &ch->pdmadev->reg_lock) {
> +		ma35d1_pdma_reg_clear(ch, PDMA_CHCTL, BIT(ch->id));
> +		ma35d1_pdma_reg_clear(ch, PDMA_INTEN, BIT(ch->id));
> +	}
> +
> +	writel(BIT(ch->id), ch->base + PDMA_TDSTS);
> +	writel(BIT(ch->id), ch->base + PDMA_ABTSTS);
> +
> +	if (ch->desc) {
> +		vchan_terminate_vdesc(&ch->desc->vd);
> +		ch->desc = NULL;
> +	}
> +
> +	vchan_get_all_descriptors(&ch->vc, &head);
> +	list_splice_tail(&head, &ch->vc.desc_terminated);
> +
> +	return 0;
> +}
> +
> +static void ma35d1_synchronize(struct dma_chan *chan)
> +{
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +
> +	synchronize_irq(ch->pdmadev->irq);
> +	vchan_synchronize(&ch->vc);
> +}
> +
> +static void ma35d1_pdma_setup_channel(struct ma35d1_chan *ch)
> +{
> +	u32 offset, shift;
> +
> +	guard(spinlock_irqsave)(&ch->pdmadev->reg_lock);
> +
> +	if ((readl(ch->base + PDMA_CH_OFFSET(ch->id)) & GENMASK(1, 0)) != 0) {
> +		u32 reg = readl(ch->base + PDMA_CHCTL);
> +
> +		writel(0, ch->base + PDMA_CH_OFFSET(ch->id));
> +
> +		/* Setting the channel bit in PDMA_CHCTL below clears the reset bit. */
> +		ma35d1_pdma_reg_set(ch, PDMA_CHRST, BIT(ch->id));
> +		writel(reg | BIT(ch->id), ch->base + PDMA_CHCTL);
> +	} else {
> +		writel(0, ch->base + PDMA_CH_OFFSET(ch->id));
> +		ma35d1_pdma_reg_set(ch, PDMA_CHCTL, BIT(ch->id));
> +	}
> +	ma35d1_pdma_reg_set(ch, PDMA_INTEN, BIT(ch->id));
> +
> +	offset = PDMA_REQSEL + (ch->id & ~GENMASK(1, 0));
> +	shift = (ch->id & GENMASK(1, 0)) * 8;
> +	ma35d1_pdma_reg_clear(ch, offset, GENMASK(7, 0) << shift);
> +	ma35d1_pdma_reg_set(ch, offset, ch->request << shift);
> +}
> +
> +static int ma35d1_slave_config(struct dma_chan *chan, struct dma_slave_config *cfg)
> +{
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +
> +	/* A width may be left unset when only one direction is used. */
> +	if ((cfg->src_addr_width && !(BIT(cfg->src_addr_width) & PDMA_SLAVE_BUSWIDTHS)) ||
> +	    (cfg->dst_addr_width && !(BIT(cfg->dst_addr_width) & PDMA_SLAVE_BUSWIDTHS))) {
> +		dev_err(ch->dev, "invalid DMA width\n");
> +		return -EINVAL;
> +	}
> +
> +	memcpy(&ch->cfg, cfg, sizeof(*cfg));
> +
> +	return 0;
> +}
> +
> +static struct ma35d1_desc *ma35d1_desc_alloc(struct ma35d1_chan *ch, u32 sg_len)
> +{
> +	struct ma35d1_desc *d;
> +
> +	if (sg_len > PDMA_MAX_SG) {
> +		dev_err(ch->dev, "too many SG segments (%u > %zu)\n", sg_len, PDMA_MAX_SG);
> +		return NULL;
> +	}
> +
> +	d = kzalloc_obj(*d, GFP_NOWAIT);
> +	if (!d)
> +		return NULL;
> +
> +	d->sg_len = sg_len;
> +	d->sg = dma_pool_zalloc(ch->pdmadev->pool, GFP_NOWAIT, &d->dma_addr);
> +	if (!d->sg) {
> +		kfree(d);
> +		return NULL;
> +	}
> +
> +	return d;
> +}
> +
> +static struct dma_async_tx_descriptor *
> +ma35d1_desc_prep_done(struct ma35d1_chan *ch, struct ma35d1_desc *d, bool cyclic,
> +		      unsigned long tx_flags)
> +{
> +	d->cyclic = cyclic;
> +	d->ch = ch;
> +
> +	return vchan_tx_prep(&ch->vc, &d->vd, tx_flags);
> +}
> +
> +static struct dma_async_tx_descriptor *
> +ma35d1_prep_dma_memcpy(struct dma_chan *chan, dma_addr_t dst, dma_addr_t src,
> +		       size_t len, unsigned long tx_flags)
> +{
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +	u32 sg_len, width = 1;
> +	struct ma35d1_desc *d;
> +	size_t max_chunk;
> +
> +	if (ch->request != 0) {
> +		dev_err(ch->dev, "%s: channel is bound to a peripheral request\n", __func__);
> +		return NULL;
> +	}
> +
> +	/* Use 32-bit transfers when possible for higher throughput. */
> +	if (IS_ALIGNED(src, 4) && IS_ALIGNED(dst, 4) && IS_ALIGNED(len, 4))
> +		width = 4;
> +
> +	max_chunk = (size_t)PDMA_MAX_CHAN_BEATS * width;
> +
> +	sg_len = DIV_ROUND_UP_ULL(len, max_chunk);
> +	d = ma35d1_desc_alloc(ch, sg_len);
> +	if (!d)
> +		return NULL;
> +
> +	for (int i = 0; i < sg_len; i++) {
> +		size_t tlen = min(len, max_chunk);
> +
> +		d->sg[i].src = src;
> +		d->sg[i].dst = dst;
> +		d->sg[i].ctl = PDMA_WIDTH(width) | PDMA_TXCNT(tlen / width) | PDMA_TBINTDIS |
> +				PDMA_OP_SCATTER;
> +		d->sg[i].next = d->dma_addr + PDMA_CH_OFFSET(i + 1);
> +		src += tlen;
> +		dst += tlen;
> +		len -= tlen;
> +	}
> +	d->sg[sg_len - 1].ctl &= ~(PDMA_OP_MSK | PDMA_TBINTDIS);
> +	d->sg[sg_len - 1].ctl |= PDMA_OP_BASIC;
> +
> +	return ma35d1_desc_prep_done(ch, d, false, tx_flags);
> +}
> +
> +static struct dma_async_tx_descriptor *
> +ma35d1_prep_slave_sg(struct dma_chan *chan, struct scatterlist *sgl,
> +		     u32 sg_len, enum dma_transfer_direction dir,
> +		     unsigned long tx_flags, void *context)
> +{
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +	struct scatterlist *sgent;
> +	struct ma35d1_desc *d;
> +	int i, width;
> +
> +	if (dir == DMA_MEM_TO_DEV)
> +		width = ch->cfg.dst_addr_width;
> +	else
> +		width = ch->cfg.src_addr_width;
> +
> +	if (!width) {
> +		dev_err(ch->dev, "DMA width is not configured\n");
> +		return NULL;
> +	}
> +
> +	for_each_sg(sgl, sgent, sg_len, i) {
> +		unsigned int len = sg_dma_len(sgent);
> +
> +		if (!len || len % width || len / width > PDMA_MAX_CHAN_BEATS) {
> +			dev_err(ch->dev, "invalid SG segment length %u\n", len);
> +			return NULL;
> +		}
> +
> +		if (!IS_ALIGNED(sg_dma_address(sgent), width)) {
> +			dev_err(ch->dev, "SG address not aligned to DMA width\n");
> +			return NULL;
> +		}
> +	}
> +
> +	d = ma35d1_desc_alloc(ch, sg_len);
> +	if (!d)
> +		return NULL;
> +
> +	for_each_sg(sgl, sgent, sg_len, i) {
> +		if (dir == DMA_MEM_TO_DEV) {
> +			d->sg[i].ctl = PDMA_WIDTH(width) | PDMA_DAFIX;
> +			d->sg[i].src = sg_dma_address(sgent);
> +			d->sg[i].dst = ch->cfg.dst_addr;
> +		} else {
> +			d->sg[i].ctl = PDMA_WIDTH(width) | PDMA_SAFIX;
> +			d->sg[i].src = ch->cfg.src_addr;
> +			d->sg[i].dst = sg_dma_address(sgent);
> +		}
> +		d->sg[i].ctl |= PDMA_TXCNT(sg_dma_len(sgent) / width) | PDMA_TBINTDIS |
> +				PDMA_TXTYPE | PDMA_OP_SCATTER;
> +		d->sg[i].next = d->dma_addr + PDMA_CH_OFFSET(i + 1);
> +	}
> +
> +	d->sg[sg_len - 1].ctl &= ~(PDMA_OP_MSK | PDMA_TBINTDIS);
> +	d->sg[sg_len - 1].ctl |= PDMA_OP_BASIC;
> +
> +	return ma35d1_desc_prep_done(ch, d, false, tx_flags);
> +}
> +
> +static struct dma_async_tx_descriptor *
> +ma35d1_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t dma_addr, size_t buf_len,
> +		       size_t period_len, enum dma_transfer_direction dir,
> +		       unsigned long flags)
> +{
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +	struct ma35d1_desc *d;
> +	int sg_len, width;
> +
> +	if (dir == DMA_MEM_TO_DEV)
> +		width = ch->cfg.dst_addr_width;
> +	else
> +		width = ch->cfg.src_addr_width;
> +
> +	if (!width) {
> +		dev_err(ch->dev, "DMA width is not configured\n");
> +		return NULL;
> +	}
> +
> +	if (!IS_ALIGNED(dma_addr, width)) {
> +		dev_err(ch->dev, "Buffer address not aligned to DMA width\n");
> +		return NULL;
> +	}
> +
> +	sg_len = buf_len / period_len;
> +	d = ma35d1_desc_alloc(ch, sg_len);
> +	if (!d)
> +		return NULL;
> +
> +	/* Split the buffer into period size chunks. */
> +	for (size_t offset = 0, i = 0; offset < buf_len; offset += period_len, i++) {
> +		if (dir == DMA_MEM_TO_DEV) {
> +			d->sg[i].ctl = PDMA_WIDTH(width) | PDMA_TXCNT(period_len / width) |
> +					PDMA_DAFIX;
> +			d->sg[i].src = dma_addr + offset;
> +			d->sg[i].dst = ch->cfg.dst_addr;
> +		} else {
> +			d->sg[i].ctl = PDMA_WIDTH(width) | PDMA_TXCNT(period_len / width) |
> +					PDMA_SAFIX;
> +			d->sg[i].src = ch->cfg.src_addr;
> +			d->sg[i].dst = dma_addr + offset;
> +		}
> +		d->sg[i].ctl |= PDMA_TXTYPE | PDMA_OP_SCATTER;
> +		d->sg[i].next = d->dma_addr + PDMA_CH_OFFSET(i + 1);
> +	}
> +	d->sg[sg_len - 1].next = d->dma_addr;
> +
> +	return ma35d1_desc_prep_done(ch, d, true, flags);
> +}
> +
> +static struct dma_chan *ma35d1_of_xlate(struct of_phandle_args *dma_spec, struct of_dma *of)
> +{
> +	struct ma35d1_pdmadev *pdmadev = of->of_dma_data;
> +	unsigned int chan_id, reqsel;
> +	struct dma_chan *chan;
> +
> +	if (dma_spec->args_count != 2)
> +		return NULL;
> +
> +	chan_id = dma_spec->args[0];
> +	reqsel = dma_spec->args[1];
> +	if (chan_id >= PDMA_MAX_CHANS || reqsel > GENMASK(7, 0))
> +		return NULL;
> +
> +	chan = dma_get_slave_channel(&pdmadev->channels[chan_id].vc.chan);
> +	if (chan)
> +		pdmadev->channels[chan_id].request = reqsel;
> +
> +	return chan;
> +}
> +
> +static void ma35d1_free_chan_resources(struct dma_chan *chan)
> +{
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +
> +	ma35d1_terminate_all(chan);
> +	ma35d1_synchronize(chan);
> +	vchan_free_chan_resources(&ch->vc);
> +	ch->request = 0;
> +	memset(&ch->cfg, 0, sizeof(ch->cfg));
> +}
> +
> +static void ma35d1_pdma_start(struct ma35d1_chan *ch)
> +{
> +	struct ma35d1_desc *d = ch->desc;
> +
> +	if (d->sg_len == 1 && !d->cyclic) {
> +		writel(d->sg[0].src, ch->base + PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_SA);
> +		writel(d->sg[0].dst, ch->base + PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_DA);
> +		writel(d->sg[0].ctl, ch->base + PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_CTL);
> +	} else {
> +		writel(d->dma_addr, ch->base + PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_NEXT);
> +		ma35d1_pdma_reg_clear(ch, PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_CTL, PDMA_OP_MSK);
> +		ma35d1_pdma_reg_set(ch, PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_CTL, PDMA_OP_SCATTER);
> +	}
> +
> +	/* Memory-to-memory has no peripheral request, so trigger it by software. */
> +	if (ch->request == 0)
> +		writel(BIT(ch->id), ch->base + PDMA_SWREQ);
> +}
> +
> +static void ma35d1_pdma_start_desc(struct dma_chan *chan)
> +{
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +	struct virt_dma_desc *vd;
> +
> +	vd = vchan_next_desc(&ch->vc);
> +	if (!vd) {
> +		ch->desc = NULL;
> +		return;
> +	}
> +
> +	list_del(&vd->node);
> +	ch->desc = to_ma35d1_pdma_desc(vd);
> +	ma35d1_pdma_setup_channel(ch);
> +	ma35d1_pdma_start(ch);
> +}
> +
> +static void ma35d1_issue_pending(struct dma_chan *chan)
> +{
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +
> +	guard(spinlock_irqsave)(&ch->pdmadev->irq_lock);
> +	guard(spinlock_irqsave)(&ch->vc.lock);
> +
> +	if (vchan_issue_pending(&ch->vc) && !ch->desc)
> +		ma35d1_pdma_start_desc(chan);
> +}
> +
> +static void ma35d1_pdma_complete(struct ma35d1_chan *ch)
> +{
> +	if (!ch->desc)
> +		return;
> +
> +	vchan_cookie_complete(&ch->desc->vd);
> +	ma35d1_pdma_start_desc(&ch->vc.chan);
> +}
> +
> +static irqreturn_t ma35d1_pdma_interrupt(int irq, void *devid)
> +{
> +	struct ma35d1_pdmadev *pdmadev = devid;
> +	unsigned long pending, done, abort;
> +	unsigned long irq_flags;
> +	int i;
> +
> +	spin_lock_irqsave(&pdmadev->irq_lock, irq_flags);
> +
> +	done = readl(pdmadev->channels[0].base + PDMA_TDSTS);
> +	abort = readl(pdmadev->channels[0].base + PDMA_ABTSTS);
> +	writel(done, pdmadev->channels[0].base + PDMA_TDSTS);
> +	writel(abort, pdmadev->channels[0].base + PDMA_ABTSTS);
> +
> +	pending = done | abort;
> +	if (!pending) {
> +		spin_unlock_irqrestore(&pdmadev->irq_lock, irq_flags);
> +		return IRQ_NONE;
> +	}
> +
> +	for_each_set_bit(i, &pending, PDMA_MAX_CHANS) {
> +		struct ma35d1_chan *ch = &pdmadev->channels[i];
> +		unsigned long flags;
> +
> +		spin_lock_irqsave(&ch->vc.lock, flags);
> +
> +		if (ch->desc) {
> +			if (test_bit(i, &abort) && ch->desc->cyclic) {
> +				spin_lock(&pdmadev->reg_lock);
> +				ma35d1_pdma_reg_clear(ch, PDMA_CHCTL, BIT(i));
> +				ma35d1_pdma_reg_clear(ch, PDMA_INTEN, BIT(i));
> +				spin_unlock(&pdmadev->reg_lock);
> +				vchan_terminate_vdesc(&ch->desc->vd);
> +				ch->desc = NULL;
> +			} else if (test_bit(i, &abort)) {
> +				ch->desc->vd.tx_result.result = DMA_TRANS_ABORTED;
> +				ma35d1_pdma_complete(ch);
> +			} else if (ch->desc->cyclic) {
> +				vchan_cyclic_callback(&ch->desc->vd);
> +			} else {
> +				ma35d1_pdma_complete(ch);
> +			}
> +		}
> +
> +		spin_unlock_irqrestore(&ch->vc.lock, flags);
> +	}
> +
> +	spin_unlock_irqrestore(&pdmadev->irq_lock, irq_flags);
> +
> +	return IRQ_HANDLED;
> +}
> +
> +static void ma35d1_pdma_shutdown(void *data)
> +{
> +	struct ma35d1_pdmadev *pdmadev = data;
> +	void __iomem *base = pdmadev->channels[0].base;
> +
> +	writel(0, base + PDMA_CHCTL);
> +	writel(0, base + PDMA_INTEN);
> +
> +	for (int i = 0; i < PDMA_MAX_CHANS; i++)
> +		tasklet_kill(&pdmadev->channels[i].vc.task);
> +}
> +
> +static int ma35d1_pdma_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct device_node *node = dev->of_node;
> +	struct ma35d1_pdmadev *pdmadev;
> +	struct reset_control *rst;
> +	void __iomem *reg_base;
> +	struct clk *pdma_clk;
> +	int ret;
> +
> +	pdma_clk = devm_clk_get_enabled(dev, NULL);
> +	if (IS_ERR(pdma_clk))
> +		return dev_err_probe(dev, PTR_ERR(pdma_clk), "Failed to get clk\n");
> +
> +	rst = devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
> +	if (IS_ERR(rst))
> +		return dev_err_probe(dev, PTR_ERR(rst), "Failed to get reset\n");
> +
> +	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32));
> +	if (ret)
> +		return ret;
> +
> +	pdmadev = devm_kzalloc_obj(dev, *pdmadev);
> +	if (!pdmadev)
> +		return -ENOMEM;
> +
> +	pdmadev->irq = platform_get_irq(pdev, 0);
> +	if (pdmadev->irq < 0)
> +		return pdmadev->irq;
> +
> +	reg_base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(reg_base))
> +		return dev_err_probe(dev, PTR_ERR(reg_base),
> +				     "Failed to map pdma global registers\n");
> +
> +	dma_cap_zero(pdmadev->ddev.cap_mask);
> +	dma_cap_set(DMA_SLAVE, pdmadev->ddev.cap_mask);
> +	dma_cap_set(DMA_PRIVATE, pdmadev->ddev.cap_mask);
> +	dma_cap_set(DMA_MEMCPY, pdmadev->ddev.cap_mask);
> +	dma_cap_set(DMA_CYCLIC, pdmadev->ddev.cap_mask);
> +
> +	pdmadev->ddev.dev = dev;
> +	pdmadev->ddev.copy_align = DMAENGINE_ALIGN_1_BYTE;
> +	pdmadev->ddev.src_addr_widths = PDMA_SLAVE_BUSWIDTHS;
> +	pdmadev->ddev.dst_addr_widths = PDMA_SLAVE_BUSWIDTHS;
> +	pdmadev->ddev.directions = BIT(DMA_MEM_TO_DEV) | BIT(DMA_DEV_TO_MEM) | BIT(DMA_MEM_TO_MEM);
> +	pdmadev->ddev.device_prep_dma_memcpy = ma35d1_prep_dma_memcpy;
> +	pdmadev->ddev.device_prep_slave_sg = ma35d1_prep_slave_sg;
> +	pdmadev->ddev.device_prep_dma_cyclic = ma35d1_prep_dma_cyclic;
> +	pdmadev->ddev.device_free_chan_resources = ma35d1_free_chan_resources;
> +	pdmadev->ddev.device_issue_pending = ma35d1_issue_pending;
> +	pdmadev->ddev.device_tx_status = dma_cookie_status;
> +	pdmadev->ddev.device_config = ma35d1_slave_config;
> +	pdmadev->ddev.device_terminate_all = ma35d1_terminate_all;
> +	pdmadev->ddev.device_synchronize = ma35d1_synchronize;
> +
> +	spin_lock_init(&pdmadev->reg_lock);
> +	spin_lock_init(&pdmadev->irq_lock);
> +	INIT_LIST_HEAD(&pdmadev->ddev.channels);
> +	for (int i = 0; i < PDMA_MAX_CHANS; i++) {
> +		struct ma35d1_chan *ch = &pdmadev->channels[i];
> +
> +		ch->dev = dev;
> +		ch->pdmadev = pdmadev;
> +		ch->id = i;
> +		ch->base = reg_base;
> +		ch->vc.desc_free = ma35d1_pdma_desc_free;
> +		vchan_init(&ch->vc, &pdmadev->ddev);
> +	}
> +
> +	pdmadev->pool = dmam_pool_create(dev_name(dev), dev, PDMA_POOL_SIZE,
> +					 sizeof(struct ma35d1_sg), 0);

You direct create pool, which one items is PDMA_POOL_SIZE(512) and lost
dma pool's beneafit.

original dma_pool use for each sizeof(struct ma35d1_sg) and auto increase
pool's size as needed. and very high efficients alloc/free.

Frank

