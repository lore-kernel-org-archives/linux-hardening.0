Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923409;
	b=lZ4k8X1sOY17L3rAePhaD8CfibfZRyMmvJWkQKMH/ThlYvvct8NXK5xJ7wVwnPA9Ern5
	 QQnHpTTwalHyJCjqTSmI2hPfrPJmo04q74GGm7TR4WLIVTOX98w2Dxl9ngqaPeFOFL5+T
	 +7vYrAZh2YL+XjJqH2YgBJvaKsNZdq4Rsop8oSYBtDKFHE4JUM1uYKakGRf0ohPdwuPr7
	 hl/cCWLAAdadwk2H/MVMSLDQ4ju9340zNaxzlFDx45p7gmZ/z4zDALpWyMSvt0Xd2b+AL
	 TP2KdiGiV3AbwXq65BK5WUxV5BCN4/G6AZhOzZJZoQKjpHSod4TOm1aqSUaqrUtnJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=csLZI2yY4zqemnJRIEzhxgzz4vv3g35BCa0l7PejZMk=;
	b=rhjzBvc5zzare6HMZpj74wjDaA9bFkcWginunT9B/uxwx/6zht36p8BxUJuR2pP4kbU2
	 jvu7cJ/CdG2amemlKXpJOE2zXRAclwG9YqWMsCjNQuXL500yAsu5izg+Ze+KJppLT7vxY
	 9EmiJIs9/xFQ6ODgtJnYoyXo26KKTB6aTQvWOGiuoW9m+VOtnq54bI8EyTULHThWSgl+8
	 WNDz3JqXcgnOYQAMleeqe+lg058b1vWTLnNbJQ7U6pYKPHj1qHDhiWqNhygCX4rDM+Ww7
	 qeM1d3nHfAtECSX6sNJBW70tjaNYE37aBJcMHuWiEyEn3N3Wdnt1ZQuzILKSzRANoeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ZAP+Be64;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E62606A334
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 07:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E62606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ZAP+Be64
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so3835445e9.2
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 23:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797923407; x=1798528207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=csLZI2yY4zqemnJRIEzhxgzz4vv3g35BCa0l7PejZMk=;
        b=ZAP+Be64Ts+YMlunZXAtP2ZzlCBMSTxwQF9KqGwPY05Pi5wi/VcR8WLk8GM2jXyJ5X
         MsEpZ+77mjITzMXiv03SPYroy+sLhlQ2M+veFh2y1QPDwUn9l5BL4w9bfM5Xlmr/jfr/
         5nID2y3Y67FlW/XU/kDNUHtMli4UIawQ/WzEKQpQHBcLNBYJKWp4HZm/QeX2nPcPyg68
         4vAEoGNMCEXtIYTU8Gwu97lLLgcPNrdJ5Yl6BwzByeOFUk6N/+s3qsJl94rs6MdbRAPH
         u+5N/lHpaFiyOfC9Uc+QdA7guOwZXV42G+//56XcAKOba722bdPZvMvvI/P2O6zKX6x8
         EEcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923407; x=1798528207;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csLZI2yY4zqemnJRIEzhxgzz4vv3g35BCa0l7PejZMk=;
        b=hXCSQ1QQxOC67kuaBJJf6DnAXg+uR0zbWGQ5RAjkSejY/IobfjOzs2JddZ3Hfv1W40
         F7bjyKptmTtxLOdqTSELJ3WqikS2zQ504j+qN0laZIu5grArRfaQJ0Y0UaHneLPc+NUN
         ye5I8GGSL4hglS0CXvbM0kJnjTXyK6IZyNXH1+EiX690qUWyz9DZQ/W7IfVVIZgw33kk
         RUntEY9kPOerirQrsXE+d/f83tmX/9QOvwyHh2yHOvEuWUmWBQY4wmeoe/qItmVsa93N
         AIVaoyH8TYCWLUvs3Tnu6fjKl+xz3yXTrS6KH8wWP3nZuX4PSQoYbSvrnsYvW26VRGx3
         uwvQ==
X-Forwarded-Encrypted: i=1; AL+hErE9TzhWsePHBv3rqm2GkRVzg/wF5uFG6/l3ifVd6i9tQmDVWCu3UJJEzuZPmrflL7b4+T1y5LnKetN0yLBLudo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT11lxcGX/1i6P3tZtnUiVG7nGe6XhqWJxdcjndZKw706biujY
	CTQoaJ5LYPlmLGI08GAzNcZncTo0oS7uJ9Yo+fFPYxZJivberpYbrcAUK0Uh1AE+4YM=
