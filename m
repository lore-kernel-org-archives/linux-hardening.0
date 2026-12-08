Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750021;
	b=wGrCOOqiDXYoXsaM8qAOPAOYDUu9UCQcoP2W54PUYoJXxKDAML3ag6sEHtUaU5ncyI0y
	 NgoFCBfWSuQw7klxnttcoUtttsuHGnMZzOQ80xxdXJq9+14WbwrV/r+pYon5QFlWWj/i2
	 Yzz8FA11FXDlxqWADVKeht8lPLWRgarHyd6QvQ1/3eBF9+o8qLujWXKvYp2nwU4tljqWj
	 gTOo7iiCd0hQtDQd01nt4HyBtk2FIlRoj71PDngMPI3AJ/EqtRKLXG2IPVQ0YRrr1OtZd
	 OhkwwCmwtNK1WBKgY+oCBvnhbP6vIux7Wq3P6lxRA3TbCfSsg6wkcLKv0dPkmeZbJ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750021;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=hKBHKRNwPavepKXwmnxWJ0vXkVQSx+GSmjCzNlmxw9I=;
	b=ZNr0guwkDM2KG47g9VBPLA2+eyCsxlduIwzWfwnS84OaFhEYlbtlxjIZyjMOxQHSTZP/
	 an/w+h6MifsnXJXwQJNVf64hHJSL7C249GROw8SYsXl54bMfAfSrfI7g+qj0k9Oy8AWQm
	 cFT1F0o7TISocN10w5qNVPeVrjVmOU0X+6dy+i7bfvEpRujBoDjVSJ5ia9SRuEDWuQrN/
	 YBXPWetV3wsxORLYJkPln8QCs8ZtAZsxDACEnRZ+siEli+H80QneB0j6DpJPy0NXaYcUe
	 QvHk5e5KagSgeURZRwINPcM4/7h6wh1iUh9vXpXw7d53rim44JhF9bk5tmjKg7UDNEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kdPKEAV+;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D2A606A32D;
	Tue,  8 Dec 2026 17:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D2A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kdPKEAV+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796750020; x=1828286020;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hKBHKRNwPavepKXwmnxWJ0vXkVQSx+GSmjCzNlmxw9I=;
  b=kdPKEAV+cuB/T46jjwb19MOklAnyqgjj9xgHeykZrP3rQU7d1RSf4yHI
   /OqDIbL6zwkMFaT5PAIhLbdO6sXzeXHeZEv5wd4Y6QQWpaat2uFvRQ6qa
   HM4ZEyFcvXUj+1OvYEKB+MLsRG80hKpyu+cBJ6/U4Iu/VoM6b++E5W/tf
   9pDKS2esBWNIFa0/Mka5s06dXeQB5wXx1EMvfjqT5XFltrtVOK3wkLGJ7
   6D+JwST/XhnQ39KkakFi+7ldjvu6jqO+x/+9U+Dscv+qDTPbotIYK4BnK
   MuWh5pQDFSEC2XUsh/z10POEWHXyQYxAgR6WrWonO0Eg5MQ5JgdufUZBR
   w==;
X-CSE-ConnectionGUID: gF4z1LfGTZOwvGXcLep8+w==
X-CSE-MsgGUID: YvXZFWvzRBCLWqSMDTxqMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5616151"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5616151"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:13:40 -0800
X-CSE-ConnectionGUID: X3pdmKblSICNbDZt7psZjA==
X-CSE-MsgGUID: e6p8MGnQTOyW5+DE8Yc1HA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14974369"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:13:37 -0800
Date: Tue, 8 Dec 2026 19:13:35 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v1 1/1] string: Group zero related memory APIs in the
 header
Message-ID: <axg6v3rxer2bhJI_@ashevche-desk.local>
References: <20260422155824.769913-1-andriy.shevchenko@linux.intel.com>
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
In-Reply-To: <20260422155824.769913-1-andriy.shevchenko@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Apr 22, 2026 at 05:58:24PM +0200, Andy Shevchenko wrote:
> Move mem_is_zero() closer to memzero_explicit() to group semantically
> close APIs in the header for better browsing experience. No functional
> changes.

Kees, can you apply this?

-- 
With Best Regards,
Andy Shevchenko


