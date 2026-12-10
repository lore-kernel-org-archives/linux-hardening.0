Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913693;
	b=v9zMyXMT0YUK1/PdftyqDTIbo5oft5v6J07Y/YO5E0+Af7BTvQapnTUsj29dAx1jLMP/
	 fVv50EZM+H3/tVXrHOiZiApi5RQ9Ozd/IrL73uaRdlmrvPxXnL/yWBtRYs7OaoVsEPXqU
	 IRyzLuOnvpv4+1Tovq7kb+rf2fPejXazANLtmgdFDUNhAHzfzuRw+tOxImHELmWCl42Id
	 /EFZXBw6S8RPRt9+clivM03DnupvT/BSgmRMZXFLIzsRT7b5Ot8TZLG1ihE3IYngot/qe
	 YTObb9SfAgbchCZq1BoduRRURru1YBFfD5z3U2w7JW4t5t7BnQGnSGZoUiwHmRSVp3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913693;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=pFTAdq39leeAyXBtkm8C2lL6xkH1g+9Uafw3NEqH3Sk=;
	b=iXLuFvwZaLPGW9Gy4HQsxEVaudpcOwG12kZMLdiNkGRPp/w0CvHivao2A52JhjiGRnYX
	 KOBRBAXl6kOfSVv/Bcyu/2rbbh8jPmMQLGztg56hgJk+h5vj60wVX/0TUGbVeg3Uu1REG
	 NvCJ8aAC+R8ZTh4tfmfAzDs9hu3PMSU2oWeVVFOG5cRUf+v8ij8+shBNezKrZ49xqSVcY
	 mbGBpf+xY0aGARWvuYwfAwwqN27eS9VVWABJwu1Yh7nefNzA5I1eVcSdpRhJCcw89lgTd
	 44GkK54DnUzMaXvT+o6p+rZRtuagtANbNXOltjaSxJSOFHRU+wyHbQInu8aiqVhmHIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NGGEuy1b;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643B3606A325
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 14:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643B3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NGGEuy1b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796913693; x=1828449693;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=pFTAdq39leeAyXBtkm8C2lL6xkH1g+9Uafw3NEqH3Sk=;
  b=NGGEuy1bzDN2TsQMgl8TJ/glOpMxW0T/XaI61+tRgn8KvuTv55i2TPQk
   Cp5j90ImKZvZ/L9L+jWsHbupAYydHV+lKAe2cB1NRO5YVTLEhVQ8AJ+E9
   A0BDYBVNJ9b1+kUp69ceDnsiIRSdoWYbqWCTZidFpFmy1Obg0L1lLnQE7
   aR58L+kF2MsGjvLUEVI3ClwGjqIkwSfhi+6l/ywliAsbGjZ9kPJFFVkY+
   N1jVKzsgxrzivAk+Ka+Bb0HxoiBx7FIrKSX5/aUfAMaWEn0YFNeQfSmey
   JhnCXA0w4RfQK+fnVMnha5Wnni4P9SWpwaS76/Ggu7EQnWdlI19wRAja3
   w==;
X-CSE-ConnectionGUID: D7HqvqT4RcKzE8lFdD/K6g==
X-CSE-MsgGUID: KZuF35izRbGSTjL9A+uQtw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5858317"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5858317"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:41:32 -0800
X-CSE-ConnectionGUID: h5AckN36RI6NxwCTs28DFg==
X-CSE-MsgGUID: E8Ycf6lGSy6am2sxtWOs3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15401518"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:41:31 -0800
Date: Thu, 10 Dec 2026 16:41:28 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Preetam Sundar Das <daspreetam4@gmail.com>
Cc: kees@kernel.org, andy@kernel.org, linux-hardening@vger.kernel.org
Subject: Re: [PATCH] lib: add KUnit tests for parse_int_array()
Message-ID: <axq6GCT0w3eRemCb@ashevche-desk.local>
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

...

> +	ret = parse_int_array("1,2,3", strlen("1,2,3"), &array);

Make a table of input and output together

	struct parse_int_array_tests {
		const char *in;
		size_t inlen;
		int out_ret;
		int out[...];
	};

> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +	KUNIT_ASSERT_NOT_NULL(test, array);
> +	KUNIT_EXPECT_MEMEQ(test, array, comma_expected, sizeof(comma_expected));
> +	kfree(array);
> +
> +	array = NULL;
> +	ret = parse_int_array("2-4,7", strlen("2-4,7"), &array);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +	KUNIT_ASSERT_NOT_NULL(test, array);
> +	KUNIT_EXPECT_MEMEQ(test, array, range_expected, sizeof(range_expected));
> +	kfree(array);
> +
> +	array = NULL;
> +	ret = parse_int_array("", 0, &array);
> +	KUNIT_EXPECT_EQ(test, ret, -ENOENT);
> +	KUNIT_EXPECT_PTR_EQ(test, array, NULL);
> +
> +	ret = parse_int_array("not-a-number", strlen("not-a-number"), &array);
> +	KUNIT_EXPECT_EQ(test, ret, -ENOENT);
> +	KUNIT_EXPECT_PTR_EQ(test, array, NULL);

Make this a loop after the above modification.

> +}

-- 
With Best Regards,
Andy Shevchenko


