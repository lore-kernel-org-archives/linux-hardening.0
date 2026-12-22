Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.118
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797943769;
	b=CJ8KtfPb8PZUxsCNQtJJMmijJ5f0FX5lWOBHMcwj9CZSjn9xc0KHdRhiOL+PR48BKIft
	 GZolT5wSEdn/anGCNDIg39djozvl09S/L6daoKsYuUNkPP1QvkbI5eAc9CvmxC5NgtThw
	 eZv9TGzFvOHdj0UTR1tDCZakTfNKxeLk9WJhAfSMvMCVIFxyldBS0RMAPUAKyyUratLxv
	 vO6k4opOJgw+h+qYV4QZp0bw0376hH315DCKC4nTGRCrB+QQ8/gIGf84Dv8Z++Apkr/yw
	 uD4sDXt+lYEGO7x18bxy4FbwYYMRTJXwUAvu3IoJYQOJs0IqPHulUKE4+sAmRS2cYtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943769;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=W2Qy2+P9KnVpHHEMAstOYDUdTI8dp4qGTY5lCGT//Zo=;
	b=28HkRJEiLff9PfgxsnynAM+pQyiFt8MwUhpqjNXcE/METhe5sEeCXP0GFpe/gfofOLNC
	 3cJkBraqWMZiL5fOSmJW0N1kLjhaVmOt5eQC+v2nW3+NP9VeXhzQR36XktqX5nYLNIjcC
	 21TgUr5F8QW9myjRJHrQhW5d2JXJycW8x19Jk+2iyXKbvs/RQ5MS1yBcln+Ozsh4M0ea1
	 knX7HtzYA2b5wjt464T7qTrlndiJI9Dh5c6HIiJKkQi02BfoXc1M68PQNLPQrKOWl9SzE
	 d7TpSjeAGx2GPQcKarcpvRxemW6ONDZAo6K5eTgWdYVsRqbABtzRvd5rlAgzIRmiYZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kuleuven.be;
	spf=pass smtp.mailfrom=kuleuven.be;
	dkim=pass header.d=kuleuven.be header.i=@kuleuven.be header.a=rsa-sha256 header.s=selector1 header.b=rhfPVPIF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.118
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023118.outbound.protection.outlook.com [40.107.162.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14465606A31A
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 12:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14465606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kuleuven.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kuleuven.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kuleuven.be header.i=@kuleuven.be header.a=rsa-sha256 header.s=selector1 header.b=rhfPVPIF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bX2ZL1HUJD8tafJXkk6HJ+qg16stJb41zeZ0YWT+ZvgzKeOF/y/mOKdmXDrUHe7QM1i6gz1fWFi3dLRbRv2OXe4vpVeaQieg9FDL5FlVsJ0DD4PQz/ZpykZobR4uODDLKgTB+mBE/eXigoMtvt7bv5cg6r2HBQU5cA46T58I1MiVDlKAJUHmFniJIUCGa8p57LSjK1IWgKD+WYj7INDPhr94VDnZ3Qo8CS9oRFSQd/eBQSQEZ+L4nhrrHDbH2ajVAtBmuLVmKUu6URXpgMO1Xv99E5ch01N2plDuBJ1KUlKBNoL2q08+1aMgwhtfnGzlY0Tda0JISnBFQA6rr/v5vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W2Qy2+P9KnVpHHEMAstOYDUdTI8dp4qGTY5lCGT//Zo=;
 b=glPtjNDB/2tG0dNUGot8NvmZGLk9CbrJCuiM7mOlmf7G/LlfBqDMaRF66X9Y3SHVwq75xh4NDHdvdSOGQHF9Au4sFPojM2SbDEm5SoBax64k63+P+Xe7sHfLhdvj8yV5A+7AWRqB+KhunHBxtiaesWsjz9f9oeBcO9S3OchhrLOt6VbVJ2iCprws3qQamgbgkHBzGdbyBvXUvqylrC+5z7ZTtOltS/HOP6af0n8xkoNbeM22hdgGrOjpKb3Qy2x/CE38qmu9riaB6FsPkJhm42DeekuRIp4xpHNucsGaJBsqphbJ9y5+UI7Dx6Fpu8aGPGCfSvScZmBzjb8j1fQuBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=kuleuven.be; dmarc=pass action=none header.from=kuleuven.be;
 dkim=pass header.d=kuleuven.be; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuleuven.be;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W2Qy2+P9KnVpHHEMAstOYDUdTI8dp4qGTY5lCGT//Zo=;
 b=rhfPVPIFYkqU07pldXrtGLYzdmim/duxfYhFqotBxflmDnv0+xMrMY6kdwHxo+/Z4Xee7xLHXQ/WM47FCTNznu1k3KnH1JL927LJCOvoaHntROTqPD4wVp3jvRxt+0lex254O5t3hH+wJwwAXIe46uvFZaAcObytqdMqjHIuPzM=
Received: from MI9PR08MB234246.eurprd08.prod.outlook.com (2603:10a6:290:d2::8)
 by PAWPR08MB8984.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 12:49:24 +0000
Received: from MI9PR08MB234246.eurprd08.prod.outlook.com
 ([fe80::faa5:ecc:1833:b694]) by MI9PR08MB234246.eurprd08.prod.outlook.com
 ([fe80::faa5:ecc:1833:b694%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:49:24 +0000
From: Nimantha Kariyakarawana <nimantha.kariyakarawana@kuleuven.be>
To: "kees@kernel.org" <kees@kernel.org>
CC: "linux-hardening@vger.kernel.org" <linux-hardening@vger.kernel.org>
Subject: Re: gcc-plugins: latent_entropy: marked functions lose their
 instrumentation when inlined
Thread-Topic: gcc-plugins: latent_entropy: marked functions lose their
 instrumentation when inlined
Thread-Index: AQHdW0OFRG0KkbVv4kKtLx/5KfwQLbdpbhsh
Date: Tue, 22 Dec 2026 12:49:24 +0000
Message-ID:
 <MI9PR08MB2342460C8422124715FB2FE131F358A@MI9PR08MB234246.eurprd08.prod.outlook.com>
References:
 <BR0PR08MB693770793CB8873BACD4C80533F39E2@BR0PR08MB693770.eurprd08.prod.outlook.com>
In-Reply-To:
 <BR0PR08MB693770793CB8873BACD4C80533F39E2@BR0PR08MB693770.eurprd08.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kuleuven.be;
x-ms-traffictypediagnostic: MI9PR08MB234246:EE_|PAWPR08MB8984:EE_
x-ms-publictraffictype: Email
client-request-id: a9580466-b4e1-49b9-9494-02d8e2e45171
request-id: 845d1ee1-d678-4490-346c-08df602a01ba
x-ms-office365-filtering-correlation-id: 845d1ee1-d678-4490-346c-08df602a01ba
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|376014|786006|1800799024|23010399003|366016|56012099006|5023799004|11063799006|3023799007|6133799003|38070700021|22082099003|18002099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261022075727099003|261009223027099003|261009221227099003|261022105027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 qRyIY3tKXDrLSCgCWc0zRG4wrsKweNf0+s6WgmaKPj3R+SA1uW8zfBu2YpPzjPEq+Lc3KsRKGLPqYy1XIpXI6a0zEf2er3huJC3T0J32AVgfql7p8swrZ/RSkJ6Flhso50Oh32MawqAxAhJodAEYIr9wjbb/qtbK8F7iZyiBMgo9FNlvHLC8ZqUo0k3PuTLEY3Gd+2W+8OOBQqq+fhRo5SOAM5XmvzDs9VTQex3MTkXvg0Kn6F++C7L18CxSWOgr9vmgiyQklQVY9N3M0PtrVW6gv60aUaT3Ay9sN4waIsXrhIJdPLatvh/K00S3qkxhqUwzfqKQ6E1Rf5DJ6962iNjcnuIvRpekQ2IyWqxYHe1eFkilSbNbC6yA1ujMsAY5D8Z9oE+Jv5RzvfNUSeNMzhCN++DEkLrNygB9foGReuHAWNtPicR73rk9dvn14z8JgL56yxGxyLVrDa6EIXHiY6byGQ3zykT8gDJCFEbUWewQC8aoYuaRUWPo6R8Xw5EkkhzVUKVkF25WMKCvXlfaJgF0lW/nddJSa3UHhq7VzSE91GME563wVc4tw8MpynjDdWTu5gAc+2lITRwn117PP33IHSHlaFG70R7Of7mqbMR1VzhtZvVuTMZRdKp2pTtjl14jQFttEC3ADdcCxJd+W+wXxL+cA42wq5VrTPTw+iHVryrtOvJ1r1tKH4wU2Bsz8iGA/XFmesOwWJzAAR3oLpc88nphcJ01iGO0xswG6Vc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(786006)(1800799024)(23010399003)(366016)(56012099006)(5023799004)(11063799006)(3023799007)(6133799003)(38070700021)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022075727099003)(261009223027099003)(261009221227099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RmhhVWdNQXIwbXdFZDQvTHd2eUxUbXptUlMxMGFWRUtET2RBWXNMMk93anZV?=
 =?utf-8?B?TTF1c1VGZktFRmxqREJWczh4RktPVE11Q0xZVnBpZkJqMzVaSU1BQlBiaEcr?=
 =?utf-8?B?UGpSZmhEcjdrSk10VTZKbDhjbCt6TUFFeFAyUDRQTVV5MVo1c3Bxc25xN1lz?=
 =?utf-8?B?WDBxUUlKR0I0YTZUd3hscWJPemk3UDhtckcvQVUxVzByQ3lMK2RlU28zQnJ2?=
 =?utf-8?B?eWJiNVpSU2llUjQvYzI4bDJHRDdVRlFmRzFzSVc2TlM5aWhudTExNWppc3Jq?=
 =?utf-8?B?NkRiWForSmhiZGNVV0NZWkdtSXlISC9TajRaRTBsN3NJWTBSc3RyeHV5RHlS?=
 =?utf-8?B?Y2pwdkFiV09YMzkrY21tK3pMTVJSL2ovWXZGZ3FMWXVNQUM1SWk1aGd3VDl0?=
 =?utf-8?B?ajVCVUk4R2hubnZUM1RFTFZCb0d2V0p4RnlGTzFLR1lJOEV5ZlgvS0RsNTdz?=
 =?utf-8?B?dzdvenRQUFRCRGdvK1RuSHk1TWlVWFN4dGhDYmc4WVhXNzNoOTVpRnJxSTNa?=
 =?utf-8?B?VVpYb09hSHdFWDdZSXZaRVpnSS90Ui9MY1QwSzR6UHo4L1FqZE81RFhzcC9C?=
 =?utf-8?B?TldRWHZ1YjFaNEN3YzdFN0N1NkJMOExsUHFEd2hRQ0VpRk82cXRFeEd3OTVn?=
 =?utf-8?B?bjlIemhQNERzaU5JSklzbFJMWHo2NDVoRkx5NjIxcW5tV1h1V1ZpSW5UaHJQ?=
 =?utf-8?B?VDVxLzRwem1UZ0I0WmN1aklOc3FHTFNpOXJIQi9wNVU4VmE5cFRaaktqQWh0?=
 =?utf-8?B?dnRqQ1VRUWsyOVBMaCtPQnZHMUlyd3BPSHdJMEliNjBPbFQvWi9DcnZHRU9v?=
 =?utf-8?B?OWRHSXdHZlRBQ3FhRXl1MmthVERlNmUvSW5pSFYycklzUGZ5T3kvQlc1T1Vx?=
 =?utf-8?B?NnpUNXphektMN1FsRnJ5dlNEMDVzNDBhdEdHQnBtUFFyL051YnVCZXB6REFx?=
 =?utf-8?B?YTMrYUdvRTJLaWEva0xUNXo1TkcrWWFGN0lPZkM5Vm5FYnh1a3RRa0N4M2x4?=
 =?utf-8?B?aGlCVnkzV2NSbW5nOWFwZXlUbXk2dnhiZTMrUjQ4bXEwbXY1bDZJVms2djM5?=
 =?utf-8?B?YkJpUkRCMS9TNWU5aXZkckZUakJXZXRPYXpubGVhRFZmMWt2UnFsVVBMSGdw?=
 =?utf-8?B?K25ZMThPTWhvOERKcmR0ejRRZXhiSURHNFVPdzFSc1pMdEM3WitDbHErRFo4?=
 =?utf-8?B?T0RxT2tESUlsa0xKYWE2bTVRMXZIUHJSRnRIKzdSemFuekVYK3cycW4vY0N2?=
 =?utf-8?B?NHd0cHJXVXd3QnhKZlNuallBKzgzUnE2Sldka0doZjExTm40T1VrSzkyc01J?=
 =?utf-8?B?aWdudUEyaDI2bE5sZEN4eXBpd01JNFU1QXh0ZHVYMnJaRFBMNnh1OE5zSTlI?=
 =?utf-8?B?ZGpxSlR5dEttWlAwdVFJNlVYVzBVWmg2dmRZQldkbEc3QnFpbzFhYnBxblVH?=
 =?utf-8?B?cVBMb3Y5OXFBRGJ3Vzc5YUxjb0IvSjJmOEFUeU1mVG1GT1BZZ3ZSYm9Wd2Yz?=
 =?utf-8?B?TVVHRnc1dUs3THV1K1gzYmFXcFhBc01KZDhRTEJKNE9SLzg3UlFtcXJ4anZw?=
 =?utf-8?B?Z0ExcEJ0QTVmelM0cWJwRlRML0cxRy9NbmZIMVhINThrR0tjcVh6OTlJQm9y?=
 =?utf-8?B?UTc2dHZRUjhBdEhkV1NwUUdGS0lwcjEvNms2eWFaN1ZmdUhKSzZHZWtkQUlh?=
 =?utf-8?B?RTZuWkxxU3E0alFuQmM2Y2puNmR1ckVoMjRBUXh6RTV6ZGRLSzZCdVpsTVAz?=
 =?utf-8?B?bXJTMHp0aExGSmE2anQ3L3diOGhmOTRuYzgzUkZQVkQ5N1RLNjFVYi8wSnhU?=
 =?utf-8?B?bUdmNHA4QzNMcEEzTTB3aVpXNmxEbDZQRkcwSElDSzFIQlNZNnNCdDFvUGZz?=
 =?utf-8?B?bi9OSDJLMGFIQ0FMTyt2Q2VIL2hvekZtaUNTZkY5cHpuRllvZG1GczFnUno4?=
 =?utf-8?B?NDUxd0FNV05zOUlzVTIrT2NIb1ZPUjZJaERPWXFuVVcrR0JVWFBSRTcxT0RK?=
 =?utf-8?B?K28yQ0NJemxwbytXdkEra29YcGFUQlZkaEY5bk1pYWZTb2swdlovT0ZrSXVm?=
 =?utf-8?B?Nnl3MjVGaE9nQ0dtb1ZrV3VRbytjdC95dzFRVk5ybU5uSHJoYU1TWkNvN0h1?=
 =?utf-8?B?VFRtWTRHRGo4UkpRYWNvWlhKSDRVNVphV2RCU3R2U3FMVDZVSk9RTUJBRE15?=
 =?utf-8?B?eDlnMXNQMXQ1V1pWbVZiMHNPS1ovNW9RMHVpQVVLbmYrb1JEZjNibUYwemor?=
 =?utf-8?B?clFVYjlZOE5oZG1wczdIR1B2RjBOa3d3Zm5pRzZoMFlFL0lsQ0pWTkFNQzY1?=
 =?utf-8?B?VkR5Q2NQTEx1dmdRVVVxdHZ2WlczL25FYWVtWFRXM3c0eUowK0VEK3N2V1Qx?=
 =?utf-8?Q?ImgaawbSddSD48P6kT9w08Ha+ei0FFR0V8ErepqGJcxgN?=
x-ms-exchange-antispam-messagedata-1: uXyWcVsuWFAt9Scus/Ur2e4CWYRfdBx0k+Y=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: kuleuven.be
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MI9PR08MB234246.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 845d1ee1-d678-4490-346c-08df602a01ba
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:49:24.3361
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3973589b-9e40-4eb5-800e-b0b6383d1621
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QNFZ+DuiZ+TlBSOF46yeBTsvOIe64DuyHisQBplzprM/X82/u5M8vQ6OLxkYWuvF5jpJhSFHcwOr1PTXyW9owNYfhyGLEkdEK4nWFFuMDaqN+bxaQz+3R6RhQgYvp3E4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR08MB8984

SGkgS2VlcywKClRoYW5rcyBhZ2FpbiBmb3IgdGFraW5nIHRoZSBzZXZlcmFsLWV4aXRzIGZpeC4K
CkEgZ2VudGxlIHBpbmcgb24gbXkgcXVlc3Rpb24gYmVsb3cgZnJvbSBPY3RvYmVyLCBhYm91dCB0
aGUgc2FtZSBwbHVnaW46CmEgZnVuY3Rpb24gbWFya2VkIGxhdGVudF9lbnRyb3B5IGxvc2VzIGl0
cyBpbnN0cnVtZW50YXRpb24gd2hlbiBHQ0MKaW5saW5lcyBpdCBpbnRvIGEgY2FsbGVyIHRoYXQg
aXMgbm90IG1hcmtlZC4gSW4gbXkgdGVzdHMgdGhpcyBoYXBwZW5zCmluIDE0IG9mIDE1IG9wdGlt
aXNhdGlvbiBjb25maWd1cmF0aW9ucywgYmVjYXVzZSB0aGUgZ2F0ZSBjaGVja3Mgb25seQp0aGUg
ZnVuY3Rpb24gYmVpbmcgY29tcGlsZWQgYW5kIHRoZSBwYXNzIHJ1bnMgYWZ0ZXIgaW5saW5pbmcu
IFNldHRpbmcKREVDTF9VTklOTElOQUJMRSBpbiBoYW5kbGVfbGF0ZW50X2VudHJvcHlfYXR0cmli
dXRlKCkga2VlcHMgaXQgaW4gYWxsIDE1LgpUaGUgc2V2ZXJhbC1leGl0cyBmaXggZG9lcyBub3Qg
dG91Y2ggdGhlIGdhdGUgb3IgdGhlIGF0dHJpYnV0ZSBoYW5kbGVyLApzbyB0aGlzIHN0aWxsIGFw
cGxpZXMgb24gdG9wIG9mIGl0LgoKSXMgdGhpcyBiZWhhdmlvdXIgaW50ZW5kZWQ/IElmIG5vdCwg
SSBhbSBoYXBweSB0byBzZW5kIHRoZSB0d28tbGluZQpwYXRjaCwgd2l0aCB0aGUgcmVwcm9kdWNl
ci4KCkJlc3QgcmVnYXJkcywKTmltYW50aGEKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpGcm9tOiBOaW1hbnRoYSBLYXJpeWFrYXJhd2FuYQpTZW50OiBUdWVzZGF5LCBP
Y3RvYmVyIDEzLCAyMDI2IDg6NTAgUE0KVG86IGtlZXNAa2VybmVsLm9yZyA8a2Vlc0BrZXJuZWwu
b3JnPgpDYzogbGludXgtaGFyZGVuaW5nQHZnZXIua2VybmVsLm9yZyA8bGludXgtaGFyZGVuaW5n
QHZnZXIua2VybmVsLm9yZz4KU3ViamVjdDogZ2NjLXBsdWdpbnM6IGxhdGVudF9lbnRyb3B5OiBt
YXJrZWQgZnVuY3Rpb25zIGxvc2UgdGhlaXIgaW5zdHJ1bWVudGF0aW9uIHdoZW4gaW5saW5lZArC
oApIZWxsbywKCndoaWxlIHRlc3RpbmcgdGhlIEdDQyBwbHVnaW5zIGluIHNjcmlwdHMvZ2NjLXBs
dWdpbnMvIHdpdGggZGlmZmVyZW50aWFsCmNvbXBpbGF0aW9uLCBJIGZvdW5kIHRoYXQgYSBmdW5j
dGlvbiBtYXJrZWQgbGF0ZW50X2VudHJvcHkgbG9zZXMgaXRzCmluc3RydW1lbnRhdGlvbiB3aGVu
IHRoZSBjb21waWxlciBpbmxpbmVzIGl0IGludG8gYSBjYWxsZXIgdGhhdCBpcyBub3QKbWFya2Vk
LiBJIHdvdWxkIGxpa2UgdG8gYXNrIHdoZXRoZXIgdGhhdCBpcyBpbnRlbmRlZC4KCkVudmlyb25t
ZW50OiBnY2MgMTMuMy4wLCB4ODYtNjQgTGludXgsIHBsdWdpbiBidWlsdCBvdXQgb2YgdHJlZSBm
cm9tCnNjcmlwdHMvZ2NjLXBsdWdpbnMvbGF0ZW50X2VudHJvcHlfcGx1Z2luLmMgKHRoZSBmaWxl
IGlzIGlkZW50aWNhbCBvbgpjdXJyZW50IG1hc3RlciBhbmQgYXQgY29tbWl0IDJjMzQxOGZmZmE5
ZCwgYW5kIGluIHY2LjAgdG8gdjYuMTYgYXBhcnQKZnJvbSB1bnJlbGF0ZWQgbGluZXMpLgoKUmVw
cm9kdWNlciAoaW5sLmMpOgoKwqAgI2RlZmluZSBMRSBfX2F0dHJpYnV0ZV9fKChsYXRlbnRfZW50
cm9weSkpCsKgIGV4dGVybiBpbnQgZXh0KGludCk7CsKgIHZvbGF0aWxlIHVuc2lnbmVkIGxvbmcg
bGF0ZW50X2VudHJvcHk7CsKgIHN0YXRpYyBpbmxpbmUgaW50IExFIG1peChpbnQgbil7IGludCBz
PTA7IGZvcihpbnQgaT0wO2k8bjtpKyspeyBzKz1pKjc7IGlmKHMmMSkgc149bjsgfSByZXR1cm4g
czsgfQrCoCBpbnQgcGxhaW5fd3JhcHBlcihpbnQgbil7IHJldHVybiBtaXgobikgKyBleHQobik7
IH0KwqAgaW50IExFIGRpcmVjdChpbnQgbil7IGludCBzPTA7IGZvcihpbnQgaT0wO2k8bjtpKysp
eyBzKz1pKjM7IGlmKHMmMSkgc149bjsgfSByZXR1cm4gczsgfQoKQnVpbGQgdGhlIHBsdWdpbiBv
dXQgb2YgdHJlZToKCsKgIGcrKyAtc3RkPWdudSsrMTcgLURQTFVHSU5fVkVSU0lPTj0nIjEiJyAt
SSBzY3JpcHRzL2djYy1wbHVnaW5zIFwKwqAgwqAgwqAgLUkkKGdjYyAtcHJpbnQtZmlsZS1uYW1l
PXBsdWdpbikvaW5jbHVkZSAtZlBJQyAtc2hhcmVkIC1mbm8tcnR0aSBcCsKgIMKgIMKgIC1PMiAt
dyBzY3JpcHRzL2djYy1wbHVnaW5zL2xhdGVudF9lbnRyb3B5X3BsdWdpbi5jIC1vIGxhdGVudF9l
bnRyb3B5LnNvCgpUaGVuIGNvdW50IHRoZSByZWZlcmVuY2VzIHRvIGxhdGVudF9lbnRyb3B5IHBl
ciBmdW5jdGlvbjoKCsKgIGdjYyAtdyAtTzIgLWZwbHVnaW49Li9sYXRlbnRfZW50cm9weS5zbyAt
YyBpbmwuYyAtbyBpbmwubwrCoCBvYmpkdW1wIC1kciBpbmwubyB8IGF3ayAnL15bMC05YS1mXSsg
PFthLXpfXSs+Oi97Zj0kMn0gL1JfWDg2XzY0LipsYXRlbnRfZW50cm9weS97Y1tmXSsrfSBFTkR7
Zm9yKGsgaW4gYykgcHJpbnQgaywgY1trXX0nCgpPYnNlcnZlZDoKwqAgLU8wIGFuZCAtTzIgLWZu
by1pbmxpbmU6IGJvdGggPGRpcmVjdD4gYW5kIDxtaXg+IGhhdmUgMyByZWZlcmVuY2VzLgrCoCAt
TzI6IG9ubHkgPGRpcmVjdD4gaGFzIHJlZmVyZW5jZXMuIG1peCB3YXMgaW5saW5lZCBpbnRvIHRo
ZSB1bm1hcmtlZArCoCBwbGFpbl93cmFwcGVyLCBzbyBpdHMgYm9keSBpcyBub3QgaW5zdHJ1bWVu
dGVkLgoKQWNyb3NzIDE1IG9wdGltaXNhdGlvbiBjb25maWd1cmF0aW9ucyAoLU8xLCAtTzIsIC1P
MywgLU9zLCAtZm5vLWlubGluZSwKaW5saW5lLWFsbCwgdmVjdG9yaXplciBhbmQgdHJlZS1vcHRp
bWlzYXRpb24gdmFyaWFudHMsIExUTyBhbmQgb3RoZXJzKSwKdGhlIGluLXVuaXQgaW5zdHJ1bWVu
dGF0aW9uIGlzIGxvc3QgaW4gMTQgYW5kIGtlcHQgb25seSB3aXRoCi1mbm8taW5saW5lLiBXaXRo
IHR3byBtYXJrZWQgZnVuY3Rpb25zIGluIGEgc2VwYXJhdGUgdW5pdCwgYm90aCBsb3NlCnRoZWly
IGluc3RydW1lbnRhdGlvbiB1bmRlciBib3RoIGxpbmstdGltZSBjb25maWd1cmF0aW9ucy4KCkNh
dXNlOiB0aGUgZ2F0ZSAobGF0ZW50X2VudHJvcHlfZ2F0ZSkgdGVzdHMgb25seSB0aGUgYXR0cmli
dXRlcyBvZiB0aGUKZnVuY3Rpb24gYmVpbmcgY29tcGlsZWQsIGFuZCB0aGUgcGFzcyBydW5zIGFm
dGVyIGlubGluaW5nLgoKQSBwb3NzaWJsZSBmaXgsIHdoaWNoIHJlc3RvcmVkIHRoZSBpbnN0cnVt
ZW50YXRpb24gaW4gYWxsIDE1CmNvbmZpZ3VyYXRpb25zIGluIG15IHRlc3RzLCBpcyB0byBtYXJr
IHRoZSBmdW5jdGlvbiB1bmlubGluYWJsZSB3aGVuIHRoZQphdHRyaWJ1dGUgaXMgYXBwbGllZCwg
aW4gaGFuZGxlX2xhdGVudF9lbnRyb3B5X2F0dHJpYnV0ZSgpOgoKwqAgwqDigILigILigIJjYXNl
IEZVTkNUSU9OX0RFQ0w6CsKgICvigILigILigILigILigILigILigILigILigIJERUNMX1VOSU5M
SU5BQkxFKCpub2RlKSA9IDE7CsKgIMKg4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCCYnJlYWs7
CgpJIGRvIG5vdCBrbm93IHdoZXRoZXIgYSBtYXJrZWQgZnVuY3Rpb24gaXMgbWVhbnQgdG8gc3Rh
eSBpbnN0cnVtZW50ZWQKd2hlbiBpbmxpbmVkLCB3aGljaCBpcyB3aHkgSSBhbSBhc2tpbmcgYmVm
b3JlIHNlbmRpbmcgYSBwYXRjaC4gSWYgaXQgaXMKaW50ZW5kZWQsIEkgd291bGQgYmUgZ2xhZCB0
byBrbm93IHRoZSByZWFzb25pbmcuIElmIGl0IGlzIG5vdCwgSSBjYW4gc2VuZAp0aGUgdHdvLWxp
bmUgcGF0Y2guCgpSZXByb2R1Y2VyIHNjcmlwdHMgYW5kIGV4cGVjdGVkIG91dHB1dHMgYXJlIGF2
YWlsYWJsZSBvbiByZXF1ZXN0LgoKQmVzdCByZWdhcmRzLApOaW1hbnRoYQo=
