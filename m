Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913515;
	b=4h6dPJMrUkVWbmgzHHnkhU87/HVKnFHt3MDC0v/y5HdNu1jT8HOJPR1Sq1tiqvX1vjxP
	 uDL6HDKleyuZR2o/ISKrujC3exQvB8ler+/7BzflawfIqKwlIHhvbhvaAoBAyd8OnGk9h
	 EyjHB9iO5itoPA8Hf8mnwhRtoLOiIdgvJ91g2NRqotxhNUpXafquvIMC2I7qcgudoKjEU
	 tseq2OaPQEUi60pW5yIJAZIlvuk6qVY6q+lfhix2ULyRrRsOvQASr5X3ARj5hMtMa8ura
	 J+a5n39al7EbYZANllVT6wy5mgA9oWjoES2Hp1IqY4oXhOc0YXj+KdYQPbXowE6D1tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913515;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=R1f2vLEhf6nBShP6BIQiMtkF7FeqlQRsX3vazRekWcQ=;
	b=HngR3u3zH5OlSbH5NCZm4C/1Z1SD8gGyMNMm8Wkj6m8sVU0zNrtd2y26fS1mbmaCKfto
	 LZHXmNg+s863P5ChI1wukxGnnvvWpLEy7ijbeeFwrtHZkzxaCqh29i0FBa19QHpETI2S7
	 jVegJBBz88m7RwDQHvBE2mOKEUrdPU8Qq8ndiytyah75jMRA/subgpWgIaOLoio63UqN8
	 FZ67Qa540Qx/ZPKzbGrVHcU9/fAYQ/b2NUKK88V9KTowvNoxV23GYSeil7UxVAk/AaLpI
	 fYZQruEsalHdR+q9calff6m57rC8rH3e6nKiTVECklhFkqmiO4h1yg1LR7nxhJM66ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jpObejOG;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876C6606A31A
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 14:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jpObejOG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796913515; x=1828449515;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=R1f2vLEhf6nBShP6BIQiMtkF7FeqlQRsX3vazRekWcQ=;
  b=jpObejOGuexFl4MlBwrzMZ8ycRhRiar7aliGjhr5LsID2QPi1wug/U3T
   JjjP3IaRajDTv9oax+m6obpVgqLELO/ne1pyCBN4gASf9CminlI9Q2nO0
   b1aRRkMW+vp7oMxo7IhvscoDCDXu9rYbRzqTuLRxXVvfXVrqjE2tCsjBq
   xuW8NwCJ0ov0RRpz22Q68tQM+BPbLOpoQFWFazhN0oeGYk+lrGQCSzbXi
   vnPuUitsAFXsnmMo28lKMhkOckezZzDIb0rlehjZnuh5ETmIH+bHWsTSc
   gAXvo427gH8gZiepOR5pPFCcwbzriHEUcPVXTlZE0MkTTVv8SppDO6MuB
   Q==;
X-CSE-ConnectionGUID: /s6YPlfVTmymDGO5xbzmIQ==
X-CSE-MsgGUID: FwbFGkwESkeYbHUMvSnTNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5816938"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5816938"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:38:34 -0800
X-CSE-ConnectionGUID: S9dxJuUERPuxNi9W8ymIiw==
X-CSE-MsgGUID: w9ahdotWQdmXcne9D+QuMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15616283"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:38:33 -0800
Date: Thu, 10 Dec 2026 16:38:30 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Preetam Sundar Das <daspreetam4@gmail.com>
Cc: kees@kernel.org, andy@kernel.org, linux-hardening@vger.kernel.org
Subject: Re: [PATCH] lib: add KUnit tests for parse_int_array()
Message-ID: <axq5ZiTzKaLEFQl1@ashevche-desk.local>
References: <20261209224313.93511-1-daspreetam4@gmail.com>
 <axq5CB68Siuv6eYV@ashevche-desk.local>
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
In-Reply-To: <axq5CB68Siuv6eYV@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 04:37:00PM +0200, Andy Shevchenko wrote:
> On Thu, Dec 10, 2026 at 04:13:13AM +0530, Preetam Sundar Das wrote:
> > Patch adds KUnit tests for the existing parse_int_array()
> > function in lib/tests/string_helpers_kunit.c.
> > 
> > Test case 1 - tests for comma-separated integers
> > Test case 2 - tests for integer range expressions
> > Test case 3 - tests for empty input
> > Test case 4 - tests for invalid input
> 
> > ---
> >  lib/tests/string_helpers_kunit.c | 31 +++++++++++++++++++++++++++++++
> 
> Wrong file.

Ah, I see now. The implementation is not in cmdline.c it's in string_helpers.c.
Okay, sorry for the noise.

-- 
With Best Regards,
Andy Shevchenko


