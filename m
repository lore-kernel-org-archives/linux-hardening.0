Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913421;
	b=rggAAfTYk9rp4nxXEeseB0BBsKrdF5WpYjyGHQl9WXDD1rjtdx2DoaFux2hOKEpBkj7T
	 IfBtF+xGFxqU259myZujqBUZ9SirHhv6Znj7mCOIlmkEw3q4RpALhs0KZG1/4PRlc+54g
	 UlTu1meHlbJObHXCLB/ozfay1Kr2CzUCgdc9QKgCmhQwyZ9ciKBdxMS+gVluI2SPQfoo6
	 Kh8W0Svlma37Q8cql5Bhx+Sg3mCx3FWZupHSi2/7sCxaFY1SjLEdLnqCM+ph1M++CtWhz
	 SIZaOhQPFRyhV3KEkkTNOilzeROEZV3PsU9sLj1erRmm7xvKTNRVx46OHM8uXdgJ87w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913421;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=rZY7Px3qmM7b056tEHaRbBzGcNOlQX0VXp0NpOcLCPY=;
	b=iNcQb9RRLQuPr/qEp0R+n8wA9SZRtB/uP/bNziPvP+vEKwbRGotxSK2fkOkDVR3LUZij
	 /WNRs+EP3Syls4PicNExM+mL5vsEv//SZ14/ob0nCdvLNaKZGAdrLQLeXLy5qbrXoxdBV
	 LmpbJBMetu/Cq0rBa1nzWglUrOyekLQTYOK8nd47WDvF5m/pFfjKEEpy6BKQUCzW4fXeq
	 riJ/EcWXxAG+eaiLK60Eot6GH3NPF/j3Cb6Z/ekvnN+D7UCimeZU05LvO41hLSD4ZFImb
	 HjU+Gi4M/hQL/nEch06QiE3MXIi1nYNFNw9DqvuRClwiPi6IY/zIqp3mUPyuU25Rw4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q3E4emPC;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE677606A31A
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 14:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE677606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q3E4emPC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796913421; x=1828449421;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=rZY7Px3qmM7b056tEHaRbBzGcNOlQX0VXp0NpOcLCPY=;
  b=Q3E4emPC+8r+4fNeMxGM70rwkO7PpJF1f1+g8sYFheM1ls+rGsujOR6E
   CwaqYK+HMk8KLm5G2MfBMmWhiEpPGQwxvIMLdOKzstYdsai9Rq7kDKYf7
   h9LSOAqr/78swdxu8Yqf5yWxBhT5DUPQkNbn0G/ZVcGlHPyPvvzW3Y3+x
   OYS5qRDkA7VsehbixKZgnVxPVHGl5oFu3hUzB+Xt8mZ/wJA0jt/KVa/6I
   SZSJIIhN/BQ74GzFz4/qpIuQg2sAIs1rZxVCudu0/M/ac/Q9+SjmUoDKj
   qT3NdpBTfQ4jr73sUO9WWzDSo/EQsZzIPmUWEey8nim5xj4Sp+jO+Ay8R
   g==;
X-CSE-ConnectionGUID: 837LBZvwT+2/P4cfvt4X1g==
X-CSE-MsgGUID: cr6i3MoQSfa8F8fWqEuhZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5917798"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5917798"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:37:01 -0800
X-CSE-ConnectionGUID: shOqKMqZRJqlh7+S2V7Rlw==
X-CSE-MsgGUID: 9K1cW6l8Q3m7WptQlESyuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15491132"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:36:59 -0800
Date: Thu, 10 Dec 2026 16:36:56 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Preetam Sundar Das <daspreetam4@gmail.com>
Cc: kees@kernel.org, andy@kernel.org, linux-hardening@vger.kernel.org
Subject: Re: [PATCH] lib: add KUnit tests for parse_int_array()
Message-ID: <axq5CB68Siuv6eYV@ashevche-desk.local>
References: <20261209224313.93511-1-daspreetam4@gmail.com>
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
In-Reply-To: <20261209224313.93511-1-daspreetam4@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 04:13:13AM +0530, Preetam Sundar Das wrote:
> Patch adds KUnit tests for the existing parse_int_array()
> function in lib/tests/string_helpers_kunit.c.
> 
> Test case 1 - tests for comma-separated integers
> Test case 2 - tests for integer range expressions
> Test case 3 - tests for empty input
> Test case 4 - tests for invalid input

> ---
>  lib/tests/string_helpers_kunit.c | 31 +++++++++++++++++++++++++++++++

Wrong file.

-- 
With Best Regards,
Andy Shevchenko


