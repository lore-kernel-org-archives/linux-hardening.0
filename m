Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861074;
	b=5fvYMuE/g199dR+G8Ug6IwfSrcJLfKoGSABN7a76eOy5zPRevW9KaJ2GwpNto2d9dBJJ
	 gci9jfRWJmcWp+svbgBIOAi6KdHJSURscocjnTQaZsobfGvPB5WxywNrkpXMAdMchTaV7
	 kuFLDcA70ETg4nsfXpJD7TG02XzYfQRok+83oHf5G9Kyt8iyuZsk3j/vVAN8G84WGh6yR
	 mQ4vja43x1L2r1/CdXNKP+9EK6aSiY+0jxDfNUa7CXuONaB8+/5yj1x3hv4ekYQb1HIBY
	 lTIbmbQlkvgAT2RaY7VrY8DAytvWXO4ctR4lbRvR7OLnkidezLbvWeum6pWQmGqi28w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
	b=wptUufxlS182K870NEsvUA86QNdtvfNKhJza7BKQMglRaC4NthVu0OwJhF7auGT+1Pr/
	 A9RKBbFQJAjNWqFDlFDgMYnYwkn8PfHFQYCSOVHRROmkl6OgGBYUCpYkyyRoPE6zWM1ar
	 KmBmVYW0XQlVusa1MH2IkER2AWv9WJcPmEKo3ng3TUGupY2SoACwcAP3J6GFm795/Kq34
	 LAvBCDAKNWg14rjBYgSKCC9bRRF0KFqbo3h8j8URRGA9oa3pTjSeXKBZoRB1CXrX6cUpG
	 tv4AYvf1IZULmbyfvm5gpJAVEDFusnApmRILHbSVG/qVuCSEzbwnXpiFEMESGl02nVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp06NSQk;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0353606A31A
	for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 13:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0353606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp06NSQk
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f715bcb8fcso8132325ad.0
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 05:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861073; x=1798465873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
        b=xp06NSQkODmKczYWue9+54ceSPIRCUa+Dd89V+HQqr/2ljlANPDjYBDYKYQ0q7vUUc
         klKOzRGUuqjA7Cs0ngtW1I8VFoWw9mJxsRXHHD4xZ40KvSe7sgjicWQ/PQZYjwn0Vd0f
         iyusk2afvxkgcu4dZsBcGzUlVGjwPO3j8OFazLf51UWzjauJBIXA/ACJU+JMucVya8d8
         iHJ3dcABPupdWWfj1RG8pLMkOh+UMWgTvqsmXclbQcn/LV735zfgHgZEkqmHN5dkjlW+
         njkwr0NZ5C5N/AIkqa99K2jR6kQ+6se09YE4nfGWzk9vs9cqwEhwWDLa+GsT/yx7fzIK
         UGqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861073; x=1798465873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
        b=pkdHvP9cgrcBpR4tD7elYhOyAF5gZAMDrIOE44zxkafwadMDmJd3Z1WtEtE2loHM9m
         T4jYOkEjR/HpfnjAEKvBn9BQ7jnuonGnm6dCMRn41mebshbWhEPfotjUQr4de6C0Xzxu
         I0Qj+PabQnv3hrgW2EiBwZzK9FXBUe6wyixwiRVZVKuZHoMxtPNgsmLbedvxzuelWf9U
         Y3O+0rMWiOcMfeo4f1mfJWGHPNcQN9Y0Uoirbn1KqRFQSez6uQwN7bD9KQlqY4LfvTkn
         O1dgZs1tbgqHmaL0qNmT1l1GmBpgsI4PNvfQyeXvun0fnOdB4l04qiaGInsagzD+Y3u7
         g2gw==
X-Forwarded-Encrypted: i=1; AL+hErHGG5cGOnaVQlKxMdbAQTPd4GXGmv4/eiIoNVQ9OzeHUO6WfstO49GobMlv+7F+GoO+RlEdsOOQv25aO/rM7iA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYIigLM7e5Sh6eIpuF2gyoWLPeRpE79NAhzRFgJvniwAtytbFK
	rs+kF/A6SmW3N0fLkRp8M2i7JYgCDuhtTcUoZXcvUnToRTMccPcR/4qMox65Sf2gYQCW+w==
