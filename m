Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856142;
	b=E6JYcbjaytWBALP9/fENIvXz9ehbaowqAl9IVCeYDcbArDzJ1I4fj+aHWuNSCaKu37le
	 6tndVjr/VGs1ZSH8pLH+TZKwO7c3J4nzuwYRCyqTEp3cYeNqokOw+Z2qKJlofSWfJE5u0
	 xfSAuMdgRWRj7gvomncDkvzYOVxCK6czWfPNaGOWNPjniujpwWpixR9q8YyCQvWQoinZ3
	 tBMJS62Fu3BHjtobJg11uv7aVFa83RCR4PXc0PrGsED1Ew8rauhY37gAu2PHLMOL9/azs
	 YMBpr6rYxtlFcFo2vt0QOklcBuZ5CTlMD3BDv5x96AWY83YD9H5YVlnsnEyCkOuV3EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856142;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=vHcepBsHS/nDhKsLKHBSLwDTpLUv99nkoOBSKdGv5XY=;
	b=QyVSqs2LegNKZ5zkJGeK3P87OTyX8jq+5y+vvU8KYuOI1NMCGJAHgCrGzdMMRp8Un3So
	 6skUOqSILAogC0Hf96j3OYAm7TPl0ZIt8d8FpihL8NhssYvmOwe21jzR8VMUjw38xhIgT
	 oS6kIDa9/0gv77S8QlIiysBVrPLsoqAu4TvJxbCXemH9+7GNafY0H8c8E6ZFz9SQrX+IH
	 IHge9mDIK1aEWDhqCgheupaXOahGTdA5acMp3ubEDfseD7lf6QPqFhk0n03BBAiKII/7o
	 JXIeToQ6joZGCH5wPE+gt/UEFa9cTYhLzAoL+5vIJ427fTwsieNP5jFJrYsVwEcKdNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hjW27pBq;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3F0606A31A
	for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 12:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hjW27pBq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797856143; x=1829392143;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=vHcepBsHS/nDhKsLKHBSLwDTpLUv99nkoOBSKdGv5XY=;
  b=hjW27pBqwBXeE78Brg3g631O10vlBL4BTjZk3iTy4TCA4TTmcGshiA16
   rVNmQ9GulGLy24D+bSFIbiU7j8Vd4LZrboEIvV2zXbjEApmF0r5hHZoca
   3lWPOviaK0le7aHw7wV9Z7UBha6K8ZE+0W2tyk1oUi+i2ebqH+827IbXQ
   W0RHta/m4gmfUME3eb7ssCB8LUFxzrEDiQaeMJ3YcNTI0SafxDSoY37M6
   AZjtMkUpqj51DwxAA8ylCGaiY/4ix4t79RKrj09hmGqV8N1QHfT1431rq
   QzwDg8MFGpGmQSOibtvngw6HS2OR9c2Ysi5lVnP2eUHhNzJp1eSOK+QaD
   g==;
X-CSE-ConnectionGUID: MATpu8uPR5S0RLtAZqNO7A==
X-CSE-MsgGUID: z23BITf5QiKvXzBcpp3EWg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6857187"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6857187"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:29:02 -0800
X-CSE-ConnectionGUID: apuCVfPsQAaTbS8h7RqnMQ==
X-CSE-MsgGUID: HY55Y1udSDKUXc9M8ezxug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18981720"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:29:00 -0800
Date: Mon, 21 Dec 2026 14:28:57 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Alejandro Colomar <alx+linux-hardening@kernel.org>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>,
	Alejandro Colomar <alx@kernel.org>, linux-hardening@vger.kernel.org,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 1/2] args: Add DEFARG() to implement macro default
 arguments
