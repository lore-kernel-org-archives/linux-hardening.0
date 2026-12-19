Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.101
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797672853;
	b=mqtERvVK6V96gsnlxk2DP81dHMoDmXyGV0PWrJEFQW2sSRQycPaPD4M1OQSaWcAQBQN2
	 ys68jbzaYWQV8pJHmdKUvMCLOefdpVY5C7Fv6Y0SZxu2aNswvkQV7zfCx2eUjOWV9VHxb
	 RzCtIFp0h3G/DLqWWbWT0RWvnlIMtBkrjc6VXtpHbWGR0lP7M0aUwywE4i7S/XjeLP9wo
	 JXvQqNhG1q9y97xK0wCUHAh9lb2ox3F2DzOtMbnw04Ge72Cb5laplUaHHYeMzJvp8yVTb
	 6GWXKLNCqpEI2IwnXPTHmt6/zctlcVMiczDPuv860OziowgVh3j00WX5gpxok5zVYug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672853;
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
	bh=zlYgGxKLDtu6S3skYCkupPnp+3VVSpkdQ/0VtLeaemE=;
	b=WjMLl7JOiYfwyq8IAFNqkI5qz8lRLhFvStbfnonLvuFGjfWbsru0i4l5hhUKfHbvinVd
	 qoSvKb2nz6p/GaQx4+Q84onfNN7QnnBoFCQtDrsAGkw/KXkAMP15fQdk1j9m9k/EjiRUx
	 UHW7/MwiPm5+GYdTHbaZkMaeiYTtpBjS4yZ2JIJecmvoeGcA1y3vuiQP/A1lZduqz3pWb
	 KhKwwcAhdulATkUdHs5gGM7s5OGGnOVwVradYojazl7gJhx83bwuKrDC2V0yy1qP86Z/w
	 g2zYjuVJM30aVkF1GrGWzJGl14s+Qj+lZSp38yYzDuSe48nbm0f1sYFHMmpxP6eEw7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kuleuven.be;
	spf=pass smtp.mailfrom=kuleuven.be;
	dkim=pass header.d=kuleuven.be header.i=@kuleuven.be header.a=rsa-sha256 header.s=selector1 header.b=QGMBYuw3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.101
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023101.outbound.protection.outlook.com [40.107.162.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619A4606A32F;
	Sat, 19 Dec 2026 09:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 619A4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kuleuven.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kuleuven.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kuleuven.be header.i=@kuleuven.be header.a=rsa-sha256 header.s=selector1 header.b=QGMBYuw3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u3c3LyMNiLYR0byyw2w1UelclffQA+Ae2ObNOymNOSw/0FwZwNq6prwokxHh7VQ0RptL6HfCmkO/MmqbtBiUDtpFQwT/yqEocD52asvHYr5jU+Ecz2BWyUJz36dnPM8LmaS8UQXoE7szjM9hpomPnFga6G4n+OdAQI+QfrSemUJiK4E9qVTRs3hlSm2rgaMTTTRIpKIjUeeD8db2KpFddESWkafKu2i2uF/9Ng3E3paQd/dGBjUN6qjCLTTrmpiUFe95TuLTG0nZHM4+8lKSg+cATqD2KJyH+jgnSjltv37pfelVdMbsh9gWr/Ski1kvuObGvbnN0bVjr1SP09TNPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zlYgGxKLDtu6S3skYCkupPnp+3VVSpkdQ/0VtLeaemE=;
 b=S9Vo8pkKPXJe13rEs3RnJtr07Ia3KzwoqEu15xqjP24y4EWMQ5xj+maY0SkbPQ3/60Hj8CZ2bXL+PymK4utEWAsbTNrz3aeMdzlciCqAqO9KVZWmGCquCGIq/F1eehVfebN4CRXSMp6/9RAuqZ1qy5lQGkSWK4I8h1LI1f0iioXiXDwT6cQZ4q0rcgDhtc22K6XAK2WQ4q2x/jNKowbHovtSY9pEHsEQBh2T8Zb1ST4vgX4jzgXChLZp1vRRRwzzUqdpAIRC9B7Xgge3NGpVNVLnKDNZ5imLWlvuYrGcXhQpHWDKlpo6W9Wi9GgTqhrPH/igStxtbaeSRRHuYfsg/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=kuleuven.be; dmarc=pass action=none header.from=kuleuven.be;
 dkim=pass header.d=kuleuven.be; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuleuven.be;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zlYgGxKLDtu6S3skYCkupPnp+3VVSpkdQ/0VtLeaemE=;
 b=QGMBYuw3oQkRloqDqmEJ43rTDUg419yoXnXQwyZ9LlVtsIskF2GOmzy15CzLY2hkYZGm1EQfSVME06pJ0XLs2inhxiCd/ACwPpz1Iw6Y5NFDNtmilb+Oi0QDGOoneT4qV08ehUcCw8VDJVs7nzKD/Cf11dnvcQqb+V8ZLGoSlGc=
Received: from MI9PR08MB234246.eurprd08.prod.outlook.com (2603:10a6:290:d2::8)
 by AS4PR08MB7553.eurprd08.prod.outlook.com with HTTP via P2P; Sat, 19 Dec
 2026 09:34:07 +0000
Received: from MI9PR08MB234246.eurprd08.prod.outlook.com
 ([fe80::faa5:ecc:1833:b694]) by MI9PR08MB234246.eurprd08.prod.outlook.com
 ([fe80::faa5:ecc:1833:b694%4]) with mapi id 15.21.0731.010; Sat, 19 Dec 2026
 09:34:07 +0000
From: Nimantha Kariyakarawana <nimantha.kariyakarawana@kuleuven.be>
To: Kees Cook <kees@kernel.org>
CC: "linux-hardening@vger.kernel.org" <linux-hardening@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] gcc-plugins: latent_entropy: Handle functions with
 several exits
