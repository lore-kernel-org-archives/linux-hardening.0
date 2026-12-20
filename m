Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787648;
	b=LQeiKCu2XdovOJYqA5ltx1zsqxRI3Vex29BzMJe1jPj7vhDHG3rwFoUuiOBM5A3Xb+v9
	 TXzD+KBH4NFnscXvBG8KkzJMPCyr5quN8wVtkHx27MPY/l1lJfWhVChgjQfObyTMX7kla
	 LRO1x5neTmU8xYKz+NuOPlPKzBrPvSEFYNsKuAkHi48psfAyJbo6kRiJ9b1oQLhrHLlUV
	 e5P4MVjSKJ66CiRSc2KrnJc3dd01EV4mK1gsJOLH0vHb65kj+9uQRar0Hv/mnp3GD60oc
	 FzrNTl4eCPJQoEtXvlF6cBe3p3Oo41bZdTLUlQDbE/GhRo7ncfofsIoEJrVqAadUqzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
	b=QmQX8RkbDYc6GwKasL2s5swQdq8fsTGwKmpTAM8BcJMJk+NCMiSCLjJevSTV+hfRaGdn
	 u60GAtZ11xCO+mno8Fqajxx+/ib4jJ6oSnQcp3rfqNtpIwqUYfEoYFrg9NJ9mdWHXfBIA
	 aw64x7EW/gaM+h4se3HU49AtSVbS9tHcj5hU6q8NCopLv/RAkgeetiW2gTXDq17b+V3cT
	 cTEySbTDMUQMdITTPl81Lb3x/tMWJkpx+tOgnDyEqIyBXp5gHczUcORQCikyUQRtFxDJk
	 a6/EcbJi9YqxRSQt6swV62smryVlbiGck7zNMuy7jjaHytTMNruAuR7LxFQUGMqU98Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4107606A68D
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 17:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4107606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1545843f8f.1
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 09:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787646; x=1798392446; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=ryO6GnJTyfmnpG895fDKGbfohvZQGw6GtjNXW3TWKrh4vaNqlq5lQ+ciPdT89gGej8
         VXb1gBAlb0HvvsL3VWPtScnUfwoV1XGjoz3CxycVXfHV6I/rmsiZhSWTHHCIJPbzcBb+
         g6pkP9fCDduIi+HKIhOCuxnHVb2Drg5fpwaCs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787646; x=1798392446;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=OV1nmjNR2hp2GsqIgwU/km5iqkFDC9hGZZa36O3OPTWi6wp2mTfAAkjumrKTEI5z18
         w3Wna3wIAPn2zAxqmtPpgqirIrOwLiIBoH6ft5HCmfB6JAjgQIsJCgWtP1LMCjk4sjG4
         jbZVcrAaLGQK4MgXyLmm3wFsYF9/ggErFvCYBztg+A5Yog89UnrmyoS8tmwzG0pX8sMj
         tPaiYihizCASlfkFUtIf9tqk3utSllwyBzHaQ2uUdEdUqAvKChFlV8DERvETdBUCa2lC
         JKMjf7AQwvTFOpuwGnDIPZ2brooZ4UC+dKIu2g6ygQ7V0zukujLpPdd6Z9A3njnCv5MF
         r1eA==
X-Forwarded-Encrypted: i=1; AL+hErGGiRGPU2uvt9sBrkF7XdwpVghisaXMeii3ARDUoqDwFDClh+70DVmSW3JI9JzH0TtjySKf9BJ2qDmKVWVRuH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6ZqsKHAs13BHQOI81rla+mlH7WFfOI4WBY2Ov83SuSri05XtG
	LHiG1be0YNnB89Ozl6WyGWfKhBnMaYMYxtWq+h4DrmqPukm2LwjIczaun8UKbi/Mwws=
X-Gm-Gg: AZFdTZcTnhwwcnfjORsW3FQtiHh0PJq+4Uj9/HGTpMHflRWDxBmNpJHGuNt28lYCWDk
	p4i8BiUL7Q5e9ARdsY3xBZuPaWs1Nkzm7dSq4WZTbtJMMryAOgq2HE19xk0i0PR5K/ri+7dm5bd
	jsQgZIHBiQOh49Qfhe7f3EYgPyejj27CKpqWuHcLDGyIG1w4KrqTy0sMqHSmIGPnWtiQA3m515r
	qSgP+PxvXpyfyIFiYHmolaEsIovb38J/za+8D9d7r1jX/WgpJPDWUFbiV1FYloRTnEzEKqlucs5
	NCG7Rw+fDGVAE2PHJfy2uztOWwDVeaLM3ix8lsoMAbAPiEWsQQSQAXMnpe2uexH4rE4+qTy0nw8
	o7/WH1m88njR3gqYy/j6ifURXo8IJIYe7NaLfgAgl7autTPwv08H92AiIM6xP2N7EUQwuGjwxmr
	IdeUY+jnxiAOlwTf9rBqGNGNA4JPa+Gh3CAVi2mAJcivLyBZfqaYMU1szAFwzNhXrZh+gVfR9vV
	PUkNpja0nWCXdbGZ0ahGSwhN07ejaTR8zdKY8ug/grz2NUV4UZXz/tpXJlvbG4mxZx2Eiz4JQRJ
	Cq3CJw4uA1RQ9lKGFQSgP8bY4Gsr2pB7oMhs+5sBIkGMQqmQIfxw6MSvNd80XTeZcDDt9UxTads
	0UAHt7IULzL0cZklpOT44WS+V/EX7wnhY/UnYZAZsmDjBk8weLFwjerfvr3lwPrSSvKifMqMwT3
	HaC24kfBUZ8YzOVlaZACLRh/wINAC0GSo8W++6OneKisFcY3KZnhkQBDxefyBd2MyaCQGwGave9
	91NJVqyBuryquhk68kVCieBiMQgbobnwU6sCleSCys=
X-Received: by 2002:a05:6000:178a:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4eee3c8d27amr8443178f8f.29.1797787646205;
        Sun, 20 Dec 2026 09:27:26 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11749159f8f.31.2026.12.20.09.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:25 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:23 -0800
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
Subject: [PATCH v5 2/5] mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on
 !COMPILE_TEST
Message-ID: <f928c05b51f1398bb9160b55aeef4388482847f7.1797787473.git.chris@chrisdown.name>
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

allmodconfig and allyesconfig turn on everything they can, and a kernel
which seals system mappings breaks software which moves or unmaps them.
Those configs can't select MSEAL_SYSTEM_MAPPINGS today, but only because
they also set CHECKPOINT_RESTORE.

Let's make that explicit with a dependency on !COMPILE_TEST, instead of
relying on what else those configs happen to set.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ceee5d051882..09b0c26a05eb 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1351,6 +1351,7 @@ config MSEAL_SYSTEM_MAPPINGS
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	depends on !CHECKPOINT_RESTORE
+	depends on !COMPILE_TEST
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-- 
2.56.1

