Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618532;
	b=BWW2wFEoF016kZWVtZZCPpysFnCnexYeWwqL2SnbAGy9ZaRux5tpQTzqop3RvGpYkacy
	 ybSq1vqlWM2VhlWC0c36268u9NGi3YGJ6abhjVv/gpO3MUV4F5Oc4wThghFLZUwEhwXfh
	 HMWh0Ai1r+eKngeda18em4jdoTGgSqJaIpZk8Wnt3ozFLy+xwpTWoIhiEPYdaFkKapEBb
	 qZPhhgd61sc0Ko5HAcanQ5Cu2OMKmfWFE6CtWiKH0j47UCWu4uIASAtXN5QxnI7ohw0Ap
	 scwX0sNUQYXDGDK9+hVq7z5KM3pKLgHIvGesA+bafn1bFXkmFIswicmzZUUo+eHn7FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618532;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=EnrP0YX04sYgYs+zdovgJL4FUwZ1xxVtL8Oktk2WmYo=;
	b=YJWkwFBVwcFjClEFcIggtNblohvUDo8/Vw72gxt4qOT8D98+gLu3sUA85aGMJ/8onfwo
	 wKnKTpmIEYRUEg52B0Dtb3PRJS076xhgQ67kR8YY1tzovjPEpRQWRNTTy8esTW3P5ohyR
	 7CtmQgtGeGfClt2c/mvimt+A9PinD+1in4ZGf00NKuwn10h2A/CC3SbE7oDizHwEFaECR
	 Zc2Se11goqqNSemmWCSKlakvVATMUolggVhC6eATpkPM8EK2lHsHQJiizARznaaZgJ3og
	 azX/Hb2vTpdPcoEn8arRx3ZIF447ivf8otC1YOmpEoPBZoZ/mbkT8H3G3d8yZ1nWdlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PIHN8m63;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEA7606A32D
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 18:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FEA7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PIHN8m63
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797618530;
	h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:in-reply-to:in-reply-to:  references:references;
	bh=EnrP0YX04sYgYs+zdovgJL4FUwZ1xxVtL8Oktk2WmYo=;
	b=PIHN8m63iPBRdj3DdcVEN5s8zUqY5rIMhfq9U56frIkbupVoX/xQ4hY+RESehAyDlm2NAq
	926BrAtE2BbbFJjQMDoOS9s6BWCt9Fjx8R5q7/Op71rQOUZsFyZ7dSvFr+fcWCmueA6xlr
	1wGckh5C1Pif138IcbtUT+SIR9tkfQc=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-271-HV0V_pZAN1OJmH08WOyfnA-1; Fri,
 18 Dec 2026 18:28:45 +0000
X-MC-Unique: HV0V_pZAN1OJmH08WOyfnA-1
X-Mimecast-MFC-AGG-ID: HV0V_pZAN1OJmH08WOyfnA_1797618522
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 119FB19560A5;
	Fri, 18 Dec 2026 18:28:41 +0000 (UTC)
Received: from tucnak.zalov.cz (unknown [10.44.48.3])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 12F7C421;
	Fri, 18 Dec 2026 18:28:38 +0000 (UTC)
Received: from tucnak.zalov.cz (localhost [127.0.0.1])
	by tucnak.zalov.cz (8.18.1/8.18.1) with ESMTPS id 6BIISTWX3091343
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 19:28:30 +0100
Received: (from jakub@localhost)
	by tucnak.zalov.cz (8.18.1/8.18.1/Submit) id 6BIIRuAU3091339;
	Fri, 18 Dec 2026 19:27:56 +0100
