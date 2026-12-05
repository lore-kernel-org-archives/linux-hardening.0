Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468170;
	b=YJyPfvQH2wOwNJ6rLCRRPDjk2kaZHPioZna6hCWoclz5bXneWkU1EYdpS4rOokbRlHMH
	 Z6Zhd04oZRI+7NauGfrnVpv7I001Cu6Zf8mh82xB+pFA6zfxdv2sfHWFvYiQeaSmgbbyb
	 WTQSDcomdeHeokVtsC/PSoe0JgpeuaJ5svNTKBHD8eOcNBFCA68MIHNR5pP77GJtMp25A
	 //rXqhuh8fP05nklfYz5UT3ZrVKZascUMWGH4YGT6oBcbBT7f0L4cFvUSaS+HY+ju3k+X
	 kXU9LviOpSMrFf3V0K7U20nU+/zqiaVSVfQi2maejcLQNyvOfRcQ+f9li84KsIjrQkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+qPcdwsYXYfNrEu361cSXqSQZmeWb7tJ/ZYCvhYYa0=;
	b=slxWw3dF4TgeZ5+NGgjh4b3DVNu23H+C2sf3BSUC1dJo05V28GaqQAjDMpYafZboHr9u
	 jsmXV/BnI3X5pgqp+owgornYQHJEDQhUCEVVG4CGXfxDrvlso2VWuox3FhksC/l9+X510
	 0Cqsb141N++eWScW87HQSbhDyHkzHDDY0GhQNPUNT7cFvzQ1G9k5lABjZZbPYQjEZSLPD
	 fm+AJHAgbvrmyKoTThOwyf/m3ABzQixb6h+9krntNHwqOii37L42lNHdRRYemMrpLzMj2
	 28NIqBcMEE4rW0g2PRprs2prAiDptFIKKpBPXyaGW0Z5DRZF+vkLkAQdQN7Bi9VW3Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJsToVQU;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D87606A332
	for <linux-hardening@vger.kernel.org>; Sat,  5 Dec 2026 10:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D87606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJsToVQU
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso2448589eec.1
        for <linux-hardening@vger.kernel.org>; Sat, 05 Dec 2026 02:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468170; x=1797072970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+qPcdwsYXYfNrEu361cSXqSQZmeWb7tJ/ZYCvhYYa0=;
        b=yJsToVQUX7bl8CT6kuP6yt/6CVhMiN2mhxjlkphbme8hrJCR+f6+u2kyLJnoFdgs68
         oPUOMwLvnkcqvh2z+NdXOrSMrj1hew8kOWIfYUNYT4WaprhgJcB6sHnPlN9wfpFtVpCu
         YzX7XQkkoMTXgGe7FPe8Wg89wBGWQkBSw4xOeqvCfTb3B5ihSc8MlA1kSTENl6pxTf6D
         VxLICa5LgFOIMu0anQ0zIDYGIPXN9GV9awJWhLLwt53a+ItMIiQOtDe6Tr0/z3b7kLwv
         V1aN14ZbmmPShNwk/UXe3VNbfI/e5X8NCxMOqRdKqO4p/W6ktY3gWXzCHFqadKJM1rGZ
         Eifg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468170; x=1797072970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+qPcdwsYXYfNrEu361cSXqSQZmeWb7tJ/ZYCvhYYa0=;
        b=Np0b3z8lctEkW6hsriQinSf9mJJ9wFc7Jvvv+1FlzV7e3+bZ6ZLGMzKgGKQt4WAHiv
         7Km+TbFrYKXzxlGrf403CNaTzPi1tCW32F1pIEjsN3xqphYJ+qw3VKsd8qbGM3D03WN6
         4LYSSSte3UoP1bK7r3YLI32CQFYemGzpFgP+SBhQfMuN6qANKpX/XS1IRhi4/zM/CWxK
         mHOujD8AaOaKAtSObND7Bocx0f69uFozJeBJuAsjBg2BJ1HKdYG+Jk4FtMUhH4PX+ydk
         Hi2i/ewvaACS8J/4wuIYVdIKsZ8G11h9XtYjlVVocjm7C1sT0bK/8tPmK5e0HqO97i0r
         wzZw==
