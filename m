Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628701;
	b=aFfLQWrPshYVPkjs3xD0s20W8qMcTs4VXTGUWe5KXOSJd6RjOHcltvKJ/UYcfKqXOBWb
	 6dBoJFhEGaJAW+LMLnhVSSyLdjV8IXAYunIbbmFCrWgTMR1u2p8vo4C1nzyfCZYDLpFsJ
	 pc7sXfsGDTcCvTOOmPU7xr8tN0JZh8fdxxu1erpWrWHz0CUDJupL5WgjNl55/A0irf3eq
	 DL+1Zh+AFtwHWTw7CYRg/Xty9wfh9jaa7mVPM/imeROl1S7Ll+CdkB696GuUsONqSHvyn
	 hIzIawCWakuLIyIRjAqykJcf2gamqb4FNqkcGdkkvK/B6KVWRkr8o/7LWjaHxCoyqQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628701;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=GhByP+KLgOF4/CrC56z3OobhyyJsNyNIHl4ymWWNOzk=;
	b=Jkar/qzWPPC5NYp94dVVBdqBjbekAqH+XaK646b/Zn7+G8h48K7GyjOINXsmCUQ3vRv8
	 juEHBfIirhPpYtFzhq3URD1UhU5SbSo45M2+Y2gYCKIAEBe6EuMwd8Bx+eVOJ+WDYHao7
	 hf5ohlnQuykNukmqDDBghBWsDADZ9tTPd0OOWQmi4swafICPfYN7iPGGm+B4mEAY0FsS0
	 Yi5BbfHfZOqcBnGCSn4TIoobQ6Uu4qUvZafjUzq7Tw19QLBMivz7I2hM1b3eoUoR+1jvg
	 bsMA1m+MIbn1jwL49yCShBjkQi2/YBW/6VAB8M+pZcPvBznk+/U+3KEZcMy3xLtZ8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KI8qcSkq;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17393606A680;
	Fri, 18 Dec 2026 21:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17393606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KI8qcSkq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797628701; x=1829164701;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GhByP+KLgOF4/CrC56z3OobhyyJsNyNIHl4ymWWNOzk=;
  b=KI8qcSkqYwv13cyR76S/9yYIpMG4rx8/6n13RsNQTVKEsVo03xarWsfL
   Omi3YeEswBJKJYpkwrMERs/B00CVWb/rpPxD6IScIQxa6aOVBBArtep6p
   kurGPGXfuWDlHX66PvoTc5SiAspH3IC0GPT3fs7ZQty/TXcKL7Yz6q0Wt
   RF5DEeZsIseWpaHl7t0mEBjjIu7wnM386c/BVfyx62TWdcVSzFwAGMr5F
   /3+plJoGU7klLjG/tqGaPqsE7GaLse5U5ljDJQZfFZhOL/0rzWGzS6Tzl
   e18HTUYwcNeFBgyF39Y8M3zrKYQvGn8lItl4iA0iDa4KLE6NxTdsamzK3
   g==;
X-CSE-ConnectionGUID: aAE8IXAlTludCllg1rpFoA==
X-CSE-MsgGUID: tGbQDzzwS4GAS/dVFBhdqg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6843465"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6843465"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:18:20 -0800
X-CSE-ConnectionGUID: 68EkUop0QKiXEJ4Cx0r27A==
X-CSE-MsgGUID: 1/oUv1/WRomF1a3odp3CmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18261050"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:18:19 -0800
Date: Fri, 18 Dec 2026 23:18:16 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 1/1] string: Add missing Return sections
Message-ID: <ayWjGEmSSwaCJ7Y7@ashevche-desk.local>
References: <20260714193557.868356-1-andriy.shevchenko@linux.intel.com>
 <1797489676.e67c86a2087786ff@kernel.org>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1797489676.e67c86a2087786ff@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 10:41:48AM -0800, Kees Cook wrote:
> On Tue, Jul 14, 2026 at 09:34:56PM +0200, Andy Shevchenko wrote:
> > Address both problems here. Choose Returns over Return as it will be
> > less invasive change.
> 
> Sorry for the slow reply! I've taken this and sorted the conflict against
> your patch that groups the zero helpers[1], which I've also just added
> to the tree.

Thank you!

> [1] https://lore.kernel.org/all/20260422155824.769913-1-andriy.shevchenko@linux.intel.com/

-- 
With Best Regards,
Andy Shevchenko


