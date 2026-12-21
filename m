Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861087;
	b=Jr6UqCbDppjRe7tI71ps9aJFZMnmkoZUnDkQlYwA5IsHG68l3gS/Nw3n9otf+WFylD2k
	 2/iyKKPfziiy7+sdqmrcCMt0JPSF5nymaiV+7lcexdmvHmpPdBTr4Yif6dc4bDKTEVlua
	 dEvjfojWTY1xCkJ/gEVGaUqV1UyFKo8UJR4p4+0wIw0oQ0BqhDta7IvVIbYGJu14YZ9iz
	 tcyVCQfhP29q2lI4lcCeGYk3xGQLm9eTxch9E9PKfPW/BcY/Aeo3dL8tA+txGb9h8eB/e
	 0tXalXidgFWAaMgtDNBVmSHXp2JF58Ktgs5IC7cGKpvBzmBKCFBpwuTTtwArJmuECAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B6gb4LTHKuBPkG2fiIWx1sQqOO59i5FDE1hnP+kUwdY=;
	b=JLHCUn1Z+pcVyQXOhCX8lDzRY/jzw0ey8BSgsL8rw4sFsoyOEjgbobx5c+Mggel5m4rk
	 YHwqxMNVKtoet0vh/b7bhN5Pk3/5mexrkGF5JcVRGNAKd+AgF++5sL1e3gn2q7bSZFf2O
	 O8DIb4u3v5/OL9hBMJsVqHOTehHagi1Ds7QN3Ev9k+jTDrwC0OLXf1s6YU5vVu146qx7N
	 +1GWPBfC7MPaD6O9HUu4g/uqbKkRGub3WJDLjeqyAdBUvVmHePCPGAwvAS63IDFVhPXvi
	 6FTG1sEyoxjxJhnXHS5s8Y1ml4Ikl7p3v4SQnauxqDaw3X0RxpqlwUXxMIgUaVa5tlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jb4SOeKV;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B48E606A333
	for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 13:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B48E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jb4SOeKV
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f5a03b2257so10971995ad.2
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 05:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861086; x=1798465886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6gb4LTHKuBPkG2fiIWx1sQqOO59i5FDE1hnP+kUwdY=;
        b=Jb4SOeKVs9zcZPVpALPN7ivgg8incqKq31rYFVKMtuC+U3T4DH102QH1Qrq7qp0bw+
         Zr5iyju0Xmzfhma1GMhPyxzYIuRwl/Hjb/hEBdYxEfPPoJixUylb25Ag8+pvd+kQaD2+
         GfGPK/SBLbE7MfsxgyPKaJArxKt2HJ6iVCHMlbaxdTKWSg8CazN4XuETr5JobN4ggdtP
         FtXjnRhJxf41pt4OkW33/BcrsYna/RL46Ux49eYnHAjc5yBVAOgNk4wiVZnLjqXVw78K
         Ndiv+hL2JzFTOLSbhfomRNC8x7W8zGmMJteB27aehDTLlxhcopIJrRlu6AJ7rXLrVKZa
         fHyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861086; x=1798465886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B6gb4LTHKuBPkG2fiIWx1sQqOO59i5FDE1hnP+kUwdY=;
        b=pO8lllwnSg3QFyRqxx91wtB69p0fCxRAKCSuTOWXPS5uOgmiI/CiRS18VuYJ4f4r4T
         mgjEhpMkDZHS9xstfXi+nKySF87eCN//Xrt9IEQzKgdAg+eLWHS/425s25shLOFLGTdO
         iNOGVT7rpBkG67qko2G4WF/mlMZfJ/BXv+MFDs7t2fpF0UcK+jz/RW4SBvCS06qWu069
         EfOHDfH00NqnFFGAnmawUJUaYroERL/rbffiQamCd5iIEW89+8Qiy8lcISsdWDKLu1Pj
         cOhYJWjCu/tpSl+lkDfk3q4i6zsA4vGG6u+EAjaLGRW+3QMw1ULomAqHpIOLTCQMGMT9
         0X2A==
X-Forwarded-Encrypted: i=1; AL+hErH3h06cmFJp0ebk3EwgRD+QwEGYZPPw5zmMhrYaYlFH1VVjEesJDXJ7IK2fLCo81GWPuyfSZIflljwqF3A4gDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq421jrvfdcR2BfoLu9AVx+Hgq3dbKc1/VW4FfpexyP0x4Q4k/
	/Z9c9ut6tqY7E0G5Y/WCvXpYeHP9XYML+kTH9yiwqKDF1gTXMULl84ET