X-Gm-Gg: AZFdTZfgLH3JAzIFbnckTNzqMjGbX2T8R3K7Pm3hYXDdVYvHIHtYtthL9Dj1zdeFHEx
	MYavqzLjdM2aPaisLFwpEzw7eZT8S/amISBRiZB7tPWFyJYrky7Lu7c3gTxmq4hYozzgObKUMoN
	5IES9J9nYSmsOLTGgSFMyMq+FKomX66jtuhf8TbvzYx/vXXPZk4WN1dSDWk/bAmp7pRhFR28dKh
	ySmImB+/1mKMc1nl1OfSmDw6n6hnJJublAKtDEoFVs57rtrXFFxonLYw48vqqYNT6UdV+4up/iw
	5k7UOQO1ndZYWqYyy4/VHOTYlT91P5W20AndB4Rvr9dCV/aqkLdSCV7UCvJko0l+EzWOKz/t3Xo
	wcPbeX6z5Gx434+WrszgwwQbiBHjioGt5rOzVsFDlsVvYBGAhN/coBkbJuiIc0dWyGMVqmu07kD
	Tv/rc1UGiAnoNBeyc1E1RZr8a1nFLI06oTd7C3obc3G/6cgCQa9rfL/56vy6dseqSd7ANyaYvfE
	AUgdEFjtPa3vi/TIS4j7NuKs+hj05ANW0Z2fU2VEJgTNA2g9SVWOT49mjCyUVSXMYRhK3pe2adY
	omH1a/cMfdXrJMqRQWeqaLmfDzm/KJERIJY06R/mxcMMY55ZTmwDEbLhygBQXrHf65MXlN/vcTS
	o42o5YDFcs2dpyCtWMOhqLw2bcLLJ0aF6A07kA1fTGjuo5ZlUUDxIgSH1IWviO19kN1QJpXyFJM
	R/i/vwNqP0NIQNmbhVvbgOETejAGiA
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr19187585e9.6.1797923406611;
        Mon, 21 Dec 2026 23:10:06 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212433sm61553455ad.15.2026.12.21.23.10.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 23:10:05 -0800 (PST)
Message-ID: <77264e8c-c1fa-49ed-b005-90afb2065ec8@clyso.com>
Date: Tue, 22 Dec 2026 08:09:58 +0100
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 12/30] libceph: follow pool migrations
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
 <20261221-libceph-ec-direct-reads-pool-migration-v2-12-4de0cb4bf3e1@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-12-4de0cb4bf3e1@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Mon, Dec 21, 2026 at 04:35:10PM +0000, Alex Ainscow wrote:
 > +	checked_pool = t->target_oloc.pool;
 > +	if (force_resend && is_write)
 > +		t->ask_source = true;
 > +	if (calc_migration_target(osdc, t, &pi,
 > +				  force_resend || t->ask_source)) {

Hi Alex,

With this, a watch no longer follows a pool migration; v1 did.

calc_target() also runs on lreq->t, and a watch has
CEPH_OSD_FLAG_WRITE, so the first force resend epoch of the migration
sets lreq->t.ask_source.  Nothing clears it: the clearing that patch
13 adds in collect_migrated_requests() is for the request's copy of
the target only.  From then on recalc_linger_target() always gives the
source, also in the loop that patch 15 adds to
handle_migration_redirect(), and after the migration has finished.

I mapped 6 rbd images from a replicated pool, migrated that pool to
another replicated one and waited until the migration was over (two
runs with v2 and with the fix below, one with v1).  Pool 16 is the
source stub here, 17 the target:

   LINGER REQUESTS (v2)
   osd3  16.dc4edf76  16.6  [3,5,0]/3  rbd_header.12c83c4524fe  WC/0
   ...

- v2: all 6 watches stay on the source.  Each ping goes to the source
   and is redirected: 24 pings and 24 redirects in 20 seconds, on an
   idle client.  When the primary of a header's PG in the target is
   marked down, the watch isn't reconnected, as it is linked to another
   OSD, and rbd gets a watch error:

     rbd: rbd0: encountered watch error: -110

   1 image in the first run, 2 in the second.  The same before the
   migration only reconnects the watches, without an error.
- v1 (rebased onto testing): the watches move to the target, no ping
   is redirected, and marking the primary down gives no watch error.

This fixes it for me: a linger request doesn't keep ->ask_source, so
that it is targeted as in v1 (and as in Objecter, where force_resend
lasts for one _calc_target() only):

@@ static void linger_submit(struct ceph_osd_linger_request *lreq)
  	linger_register(lreq);

  	calc_target(osdc, &lreq->t, false);
+	lreq->t.ask_source = false;
  	osd = lookup_create_osd(osdc, lreq->t.osd, true);
  	link_linger(osd, lreq);

@@ recalc_linger_target(struct ceph_osd_linger_request *lreq)
  	enum calc_target_result ct_res;

  	ct_res = calc_target(osdc, &lreq->t, true);
+	/* a watch follows the migration, it has nothing to ask the source */
+	lreq->t.ask_source = false;
  	if (ct_res == CALC_TARGET_NEED_RESEND) {
  		struct ceph_osd *osd;

With it all 6 watches are on the target after the migration, no ping
is redirected and marking the primary down gives no watch error, in
both runs.

(While a migration runs, rbd now and then gets a -107 watch error and
registers the watch again.  I saw that with v1, v2 and the fix alike,
so it is not part of this.)

Thanks,
Xiubo