Message-ID: <aykbiRzLG6PVe7vi@ashevche-desk.local>
References: <cover.1797803692.git.alx@kernel.org>
 <8fe8d29579d30ef8b89cf0be786d7f49caebd043.1797803692.git.alx@kernel.org>
 <CAHp75VfZV1ex6bJtnp=1303ODS8hGThwAQzvU5KE+rzL4fm-Jw@mail.gmail.com>
 <aykMDSywMUEWEkZu@devuan>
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
In-Reply-To: <aykMDSywMUEWEkZu@devuan>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 12:45:06PM +0100, Alejandro Colomar wrote:
> > Date: 2026-12-21 12:34:23+0200
> > From: Andy Shevchenko <andy.shevchenko@gmail.com>
> > On Mon, Dec 21, 2026 at 12:03 AM Alejandro Colomar <alx@kernel.org> wrote:
> > >
> > > This could be implemented in a simpler way with __VA_OPT__() --it avoids
> > > COUNT_ARGS(), CONCATENATE(), and PP_ARG_2()--:
> > >
> > >         // DEFARG - default argument
> > >         #define DEFARG(def, arg)    DEFARG_(def, arg)
> > >         #define __DEFARG(def, ...)  ARG_1(__VA_ARGS__ __VA_OPT__(,) def)
> > >
> > >         // PP_ARG_1 - first argument
> > >         #define PP_ARG_1(...)       __PP_ARG_1(__VA_ARGS__)
> > >         #define __PP_ARG_1(a, ...)  a
> > >
> > > However, sparse(1) doesn't support __VA_OPT__() yet.
> > 
> > The commit message misses "why?". What do we gain with this exercise?
> 
> The subject mentions it's for implementing macro default arguments.
> 
> I guess I can expand the commit message to say it allows simplifying the
> implementation of strscpy(9) and friends, which currently hardcode this.

What about the rest?

...

> > > +/* PP_ARG_1 - first argument */
> > > +#define PP_ARG_1(...)          __PP_ARG_1(__VA_ARGS__)
> > > +#define __PP_ARG_1(a, ...)     a
> > > +
> > > +/* PP_ARG_2 - second argument */
> > > +#define PP_ARG_2(...)          __PP_ARG_2(__VA_ARGS__)
> > > +#define __PP_ARG_2(a, b, ...)  b
> > > +
> > > +/* DEFARG - default argument */
> > > +#define DEFARG(def, arg)    CONCATENATE(PP_ARG_, __DEFARG_SELECT(arg))(def, arg)
> > > +#define __DEFARG_SELECT(x)  CONCATENATE(__DEFARG_SELECT_, COUNT_ARGS(x))
> > > +#define __DEFARG_SELECT_0   1
> > > +#define __DEFARG_SELECT_1   2
> > 
> > No way. It's a non-scalable solution. Too much code to just make
> > *some* of the APIs be happy. Note, we have some calls that want up to
> > 15 arguments (or close to that number). This only changes something to
> > the functions up to 3 arguments.
> 
> DEFARG() works fine for functions with more arguments, as long as
> there's only one default argument:
> 
> #define func_with_many_args(a,b,c,d,e,f,g,h,i,j,k,l, m...) \
>       __func_with_many_args(a,b,c,d,e,f,g,h,i,j,k,l, DEFARG(42, m))
> 
> These are the majority of functions with default arguments (it's usually
> just one size argument that can be omitted).

So, then add the summary to the commit message.

...

Also, where are the test cases, please?

...


> > I think __VA_OPT__ is not such a bad
> > approach,
> 
> Also, the variant implemented with __VA_OPT__() works in the same way:
> It only decides on one specific argument.
> 
> You could decide on various arguments, but then you need empty commas at
> call site:
> 
> #define func_with_many_args(a,b,c,d,e,f,g,h,i,j,k, l,            m...) \
>       __func_with_many_args(a,b,c,d,e,f,g,h,i,j,k, DEFARG(7, l), DEFARG(42, m))
> 
> and call as:
> 
> 	__func_with_many_args(a,b,c,d,e,f,g,h,i,j,k,)
> 
> This is something NAKd by Linus (and Kees, IIRC).

Hmm... Any pointers to those discussions?

> It can be improved by
> using the 'default' keyword to explicitly ask for default parameters:
> 
> 	__func_with_many_args(a,b,c,d,e,f,g,h,i,j,k, default, default)
> 
> (it needs a more complex implementation, of course, but it's doable)
> 
> But that's not perfect, so it needs parenthesizing non-trivial
> arguments in the defaultable argument, which would mean changing around
> 1k call sites, which is too much.  Which is why I used this
> implementation.
> 
> The thing is that, for being able to associate a default value with
> a parameter, we must name that parameter, and once it's named, it is not
> variadic anymore (except for the last one, which can be made variadic
> with x...).  So, for anything other than one variadic argument, we can't
> use DEFARG().
> 
> I'm trying to get the default keyword to work better, by not requiring
> the parentheses, but that'll take many years (need to convince GCC,
> Clang, and/or ISO C of adding a feature in the preprocessor for
> comparing tokens).
> 
> > just make sparse work with it.
> 
> Hmmm.  Yeah, that'd be interesting, even if just for simplifying
> DEFARG(), even thought it won't help using it with more than one
> variadic argument.

-- 
With Best Regards,
Andy Shevchenko