X-Gm-Gg: AZFdTZfIWcCQwaggU92b4whfExX0ipvJ4kBxdgYH30813CL5ByoZvboIKLo5SIEfez4
	cKcPqYwOXkErZI74HkQAOmg3rVnQOi6/P84kMUaTXJdi50of+xkfOGmnJX9UQPI+cniy09id/WJ
	yqvuNyEF8MXlHffEewgJIp554Qev5uP1vpb1mlA9iiNW/sH+/1f8iNAb0RNUZXhnj7OcDyl6xjF
	I07nBiMHTCCLwoHwaP6i6ZL9LU7gK9m2J6avJmkUWdHAtFeieDG4RyiZaGtTfRLlQ6zN0HXxkbM
	WMN/NXI8VAjHN6OK6gnEOxzObtCjk/UUQziT6AZmscp958HxtsdnrnyscxW5QFl1Qauyz2vHcTV
	O5l55qj4MbFIRXkBOj7VfwYHHYVIiYSYkr6Pj1Mu2BzNZJvnUNM2rsM7Y2I8aJptYssO67ErTEm
	z2+4LXTrhbsO1hv6xBS4oPz8TeYvcu4dqqqKkNZCaL9KWO0nsGgdNpOjqxwLuxEBmzQBoi7WEtM
	vVZ9iY1gKsGAB9rm2uk98PdUQGzDMN9H8D7DfCqS5giXgCODUdyyDTG3CCCHO7WIRXshtJYri2A
	R0H7BWKIjHu6AEUvr21Gk8LxSCP0ZWhB/GUFKkgcC73Xnti7ywimBq7g7jaPgjtu7m7G4aB5o5F
	99FgRY75c15piCHuJUU/1q+vlEEnegSfKgdFs9Lw0JXO9dGfea+tV2IDsMDGwTDk3j7DeSohTgV
	ZnKWrmmyfiWAasZorVIo0lOlIvF1XLd1eIAQ==
X-Received: by 2002:a17:903:3c4f:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f58cff7f64mr57961785ad.37.1797861085850;
        Mon, 21 Dec 2026 05:51:25 -0800 (PST)
