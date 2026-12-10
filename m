Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870485;
	b=5iUS8GUuEUrDnADDn0jJpBXSU90oa+/woxkUKC2IuzC7LmOnyEA/qcgihbm3xdpYhxlJ
	 VR4HILnuznzWsesx7iLLj2mAlKY2JkRJ2qU0VQxeCPR6DCT+v0Snq/R1H9I3dhcgnLFUg
	 8mqRoXEy1Swy0u2vI6CC0wbYsQtB24S9/HG0vf9yzyai1nip8MLc2vxAxsFs3R1Wo1ckI
	 CcA3yjsvOi+zwDoG7h2ULrzByW4spR4NbOYYRNh8dej5A7gHblY3UXOqm8eAy7W6PY7RO
	 m7AalOwDtTresxZzAeE/L7kPkhzQ9LY/jnW+klDBuoHBfjgGZCSPoByZBtC+7ZAe6KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870485;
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
	bh=0Rm7U9qOKvnJ/Ft7dOx1aYLd12IiMt2lCGjPXkMGkd4=;
	b=aZDi2TATKdXiOTAVDAIoV7fhkcwZFf7aCSpal7BjJoz0LzSquCZg7a1Q2nZykYCG78kw
	 CDbiPhkqzy81UUhwi1PhWw//xmgTqwkcy3ujjjipKSQ9JvkD0dZTg4EEI5u2esE7nrZWz
	 Yj8cFCSovcg/O8oWVFX54TstJDjPsZr5mRlj4aAY+1y6AhQrzdv0ZEBgt0cN5geWotbFA
	 z46N6oGMmlSXF5DXlBa6bXH4NeeoB6NVphKSg4o240SshYwL28vEb615GJkLJV2q5raBe
	 ILdnQGLWTSDS0p1SeT8M4deqPsH9zBTzmlO37N3g7Jt8fzlPefdHENTwNOwPH3LO3vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wLNPkKf8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.71
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012071.outbound.protection.outlook.com [52.101.66.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB659606A31A;
	Thu, 10 Dec 2026 02:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB659606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wLNPkKf8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R3GnmGiv/gqWf+XH7yLW96c/PUPD2f+FvATz9gdYLfdaQjii8qaiGyYZCihUKD1kyzT32SnFMZ6P5kqaXWgNnbBKsfZE4gFXri12X6u3+I1zYxmbsms/k8NkK6I8EwCIzXJhtKidaE2XjL0yfm+sSpjYAaNWWvZ7jT7Ynqm2u02+4hTiiU48eVKYrTLyqN8XYdTQ/PAjh7HVHuVCE6qTY4zoecMuA5EY38cp/mXglBD9CEBUACDdM/FSusH/NiFRwFiC7HAUx5Jp1Rt2JQmamacryeu38Wm0mLitppl0FkYHi2D9S6MoToshTj7uYMoWZZjPKFYiKmldCwQdx4wqaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Rm7U9qOKvnJ/Ft7dOx1aYLd12IiMt2lCGjPXkMGkd4=;
 b=c9ARYvyg6dgYwYbejlqtJ/RSh7txTXNi3xyZxqvr3F9xNI/3t7EXkkqV0BPhLgz+9HnpTx/Qp7rPp0Z0+C7J6/xV1OIMDlU7dlb70Nn+I8yjkcaXIH0XbGpajihB8MRYKDm1/LB7q1ynDrrfQ8+wHc9x+D1kTaLp80c9wwvtUr3Y0gk1owEY53oS9KfiQjqeEqM2k4GtXjtnk1mgKFHV5+ptpTrJvUR66s/MLs7cbBIX74X3MDoGeG8VDwyB8IajYArvlYAI+mIPSqjQUJ0KacKObjAjFdck74WvbyYUm1Bx6WzCdU50w4QJRof0RL50l0w1c4mh3ae9nfVdiZOgrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0Rm7U9qOKvnJ/Ft7dOx1aYLd12IiMt2lCGjPXkMGkd4=;
 b=wLNPkKf82MFCvNxw3dVhkIoLyfR34n1f6twmRT/w1pQ+uh2IDh9V+Qwtvhh9bgVsIMn07W0mqibBNNRzcIPNC+A13gdCt8lPgcuz2KKkpA3+8Se4OYiQv9IwTuxfD/1vXTBaBpoqGZVbfhLcDDt4kbXBRnN/tOhgsEulunh2JqS8ORfnqwhq7v1lmmAFARJiHj/hocggazQRRcAukuHGvmRHs79VRUY9FUCXMNAZSRzNcl/0Czolcx3p3L4OpMDePY+0Qo2Rlzy0FOtFSyxrgMIW8nbbSPlLNq3aZQQjD1zN5Zrpz/ZVsy0XcWgNj/I77O8yRS1Midl9xhHb2KtseA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMBPR04MB12336.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 02:41:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 02:41:21 +0000
Date: Wed, 9 Dec 2026 20:41:11 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Shan-Chun Hung <shanchun1218@gmail.com>
Cc: ychuang3@nuvoton.com, schung@nuvoton.com, vkoul@kernel.org,
	Frank.Li@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, kees@kernel.org, gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Message-ID: <axoRR026LGVD4lkw@SMW015318>
References: <20261210000342.1841100-1-shanchun1218@gmail.com>
 <20261210000342.1841100-3-shanchun1218@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210000342.1841100-3-shanchun1218@gmail.com>
X-ClientProxiedBy: CPH2EPF00000141.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::61c) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMBPR04MB12336:EE_
X-MS-PublicTrafficType: Email
client-request-id: fcaa21f2-e5fc-4785-a662-9bac3353ce21
request-id: 3c96fbc7-26eb-45b0-d93e-08df566712c1
X-MS-Office365-Filtering-Correlation-Id: 3c96fbc7-26eb-45b0-d93e-08df566712c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|19092799006|22082099003|18002099003|10067099003|261026135527099003|261026140227099003|261026121527099003|261021121427099003|261026130827099003|261022115727099003|261022113327099003|261022105027099003|261021133027099003|261028144727099003|261021130227099003|261021123027099003|261021135927099003|56012099006|261022075727099003|261102123227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	sS7/CfUlpDPejWmyJW0rWBHM8uk4xRIRfwRnvig3Tgqy1yFn0/Eq6CYtRfaudCviCk+UZXfdhjPw9TyF0GPSm9Xr2YepqtoXTbtGc1DHWSk9g1tvzclVKvBFDrNzwWnmk9GOkG8IwOGCXTffXxscr7PuXdfJmWlVcSqM0Nd3n/SI2B3K5Q39SD13gjz91aD9Md9UBh5NqZEaBrwgEEUOoxWgMJ8KUM7fd8qgkW5El4fXUvVcTpo+p4T3/VmyBKkVkZrfjA9QSIK58xN3kuGT4VLaFfVkp4IzqW+DyqZuXSSV8zSiTm4TvkjEpHPNyXsVx5PZ7bpb+rYuT0YoeGfFuVKstQ0+lPV16tQrqOMUFIKti7f+PlSusraHAggajjNCyOxuiYZD1CVbNntNYe+xWKwKn8nbO2jUjkVM2iDa0a6X9fIb2vVTrR51yqlbfwLK2xPkJAj0EngcFE0aTCSB9KPYu7DZlsOJEHNZn+XsFcly4EWEh2VrtPq9ZOxmAkdMWv83d0pvL2oG3hbDctMS/3qw3hb1JS1XIQAdYnpviVBcHLnf1P78efYOrQe2rxDD4XNhhshpGcFMtLYR6SiYLJVfDCZpZ2QuB5PWNj/oV2fUl5C/ubXlWavizxRvjwj9
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(19092799006)(22082099003)(18002099003)(10067099003)(261026135527099003)(261026140227099003)(261026121527099003)(261021121427099003)(261026130827099003)(261022115727099003)(261022113327099003)(261022105027099003)(261021133027099003)(261028144727099003)(261021130227099003)(261021123027099003)(261021135927099003)(56012099006)(261022075727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3DfGgO4LQQhFbGx/PUxSi4N2sL+vW5MKNlQUHTbaM+WaosStkFKc81EKNPdg?=
 =?us-ascii?Q?ROa4qKA8gGFxCdxYhqSywi4X40J9bwK2tpJHJgACBZz9FnkD9IiQt1UdmsDp?=
 =?us-ascii?Q?788WaOHwkBxS/iue/vwSSTx/c7JGMXZWJSz5WIhHj0zKHaYeOZXzfmEayZaC?=
 =?us-ascii?Q?XfISqHj0ZA+dMmI8vkSR1OyKl64BNyn6BfwuSLFV042KR7UdID5XaVWPEB/z?=
 =?us-ascii?Q?VzGNdlB+VjAKKIhgwYTZDPEnoxUkh7Yc/Vqli05sT2YQAubhQeths/1AHsCK?=
 =?us-ascii?Q?Kfksp1k3umH1/JN9zBQdWr3vAh9FsP9lQotPqfqbw1fXjrgd2KuquqHB1mrW?=
 =?us-ascii?Q?LStMrjQ4Ltqcu0J0DV3oki7+ButLmcIjOR5E2/Zjym2amLXWroynCYl+YSvf?=
 =?us-ascii?Q?BpqU1wCn3N4NJTI3A479a5AcxJdSUgKjkbIsxs1QSaOIMm6H+q6wRh/MEL0q?=
 =?us-ascii?Q?/zISzV9D5cPVHrXheMw+M1VScN5QlrUb3aofkqhNusZ2/BdwW+dT5GA5NZVk?=
 =?us-ascii?Q?1AiW+iD/tCo7zelQIqKyX4OnGvv0LoLBF1+2MQUCBkFhCVSilWT7hgVn1BSY?=
 =?us-ascii?Q?MdNuh/OD0CdbB+G2T/pHxayuc2Tg8cQt2Q9AO35lxXDw8OlFJx5/Vx1Wwvku?=
 =?us-ascii?Q?+3I60xQYjzs0kwrk0ToBfLs2602oBGEwZnaVMYEunIeP5Q3GGpBjoDVzGCd6?=
 =?us-ascii?Q?xwVy4up5kl3VM3K+2epGzIbA9jgJ427Z+sPV67DeMnZgg43RZIsqhdqlILrw?=
 =?us-ascii?Q?1Z/Arzk3RQcAvRG9jV1miqs296Jy2brH54+1FqSlFerozOBtxgglsFYDXm9W?=
 =?us-ascii?Q?6yx4+PbSRapcejbI8fCEpdQvKKCGUsJzeZI9SPQOfXRh2aO6cFLV3e3Gegnd?=
 =?us-ascii?Q?I6hX4inbJCK6rqBk+OIar6WmXoZ4Oe0icoFhsRpsm3MqxSuHIifb+TSfH5Ch?=
 =?us-ascii?Q?+BS0Bjc7vCrvgNV53Gq5/+ikDz7H2saTwKPqZiXtL8a3dhAwXRas7lLSPaPk?=
 =?us-ascii?Q?fRrMYi4tBKqqgGk6oD6VC011eOB9ATzmIre5KMt8nHXySQ/YnapluaG0O6FR?=
 =?us-ascii?Q?CNzuX/YwW7THRwc78p5zBCfK4miwRsJmt17UPmEpELhyJbZtBUweSf+XEy89?=
 =?us-ascii?Q?dt2nzN/MI79/OBDHuKHLW1p8Fz4TOpyG7OYrYf1CTuUNOnnhjwjvc5x2J1Oq?=
 =?us-ascii?Q?TWkS0g3X+ZS6bgd2IiUHl4552m1vpRhECWz5A917SYdRAQieQCoIIY0aWrLM?=
 =?us-ascii?Q?FixnSWAQPhqEQsWfcqc4K6+ylDg25ggetS1WDfdmHkT3KPtsAdn7RFgyA8ce?=
 =?us-ascii?Q?2DvbGK8O6h/HokgYfeH8VdMH+Whw7fU5otw+XZevVdSqHuy4OuVKEPfNHZFA?=
 =?us-ascii?Q?QPU/qfyfuV//izIm0f5//Z0JrggbeVKzWqfMVMOcZC3yryHV854wvSQV0TEg?=
 =?us-ascii?Q?4at+zy37ovCNkzXQMx1NuXeL3G5NXQHdXftk+5w8ArxsnI1Djjie4dKNsvnk?=
 =?us-ascii?Q?4nqwBJKuGxfl38/NWGs1mszperkVflDlAWosIF+by2ETSAb4kCnHxS3uksdI?=
 =?us-ascii?Q?+3iSkL4P2/+Vf22dmXtk1u541XGVDLMagMXz70y0eV0Glc36O7TXvxi54RNg?=
 =?us-ascii?Q?YXEEEsCixwEVxOnKG7LfCw5onwQMuHe4k2oN4EqPUTHqMC8pk2/11r6Zq1mK?=
 =?us-ascii?Q?l3ZpOIYXpNMiBgUo96bB+hptjOk0MXoKo4lxRRyvP44KKbZM5u29zb/3EHMH?=
 =?us-ascii?Q?GrFEoUjG4eYng35/xw5t9LfWd1NyYqGXjVqFjAvNmrdtFXODvVV3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c96fbc7-26eb-45b0-d93e-08df566712c1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 02:41:20.9176
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Gmb+vdICgH3pSYb2gnGOx+KE5RAKiMoKz4wjlEUQcRoc5Aa89jM49JHM8+zEVIFL0UOsf2EBEvFEN6ccAdvGnEoTL34NnYxYm0BQmUiV7NeR/DcSELW9wT5T7AV50KGJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB12336

On Thu, Dec 10, 2026 at 08:03:42AM +0800, Shan-Chun Hung wrote:
> Add a driver for the PDMA controller found in the Nuvoton MA35D1 SoC.
> It supports up to 10 channels with memory-to-memory, slave scatter-gather
> and cyclic transfers.
>
> Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
> ---
>  drivers/dma/Kconfig       |  12 +
>  drivers/dma/Makefile      |   1 +
>  drivers/dma/ma35d1-pdma.c | 685 ++++++++++++++++++++++++++++++++++++++
>  3 files changed, 698 insertions(+)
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
> index 000000000000..7a0b3ab62034
> --- /dev/null
> +++ b/drivers/dma/ma35d1-pdma.c
> @@ -0,0 +1,685 @@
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
> +/* PDMA registers */
> +#define PDMA_DSCT_CTL		0x000
> +#define PDMA_DSCT_SA		0x004
> +#define PDMA_DSCT_DA		0x008
> +#define PDMA_DSCT_NEXT		0x00c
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
> +	size_t dma_len;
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
> +	dma_free_coherent(d->ch->dev, d->dma_len, d->sg, d->dma_addr);
> +	kfree(d);
> +}
> +
> +static int ma35d1_terminate_all(struct dma_chan *chan)
> +{
> +	LIST_HEAD(head);
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +	unsigned long flags, pdmadev_flags, irq_flags;
> +
> +	spin_lock_irqsave(&ch->pdmadev->irq_lock, irq_flags);
> +	spin_lock_irqsave(&ch->vc.lock, flags);
> +
> +	spin_lock_irqsave(&ch->pdmadev->reg_lock, pdmadev_flags);
> +	ma35d1_pdma_reg_clear(ch, PDMA_CHCTL, BIT(ch->id));
> +	spin_unlock_irqrestore(&ch->pdmadev->reg_lock, pdmadev_flags);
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
> +	spin_unlock_irqrestore(&ch->vc.lock, flags);
> +	spin_unlock_irqrestore(&ch->pdmadev->irq_lock, irq_flags);
> +
> +	return 0;
> +}
> +
> +static void ma35d1_synchronize(struct dma_chan *chan)
> +{
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +
> +	vchan_synchronize(&ch->vc);
> +}
> +
> +static void ma35d1_pdma_setup_channel(struct ma35d1_chan *ch)
> +{
> +	u32 offset, reg, shift;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&ch->pdmadev->reg_lock, flags);
> +
> +	if ((readl(ch->base + PDMA_CH_OFFSET(ch->id)) & GENMASK(1, 0)) != 0) {
> +		reg = readl(ch->base + PDMA_CHCTL);
> +		writel(0, ch->base + PDMA_CH_OFFSET(ch->id));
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
> +
> +	spin_unlock_irqrestore(&ch->pdmadev->reg_lock, flags);
> +}
> +
> +static int ma35d1_slave_config(struct dma_chan *chan, struct dma_slave_config *cfg)
> +{
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +
> +	memcpy(&ch->cfg, cfg, sizeof(*cfg));
> +
> +	return 0;
> +}
> +
> +static int ma35d1_slave_width(struct ma35d1_chan *ch, enum dma_transfer_direction dir)
> +{
> +	enum dma_slave_buswidth width;
> +
> +	if (dir == DMA_MEM_TO_DEV) {
> +		width = ch->cfg.dst_addr_width;
> +	} else if (dir == DMA_DEV_TO_MEM) {
> +		width = ch->cfg.src_addr_width;
> +	} else {
> +		dev_err(ch->dev, "invalid DMA direction %d\n", dir);
> +		return -EINVAL;
> +	}
> +
> +	if (width != DMA_SLAVE_BUSWIDTH_1_BYTE && width != DMA_SLAVE_BUSWIDTH_2_BYTES &&
> +	    width != DMA_SLAVE_BUSWIDTH_4_BYTES) {
> +		dev_err(ch->dev, "invalid DMA width %d\n", width);
> +		return -EINVAL;
> +	}

this check should be in slave_config

> +
> +	return width;
> +}
> +
> +static struct ma35d1_desc *ma35d1_desc_alloc(struct ma35d1_chan *ch, u32 sg_len)
> +{
> +	struct ma35d1_desc *d;
> +
> +	d = kzalloc_obj(*d, GFP_NOWAIT);
> +	if (!d)
> +		return NULL;
> +
> +	d->sg_len = sg_len;
> +	d->dma_len = sizeof(*d->sg) * sg_len;
> +	d->sg = dma_alloc_coherent(ch->dev, d->dma_len, &d->dma_addr, GFP_NOWAIT);

Most link list HW desc use dma_pool. dma_pool is little better because it
needn't continue physcial address space.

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
> +	int i;
> +	size_t tlen, max_chunk;
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +	struct ma35d1_desc *d;
> +	u32 sg_len, width = 1;

try keep reverise Christmas tree order, check others.

> +
> +	if (ch->request != 0) {
> +		dev_err(ch->dev, "%s: channel is bound to a peripheral request\n", __func__);
> +		return NULL;
> +	}
> +
> +	if (!len) {
> +		dev_err(ch->dev, "invalid memcpy length\n");
> +		return NULL;
> +	}

Move len check to common framework to avoid each driver check it.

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
> +	for (i = 0; i < sg_len; i++) {
> +		tlen = min_t(size_t, len, max_chunk);

min() should okay now.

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
> +	int i, width;
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +	struct ma35d1_desc *d;
> +	struct scatterlist *sgent;
> +
> +	width = ma35d1_slave_width(ch, dir);
> +	if (width < 0)
> +		return NULL;
> +
> +	if (!sg_len) {
> +		dev_err(ch->dev, "SG entry length is zero\n");
> +		return NULL;
> +	}

supposed below patch merge first, skip check
https://patchwork.kernel.org/project/linux-dmaengine/list/?series=1235441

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
> +	int i, sg_len, width;
> +	size_t offset = 0;
> +	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
> +	struct ma35d1_desc *d;
> +
> +	width = ma35d1_slave_width(ch, dir);
> +	if (width < 0)
> +		return NULL;
> +
> +	if (!buf_len || !period_len || period_len / width > PDMA_MAX_CHAN_BEATS) {
> +		dev_err(ch->dev, "Invalid buffer/period length\n");
> +		return NULL;
> +	}
> +
> +	if (buf_len % period_len) {
> +		dev_err(ch->dev, "Buffer length not multiple of period length\n");
> +		return NULL;
> +	}
> +
> +	if (period_len % width) {
> +		dev_err(ch->dev, "Period length must be a multiple of DMA width\n");
> +		return NULL;
> +	}

Move these check into common frame work.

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
> +	for (offset = 0, i = 0; offset < buf_len; offset += period_len, i++) {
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
> +	struct dma_chan *chan;
> +	unsigned int chan_id, reqsel;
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
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&ch->vc.lock, flags);
> +
> +	if (vchan_issue_pending(&ch->vc) && !ch->desc)
> +		ma35d1_pdma_start_desc(chan);
> +
> +	spin_unlock_irqrestore(&ch->vc.lock, flags);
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
> +	struct ma35d1_chan *ch;
> +	unsigned long flags, irq_flags;
> +	int i;
> +
> +	spin_lock_irqsave(&pdmadev->irq_lock, irq_flags);
> +
> +	done = readl(pdmadev->channels[0].base + PDMA_TDSTS);
> +	abort = readl(pdmadev->channels[0].base + PDMA_ABTSTS);
> +	pending = done | abort;
> +	if (!pending) {
> +		spin_unlock_irqrestore(&pdmadev->irq_lock, irq_flags);
> +		return IRQ_NONE;
> +	}
> +
> +	writel(done, pdmadev->channels[0].base + PDMA_TDSTS);
> +	writel(abort, pdmadev->channels[0].base + PDMA_ABTSTS);

Move this just after readl().

> +
> +	for_each_set_bit(i, &pending, PDMA_MAX_CHANS) {
> +		ch = &pdmadev->channels[i];
> +
> +		spin_lock_irqsave(&ch->vc.lock, flags);
> +
> +		if (ch->desc) {
> +			if (test_bit(i, &abort) && ch->desc->cyclic) {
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
> +static void ma35d1_pdma_hw_disable(void *data)
> +{
> +	struct ma35d1_pdmadev *pdmadev = data;
> +	void __iomem *base = pdmadev->channels[0].base;
> +
> +	writel(0, base + PDMA_INTEN);
> +	synchronize_irq(pdmadev->irq);
> +	writel(0, base + PDMA_CHCTL);
> +	writel(0, base + PDMA_INTEN);
> +}
> +
> +static void ma35d1_pdma_tasklet_kill(void *data)
> +{
> +	struct ma35d1_pdmadev *pdmadev = data;
> +	int i;
> +
> +	for (i = 0; i < PDMA_MAX_CHANS; i++)
> +		tasklet_kill(&pdmadev->channels[i].vc.task);
> +}
> +
> +static int ma35d1_pdma_probe(struct platform_device *pdev)
> +{
> +	int i, ret;
> +	struct clk *pdma_clk;
> +	struct reset_control *rst;
> +	struct device *dev = &pdev->dev;
> +	struct device_node *node = dev->of_node;
> +	struct ma35d1_chan *ch;
> +	struct ma35d1_pdmadev *pdmadev;
> +	void __iomem *reg_base;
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
> +	pdmadev = devm_kzalloc(dev, sizeof(*pdmadev), GFP_KERNEL);

now have devm_kzalloc_obj()

Frank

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
> +	for (i = 0; i < PDMA_MAX_CHANS; i++) {
> +		ch = &pdmadev->channels[i];
> +		ch->dev = dev;
> +		ch->pdmadev = pdmadev;
> +		ch->id = i;
> +		ch->base = reg_base;
> +		ch->vc.desc_free = ma35d1_pdma_desc_free;
> +		vchan_init(&ch->vc, &pdmadev->ddev);
> +	}
> +
> +	ret = devm_add_action_or_reset(dev, ma35d1_pdma_tasklet_kill, pdmadev);
> +	if (ret)
> +		return ret;
> +
> +	ret = dmaenginem_async_device_register(&pdmadev->ddev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to register DMA device\n");
> +
> +	ret = devm_request_irq(dev, pdmadev->irq, ma35d1_pdma_interrupt, 0, pdev->name, pdmadev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to request IRQ\n");
> +
> +	ret = devm_add_action_or_reset(dev, ma35d1_pdma_hw_disable, pdmadev);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_of_dma_controller_register(dev, node, ma35d1_of_xlate, pdmadev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "of_dma_controller_register failed\n");
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id ma35d1_pdma_match[] = {
> +	{ .compatible = "nuvoton,ma35d1-pdma" },
> +	{ /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(of, ma35d1_pdma_match);
> +
> +static struct platform_driver ma35d1_pdma_driver = {
> +	.probe = ma35d1_pdma_probe,
> +	.driver = {
> +		.name = "ma35d1-pdma",
> +		.of_match_table = ma35d1_pdma_match,
> +	},
> +};
> +module_platform_driver(ma35d1_pdma_driver);
> +
> +MODULE_DESCRIPTION("PDMA controller driver for Nuvoton MA35D1");
> +MODULE_AUTHOR("Shan-Chun Hung <shanchun1218@gmail.com>");
> +MODULE_LICENSE("GPL");
> --
> 2.25.1
>
