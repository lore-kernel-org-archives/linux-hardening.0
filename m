Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855966;
	b=wFc7NCWITAEi3gCQSg4CL8ObBI80djuboiJgL61JeqheLSgnen7hi5xkv870GE4smDTu
	 9p3nksKl7cYpPK2TJnbwaboFbCI677ots23CkRiqqG3lMhw3y84TFDowj2JfoxnG3v2GN
	 T1cqcrXsd6mvuDDMYMpErpzma3SJQRtQUgT1bmkn0zUVaUVl9RGuutJLQSXf3lLT4Isbm
	 53HJp6K4Hvg7kmsXMm4JoU1yBVL+HO6JJz/Wxexn6O1Vwojvf0jy6radAo7HBoz9cxq8t
	 ZGbUY2+/xHC76Oa7srq9UMO4xWxuA6aqGSzOoo/1EGbddqikWUNkaYCnR7UwStJT01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855966;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=P2oq4WkwzMVColNInMbE++6oVEGQ0+5X1awiPvafb5w=;
	b=K+Yof3g8KrUM3Fr37Yawl01YgMuUA4raTAJBoI5tO+oWMbiCSV+wVnbZNEslWVsADkhj
	 ZP619anTb0HdfAdlFvO6+a7LmbHoZaZPaVgAL0ppEYO4LonfSd2m/BGiGSM0hlTP35H3t
	 8TTx7vUOObPfMW7AgfN4lJL6RsACbBrQHq/R2XPMPg1IQBxSu0JFL/CDP8o2Om87Qi0OI
	 k5Vtgl5xzGNidkiPv3MsthIBc+heGXn64xcOCmRT1MfdYbL5dBWvRh8MJ4QG4OHuPkdp4
	 cZTF2Vb48PPVGNe01b9Btb7qMHN5i/Ndzifd6O6sjOdlNhibktqnaBzpjw9x1TyfSKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SYo1IMVt;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDF2606A31A
	for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 12:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SYo1IMVt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797855966; x=1829391966;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=P2oq4WkwzMVColNInMbE++6oVEGQ0+5X1awiPvafb5w=;
  b=SYo1IMVtZYBzfQVG4480LCZpFH5IOZ/MDDOHQ9docJSR6wfSIwKompU8
   jMwv+21dWiLmQX/tM+8BLUrPw+sO8y5MN/+f8rb3xj5epbdvvI2+KbP1x
   zGae3xA2R+FAJEVE1GM0KbygZlR2zfjCOdFc+hmVif9yQkdS+9zrX++qj
   bgxV4NXIFHrTswJwXB3vdipeSjsrsY/X6xF1Y1CIPj5qTDk7k4hVGub6n
   eyJrvsf79D/tibaSNlM9e5rGwyc447QjjvCntLUBl236xGJzDBwpXZ/0x
   /DJY41iUUOac/iUIhD8jDbUlzra6f5GhmLwFHovLaa23nxjIFX8GjVBr0
   Q==;
X-CSE-ConnectionGUID: Qphk4GhWTSCypgElu1aUdg==
X-CSE-MsgGUID: O908Lm8FS6Srgzo+pGFV1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6933214"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6933214"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:26:05 -0800
X-CSE-ConnectionGUID: ekWQstZ+RCmfqqdY3M27ow==
X-CSE-MsgGUID: thaVwhwFQyOI16ksPCHQXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18611932"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:26:03 -0800
Date: Mon, 21 Dec 2026 14:26:00 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Alejandro Colomar <alx+linux-hardening@kernel.org>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>,
	Alejandro Colomar <alx@kernel.org>, linux-hardening@vger.kernel.org,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 0/2] Simplify implementation of strscpy()
Message-ID: <ayka2Ej7nJAWKcGJ@ashevche-desk.local>
References: <cover.1797803692.git.alx@kernel.org>
 <CAHp75VebHx+SrNrSxWCnVGc6LXJB=wYTt9gpbm3UGQzFBqN4mw@mail.gmail.com>
 <aykKRNUv6EK_fF1M@devuan>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aykKRNUv6EK_fF1M@devuan>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 12:21:55PM +0100, Alejandro Colomar wrote:
> > Date: 2026-12-21 12:28:08+0200
> > From: Andy Shevchenko <andy.shevchenko@gmail.com>
> > On Mon, Dec 21, 2026 at 12:03 AM Alejandro Colomar <alx@kernel.org> wrote:

...

> > You forgot to include maintainers.
> 
> I forgot.  I was focused on not messing the In-Reply-To header field
> this time, and forgot about adding Kees.  Sorry!
> 
> > What `get_maintainer.pl` returns to
> > you?
> 
> $ ./scripts/get_maintainer.pl patches/v2/v2-0001*
> Alejandro Colomar <alx@kernel.org> (commit_signer:1/1=100%,authored:1/1=100%,added_lines:14/14=100%)
> linux-kernel@vger.kernel.org (open list)
> $ ./scripts/get_maintainer.pl patches/v2/v2-0002*
> Kees Cook <kees@kernel.org> (maintainer:GENERIC STRING LIBRARY)
> Andy Shevchenko <andy@kernel.org> (reviewer:GENERIC STRING LIBRARY)
> linux-hardening@vger.kernel.org (open list:GENERIC STRING LIBRARY)
> linux-kernel@vger.kernel.org (open list)
> GENERIC STRING LIBRARY status: Supported
> 
> (Should I add lkml too?)

To answer this Q: use proper tools like `b4`. That will give the ultimate
answer to the Q of everything :-)

> > Or do you use `b4`?
> 
> No.

-- 
With Best Regards,
Andy Shevchenko