Thread-Topic: [PATCH] gcc-plugins: latent_entropy: Handle functions with
 several exits
Thread-Index: AQHdjxgoNoZuOIvnSUadt/4qoVpvfbdjHegRgAD7nnk=
Date: Sat, 19 Dec 2026 09:34:06 +0000
Message-ID:
 <MI9PR08MB234246DD323ABB876417AFE95CF35B2@MI9PR08MB234246.eurprd08.prod.outlook.com>
References: <20261217104239.2664908-1-kees@kernel.org>
 <MI9PR08MB234246F6EA908F8392C5A9A4ACF35C2@MI9PR08MB234246.eurprd08.prod.outlook.com>
In-Reply-To:
 <MI9PR08MB234246F6EA908F8392C5A9A4ACF35C2@MI9PR08MB234246.eurprd08.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kuleuven.be;
x-ms-traffictypediagnostic: MI9PR08MB234246:EE_|AS4PR08MB7553:EE_
x-ms-publictraffictype: Email
client-request-id: 423f2e26-1e9f-48a5-ad01-acf64b4d168d
request-id: 46080c69-eb8b-4e0a-9f00-08df5db33a66
x-ms-office365-filtering-correlation-id: 46080c69-eb8b-4e0a-9f00-08df5db33a66
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|786006|23010399003|376014|10070799003|1800799024|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261009223027099003|261102123227099003|261009221227099003|261021121427099003|10067099003|261021123027099003|11063799006|56012099006|4143699003|6133799003|18002099003|22082099003|38070700021;
x-microsoft-antispam-message-info:
 M+yBrsg06ZScgTaX2vl9BMYUVzpwVvvoHYlMFkM+EODOXOspqt6neJhDSqQnvFncyJ++VTDJrvfDUszYwoavfOP1TZmeBh0cXY6jzbukGEEBlqUfgzW5kxodqL1vTrGBJlAHR9EvjiI0/AgYeNn6s0CXbnTmNgpzvqX5v+5fTaT/3Xxxs8f3qTknED6S+CV3E4PmVxMR3nVdaipu861MfWqHZfSSoIdQAhrkqWFxCvJN03Hw/kRje3diDXfmZA/m7xihHDqgpxQXt/UGmXFW4+6zYuRufrVEJrPahkT1yS77SOaj50dRQ2AqafJAwSbPo/xzEKZCqJmDmfugrwXtKP2rvHOZ4z6HXDNdRo6X8sjryy5Q7//wKA/DcsIkgqN3ZlF5Y+XdwcfbzddkfXCIh3Mw9A9PHtWzi2sJeiU/sUI8kcATjWmlv4T68FpRwPPionHYGEto100A/zNtLbs7Fw2AxFuqKcP+qt1RBtBjCWjO6HNrxKgP47mtAKqt28m1ChOJgs+ITeZ3KsAF2q1CcjjaPozpgjbLHkda+gYiabwCdE3cDoIyqUweHxpqHrRFp1ocx6Mov89Vqo0S/5coBPn6AnjOU15EYDDM3B59f9rJVt6oFmSpUo0T5qjdS9Ze+wtYgowhSaGbZn+6GhsS3YD8y/YtSYi9oWIeXG8rJwY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(786006)(23010399003)(376014)(10070799003)(1800799024)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261009223027099003)(261102123227099003)(261009221227099003)(261021121427099003)(10067099003)(261021123027099003)(11063799006)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?RlL1bZi47R2wF/FoyvtZslUk5bt8PhoMu83XGhWcmU7DrlOfopspmQyQKs?=
 =?iso-8859-1?Q?GLUmA1JYS1pdCMXhgdZ2qgDt1lGmGcvHT/MchayJbajKho20iReeOZXKvU?=
 =?iso-8859-1?Q?yTRCI4jQgQFc7oMQSugmq+bZEgcXL/dcLUdU7ovRpk3u/qP/e2u5dbIn/X?=
 =?iso-8859-1?Q?mzPiV7+Z6jtRGOOlXTsooNuykizziqBmRGEgc/l8+kOFY8KNvrTRtq86Vg?=
 =?iso-8859-1?Q?UJgGqCCoDUhmNPJd45oi5UfLWcBRM24Ze2RE9hyQ30D20M8SkBLTFWm1v6?=
 =?iso-8859-1?Q?EgW+zgtcc+Vw6yiJdv7fvHZRN0qaob7ByNcm1/R4nbhsBNfN9mAZTlnjpw?=
 =?iso-8859-1?Q?zSyoHnFYIXVHGjV6764STcSpyOXFg2aTRKIls0gAwWqo5DS3u5XAz1xbG0?=
 =?iso-8859-1?Q?aJKYBQQHU5UGaNqWDQLhOFsESgcX9w3t4hJfEx2z+uIenoEJzau6BkATvA?=
 =?iso-8859-1?Q?1ikVfhl7pdPkinKwqX9gSKcP2Z/O5UNDky1aSmtsBwOh+s0ug8WN2D2W5L?=
 =?iso-8859-1?Q?jSBCOf3YAARE4wHv4L9LKH6bQ45nE6/+T1kyvNEOl/3UtT2nbeKkp0F6Fu?=
 =?iso-8859-1?Q?WeszS8yNH2vCygTAj6Wm6LQB+ZPWZtsX1fV7a69YASmfwY6YxUrhkX4AHq?=
 =?iso-8859-1?Q?ofMKKyRGVgcTQ3wTHCrwOfX3KPYRuODsSxIH3JWvZ5a5R+0suOMUmRQo6m?=
 =?iso-8859-1?Q?Nqac4VnkGDJL/XpbOmLH6S6OYJRAK/GSg+R97HxcwYliVA4jJZhAS/0/g9?=
 =?iso-8859-1?Q?I7PiTj3siku1k8E1DYt5h+RVQyNK8K282Fr2aNeM347QuR9eZ3d6NJV0RI?=
 =?iso-8859-1?Q?Ivxd3smYFkVXAPjbEI1Fq4enCyWF16wc1pev1Y36NfL8MBFV3cvP1uEhOz?=
 =?iso-8859-1?Q?tEx8e7H7NULGZ48LyG6mNpo4GE68tWY7p9ym/AmPBjbP5znmeUHBxW80Az?=
 =?iso-8859-1?Q?zpkU2pHnmImA7OYJp8mAOi0wRkhpDdj4eaxhPDfknIGdu/sOHIxIHHJRGA?=
 =?iso-8859-1?Q?GHQB/RWVzYg6MloOqbGzmEVA4ch79YwhMtqLR6P+7gjEQuxTPn+CezxvS+?=
 =?iso-8859-1?Q?zQyIEMoUqih2kZSgvQ34fMwGNYNWCWy0jFJ/Tce9m0t/2o0LHLJZusn/yi?=
 =?iso-8859-1?Q?+Y9oQFTRyXpECO8Fxs6pxsrRb1jhakpBa7UFDGJsQ4afJhrHi17dRdYX0M?=
 =?iso-8859-1?Q?4HtHRATew07yeN87frjuMEHYnAHYDmw73pH/XZUZgwdhw5Ct/TUym5FaaG?=
 =?iso-8859-1?Q?/EdjhOwytD3dmX+2m0Jf5lGRG2DEIV7acs+tRE5klrKcjT/WLYPjsyFtow?=
 =?iso-8859-1?Q?hcUfHHeW0ze8YY5t91HpBxymUopNva7N1PAbvdAZI8ePMYlH7kX3gaUtkQ?=
 =?iso-8859-1?Q?nnpnHGvs1/HQMU/DxbljW3R3LRbYvvSjF3wvJiFmUsBjDzudXJwWSU2XKN?=
 =?iso-8859-1?Q?GuJ4y1xHZRCRCm6nWjn2lkHqFoENDBDLyWNA5J9dvYjv/Rmlra8whNK+BD?=
 =?iso-8859-1?Q?hgpSD9YWNp7AvDXlUkNh8WTvU2e0iMUTHQImQwer3rqmgTyDgq4BjZQbyz?=
 =?iso-8859-1?Q?5uDFNpx/4TUPzgw/x8bZK3kQ2frvwzVH72GyTSsJ6ujSqszsN/fG613LtC?=
 =?iso-8859-1?Q?Y/7IGYsYAy8n9HDRvR0mZkAqAKQ68Qiq+TvZZEuTeK42lo1P+dLg4+Ggtc?=
 =?iso-8859-1?Q?LlJmnGVrqTlGLTUKkPZYCVWgBjnzBZ+KO/4NJ1o0g7s+807X1syDsFflpJ?=
 =?iso-8859-1?Q?8V/6pjg6iXj8BUyl2Ac5zPm+X8SRaKT96SfBr6KvvOtDfzlEqHH/SG/T88?=
 =?iso-8859-1?Q?PZEcU+cx42UXsneR5oLbm0/1ZI20H5FW/Fi/F0uf6Hn6R7mSVYIsNfq0FX?=
 =?iso-8859-1?Q?JC?=