X-Forwarded-Encrypted: i=1; AL+hErE507GUyJs4T76VIBg+XQhdiZDDLQWRQiOOkNSslp5965F07akKf1Iw5yFF6L8xTP7rGlAb+vkTKCFcQCrWoG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO1+2R5pMMX7ehnvHfcrdNO9TRIwDD6Uclu88KH1EpN3YdMAH+
	4chrCHEir3ldCPwzfv13oY3/brD8a2tASVhHkFhCvwWgCJfjDyH60CW2
X-Gm-Gg: AZFdTZejBzI/mnBLlIJvuaIMqagC+OPmcuVV4MkU5MKqZn5fLy3mLWUl/PzCIHjz6/6
	See9xA1O/OJ6qEmm035GH+z4Mc6tBOkpcmNaXqWxLd6A5PFdc8yI9tUw4O/kwVz9HFJBnkczuvh
	XiRG+YO2Elfx1ybVWJEi5Q74RsSqH7MYdZ6/C+zyOLiR+rJIsDx7XqkGQM9H8AgdVcjG4hpq66N
	goO/rVmJxEsz8DjLxFRBVq9UmXSzvb6ZOjrFElHJkzft5Z8mExeZqYqQCrX1Z298tuVloCa2LSb
	5kmSLYrsQUmaaUED8MNSXPdSc/Y6tl0URVNCYMa1rTh8sFmklKoMMHVX0wBxcqOkRbqi+VHkM2N
	+ohN6egjOUslb2JYzB4/RSN3bEnbG8Zl7f5GZgdsb89GO8bZ7vdA6bzPDrCPrnQ+sbieGUcEl9l
	5TQUajZePcl/9EoPLlegLofsJCxeP2DqCUC7XYjvq21vPeMjcgVCewLIQF17JK5QX7FR9HOWK0e
	wVf0CjH/5WjCMdgilEwmub/r/tWa6R/2AmiBQR3PvmR8A1RO18Fev8ARiWl4t2ku/ra9lHUJK2e
	OZli2RkzujxDnHI3b0ralTGCI7+mVvC1/okF3KfYAeZTiLNsuBDxhpCvBEVUzT6gBA==
X-Received: by 2002:a05:7300:7b27:b0:386:b494:8642 with SMTP id 5a478bee46e88-38762d2be7dmr1863298eec.13.1796468169404;
        Sat, 05 Dec 2026 02:56:09 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:56:08 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kees Cook <kees@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Florent Revest <revest@chromium.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] selftests/mm: test exec of a PT_GNU_STACK PF_X program under MDWE
Date: Sat,  5 Dec 2026 10:55:47 +0000
Message-ID: <20261205105547.1251214-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
References: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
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

Add mdwe_execstack, a helper linked with -z execstack. It exits 1 if
its stack is writable and executable, and 0 if not. Add an exec_stack
test that runs it in each mdwe variant. Where MDWE is inherited across
exec ("enabled" and "inherited"), the stack must not be writable and
executable. In the other variants it must be, as the marking asks.

The helper checks that its own PT_GNU_STACK has PF_X, and the test is
skipped if not. So a build that loses -z execstack can't pass the test.

Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 tools/testing/selftests/mm/Makefile         |  3 ++
 tools/testing/selftests/mm/mdwe_execstack.c | 44 +++++++++++++++++++++
 tools/testing/selftests/mm/mdwe_test.c      | 43 ++++++++++++++++++++
 3 files changed, 90 insertions(+)
 create mode 100644 tools/testing/selftests/mm/mdwe_execstack.c

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47de..5e0de1666e2f 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -98,6 +98,7 @@ TEST_GEN_FILES += split_huge_page_test
 TEST_GEN_FILES += ksm_tests
 TEST_GEN_FILES += ksm_functional_tests
 TEST_GEN_FILES += mdwe_test
+TEST_GEN_FILES += mdwe_execstack
 TEST_GEN_FILES += hugetlb_fault_after_madv
 TEST_GEN_FILES += hugetlb_madv_vs_map
 TEST_GEN_FILES += hugetlb_dio
@@ -267,6 +268,8 @@ $(OUTPUT)/migration: LDLIBS += -lnuma
 
 $(OUTPUT)/rmap: LDLIBS += -lnuma
 
+$(OUTPUT)/mdwe_execstack: LDFLAGS += -z execstack
+
 local_config.mk local_config.h_gen: check_config.sh
 	@{ $(patsubst @%,%,$(call msg,CHK,config,$@)) :; } >&2
 	$(Q)CC="$(CC)" CFLAGS="$(CFLAGS)" ./check_config.sh
