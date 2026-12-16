Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797448227;
	b=CANkikYW2XkbnsdiH1tseCKyPaoE6aVx/uJehQvE/eWgGAXe/oVYuc2ZeAmnZFnR077x
	 b4Uhl5hppsIsygC5UT6iVA0q0VRMXy5kEpoevTCsDRfqjod6JxZw1EKNHZJV8HD0i3HRo
	 qZvNYQx0LMzeNJjc0hdD4/STIsflBpnfJztgepSHB+FuifQCjXb5NIYCgcpVz0X/BXgil
	 w9vHVWAZOnNmKPpMu0vR0TRuDJ7llmneLlBCH+ZpIdR1Qg2TSVMnLiFHpvHknT2cNBLCf
	 r6tcBUTESRZZNRwDtuWp5ztB/Rws6AGLKMhX523oeu/HHYxih/+GygCNCeWQbTqH9uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448227;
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
	bh=k46Hl6K8Pe96gIva0uF1epZg55BX8N6PzurUR5L0QS8=;
	b=kkEnJkgqZ3YL5Mi684YtYgvb1I8a7io/iVvCNXmj4UqREVlmLK57n149N0egWhk82UIL
	 NBmygu/DjW/zT/cQOn9I+2xgw9N+0dIffVj0PZMBJ501oSYnOq/2Oxura6nvkNQi8Vc8x
	 5MosfR15U/yT1aXH0GXU6nSIueodo8gjRdODZhSrZhZARH8r89nzhcrPjz4LeS7RgY1K7
	 Mw+ReEj0ZUIUibFaOSbulyMOrJNXGQSPRHF9kXzywyzaj/g0ih8vaXN6/o5TBhlxgrngj
	 jDyq+lACOz2AWBJbpeiUmk4hkL/GfHlYJ53qlnIxWnZOSjWyaGy0etOYTATOuL8kj2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xB9JBdxS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.52
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011052.outbound.protection.outlook.com [52.101.70.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A75606A31D;
	Wed, 16 Dec 2026 19:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xB9JBdxS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bv9hbX+v9JEY4LWmKvmNOS06++8976gZFmnIllcVeSIsss5rgxXSCr8Wsm3Z1AjgPhJhiWuQz6z63YVMjz/CgUOMI6AjaquRIs7rOAP4rj0sLxJz8UiLpwkNmBoaTpxyXzAam/pqVD+mMFy/61xm+GT9fVwfN81zm1kqBkiSmUIhCTLxnpYA/3RUWqTTwQcC7hswf4jTbwOimbXXvNOniOElWaqqDEm9Rc/KFZQJAG6nXPuiNPgVYHhvanWp3qv4GPhJbAjTRKqWm2Lb9nEf37HGD+Y6vPi8PCaoML22Ir+/1gG3peIuh9gyNiwIIoT9l0SoIuFtChYm72+TiLNhmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k46Hl6K8Pe96gIva0uF1epZg55BX8N6PzurUR5L0QS8=;
 b=N1DBoR9N3rhz5/0lVPKd0zicpM63I1cnF/xS0jB6p5SwYMVr7qgfoNngK+CqUt8GyyGe1Jj7N4TgsZTR0GXCPOPMqdM82CDjgsnKXVk+TLOQfy2c1Lnh45PKiGiw+y5nVj0Nyf8wmtaFN14Gzk3lz8Bs8MgZlgU1aCKVAq+5vL6I4cuTtQhF1o9/F19Tps3PDujYB+MG31iWpiMxhKmsEo1xyqyqMeZEAGGEK7TXU1uiBanwRW/+VBzy2nu4a/FvjtMChj/D+2UefQ3rF+9Yt0ud9Mmx/06bEjv/2+OkQvneOLNJTQLUwvBx7gEdtu+pki6rrqvrmtHW8wXfJQX6lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k46Hl6K8Pe96gIva0uF1epZg55BX8N6PzurUR5L0QS8=;
 b=xB9JBdxSN2cYK7QElrCqofM8TGdQBiQLVImbSV2idVAxmF8OWEomtvk2d1G34y7NHSpngzInwGhrPXsxC1oPlr4aNmCNpQ49IqeJbIidKYpP4PCuSnU0T7R7Q2P0NeT4su2VtlTnswKCFYwEchx8HeikS0+MGaLWzB0Yg4E4k9TNyjGpfsTQjBAprq0bSiy/oWcYJqEaVC3UckABp3oc81KvTs3PW3ny4yqISZxn0+PPfNtxStnj3vAGrFl7eVydo05kt5sfe5XRAb2vYxPBdvqSBlLGWv429g8e4/eL3ZVwms9LxC43sF8sb2zyAf0Z5qdyBHn8AMZIe7koQBeb3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB8PR04MB7180.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 19:10:24 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 19:10:21 +0000
Date: Wed, 16 Dec 2026 13:10:12 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Shan-Chun Hung <shanchun1218@gmail.com>
Cc: ychuang3@nuvoton.com, schung@nuvoton.com, vkoul@kernel.org,
	Frank.Li@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, kees@kernel.org, gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org, Markus.Elfring@web.de
Subject: Re: [PATCH v6 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Message-ID: <ayLiFHc0DGP3YL19@SMW015318>
References: <20261216065049.2006988-1-shanchun1218@gmail.com>
 <20261216065049.2006988-3-shanchun1218@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216065049.2006988-3-shanchun1218@gmail.com>
X-ClientProxiedBy: SJ0PR13CA0100.namprd13.prod.outlook.com
 (2603:10b6:a03:2c5::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB8PR04MB7180:EE_
X-MS-PublicTrafficType: Email
client-request-id: 53e83f0d-c5d0-49db-8967-2276266cd686
request-id: 53855ddf-e8e7-4233-8ec1-08df5ba83b28
X-MS-Office365-Filtering-Correlation-Id: 53855ddf-e8e7-4233-8ec1-08df5ba83b28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|23010399003|366016|376014|7416014|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|261021135927099003|261028144727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	aQ/YHzxx1uBkFD4M+DqFwNaR3Lu8v04EVv6JTSh6fi6SUbqQTNYfUq1v2ZpwozDd3oDz2hI1PW0qWiA4dxy2ojlYHC/71Bx69fZBAhhgZXmKGzKYozjXeItJ2aVZYXbjSqG+NhRd4QkW5qz2HKszAkRy1J1NnoeBbQ3kQDiSvVpLj7ZuQnzFryHf2ggqWJlEUzmbApIrw9Us75hcFi5GlygM8Iw93Xb1pn5pgOw9OJfYlqyzGwFK52mHpZUe2KNjeMVaWlhXG/eZbQiLe23IbrcAR46Hy5iSV/0IFrvTJHA8dJWOmMW35v5esVVUYM8fiu0SuFiUdf9EB61z+MWVeAwd20xZAmmugWvgg5Vrt79NR9ZWG+bnFYEd3rHaQlYByQwf+miS2gOsmxqlIK0SWSCH5lj1MggfdTakPqBxCTUsRobQPrqRguLVSrCfktrHYD8GxJww//kufJjf+MRyoWBpw0yUMxHCVYAHTX9dMSJ5pIRk4hN6oUY/qvdaF7v0pGixGL+uE5pKiy60ElVOiANDaAvWRy167m8KT0yAtCzsqZxn4Auscx4Mwc+8bpxqzFyOFPE3DnqgfK1WEHsl2TYDbMEVsGj6CNEHLFCgyo70foSWQ3wfQaFxVNmOuHsnHdUXB/0EPa3f8tEJA6fwqOSZqKqFTvGbccEMoe7TIuY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(366016)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261021135927099003)(261028144727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?O/34qd2h2xzyeYoVleuECJJEZeMbt1cKiZbNBnMqYTwh7s3V/hSGJsXnIyUY?=
 =?us-ascii?Q?bjvBcLKH5L/cawplL/c4fxyL6wdm+NROg4/HLMDthpAQAfTnX+edzBwfo7KS?=
 =?us-ascii?Q?1UxLAcN5Y+G+JdqC8EH7Qd08D3tKUFldVVzTVmmMG3VQifgVMId8Sl4LDUcT?=
 =?us-ascii?Q?Hc8j4xk6ZzMljAr2sZpp35xLvxXlzhHfdc76Xyoj+IJuXhe+MEox59HTHfWB?=
 =?us-ascii?Q?Y8XhxwmbDqEcxDu3U8s9bnr2PoUh1mAh51R8Kp/X1SZ8gES6i50a0//SkOtU?=
 =?us-ascii?Q?TXrlnm+Ev75u4Wgbj1UnkJYDIZdr6vTG47rBc8cfO5dS2AK+8X50zUmYYOeW?=
 =?us-ascii?Q?esVE/P/fYetst+meJHIvMvL81DlGt0R5cDwU0czyCTeJuIhFn61zsZzM0C2S?=
 =?us-ascii?Q?dsvdZfGVNa2GlNhGahmUzmWBb5Q5b8Uan7BD6RN2RZC1avAQ7DYgQVmbHYSL?=
 =?us-ascii?Q?SpOyNcf8f8G10Csv7iMVSfJDAvPSfFtn/ukk4OInoe7cwBC4yfD4G4ehMtHR?=
 =?us-ascii?Q?cq/5LcWyB160pM4xlN/b1WV2nzsshKkkDUbuBJx+7ICl/Vuzwan5hf4KHk9b?=
 =?us-ascii?Q?A7N4AgIjyYIX93cBm1eHbylI4qziMhAkmQFtp37Y5wPmIS5GtGfhQ+E7G3DL?=
 =?us-ascii?Q?YsbCB45+XrdS0mWNEeIRGzfVjjwhBXGleMDawBnA0/CK4YxWjmz6FI5TIB0M?=
 =?us-ascii?Q?c0NBNm4eXzhIV5rx8Zz0m9evtF7DqflbVPeqA7zZO+Cjz6w6OEFA6Xy7B25L?=
 =?us-ascii?Q?qTHTAq2unoBFCETlTb5UtOvTwX0FAPAsCx9C/C4fteDIcBcNrGhUUHFmj4Hu?=
 =?us-ascii?Q?2OOM/vJKfnzM8bUNDQDafKCmm9P3uNV1Qw3NVSSgpXMzacAGVPuOOC+vaGo1?=
 =?us-ascii?Q?NRjjtQiXqmkoBKmph1q/OXek8zWgV1Df6EW3XztWzl7csPINld6OcXQ7afEy?=
 =?us-ascii?Q?Q0/I0ZskHCVku+4qtFhbC5Hx12+U1p1+CGUwzaRb6yzONXPlcxhxMVHIOdBW?=
 =?us-ascii?Q?hOAXG9oPmK9GIkE2ApBCDaL/VPvMUwoywaFLeWPT/q61K7Ebx51YULXx1Lvd?=
 =?us-ascii?Q?E9hCKXqxfd1qw0Bvw+s/yISPuqzovrIRZB3mD8Yhybj51y+0yA2XAbIxCpcV?=
 =?us-ascii?Q?0L82ztA7rJlMFEa+UrY35EEUaUhFul9NGrmRisH5rS0ZT5WgnSd+cWnre+sE?=
 =?us-ascii?Q?+M56gnWqsQOtEIBJt3fZ7O8PWAxnq1hlfJ2MsGXhQv2u494/426LorFyTcXo?=
 =?us-ascii?Q?6PzZb+z5xrhG/bfEi7sQdW2jKU6oMQOHnrVPlgAFAodKJzedgoUsEMbUTctz?=
 =?us-ascii?Q?J8f22QQU8oMnRJog4AovSE2UHzRmtTIQsxf9Kjvj1DG1xMGurf6zAGTn+Bhd?=
 =?us-ascii?Q?Syxv138Jhj2GMpancaDttOtnmcNN9bQI33KLZSEdrlqc/uAJh8246EuT62zL?=
 =?us-ascii?Q?zKqmvOOU8z50hibPCX+jztOO5OGsN/iKS4uFN0/BU4uwhDhwy2vundWgd4Ob?=
 =?us-ascii?Q?vszXJ64o/IquAKWzX4OOZctWasZcCeOstLGPXaDIIvCVIZ8CGripNd5iWqRi?=
 =?us-ascii?Q?fOjSH5ME06G/ev6zUO+Z0cIpTIZOVB6KupWPqmUETwdsPW/yO5vO5gWjdfbQ?=
 =?us-ascii?Q?PI+H7gSCqyZ0utIOHskEb+wieqdOPirSZFdQMFQeP5Me/QH3bxsbV85tELIA?=
 =?us-ascii?Q?b0XQWfWGuaOLRFML7a7cnaYmQDKgM4Xhgz78ZpBy4jemFX3iG+BDbPfk0HyZ?=
 =?us-ascii?Q?YikeHDf0ItcrpZpI6MLV0ZcJn5UAzRjQmuI8q55y4x6QMqyvYgIi?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53855ddf-e8e7-4233-8ec1-08df5ba83b28
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:10:21.7234
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aIEGzXwRhRpys0XLnER/O7hoPKplZ5GL4gbiX5+aV1FZ7cbmVtHu5rT9Kh4vEcFVa9yI1j/4JwQzuBFjWNcvrGQhwZNB3MUPnTjwn7M4s4XMyjBD9TmF7Ac00oiGP1v8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7180

On Wed, Dec 16, 2026 at 02:50:49PM +0800, Shan-Chun Hung wrote:
> Add a driver for the PDMA controller found in the Nuvoton MA35D1 SoC.
> It supports up to 10 channels with memory-to-memory, slave scatter-gather
> and cyclic transfers.
>
> Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
> ---
...
> +
> +static void ma35d1_pdma_start(struct ma35d1_chan *ch)
> +{
> +	struct ma35d1_desc *d = ch->desc;
> +
> +	if (d->sg_len == 1 && !d->cyclic) {
> +		writel(d->sg[0].hw->src, ch->base + PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_SA);
> +		writel(d->sg[0].hw->dst, ch->base + PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_DA);
> +		writel(d->sg[0].hw->ctl, ch->base + PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_CTL);
> +	} else {
> +		writel(d->sg[0].dma, ch->base + PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_NEXT);
> +		ma35d1_pdma_reg_clear(ch, PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_CTL, PDMA_OP_MSK);
> +		ma35d1_pdma_reg_set(ch, PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_CTL, PDMA_OP_SCATTER);

Nice job. Look better.

Suppose you should use this branch all case?

Frank

