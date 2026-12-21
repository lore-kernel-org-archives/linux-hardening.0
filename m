Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861080;
	b=R13lFkj5NqVWHe/RI0WZpmsqeuUauBY7tM4NuYyMwwwTuPORtPEDJIElpYBe6BG2xCiN
	 iHsxnxtOkC4FreJHEzw1AUqslxF9WFWpz1cE4hOT2bp5UY2Re/48vekSFsBxOiZBtb4zO
	 1NJilbY2EDB0AkoVaztQcCvjrVfQ9/hvieNWpOlbtEW5vm+/7bsIi3aBOV1xTGcxrgYGe
	 WdUBjGlvsPnvY7+fIMEDnmfntHAeSauqurezW8in65rVkLSdb3Tdz2qcoJ2N7y2G7ckpH
	 7bxusEY3SKeOUloeRW02RxK4p3BlbYbiQJtGTC2Ok4FckxeGogFEr/yT/Pa0dL34Law==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FCc9GtN9JApPR6rxJNlLRLZkUhr34n8jzqvkLcIZWJQ=;
	b=K6BnTVubwosQn96amWwxZj4s8JbAnY5//CqpkghxevttRltpyaOoltVdvjtvVU/nz265
	 bze1QOR1u9yV3FYlT3ALyjlfm3LLyCw3XokKSa43jt6gJRvVcmfgqpreQq4pjtGdakLCw
	 /+pGwfUZkosWCPEdasd9kfcLjcjOMJrE9zIiS01zm9vvs4w2VZXf4KL+r7VAUSllvzV5h
	 PAm+yvIFGO5LtVCrtoIcsBxlz+bmmLTM5ax7JfRxjGbzc0w+YBh2SMgCC2WhJKbmlBoFc
	 kzEvra3oiclBJ2tpsCFKGFOcG2P1RTZP94kAaepNtLtyxkz8pI8O2l2qdlRJvpBuUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kIc7bb1;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E9F606A336
	for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 13:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E9F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kIc7bb1
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f715e64388so7086935ad.0
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 05:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861079; x=1798465879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FCc9GtN9JApPR6rxJNlLRLZkUhr34n8jzqvkLcIZWJQ=;
        b=0kIc7bb13GlvsFMabp4GZINc8BBlBWvRj6hpZS2tGwc/cMej92SefVTFRk/mQhvFAw
         CxBRdV08NfioFdBPVjXiDqWUmEsqMXWS6e7K4Wv5uQHoAMBMU4UTj9Kmjt3aFoHa4r3S
         2SScE0WPzyWc06IvAmHujYkYClHb+17n4VDTI1ekUrLfO4rOdxH25kjIpspjdO+VfHcH
         4/geyXGM87YelIoJ9rTiMIN5YeO5a0g1tzhJx5IG3C0y+jJlPXLjdqqkG1qaQLwgpeNV
         T87W/HXO64HzvqYa1uG17N2PNLrz3mEv703uspmAPoiLWnDGGAnujnEdi15QRoXmG2Wz
         zMOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861079; x=1798465879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FCc9GtN9JApPR6rxJNlLRLZkUhr34n8jzqvkLcIZWJQ=;
        b=Kd3LBMzoImnpR3geHS+f8sD7f+7mm3uR9Cx87wD6CnddFHWulMW+HILBDQLgo60BV8
         uGrCAVZcKN/dfpcZZkioGxIHYxHQv9eGfiITHtFUxyByCB8acrjjjSUfBagYiVcU2RBG
         gL7+iKypqtHr1p/NmaAr/Ny/uX4fZeqrwLCPuIOx3nyaIQRbHDQbZ0DKwpn9CRZ92m52
         uAiQSkOWJdcUEKlhlevDj0hfXey54mqAvNQIw4X6BS5qWsAS/eUM6GnnCP60rjZPKHgm
         MWQxl9KNuC0rAir8uSY/KhmnlFlsORkHbcuxs97UXdp4T287zDC9Jl1mn7lHI79wd4NJ
         N8cQ==