Date: Fri, 18 Dec 2026 19:27:51 +0100
From: Jakub Jelinek <jakub@redhat.com>
To: Kees Cook <kees@kernel.org>
Cc: Kyrylo Tkachov <ktkachov@nvidia.com>,
        Andrea Pinski <andrew.pinski@oss.qualcomm.com>,
        "gcc-patches@gcc.gnu.org" <gcc-patches@gcc.gnu.org>,
        "linux-hardening@vger.kernel.org" <linux-hardening@vger.kernel.org>,
        Jeff Law <jeffrey.law@oss.qualcomm.com>,
        Richard Biener <rguenther@suse.de>, Joseph Myers <josmyers@redhat.com>,
        Martin Uecker <uecker@tugraz.at>,
        Peter Zijlstra <peterz@infradead.org>,
        Ard Biesheuvel <ardb@kernel.org>, Jan Hubicka <hubicka@ucw.cz>,
        Uros Bizjak <ubizjak@gmail.com>,
        Richard Earnshaw <richard.earnshaw@arm.com>,
        Richard Sandiford <richard.sandiford@arm.com>,
        Marcus Shawcroft <marcus.shawcroft@arm.com>,
        Kyrylo Tkachov <kyrylo.tkachov@arm.com>,
        Kito Cheng <kito.cheng@gmail.com>, Palmer Dabbelt <palmer@dabbelt.com>,
        Andrew Waterman <andrew@sifive.com>,
        Jim Wilson <jim.wilson.gcc@gmail.com>,
        Juergen Christ <jchrist@linux.ibm.com>,
        Dan Li <ashimida.1990@gmail.com>,
        Sami Tolvanen <samitolvanen@google.com>,
        Ramon de C Valle <rcvalle@google.com>,
        Joao Moreira <joao@overdrivepizza.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Bill Wendling <morbo@google.com>,
        Osterlund Sebastian <sebastian.osterlund@intel.com>,
        Constable Scott D <scott.d.constable@intel.com>,
        Siddhesh Poyarekar <siddhesh@gotplt.org>,
        David Malcolm <dmalcolm@redhat.com>
Subject: Re: [PATCH v18 2/7] kcfi: Add core Kernel Control Flow Integrity
 infrastructure
Message-ID: <ayV7J_JSlR91aLwW@tucnak>
Reply-To: Jakub Jelinek <jakub@redhat.com>
References: <20261217065331.too.717-kees@kernel.org>
 <20261217065339.314033-2-kees@kernel.org>
 <5F7D0C5A-1F6D-4E85-96EE-2D5938356374@nvidia.com>
 <1797499030.e042b2231534b8b0@kernel.org>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <1797499030.e042b2231534b8b0@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: z12HN3TKGhaINQKAIP8z5-nUx8BvdS5EfHJRV4wT3T8_1797618522
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 18, 2026 at 10:07:39AM -0800, Kees Cook wrote:
> On Thu, Dec 17, 2026 at 09:10:27AM +0000, Kyrylo Tkachov wrote:
> > I'm trying to review the aarch64 parts of the series...
> 
> Great, thank you!
> 
> > ...New RTL codes should be documented in doc/rtl.texi with their semantics.
> 
> Ah, yes, I missed that one. It'll be in v19, next to "call".
> 
> > I'm not entirely sure what the new code means in the context of the GCC IR.
> 
> It's a CALL with a check in front of it: (kcfi CALL TYPEID) loads the
> type ID from in front of the called function, traps if it isn't TYPEID,
> and then does CALL. Only indirect calls get it. If there's a return
> value, it sits inside the SET:
> 
>   (set (reg:DI x0)
>        (kcfi (call (mem:DI (reg:DI TARGET)) (const_int 0))
>              (const_int TYPEID)))
> 
> Passes can treat it like the CALL inside. It's a code of its own so that
> the check and the call stay a single insn. If the target could be spilled
> and reloaded in between, the call would go to an unchecked address. The
> start of kcfi.cc has more on that.

Wonder if it wouldn't be cleaner to use a parallel, like
(parallel [
  (set (reg:DI x0)
    (call (mem:DI (reg:DI TARGET)) (const_int 0)))
  (kcfi (const_int TYPEID))])

	Jakub