Received: from MSI ([182.253.151.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm46403945ad.25.2026.12.21.05.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:51:25 -0800 (PST)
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
Subject: [RFC PATCH 2/2] selftests/perf_events: Add ptrace access test for stack/regs sampling
Date: Mon, 21 Dec 2026 20:51:01 +0700
Message-ID: <20261221135102.1770-3-elvandlie@gmail.com>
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

Add a kselftest verifying that perf_event_open() enforces
PTRACE_MODE_ATTACH when sampling user stack memory or registers
(PERF_SAMPLE_STACK_USER, PERF_SAMPLE_REGS_USER, PERF_SAMPLE_REGS_INTR)
on another task.

The test covers Yama ptrace_scope=1 (sibling stack/register sampling
denied with -EACCES while IP|TID, frame-pointer callchains,
PR_SET_PTRACER, and descendant profiling remain allowed), scope=0
(sibling allowed), and scope=2 (self-profiling and CAP_PERFMON-only
callers without CAP_SYS_PTRACE remain allowed while unprivileged
parent-to-child stack/register sampling is denied).

AI coding assistants (Antigravity, with Claude Opus review) assisted
with drafting this selftest.

Signed-off-by: Elvand Lie <elvandlie@gmail.com>
---
 .../testing/selftests/perf_events/.gitignore  |   1 +
 tools/testing/selftests/perf_events/Makefile  |   2 +-
 .../selftests/perf_events/ptrace_access.c     | 509 ++++++++++++++++++
 3 files changed, 511 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/perf_events/ptrace_access.c

diff --git a/tools/testing/selftests/perf_events/.gitignore b/tools/testing/selftests/perf_events/.gitignore
index 4931b3b6b..65bf96555 100644
--- a/tools/testing/selftests/perf_events/.gitignore
+++ b/tools/testing/selftests/perf_events/.gitignore
@@ -3,3 +3,4 @@ sigtrap_threads
 remove_on_exec
 watermark_signal
 mmap
+ptrace_access
diff --git a/tools/testing/selftests/perf_events/Makefile b/tools/testing/selftests/perf_events/Makefile
index 2e5d85770..e6fc5e740 100644
--- a/tools/testing/selftests/perf_events/Makefile
+++ b/tools/testing/selftests/perf_events/Makefile
@@ -2,5 +2,5 @@
 CFLAGS += -Wl,-no-as-needed -Wall $(KHDR_INCLUDES)
 LDFLAGS += -lpthread
 
-TEST_GEN_PROGS := sigtrap_threads remove_on_exec watermark_signal mmap
+TEST_GEN_PROGS := sigtrap_threads remove_on_exec watermark_signal mmap ptrace_access
 include ../lib.mk
diff --git a/tools/testing/selftests/perf_events/ptrace_access.c b/tools/testing/selftests/perf_events/ptrace_access.c
new file mode 100644
index 000000000..118d376ec
--- /dev/null
+++ b/tools/testing/selftests/perf_events/ptrace_access.c
@@ -0,0 +1,509 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test that perf_event_open() enforces PTRACE_MODE_ATTACH for sample types
+ * that expose user stack memory or registers (PERF_SAMPLE_STACK_USER,
+ * PERF_SAMPLE_REGS_USER, PERF_SAMPLE_REGS_INTR), while preserving
+ * PTRACE_MODE_READ for basic profiling / frame-pointer callchains and
+ * preserving CAP_PERFMON access.
+ */
+
+#define _GNU_SOURCE
+
+#include <errno.h>
+#include <fcntl.h>
+#include <grp.h>
+#include <linux/capability.h>
+#include <linux/perf_event.h>
+#include <linux/prctl.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/prctl.h>
+#include <sys/ptrace.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "kselftest_harness.h"
+
+#define YAMA_SCOPE_PATH		"/proc/sys/kernel/yama/ptrace_scope"
+#define PERF_PARANOID_PATH	"/proc/sys/kernel/perf_event_paranoid"
+#define UNPRIV_UID		65534
+
+enum {
+	FAIL_STACK_USER		= 1 << 0,
+	FAIL_REGS_USER		= 1 << 1,
+	FAIL_REGS_INTR		= 1 << 2,
+	FAIL_IP_TID_CTRL	= 1 << 3,
+	FAIL_CALLCHAIN_CTRL	= 1 << 4,
+	FAIL_SELF_SAMPLE	= 1 << 5,
+	FAIL_PTRACE_SANITY	= 1 << 6,
+};
+
+struct sample_caps {
+	bool stack_user;
+	bool regs_user;
+	bool regs_intr;
+};
+
+static int sys_perf_event_open(struct perf_event_attr *attr, pid_t pid,
+			       int cpu, int group_fd, unsigned long flags)
+{
+	return syscall(__NR_perf_event_open, attr, pid, cpu, group_fd, flags);
+}
+
+static int read_sysctl_int(const char *path, int *val)
+{
+	char buf[32];
+	ssize_t n;
+	int fd;
+
+	fd = open(path, O_RDONLY);
+	if (fd < 0)
+		return -errno;
+
+	n = read(fd, buf, sizeof(buf) - 1);
+	close(fd);
+	if (n <= 0)
+		return -EIO;
+
+	buf[n] = '\0';
+	*val = atoi(buf);
+	return 0;
+}
+
+static int write_sysctl_int(const char *path, int val)
+{
+	char buf[32];
+	ssize_t n;
+	int fd, len;
+
+	fd = open(path, O_WRONLY);
+	if (fd < 0)
+		return -errno;
+
+	len = snprintf(buf, sizeof(buf), "%d\n", val);
+	n = write(fd, buf, len);
+	close(fd);
+	return n == len ? 0 : -EIO;
+}
+
+static bool current_has_cap(int cap)
+{
+	struct __user_cap_header_struct hdr = {
+		.version = _LINUX_CAPABILITY_VERSION_3,
+		.pid = 0,
+	};
+	struct __user_cap_data_struct data[2] = {};
+
+	if (syscall(__NR_capget, &hdr, data) < 0)
+		return false;
+
+	return (data[CAP_TO_INDEX(cap)].permitted & CAP_TO_MASK(cap)) != 0;
+}
+
+static int open_sample_event(pid_t pid, __u64 sample_type)
+{
+	struct perf_event_attr attr = {
+		.type			= PERF_TYPE_SOFTWARE,
+		.size			= sizeof(attr),
+		.config			= PERF_COUNT_SW_TASK_CLOCK,
+		.sample_period		= 100000,
+		.sample_type		= sample_type,
+		.exclude_kernel		= 1,
+		.exclude_hv		= 1,
+		.exclude_callchain_kernel = 1,
+		.disabled		= 1,
+	};
+
+	if (sample_type & PERF_SAMPLE_STACK_USER)
+		attr.sample_stack_user = 64;
+	if (sample_type & PERF_SAMPLE_REGS_USER)
+		attr.sample_regs_user = 1ULL;
+	if (sample_type & PERF_SAMPLE_REGS_INTR)
+		attr.sample_regs_intr = 1ULL;
+
+	return sys_perf_event_open(&attr, pid, -1, -1, 0);
+}
+
+static bool probe_self_sample(__u64 sample_type)
+{
+	int fd = open_sample_event(0, sample_type);
+
+	if (fd >= 0) {
+		close(fd);
+		return true;
+	}
+	return false;
+}
+
+static int drop_privileges(bool keep_perfmon)
+{
+	if (keep_perfmon && prctl(PR_SET_KEEPCAPS, 1, 0, 0, 0) < 0)
+		return -1;
+
+	if (setgroups(0, NULL) < 0)
+		return -1;
+	if (setresgid(UNPRIV_UID, UNPRIV_UID, UNPRIV_UID) < 0)
+		return -1;
+	if (setresuid(UNPRIV_UID, UNPRIV_UID, UNPRIV_UID) < 0)
+		return -1;
+
+	if (keep_perfmon) {
+		struct __user_cap_header_struct hdr = {
+			.version = _LINUX_CAPABILITY_VERSION_3,
+			.pid = 0,
+		};
+		struct __user_cap_data_struct data[2] = {};
+
+		data[CAP_TO_INDEX(CAP_PERFMON)].effective =
+			CAP_TO_MASK(CAP_PERFMON);
+		data[CAP_TO_INDEX(CAP_PERFMON)].permitted =
+			CAP_TO_MASK(CAP_PERFMON);
+		if (syscall(__NR_capset, &hdr, data) < 0)
+			return -1;
+	}
+
+	if (prctl(PR_SET_DUMPABLE, 1, 0, 0, 0) < 0)
+		return -1;
+
+	return 0;
+}
+
+static bool check_event(pid_t target, __u64 sample_type, bool expect_ok,
+			const char *label)
+{
+	int fd;
+
+	errno = 0;
+	fd = open_sample_event(target, sample_type);
+	if (expect_ok) {
+		if (fd < 0) {
+			fprintf(stderr, "# %s: expected success, got errno=%d\n",
+				label, errno);
+			return false;
+		}
+		close(fd);
+		return true;
+	}
+
+	if (fd >= 0) {
+		close(fd);
+		fprintf(stderr, "# %s: expected -EACCES, got fd=%d\n",
+			label, fd);
+		return false;
+	}
+	if (errno != EACCES) {
+		fprintf(stderr, "# %s: expected EACCES, got errno=%d\n",
+			label, errno);
+		return false;
+	}
+	return true;
+}
+
+static int check_target_events(pid_t target, const struct sample_caps *caps,
+			       bool expect_sensitive_ok)
+{
+	int failures = 0;
+
+	if (caps->stack_user &&
+	    !check_event(target, PERF_SAMPLE_STACK_USER, expect_sensitive_ok,
+			 "PERF_SAMPLE_STACK_USER"))
+		failures |= FAIL_STACK_USER;
+
+	if (caps->regs_user &&
+	    !check_event(target, PERF_SAMPLE_REGS_USER, expect_sensitive_ok,
+			 "PERF_SAMPLE_REGS_USER"))
+		failures |= FAIL_REGS_USER;
+
+	if (caps->regs_intr &&
+	    !check_event(target, PERF_SAMPLE_REGS_INTR, expect_sensitive_ok,
+			 "PERF_SAMPLE_REGS_INTR"))
+		failures |= FAIL_REGS_INTR;
+
+	/* Basic profiling and frame-pointer callchains remain allowed. */
+	if (!check_event(target, PERF_SAMPLE_IP | PERF_SAMPLE_TID, true,
+			 "PERF_SAMPLE_IP|TID"))
+		failures |= FAIL_IP_TID_CTRL;
+
+	if (!check_event(target, PERF_SAMPLE_CALLCHAIN, true,
+			 "PERF_SAMPLE_CALLCHAIN"))
+		failures |= FAIL_CALLCHAIN_CTRL;
+
+	return failures;
+}
+
+FIXTURE(perf_yama) {
+	int orig_scope;
+	bool scope_saved;
+	bool has_cap_perfmon;
+	struct sample_caps caps;
+};
+
+FIXTURE_SETUP(perf_yama)
+{
+	int paranoid = 0;
+
+	self->scope_saved = false;
+	signal(SIGPIPE, SIG_IGN);
+
+	if (read_sysctl_int(YAMA_SCOPE_PATH, &self->orig_scope) < 0)
+		SKIP(return, "Yama LSM not enabled");
+
+	if (self->orig_scope >= 3)
+		SKIP(return, "yama.ptrace_scope is locked at %d",
+		     self->orig_scope);
+
+	if (read_sysctl_int(PERF_PARANOID_PATH, &paranoid) == 0 && paranoid > 2)
+		SKIP(return, "perf_event_paranoid=%d disallows unprivileged perf",
+		     paranoid);
+
+	if (geteuid() != 0)
+		SKIP(return, "requires root to configure yama.ptrace_scope");
+
+	self->scope_saved = true;
+	self->has_cap_perfmon = current_has_cap(CAP_PERFMON);
+	self->caps.stack_user = probe_self_sample(PERF_SAMPLE_STACK_USER);
+	self->caps.regs_user = probe_self_sample(PERF_SAMPLE_REGS_USER);
+	self->caps.regs_intr = probe_self_sample(PERF_SAMPLE_REGS_INTR);
+
+	if (!self->caps.stack_user && !self->caps.regs_user &&
+	    !self->caps.regs_intr)
+		SKIP(return, "no stack/register perf sampling supported");
+}
+
+FIXTURE_TEARDOWN(perf_yama)
+{
+	if (self->scope_saved)
+		write_sysctl_int(YAMA_SCOPE_PATH, self->orig_scope);
+}
+
+static int run_sibling_test(const struct sample_caps *caps,
+			    bool set_ptracer, bool keep_perfmon,
+			    bool expect_sensitive_ok)
+{
+	int v2p[2] = { -1, -1 }, p2v[2] = { -1, -1 };
+	int status = 0, ret = 0;
+	pid_t victim = -1, reader = -1;
+	char c = 'R';
+
+	if (pipe(v2p) < 0)
+		return 100;
+	if (pipe(p2v) < 0) {
+		ret = 101;
+		goto out_pipes;
+	}
+
+	victim = fork();
+	if (victim < 0) {
+		ret = 102;
+		goto out_pipes;
+	}
+
+	if (victim == 0) {
+		pid_t allowed_pid = 0;
+
+		close(v2p[0]);
+		close(p2v[1]);
+		if (drop_privileges(false) < 0)
+			_exit(110);
+		if (set_ptracer) {
+			if (read(p2v[0], &allowed_pid, sizeof(allowed_pid)) !=
+			    sizeof(allowed_pid))
+				_exit(111);
+			if (prctl(PR_SET_PTRACER, allowed_pid, 0, 0, 0) < 0)
+				_exit(112);
+		}
+		if (write(v2p[1], &c, 1) != 1)
+			_exit(113);
+		pause();
+		_exit(0);
+	}
+
+	close(v2p[1]);
+	v2p[1] = -1;
+	close(p2v[0]);
+	p2v[0] = -1;
+
+	if (!set_ptracer) {
+		if (read(v2p[0], &c, 1) != 1) {
+			ret = 103;
+			goto out_kill_victim;
+		}
+	}
+
+	reader = fork();
+	if (reader < 0) {
+		ret = 104;
+		goto out_kill_victim;
+	}
+
+	if (reader == 0) {
+		int failures = 0;
+
+		close(p2v[1]);
+		if (set_ptracer) {
+			if (read(v2p[0], &c, 1) != 1)
+				_exit(120);
+		}
+		close(v2p[0]);
+
+		if (drop_privileges(keep_perfmon) < 0)
+			_exit(121);
+
+		/* Verify CAP_PERFMON-only reader genuinely lacks ptrace. */
+		if (keep_perfmon) {
+			errno = 0;
+			if (ptrace(PTRACE_ATTACH, victim, NULL, NULL) == 0) {
+				waitpid(victim, NULL, 0);
+				ptrace(PTRACE_DETACH, victim, NULL, NULL);
+				failures |= FAIL_PTRACE_SANITY;
+			} else if (errno != EPERM) {
+				fprintf(stderr,
+					"# ptrace sanity: expected EPERM, got errno=%d\n",
+					errno);
+				failures |= FAIL_PTRACE_SANITY;
+			}
+		}
+
+		failures |= check_target_events(victim, caps,
+						expect_sensitive_ok);
+		_exit(failures);
+	}
+
+	if (set_ptracer) {
+		if (write(p2v[1], &reader, sizeof(reader)) != sizeof(reader)) {
+			kill(reader, SIGKILL);
+			waitpid(reader, NULL, 0);
+			ret = 105;
+			goto out_kill_victim;
+		}
+	}
+
+	close(p2v[1]);
+	p2v[1] = -1;
+	close(v2p[0]);
+	v2p[0] = -1;
+
+	waitpid(reader, &status, 0);
+	ret = WIFEXITED(status) ? WEXITSTATUS(status) : 106;
+
+out_kill_victim:
+	kill(victim, SIGKILL);
+	waitpid(victim, NULL, 0);
+out_pipes:
+	if (v2p[0] >= 0)
+		close(v2p[0]);
+	if (v2p[1] >= 0)
+		close(v2p[1]);
+	if (p2v[0] >= 0)
+		close(p2v[0]);
+	if (p2v[1] >= 0)
+		close(p2v[1]);
+	return ret;
+}
+
+TEST_F(perf_yama, sibling_scope_1_denied)
+{
+	ASSERT_EQ(0, write_sysctl_int(YAMA_SCOPE_PATH, 1));
+	EXPECT_EQ(0, run_sibling_test(&self->caps, false, false, false));
+}
+
+TEST_F(perf_yama, sibling_scope_1_pr_set_ptracer)
+{
+	ASSERT_EQ(0, write_sysctl_int(YAMA_SCOPE_PATH, 1));
+	EXPECT_EQ(0, run_sibling_test(&self->caps, true, false, true));
+}
+
+TEST_F(perf_yama, sibling_scope_0_allowed)
+{
+	ASSERT_EQ(0, write_sysctl_int(YAMA_SCOPE_PATH, 0));
+	EXPECT_EQ(0, run_sibling_test(&self->caps, false, false, true));
+}
+
+TEST_F(perf_yama, cap_perfmon_scope_2_allowed)
+{
+	if (!self->has_cap_perfmon)
+		SKIP(return, "CAP_PERFMON not available in permitted set");
+
+	ASSERT_EQ(0, write_sysctl_int(YAMA_SCOPE_PATH, 2));
+	EXPECT_EQ(0, run_sibling_test(&self->caps, false, true, true));
+}
+
+static int run_descendant_test(const struct sample_caps *caps,
+			       bool expect_child_ok)
+{
+	int status = 0;
+	pid_t parent;
+
+	parent = fork();
+	if (parent < 0)
+		return 100;
+
+	if (parent == 0) {
+		int pfd[2], failures = 0;
+		pid_t child;
+		char c = 'R';
+
+		if (drop_privileges(false) < 0)
+			_exit(110);
+
+		if (pipe(pfd) < 0)
+			_exit(111);
+
+		child = fork();
+		if (child < 0) {
+			close(pfd[0]);
+			close(pfd[1]);
+			_exit(112);
+		}
+
+		if (child == 0) {
+			close(pfd[0]);
+			if (write(pfd[1], &c, 1) != 1)
+				_exit(113);
+			pause();
+			_exit(0);
+		}
+
+		close(pfd[1]);
+		if (read(pfd[0], &c, 1) != 1) {
+			close(pfd[0]);
+			kill(child, SIGKILL);
+			waitpid(child, NULL, 0);
+			_exit(114);
+		}
+		close(pfd[0]);
+
+		/* Self-profiling must always be allowed. */
+		if (check_target_events(0, caps, true) != 0)
+			failures |= FAIL_SELF_SAMPLE;
+
+		/* Descendant checks. */
+		failures |= check_target_events(child, caps, expect_child_ok);
+
+		kill(child, SIGKILL);
+		waitpid(child, NULL, 0);
+		_exit(failures);
+	}
+
+	waitpid(parent, &status, 0);
+	return WIFEXITED(status) ? WEXITSTATUS(status) : 106;
+}
+
+TEST_F(perf_yama, descendant_scope_1_allowed)
+{
+	ASSERT_EQ(0, write_sysctl_int(YAMA_SCOPE_PATH, 1));
+	EXPECT_EQ(0, run_descendant_test(&self->caps, true));
+}
+
+TEST_F(perf_yama, scope_2_self_allowed_descendant_denied)
+{
+	ASSERT_EQ(0, write_sysctl_int(YAMA_SCOPE_PATH, 2));
+	EXPECT_EQ(0, run_descendant_test(&self->caps, false));
+}
+
+TEST_HARNESS_MAIN
-- 
2.43.0