diff --git a/tools/testing/selftests/mm/mdwe_execstack.c b/tools/testing/selftests/mm/mdwe_execstack.c
new file mode 100644
index 000000000000..820d8821d650
--- /dev/null
+++ b/tools/testing/selftests/mm/mdwe_execstack.c
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Helper for mdwe_test, linked with -z execstack so that its PT_GNU_STACK
+ * asks for an executable stack. Exits 1 if its stack is writable and
+ * executable, 0 if not, 2 if it can't tell, and 4 (KSFT_SKIP) if it wasn't
+ * linked with -z execstack after all.
+ */
+#include <link.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/auxv.h>
+
+static int asks_for_exec_stack(void)
+{
+	const ElfW(Phdr) *phdr = (const void *)getauxval(AT_PHDR);
+	unsigned long i, n = getauxval(AT_PHNUM);
+
+	for (i = 0; phdr && i < n; i++)
+		if (phdr[i].p_type == PT_GNU_STACK)
+			return !!(phdr[i].p_flags & PF_X);
+	return 0;
+}
+
+int main(void)
+{
+	char line[256], perms[5];
+	FILE *f;
+
+	if (!asks_for_exec_stack())
+		return 4;
+	f = fopen("/proc/self/maps", "r");
+	if (!f)
+		return 2;
+	while (fgets(line, sizeof(line), f)) {
+		if (!strstr(line, "[stack]"))
+			continue;
+		fclose(f);
+		if (sscanf(line, "%*s %4s", perms) != 1)
+			return 2;
+		return perms[1] == 'w' && perms[2] == 'x';
+	}
+	fclose(f);
+	return 2;
+}
diff --git a/tools/testing/selftests/mm/mdwe_test.c b/tools/testing/selftests/mm/mdwe_test.c
index 647779653da0..3d79d370d702 100644
--- a/tools/testing/selftests/mm/mdwe_test.c
+++ b/tools/testing/selftests/mm/mdwe_test.c
@@ -7,8 +7,10 @@
 #include <linux/mman.h>
 #include <linux/prctl.h>
 
+#include <limits.h>
 #include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 #include <sys/auxv.h>
 #include <sys/prctl.h>
 #include <sys/wait.h>
@@ -284,6 +286,47 @@ TEST_F(mdwe, mmap_FIXED)
 	EXPECT_EQ(p, self->p);
 }
 
+TEST_F(mdwe, exec_stack)
+{
+	/* Without MDWE after exec, the marking gives a writable executable stack */
+	int expect_wx = !(variant->enabled && variant->inherit);
+	char helper[PATH_MAX], *slash;
+	ssize_t len;
+	pid_t pid;
+	int status;
+
+	len = readlink("/proc/self/exe", helper, sizeof(helper) - sizeof("mdwe_execstack"));
+	if (len <= 0)
+		SKIP(return, "can't read /proc/self/exe");
+	helper[len] = '\0';
+	slash = strrchr(helper, '/');
+	ASSERT_NE(slash, NULL);
+	strcpy(slash + 1, "mdwe_execstack");
+	if (access(helper, X_OK))
+		SKIP(return, "mdwe_execstack not found");
+
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (pid == 0) {
+		execl(helper, helper, (char *)NULL);
+		perror("execl mdwe_execstack");
+		_exit(126);
+	}
+	ASSERT_EQ(waitpid(pid, &status, 0), pid);
+	ASSERT_TRUE(WIFEXITED(status)) {
+		TH_LOG("mdwe_execstack killed by signal %d", WTERMSIG(status));
+	}
+	if (WEXITSTATUS(status) == KSFT_SKIP)
+		SKIP(return, "mdwe_execstack wasn't linked with -z execstack");
+	ASSERT_LT(WEXITSTATUS(status), 2) {
+		TH_LOG("mdwe_execstack failed with %d", WEXITSTATUS(status));
+	}
+	EXPECT_EQ(WEXITSTATUS(status), expect_wx) {
+		TH_LOG("the stack is %swritable and executable after exec",
+		       WEXITSTATUS(status) ? "" : "not ");
+	}
+}
+
 TEST_F(mdwe, arm64_BTI)
 {
 	int ret;
-- 
2.53.0