x-ms-exchange-antispam-messagedata-1: 1ddSEnk1IKgifm7jPiveDX98hgPEg5f867Q=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 46080c69-eb8b-4e0a-9f00-08df5db33a66
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 09:34:06.9771
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3973589b-9e40-4eb5-800e-b0b6383d1621
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7lGyurl0Ve4AgNrApH23xDp9cN45sOZsJ86jPVjxRt7S4Oy5HzX5etBd6ggBDQ+z6NodZwxWgFdE1e4mqzs5OER3m/4+BOT8pccu0MX5VPg/VWeF7xVvqXEs1CWjJUM3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR08MB7553

Hi Kees,=0A=
=0A=
Resending as plain text, since the lists rejected my first reply.=0A=
=0A=
I tested the patch on the v7.4-rc6 plugin, built out of tree on an=0A=
aarch64 host with GCC 10.5, 11.5, 12.4, 13.3 and 14.2, at -O0 to -O3=0A=
and -Os. Without the patch, my reproducer and functions with three or=0A=
four exits hit the ICE in perturb_latent_entropy in every combination.=0A=
With it, they all compile and reference latent_entropy, and a function=0A=
with a single exit compiles to identical object code.=0A=
=0A=
Tested-by: Nimantha Kariyakarawana <nimantha.kariyakarawana@kuleuven.be>=0A=
=0A=
Thanks,=0A=
Nimantha=0A=
________________________________________=0A=
From: Nimantha Kariyakarawana <nimantha.kariyakarawana@kuleuven.be>=0A=
Sent: Friday, December 18, 2026 7:34 PM=0A=
To: Kees Cook <kees@kernel.org>=0A=
Cc: linux-hardening@vger.kernel.org <linux-hardening@vger.kernel.org>; linu=
x-kernel@vger.kernel.org <linux-kernel@vger.kernel.org>; Tom Holvoet <tom.h=
olvoet@kuleuven.be>=0A=
Subject: Re: [PATCH] gcc-plugins: latent_entropy: Handle functions with sev=
eral exits=0A=
=A0=0A=
Hi Kees,=0A=
=0A=
Thank you for the quick fix.=0A=
=0A=
I tested the patch on the plugin from v7.4-rc6, built out of tree on an aar=
ch64 host with GCC 10.5, 11.5, 12.4, 13.3 and 14.2, at -O0, -O1, -O2, -O3 a=
nd -Os:=0A=
=0A=
- my reproducer, the program it was reduced from, and functions with three =
or four exits (a tail call next to a missing return, an early return from a=
 loop, several returns plus a missing one) all hit the ICE in perturb_laten=