X-Gm-Gg: AZFdTZdR3SGeOx3oXaNovIGJBDIu6GB9PVPNowYcjbBQZ+VE6+0riTxxWpI+Ngk7XKt
	m5m1wxk7s+5byR46Fu5wJ+QiZdCaZY+QastzXFB1n53PrhcZGsfzK6oFBD0C8UHU5hDyr12SG01
	Suo7zqeshtsPUWtp5SM65A1pv3sDtKN/fBdVzUBFi5StYuSejR3icCgWdlIbv4ikofZfPMC/ry2
	ORk1l+ZWnNZVJsd8BfdLbNnvPQlmQexQk8QrlYRgq86GpOXRXiEjO7NkAyOWqE9gzZli2hUgYPN
	CkgbpX3O4r4kw5CRlTjNtNCSmGaMw+QUSmKo9T+5Nfz2vkRzsQTYuwhPLW/gMlMVTLQ1GKs88Ux
	ODMzSK0GwwXzMJ1FFT8BmOgevFmj1WhK+8iesNR7EIzTrCWN1BHb+XJ9657AE9jmmcQJdF5p96O
	HinWLlvT235jDpOKg6tZieiB7YS1yKbiJHNv/rmB30YUvA8ZtqoJso6mkmi4z8eoj2R6y+sff/J
	P93yHu6rM94HYGFToFuDVBWVGRkL0EzqrnckgjIXA+qJHDsXZl8uyWOQTe+MnTY56FfuV2JE4SK
	z9l9ANYmbySmPhpxHT+JD7ZMMsT4Xu826VroRD88nOrxF2sjWkB6o248R3WpIC0vv/GVKWF+pns
	7d4k16KvkPGowbTC1HN/Ul4ps1qv8LVxAmExUuM1i6y3EMkq6cJS8407Zr0RMvHsHGCWHzzfU7C
	FRJHRlZBX38ErIpIpCHscO7bEkap9wu2wX9A==
X-Received: by 2002:a17:903:3888:b0:2ed:e35b:7ef with SMTP id d9443c01a7336-2f58ccae237mr57647955ad.29.1797861073153;
        Mon, 21 Dec 2026 05:51:13 -0800 (PST)
Received: from MSI ([182.253.151.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm46403945ad.25.2026.12.21.05.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:51:12 -0800 (PST)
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
Subject: [RFC PATCH 0/2] perf/core: Require PTRACE_MODE_ATTACH for stack/regs sampling
Date: Mon, 21 Dec 2026 20:50:59 +0700
Message-ID: <20261221135102.1770-1-elvandlie@gmail.com>
X-Mailer: git-send-email 2.50.0.windows.1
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

Hello,

While auditing perf_event_open() against Yama, I found that under default kernel.perf_event_paranoid=2 and kernel.yama.ptrace_scope=1, an unprivileged same-UID process blocked from ptrace, /proc/<pid>/mem, and process_vm_readv() can still dump up to ~64 KiB of a sibling process's live user stack and its CPU/SIMD registers via PERF_SAMPLE_STACK_USER, PERF_SAMPLE_REGS_USER, or PERF_SAMPLE_REGS_INTR. This happens because perf_check_permission() only checks PTRACE_MODE_READ_REALCREDS unless attr->sigtrap is set (commit 9d7a6c95f62b), and Yama only restricts PTRACE_MODE_ATTACH.

I noticed this gap was already raised in KSPP/linux#117 and mentioned by Jann Horn on-list in January 2025 without a patch proposed yet, so I put together a small RFC fix and kselftest. Patch 1 upgrades perf_check_permission() to PTRACE_MODE_ATTACH_REALCREDS for those three sample types (and updates perf-security.rst), while leaving self-profiling, descendants, PR_SET_PTRACER, basic/callchain profiling, and CAP_PERFMON unchanged; patch 2 adds a kselftest covering Yama scopes 0-2 and CAP_PERFMON.

I am sending this as an RFC without a Fixes: tag because unprivileged DWARF unwinding (such as perf record --call-graph dwarf -p <pid>) and register sampling on non-descendants under yama.ptrace_scope >= 1 will now return -EACCES, and confined SELinux/AppArmor/Smack domains without CAP_PERFMON will need attach permission. Happy to rework it based on your feedback, for instance adding a tools/perf error hint for yama.ptrace_scope or gating it differently if you prefer.

Tested on x86_64 (commit 64d0b2eb8742) in QEMU/KVM with GCC 12.2 (W=1 clean, checkpatch --strict clean): in a local reproducer, unpatched leaks the sibling stack canary, and the new kselftest fails 2/6 across 3/3 runs; patched returns -EACCES and passes 6/6 across 3/3 runs (non-x86, Clang, runtime MAC policies, and the full userspace perf suite were not tested). Per Documentation/process/generated-content.rst, AI coding assistants (Antigravity, with Claude Opus review) assisted with auditing perf_check_permission(), drafting the patches and test, and running the QEMU tests.

Link: https://github.com/KSPP/linux/issues/117

Thanks,
Elvand Lie

Elvand Lie (2):
  perf/core: Require PTRACE_MODE_ATTACH for user stack and register
    sampling
  selftests/perf_events: Add ptrace access test for stack/regs sampling

 Documentation/admin-guide/perf-security.rst   |   8 +
 kernel/events/core.c                          |  12 +
 .../testing/selftests/perf_events/.gitignore  |   1 +
 tools/testing/selftests/perf_events/Makefile  |   2 +-
 .../selftests/perf_events/ptrace_access.c     | 509 ++++++++++++++++++
 5 files changed, 531 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/perf_events/ptrace_access.c


base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