X-Forwarded-Encrypted: i=1; AL+hErGN06Dj51ZthQ0kcBlEmy3WIYsxTN0ywyzbLfgZ2CEXLIQQwYpu7SSKqtxE9781uEPtsPrOe9kc6mBAxEYbqAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX55TBq1zdmJEQPAJYdWUbhTmu7fYmwPphPDx6ZIzC43K/3gZF
	bJvwuQcRBgzfmW7Sz6HgnUG3tEWcbZDK9YxcA3gQL2IYcm7+QZOuR/Mb
X-Gm-Gg: AZFdTZdt8rURbS0W9lzVrMQ9gkoIp/gdKVwnck0ec0VzOwfJ/gGuncz1VrIyqb3FrKj
	TCV0uesqFLbegWK2TMbQ9o1mnDbSaPTTMZXyk0Jynaq9DfmRab157Uh2Rb1KcTIaOCJTAB6YZ3w
	6LP2R0K8KuVlBUNU2EB2lukC//VfPKPalwX+J05tViJNFeOuzLuiNvP7+K89v0tVJp1zMgEYYlh
	u/y4hZ41XEWwn2GcLmR3oZ1rh39o9ncvlaxxaoXPT79wix7B0+DfmlRyoPOn6Psif6Aj/YV5i3m
	o7ef1QRjeefa99JafR3De78l+lFgoofcseoImgCCJ1x38tpqzNcK2GnWsvBqh08y2ypel76OI1a
	mllpesjdh7MYOzfzhgc3hpcIiQcc8PYDG3XDCw9hQMEH729tGmwXoz9ubXm9STeF5Ve+FN2i+r7
	c4yLVtUFeEXRgMX+ghm4Y3M0jy94u82fu7qJKoQWjHnyPKb1bi98/yD2I8ILo7TxFsUirmp5FJc
	oGYMvSwJ0mK/NRjKdp5UyE5EBPGD+vKG/WLunc0xTjzZbJrS0wrr7QiJSWXzg6CASsTrXb5UWV4
	yEf3QD8+LKCF2kHsWmFRAuhIAOCevv0AXeC3liv1otmqGEhaqVrtOnm37SniCeKKGn1hLTc2s77
	qaHLEBmPKNEOfZ3Ah68OFehDN2oWv7tqoIW3/ekYXDzFx0lmrRnEw7VxBU8V9LTc/F8Uo+IWaZ7
	FA5YNTDlOcoqWhIIgBgr9pPg7NwNsbcDbu7Q==
X-Received: by 2002:a17:903:98f:b0:2f5:34d5:54f3 with SMTP id d9443c01a7336-2f590d44603mr60173135ad.16.1797861079456;
        Mon, 21 Dec 2026 05:51:19 -0800 (PST)
