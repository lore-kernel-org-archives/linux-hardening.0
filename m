Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.96
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230576;
	b=Kta3pcxj4sv42oIlOeN73CPiywCS/ioyELWnUG8G7oJ/xzcVKg00TxDV9imMyz3zEcId
	 jwtCFYIztRinJLSJr36SE/Wr78aUVxRyA0HakLllXu2UKtlZaZatDNOGgRBHIyPwWQBOn
	 gKzsnkxxw40joLgHnCBi++j2Uaa01t9rbsdPmiuGpHXVqIMGHZfFDximQ2umqes8lnYSi
	 xI9QbYTVyouqODOFa3ySsu4XlfNynCHorStqyId1VWGJAbaCfPfY9o8OJHOni9LPWUFFc
	 rYdDJleC1M7hKylCDwcc3G8DiyJ5gVD2bEzAJd4O405NpZbF5KnM/FknCfmNB79rJ4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230576;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=hUYI6iEM+RYV30a0bQCA3FxK12fy9c7TCCSCBtg25I8=;
	b=vu3wOSUKQzqPrRhHnxntNaywG2ul5NHjYgzahOoe4VKwbmykBOq1/msQQ65LtF+qm72/
	 uxHPsLJbD7e6XO5rU+5rzOwgioCtUK+EA8pMSPGvG13JtSX+jjHbns5Sg2AG6yYdrwVQI
	 hVCPoO0NS75S0R+lyHI5nGSTeANIKwLXYFegZKh4H9bhXrPhO7JZOgI2kSnhRnHxUL3xs
	 2xG+pR2/qRrj/+Mht2DRW93zARlAmdm5X0kWBgAEFyLEii+xySItJHzwVO4CHgoxdzyoy
	 RjUd+AD0dcWlKHmarrKAxNc3H14+BfWZtmwV/2d/EC/TwQ0J5YDu0cesRdNlAnrKdpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kuleuven.be;
	spf=pass smtp.mailfrom=kuleuven.be;
	dkim=pass header.d=kuleuven.be header.i=@kuleuven.be header.a=rsa-sha256 header.s=selector1 header.b=r8UUWpcf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.96
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023096.outbound.protection.outlook.com [40.107.159.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C981606A31A
	for <linux-hardening@vger.kernel.org>; Wed,  2 Dec 2026 16:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C981606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kuleuven.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kuleuven.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kuleuven.be header.i=@kuleuven.be header.a=rsa-sha256 header.s=selector1 header.b=r8UUWpcf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q+yVBjK6EHcwPLAAbeUcrMB7pZJRShNon+R5pNMy9hypLiAgNkIwwGXMMOX00oIHWEX6DmImTv8V0PjTAVnjOiz2Y3r+UgotEUGaHU3qLp27UeTVeipnI9EmRWKL2y61YEyPxyDv2vGpYZnGj475Imz2DBb6nmV+U7QiOwDVylnUDKUXzXD1sS+igKF9SjtKWXm/AJFzWUoK0FGBph+SJ5rETJKhsD52rnvWjWtKptldvY+x+hSvhJsU2Q03/xYWlfBDs5M+xxQqMIviSFcNwO3qXG+pfUn89yZCqj5WcexypAYVHFzolGHa+mfdY26xG2zjRIZW3EaZZTi2p4Eo1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hUYI6iEM+RYV30a0bQCA3FxK12fy9c7TCCSCBtg25I8=;
 b=liJerFUOFe6EUdsCIXq16RW2sHuHf8XJnrN03IBTMIk7FfE/Rn8CoVRuVnQpS8fnCDdOF7OIArTgya7PfjPwoAqrWTk9BhXe4xS/DNTlBSJv6v00tMrXhBaMkiWe4YjgMtuvkst3yuLryvUx5Bp1YmEkxKLMPGg/uLAHavzJytLEU8qBtWSzp2kp+WM7mNijDoQ63ZCvM3DeCnxfGF/bTR3/GABFYeKpUY0wZdUFIFinkCyzaPkYqveF7O+QlfG72GZkXm87o2cNZc3rDF57+f/Pej3sBkrsDvb8twXa4GjCII43SkVRbTM/JBlFFWRd7ZZXkg9OtSAXKMfnckSZaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=kuleuven.be; dmarc=pass action=none header.from=kuleuven.be;
 dkim=pass header.d=kuleuven.be; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuleuven.be;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hUYI6iEM+RYV30a0bQCA3FxK12fy9c7TCCSCBtg25I8=;
 b=r8UUWpcfHjVsxNjAMCM5PsnV70OD56lvt+Tchnb4YBC84XeSLz7x5suX7mFPkqMgwaoAe6EsDF9nwFkr6mLuNmvuunQl4FFxjliLiCqruhuly3rrn/BG0Bd9l5/K7AOrCNQy0or0H3cJDvaCgG09M6Wh+LeYir/EjHRHyGrudNg=
Received: from MI9PR08MB234246.eurprd08.prod.outlook.com (2603:10a6:290:d2::8)
 by AS8PR08MB9219.eurprd08.prod.outlook.com (2603:10a6:20b:5a2::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 2 Dec
 2026 16:56:06 +0000
Received: from MI9PR08MB234246.eurprd08.prod.outlook.com
 ([fe80::faa5:ecc:1833:b694]) by MI9PR08MB234246.eurprd08.prod.outlook.com
 ([fe80::faa5:ecc:1833:b694%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:56:06 +0000
From: Nimantha Kariyakarawana <nimantha.kariyakarawana@kuleuven.be>
To: "linux-hardening@vger.kernel.org" <linux-hardening@vger.kernel.org>
CC: "kees@kernel.org" <kees@kernel.org>
Subject: gcc-plugins: latent_entropy ICE in perturb_latent_entropy when a
 function can reach its end without return
Thread-Topic: gcc-plugins: latent_entropy ICE in perturb_latent_entropy when a
 function can reach its end without return
Thread-Index: AQHdgnr9LPrJ2QXV6kWqd6BC+CkSOLdJ9iP4
Date: Wed, 2 Dec 2026 16:56:05 +0000
Message-ID:
 <MI9PR08MB234246EA8EF4C2A94F491418B6F34C2@MI9PR08MB234246.eurprd08.prod.outlook.com>
References:
 <MI9PR08MB234246F9F9C8A085D12831C0AAF34C2@MI9PR08MB234246.eurprd08.prod.outlook.com>
In-Reply-To:
 <MI9PR08MB234246F9F9C8A085D12831C0AAF34C2@MI9PR08MB234246.eurprd08.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kuleuven.be;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MI9PR08MB234246:EE_|AS8PR08MB9219:EE_
x-ms-office365-filtering-correlation-id: ca1dac26-678f-4f2b-c7cc-08df509527ee
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|786006|366016|23010399003|1800799024|10070799003|376014|38070700021|10067099003|261026140227099003|261028144727099003|261026121527099003|56012099006|261022105027099003|261021121427099003|261022113327099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|261009221227099003;
x-microsoft-antispam-message-info:
 dBLklMz3luew2+ZWSmPica03cShxqk9VImO6dQueiHj6uX78B8UMYteKYRI2t1OCQFIpzfFfEkyl+6lrJw9g7FwNqcJ+rnR8+hZ2dGTfobEZ8Z78QIQVNyQrH4jVl0EMmMSYmNYCZRcqtaOp3L2VBV7Fo34btG0MOlmqtBZJp8A27GnwHX5O531cfBaspuZ9ooAzIzIkkJqszAG6EBwt6WLxslnLCMQDXovNKfUvhuspvxr6qULZudElgu/bnke/me92Ghu9dYVwVZrjOHDndtAsQ5mcvaaT0fY26rfW/MRXUegh+rCpJqgY9XQU7phRrNb1LqMjkLlRzC81fufZ1DOfKF7gp2Y5uqYu8fiY/4hI0z+ABWUyVngI7uGACkQ1zpDll7Oz5Rmncv7vQx++4GU8d1DUTi4nL09jKHkHee+BYpAMmgT1rE8pLnS4WMwIXs332WxJgAUQj8Bd9u0Ayn5sPjemSwGKoHkBnUL28bYZTYijkMeWDC6t+iJXaBkrfcKdozLk87Kkaz6envgCDDq4Ibo4ILes9ycTR3ARqXavDrOJpQcg7/1T68G/b/d8bIDuiCzDjkvfsQHJKJY+E1zd07ky/DWtB+UsK+gKE8+kM04GQkXLA5p/fTK3xeWJHDTecG1pTtvkFrffV9y2f8MjAFoKsZI/qMDkY0Kkl1jQdY1q2Y6awwt/I1cUEgyiwepSie9xRqlBfOeVTarGBeZYVREJo+aYrPB8BV23kBg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI9PR08MB234246.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(786006)(366016)(23010399003)(1800799024)(10070799003)(376014)(38070700021)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(261022105027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(261009221227099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Fmlfq/RV8aFJVhEl5MKx30iHUjDl0A5D0PjzvVvgJ2uAQaX/jYE3Ur4IAb?=
 =?iso-8859-1?Q?c6NJRGL7zS0Gmcj9bkImWX7GnC0hcUzshfupXPD2YeHdKX3R8UZ5AbSC0p?=
 =?iso-8859-1?Q?e1N70Qjoc6fHWFJtZ1Mx8Ce9euw7dzGq0zUHvxNOgqdzjXk42zRLMfNd81?=
 =?iso-8859-1?Q?zcQxSoF9hSyZfPWo60AHr+q69di4V4qXU7qqucTah36pr6qgX34LSCFksV?=
 =?iso-8859-1?Q?8nEjg3amIs92a7iPo2LtFkCi9dNsoTF7oBO8gwb/eeUo5zp/Ienx/zOsA8?=
 =?iso-8859-1?Q?4hZwAzB9srUnX1cpcBRu1+XuW72V+YsFHDdQYYgD5RPoChcH/KzJnqBAwn?=
 =?iso-8859-1?Q?leY0hD4hWJhdrL842nBCkMWQgIRWk/sTf3X5Dax0M8LpwBEsIhS+6yK5cs?=
 =?iso-8859-1?Q?Va89zBjUK3nRPAUBEbiHvQ/fXxuKGlyxns1tRA22u9XMRarsxqJaAxRo1a?=
 =?iso-8859-1?Q?hkLRQK/ZBf22gqxmEytVXiQx0fXPaftU4+I5kIZRpiFlw8YPHpMTkqmoVB?=
 =?iso-8859-1?Q?Wp4B6xk7Rp6S0Xp6iflkWrlfTDCHaxffcK//iUlbkFXncskzt5OL2gvNnM?=
 =?iso-8859-1?Q?mVaxa1j6Ohlg9zZ9uHDUZ56UvLeVRv0wvNQP5D4nf07aDLhGOhq+QnLim2?=
 =?iso-8859-1?Q?aQ4npHwJS2M7X1vyAikVaRfYeq+3ksq+fXrmZCnyigGQVW59iwnS2vITyd?=
 =?iso-8859-1?Q?jb6jWl775+zI1bqXSYUwecrqcdVC9cTar8mC6y1Nnc0R1SGgiCxq1q9aOU?=
 =?iso-8859-1?Q?2azUF0C/klHjXmJ4tfDnSB23KGc2ZuPeiA25LzB6E10sJkq+XmV2NMrTqY?=
 =?iso-8859-1?Q?I1OCSpKCE6qjCsr/420mVDgE5kwYoJVK8iuuD5x9rNhTsYWDO3x5iexIIX?=
 =?iso-8859-1?Q?f3GBW5csmdTe8wZ67lS+BKGo13N5eiJ5k1zIdI1y264nJhmn9u/OMJaZzg?=
 =?iso-8859-1?Q?jNMTVTUKQySyiFWTn1qDmLU+4TgS+IARz78GK7KGDNv6NArtL8LvyJQLkI?=
 =?iso-8859-1?Q?DQtUHY6PgzAQcT6qCcKNtFrQXyf1To7m8A/UGMHCa5ORzbNSYVZyf3zlxd?=
 =?iso-8859-1?Q?eHKQexBWoUKhb735Ah0ST2w40ngqcG+/c7vGosA2MHiuS8083kUoo4O9M9?=
 =?iso-8859-1?Q?NIgvFX2xKHRpXBFLOFttKClxENvO24HtC9+6S0BUO5+06AAA5bLWB5czZh?=
 =?iso-8859-1?Q?IiSdi2P/Yst9SPFUbXhx9wHvstxh9mQ2nMlf1yrk3nV1k95UTvTyB6YSX8?=
 =?iso-8859-1?Q?vZjZU8Z3Mhm6HwTabEp85mmtvnoGFRgc8TeL2zVY8rP+wkU66/zsif+VHr?=
 =?iso-8859-1?Q?hlr4sgICXOX0i+YXRuRMvE58s9Bpd8/BOEcuC12dWdfFg9NifBCYr5ll0j?=
 =?iso-8859-1?Q?8m36ZObo9Bq7Qa27T5U/K/vcg1bQiXoJYPjVJov6s7+GXQT1NUD5GpcaUX?=
 =?iso-8859-1?Q?L/cd8hOjBYt/+D5vZKfvUGgMixMoBHii/aj4+F+HBIs21xaQ80+qUzBjFW?=
 =?iso-8859-1?Q?uweOE6JGG7ZS8lypq4/0sVIkOCqD49r0GxD+jm0+Fb9uTgpxcpEONJQqM8?=
 =?iso-8859-1?Q?c883+bfgPFMYWcTGRcA7pb16fACEq7TUg2+4a0WWw2IwyXc47eEC/zLGk6?=
 =?iso-8859-1?Q?gyxGjGXKy/1eRH0EUmrbhi0E7Z18sv6U0/9dZJP16XY9E+zykjBJZ7xc2E?=
 =?iso-8859-1?Q?1kXMhLLmjEa4EeguPn4u2DamTasHZAosiiMx5CPQQqpjZrB3fYZpYKOiz8?=
 =?iso-8859-1?Q?7UoGaW2shlMStR59Kb5zu5sDA5IGFCpB6qKSHBaHFGnBQ/b63jT6nuYr/r?=
 =?iso-8859-1?Q?/ZJVsSqYRy78kCxImkfMAAZG062K8D6O/gHPG70YoTNtj6h3cIy7SPbBPS?=
 =?iso-8859-1?Q?Eu?=
x-ms-exchange-antispam-messagedata-1: vPd3oVDhGwjlSU0fWmjP92mzakaF0buHBeE=
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: kuleuven.be
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MI9PR08MB234246.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca1dac26-678f-4f2b-c7cc-08df509527ee
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 16:56:05.9898
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3973589b-9e40-4eb5-800e-b0b6383d1621
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: taE4GrbI/N9ha3OSt7dBKdR7HWsqV99IRX6YCAccT98SItnwdX/c5TkjRC2iId/+i+XUds0PWrRECak3E6+GfNnE4kNwO0xXRs8DiFbtbc6XJguhenuIWqWIYBFM2wGa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB9219

Resending as plain text; the list rejected the HTML version. Sorry for the =
duplicate, Kees.=0A=
=0A=
________________________________________=0A=
From: Nimantha Kariyakarawana=0A=
Sent: Wednesday, December 2, 2026 5:36 PM=0A=
To: kees@kernel.org <kees@kernel.org>=0A=
Cc: linux-hardening@vger.kernel.org <linux-hardening@vger.kernel.org>=0A=
Subject: gcc-plugins: latent_entropy ICE in perturb_latent_entropy when a f=
unction can reach its end without return=0A=
=A0=0A=
Hi Kees,=0A=
=0A=
While testing GCC plugins for a research project at KU Leuven, I found an i=
nternal compiler error in the latent_entropy plugin. The assertion at the s=
tart of perturb_latent_entropy() fails when control can reach the end of a =
__latent_entropy function without a return statement:=0A=
=0A=
=A0 =A0 gcc_assert(single_pred_p(EXIT_BLOCK_PTR_FOR_FN(cfun)));=0A=
=0A=
latent_entropy_gate() skips functions whose exit block has no predecessor (=
noreturn), but not functions whose exit block has more than one, and latent=
_entropy_execute() calls perturb_latent_entropy() without a further check. =
The assertion is unchanged in v6.19-rc8.=0A=
=0A=
Reproducer (valid C; it compiles without the plugin):=0A=
=0A=
=A0 =A0 #define __latent_entropy __attribute__((latent_entropy))=0A=
=A0 =A0 int __latent_entropy f(int a)=0A=
=A0 =A0 {=0A=
=A0 =A0 =A0 =A0 switch (a % 3) {=0A=
=A0 =A0 =A0 =A0 case 0: return a;=0A=
=A0 =A0 =A0 =A0 case 1: return -a;=0A=
=A0 =A0 =A0 =A0 }=0A=
=A0 =A0 }=0A=
=A0 =A0 int main(void) { return f(1); }=0A=
=0A=
=A0 =A0 $ gcc -O2 -fplugin=3D./latent_entropy_plugin.so -c le_n1.c=0A=
=A0 =A0 le_n1.c:4:22: internal compiler error: in perturb_latent_entropy, a=
t latent_entropy_plugin.c:...=0A=
=0A=
I see it with GCC 10, 12 and 14, at -O0 and -O2. The same function with a d=
efault case compiles fine. I built the plugin from a standalone copy of scr=
ipts/gcc-plugins/latent_entropy_plugin.c; perturb_latent_entropy() and the =
gate are the same as in v6.19-rc8.=0A=
=0A=
The impact is probably low, since kernel code that reaches the end of a non=
-void function would also trigger -Wreturn-type. Still, the plugin crashes =
the compiler instead of skipping the function. A possible fix is to treat t=
his case like noreturn functions and skip it in the gate, for example by re=
turning false when the exit block does not have exactly one predecessor. I =
have not tested a patch.=0A=
=0A=
The program was found by an automated test generator for GCC plugins that w=
e are developing (PluginEvo). I am happy to send more details or test a pat=
ch.=0A=
=0A=
Best regards,=0A=
Nimantha Kariyakarawana=0A=
DistriNet, KU Leuven=0A=
