Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787646;
	b=deRpzkgN4kjBFQFuPRMVAdBlYmSvwtUS/G9C6THBEkg4PVaWekouv470eKjGKEun0nO1
	 MzN0ovhYGuS9r9t3d5rw9ouYK/k4Vl2bWjcMr0XaOn4Slnmeejo7/8Ly+Vr/FBhAnoI8U
	 mm1fiKfMkf5vC7m0AHfFCNOQs4xsnh9Ue2gvNlXd2LuC55kKDe9qsc7FLC3h1+2aFcUxM
	 vwRR+r7lHR/RLwJnUOHLOEx6u/sOtNVuygiyMgwXEZ/39k04DNLzTNvcx1Dm0IMmROmCm
	 gDo+n9uWW04Y0WlgaKEqy1GHPEzXtSypVYXxydYDKZf9AJWmPc2nLvrYhEv/zreieyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
	b=Uxdx5s+t7Et8PNfRNU6P80+yRtXcPNLBVzvaVirf1+RnRdO/0pEjKmB7HPzRkShLHOwZ
	 g33VV/plKSdXEmPK9aTtEKrehomybS0L1Kgz5wyaozjucO6xe2EYs0zWnuqMk4L/qL2EX
	 9uKwTKkYHK+Wmbo1QhFeCUNKdx2mHipCvdUPWEyaeTXK+W1BFJyPLYR/xHrw6cims1UWu
	 vhj2+zjhqt/APUVMUrtQwpa4v1XPiZ9Z0+pnbwbfHtCor22aWR3KetYvAdXnOHUXXJCoD
	 kpk1P9styYi5O9CfPHWg/TML1Lf2bGYHyvopc3y6Es6CIxEfSRylgscM3Ngvn9SHsUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HRixpeG5;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1746C606A32F
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 17:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1746C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HRixpeG5
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso2109201f8f.1
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 09:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787643; x=1798392443; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=HRixpeG5ptoy4V9/5JHLPg5M3Hq9X9qF+CsuPmo6G7/94Pz5UXjUwFLRAHs+MPTdZb
         9T3TY5jmBTh3uaSkEc8Ttd7v+yaS8SNHKR3GFectAp0+PNirpw1ha1aFEiJ1Bfq7cz0I
         2HE5A5X/o2MPFPKcHLiD3jdWlB4pEgorzDXB4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787643; x=1798392443;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=G3LXmXNb4KUStPyx1jzOFfp2g2pDAdBKLMAWdq4eoyzKjvbSJLAVpJPlBJqaT9tU+r
         hqLMwikauQQA2dWGY94ciB6Q1oFUqXDKIy9JVynfHaE7gpdbcqSSwxtVlAEXwRQErYdk
         tATtvnp3T/BYaMFQTxm23K6DBG+HNeP/jDq9DuKRAm3TmmoKb80jqIjQNbHjivg9WHdF
         xbC2B6LZd2vaHJKJq9PJ0vlEXEewK8+OU3GftFodmPrMVjYuoba3vfwQaQOQACAtTW9m
         MXTRtCCuEXpUZmxCavgVCbWvcjksWlWkNLOPKhhw/sBS+zVcBdQE+gaxZ8D8A4DCB4dL
         brdg==
X-Forwarded-Encrypted: i=1; AL+hErGvDhiy6vbVN+byZtSwcmDmWi2bBl7EbMstcJ3Ocey6AFuzN3Tcd5+X8V8JXydNrBxngljzQX4cpg835pNVwlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd0U96YmJjwSwY31gWZ/tkHemfJackRtJd4t651nmn57P+rxIo
	VpwhF2AOANq4IsMbR6jskxYkcCShIEI1rRA47V0GnaK34JeUAQ58ayjjRcO9UArGSQo=