t_entropy without the patch, in every combination;=0A=
- with the patch they all compile, and each of these functions references l=
atent_entropy;=0A=
- a function with a single exit compiles to identical object code with and =
without the patch.=0A=
=0A=
Tested-by: Nimantha Kariyakarawana <nimantha.kariyakarawana@kuleuven.be>=0A=
=0A=
Best regards,=0A=
Nimantha=0A=
________________________________________=0A=
From: Kees Cook <kees@kernel.org>=0A=
Sent: Friday, December 18, 2026 6:49 PM=0A=
To: Nimantha Kariyakarawana <nimantha.kariyakarawana@kuleuven.be>=0A=
Cc: linux-hardening@vger.kernel.org <linux-hardening@vger.kernel.org>; linu=
x-kernel@vger.kernel.org <linux-kernel@vger.kernel.org>=0A=
Subject: [PATCH] gcc-plugins: latent_entropy: Handle functions with several=
 exits=0A=
=A0=0A=
The plugin crashes GCC on a __latent_entropy function that returns a=0A=
value on some paths, but can also reach its end without a return:=0A=
=0A=
=A0=A0=A0 int __latent_entropy f(int a)=0A=
=A0=A0=A0 {=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 switch (a % 3) {=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 case 0: return a;=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 case 1: return -a;=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=A0=A0=A0 }=0A=
=0A=
=A0=A0=A0 internal compiler error: in perturb_latent_entropy=0A=
=0A=
GCC gives the missing return a block of its own, so the exit block has=0A=
two predecessors, but the plugin asserts that there is only one.=0A=
=0A=
Mix the local entropy into the global variable in each predecessor=0A=
instead.=0A=
=0A=
The kernel has no such functions, since it is built with=0A=
-Werror=3Dreturn-type, so this isn't needed in stable kernels.=0A=
=0A=
Tested with GCC 13.3 to 16.2, at -O0 to -O3 and -Os: such functions=0A=
compile, and have their entropy code on each path. The code of an=0A=
ARCH=3Dx86_64 defconfig kernel with the plugin is the same with and=0A=
without this change.=0A=
=0A=
Fixed with an LLM's help.=0A=
=0A=
Reported-by: Nimantha Kariyakarawana <nimantha.kariyakarawana@kuleuven.be>=
=0A=
Closes: https://lore.kernel.org/all/MI9PR08MB234246EA8EF4C2A94F491418B6F34C=
2@MI9PR08MB234246.eurprd08.prod.outlook.com/=0A=
Fixes: 38addce8b600c ("gcc-plugins: Add latent_entropy plugin")=0A=
Signed-off-by: Kees Cook <kees@kernel.org>=0A=
---=0A=
=A0scripts/gcc-plugins/latent_entropy_plugin.c | 17 ++++++++---------=0A=
=A01 file changed, 8 insertions(+), 9 deletions(-)=0A=
=0A=
diff --git a/scripts/gcc-plugins/latent_entropy_plugin.c b/scripts/gcc-plug=
ins/latent_entropy_plugin.c=0A=
index ff0b192be91ff..cec339e4afda6 100644=0A=
--- a/scripts/gcc-plugins/latent_entropy_plugin.c=0A=
+++ b/scripts/gcc-plugins/latent_entropy_plugin.c=0A=
@@ -402,16 +402,12 @@ static bool handle_tail_calls(basic_block bb, tree lo=
cal_entropy)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 return false;=0A=
=A0}=0A=
=A0=0A=
-static void perturb_latent_entropy(tree local_entropy)=0A=
+static void perturb_latent_entropy(basic_block last_bb, tree local_entropy=
)=0A=
=A0{=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 edge_iterator ei;=0A=
-=A0=A0=A0=A0=A0=A0 edge e, last_bb_e;=0A=
-=A0=A0=A0=A0=A0=A0 basic_block last_bb;=0A=
+=A0=A0=A0=A0=A0=A0 edge e;=0A=
=A0=0A=
-=A0=A0=A0=A0=A0=A0 gcc_assert(single_pred_p(EXIT_BLOCK_PTR_FOR_FN(cfun)));=
=0A=
-=A0=A0=A0=A0=A0=A0 last_bb_e =3D single_pred_edge(EXIT_BLOCK_PTR_FOR_FN(cf=
un));=0A=
-=0A=
-=A0=A0=A0=A0=A0=A0 FOR_EACH_EDGE(e, ei, last_bb_e->src->preds) {=0A=
+=A0=A0=A0=A0=A0=A0 FOR_EACH_EDGE(e, ei, last_bb->preds) {=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (ENTRY_BLOCK_PTR_FOR_FN=
(cfun) =3D=3D e->src)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 co=
ntinue;=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (EXIT_BLOCK_PTR_FOR_FN(=
cfun) =3D=3D e->src)=0A=
@@ -420,7 +416,6 @@ static void perturb_latent_entropy(tree local_entropy)=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 handle_tail_calls(e->src, =
local_entropy);=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=A0=0A=
-=A0=A0=A0=A0=A0=A0 last_bb =3D single_pred(EXIT_BLOCK_PTR_FOR_FN(cfun));=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 if (!handle_tail_calls(last_bb, local_entropy)) {=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 gimple_stmt_iterator gsi =
=3D gsi_last_bb(last_bb);=0A=
=A0=0A=
@@ -500,6 +495,8 @@ static bool create_latent_entropy_decl(void)=0A=
=A0=0A=
=A0static unsigned int latent_entropy_execute(void)=0A=
=A0{=0A=
+=A0=A0=A0=A0=A0=A0 edge_iterator ei;=0A=
+=A0=A0=A0=A0=A0=A0 edge e;=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 basic_block bb;=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 tree local_entropy;=0A=
=A0=0A=
@@ -533,7 +530,9 @@ static unsigned int latent_entropy_execute(void)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=A0=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 /* 4. mix local entropy into the global entropy va=
riable */=0A=
-=A0=A0=A0=A0=A0=A0 perturb_latent_entropy(local_entropy);=0A=
+=A0=A0=A0=A0=A0=A0 FOR_EACH_EDGE(e, ei, EXIT_BLOCK_PTR_FOR_FN(cfun)->preds=
)=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 perturb_latent_entropy(e->src, =
local_entropy);=0A=
+=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 return 0;=0A=
=A0}=0A=
=A0=0A=
=0A=
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2=