Received: from MSI ([182.253.151.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm46403945ad.25.2026.12.21.05.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:51:19 -0800 (PST)
From: Elvand Lie <elvandlie@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Paul Moore <paul@paul-moore.com>
Cc: Jann Horn <jannh@google.com>,
	Marco Elver <elver@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-perf-users@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Elvand Lie <elvandlie@gmail.com>
Subject: [RFC PATCH 1/2] perf/core: Require PTRACE_MODE_ATTACH for user stack and register sampling
Date: Mon, 21 Dec 2026 20:51:00 +0700
Message-ID: <20261221135102.1770-2-elvandlie@gmail.com>
X-Mailer: git-send-email 2.50.0.windows.1
In-Reply-To: <20261221135102.1770-1-elvandlie@gmail.com>
References: <20261221135102.1770-1-elvandlie@gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When perf_event_open() targets another task without CAP_PERFMON,
perf_check_permission() checks PTRACE_MODE_READ_REALCREDS unless
attr->sigtrap is set. However, PERF_SAMPLE_STACK_USER copies up to
~64 KiB of the target's live user stack into the caller's ring buffer,
and PERF_SAMPLE_REGS_USER / PERF_SAMPLE_REGS_INTR expose its
general-purpose and SIMD registers. Because Yama only enforces
ptrace_scope on PTRACE_MODE_ATTACH (and SELinux, AppArmor, and Smack
likewise distinguish READ from ATTACH), an unprivileged same-UID
process under default kernel.perf_event_paranoid=2 and
kernel.yama.ptrace_scope=1 can bypass Yama and read a sibling
process's stack memory and registers even though ptrace(PTRACE_ATTACH),
/proc/<pid>/mem, and process_vm_readv() are blocked.

Upgrade ptrace_mode to PTRACE_MODE_ATTACH_REALCREDS in
perf_check_permission() when attr->sample_type includes
PERF_SAMPLE_STACK_USER, PERF_SAMPLE_REGS_USER, or
PERF_SAMPLE_REGS_INTR, and document this in
Documentation/admin-guide/perf-security.rst.

Self-profiling, descendants and PR_SET_PTRACER under ptrace_scope=1,
basic counter/IP profiling and frame-pointer callchains
(PERF_SAMPLE_CALLCHAIN), and CAP_PERFMON profilers (which already allow
CPU-wide sampling without CAP_SYS_PTRACE) continue to work unchanged.
Unprivileged DWARF unwinding (e.g. perf record --call-graph dwarf
-p <pid>) or register sampling on non-descendants under
yama.ptrace_scope >= 1 will now return -EACCES, matching gdb -p and
process_vm_readv(), and confined SELinux, AppArmor, or Smack domains
without CAP_PERFMON will be checked against attach permissions.

AI coding assistants (Antigravity, with Claude Opus review) assisted
with auditing perf_check_permission(), drafting this patch, and writing
this changelog.

Link: https://github.com/KSPP/linux/issues/117
Signed-off-by: Elvand Lie <elvandlie@gmail.com>
---
 Documentation/admin-guide/perf-security.rst |  8 ++++++++
 kernel/events/core.c                        | 12 ++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/Documentation/admin-guide/perf-security.rst b/Documentation/admin-guide/perf-security.rst
index 34aa33432..f85a4c6cf 100644
--- a/Documentation/admin-guide/perf-security.rst
+++ b/Documentation/admin-guide/perf-security.rst
@@ -93,6 +93,14 @@ CAP_SYS_PTRACE capability is not required and CAP_PERFMON is enough to
 be provided for processes to make performance monitoring and observability
 operations.
 
+When targeting another task without CAP_PERFMON, events that sample its
+user-space stack or registers (``PERF_SAMPLE_STACK_USER``,
+``PERF_SAMPLE_REGS_USER``, ``PERF_SAMPLE_REGS_INTR``) require
+``PTRACE_MODE_ATTACH_REALCREDS``, allowing LSMs such as Yama to restrict
+cross-process memory and register inspection. Events with
+``perf_event_attr::sigtrap`` also require ``PTRACE_MODE_ATTACH_REALCREDS``
+unless both CAP_PERFMON and CAP_KILL are held.
+
 Other capabilities being granted to unprivileged processes can
 effectively enable capturing of additional data required for later
 performance analysis of monitored processes or a system. For example,
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 466f76ba5..2a3874cae 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -14112,6 +14112,18 @@ perf_check_permission(struct perf_event_attr *attr, struct task_struct *task)
 		ptrace_mode = PTRACE_MODE_ATTACH_REALCREDS;
 	}
 
+	if (attr->sample_type & (PERF_SAMPLE_STACK_USER |
+				 PERF_SAMPLE_REGS_USER |
+				 PERF_SAMPLE_REGS_INTR)) {
+		/*
+		 * Sampling user stack memory or registers exposes target
+		 * process memory and execution state, matching interfaces
+		 * such as /proc/pid/mem and process_vm_readv() that require
+		 * PTRACE_MODE_ATTACH when CAP_PERFMON is not held.
+		 */
+		ptrace_mode = PTRACE_MODE_ATTACH_REALCREDS;
+	}
+
 	/*
 	 * Preserve ptrace permission check for backwards compatibility. The
 	 * ptrace check also includes checks that the current task and other
-- 
2.43.0