X-Gm-Gg: AZFdTZdfClaQHdx+D6jAODpv+WpKPnv5Iv5uP9AoADEWDXk8JX7BnKym0My6wR7uzV9
	qnm6DDP9Xz+JjWlO9kG/giva/wr+wK+eXxLUHpyMmaiz8vK8esJkhEl6KynC+bsjVVtYJPKAa6G
	D3TlwM1+97JYoiuVk9rzOpSchbkV7cIQwbrzrbnKr8C8DefafhenYekC4Kq05+D0UnAOZ3usSQg
	m53OnWWGqS2k5tFtNOU9HNE2yxJjBKGLJ5T8+BlqWQjrAvQCj9ZqA51P0s4aTGUPRms7CbQm4CQ
	b6mhN8MTZ8Z2wbjXBO6DTKJcSlNj0sPmDxSuJ1fbjzH5K46ci54D6hdBkdqgbw5cIjvxBc0B281
	5JcVDAG3Cp0aCNKXj+mwnaSG7VZJJPS5koJ7fBb84zrNWfUru8aLwiAD7UoGrm3G8OwdpQX/dvC
	fK36fjcKYB5U+1RGqrSzTCOfANWXBgC2Wyt5sMBxPygiun91pOCGSVWxbHiVx7FpHBlqi4vA/dF
	XVCboR6fo5Zu328F37wAxD2pPffn7vAaZ71q9tK0PCIoGDsHFqX8+kJD+eAzuaDWoyq6AebUN8Y
	FjYtooYRHs/Ic6n7vSvyQ2RGCaN/DpJd/RKhdexUsJpir34a8daTv8Tunt0re0Vt2OZWWRE/nlR
	EhP/2BICigpD9bM9o/h6/fWAe7+vd3KQUwOYiJCGK/FSZkVGWHShkMulbIdq2pOFcbeYAL4DX2O
	6VItHOGyOayN15eUIhAJKg2Q1ztFwVPUOCV2dV9uESQBzdiA+kDs/ZViyXGJpyt/fVd+YuExESu
	u3B4Wao9OCJk7QaWV6VNDuwdqDtvpyTOjWNCa1soZ8=
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr26898835e9.11.1797787643438;
        Sun, 20 Dec 2026 09:27:23 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm64234695e9.1.2026.12.20.09.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:22 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:20 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 1/5] mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
Message-ID: <bf54fdd073a21193179849c7d952830960c993dc.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

MSEAL_SYSTEM_MAPPINGS is in security/Kconfig, but it's an mm feature,
it's implemented in mm, and changes to it need to go past mm.

Let's move it to mm/Kconfig, next to the other VMA features. No
functional change.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig       | 21 +++++++++++++++++++++
 security/Kconfig | 21 ---------------------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/mm/Kconfig b/mm/Kconfig
index b0b8bbf8d9b6..ceee5d051882 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1346,6 +1346,27 @@ config ANON_VMA_NAME
 	  area from being merged with adjacent virtual memory areas due to the
 	  difference in their name.
 
+config MSEAL_SYSTEM_MAPPINGS
+	bool "mseal system mappings"
+	depends on 64BIT
+	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
+	depends on !CHECKPOINT_RESTORE
+	help
+	  Apply mseal on system mappings.
+	  The system mappings includes vdso, vvar, vvar_vclock,
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+
+	  A 64-bit kernel is required for the memory sealing feature.
+	  No specific hardware features from the CPU are needed.
+
+	  WARNING: This feature breaks programs which rely on relocating
+	  or unmapping system mappings. Known broken software at the time
+	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
+	  this config can't be enabled universally.
+
+	  For complete descriptions of memory sealing, please see
+	  Documentation/userspace-api/mseal.rst
+
 config HAVE_ARCH_USERFAULTFD_WP
 	bool
 	depends on 64BIT
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..1679e8d009c3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -49,27 +49,6 @@ config PROC_MEM_NO_FORCE
 
 endchoice
 
-config MSEAL_SYSTEM_MAPPINGS
-	bool "mseal system mappings"
-	depends on 64BIT
-	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
-	help
-	  Apply mseal on system mappings.
-	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
-
-	  A 64-bit kernel is required for the memory sealing feature.
-	  No specific hardware features from the CPU are needed.
-
-	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
-
-	  For complete descriptions of memory sealing, please see
-	  Documentation/userspace-api/mseal.rst
-
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1

