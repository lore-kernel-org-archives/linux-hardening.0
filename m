Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492286;
	b=ZEO6UsbG+N38xKCLVt4XeLEQBIM3qakphKtw2Vv4CqDLSSv+gmnF4DAw8aKkjM0ClBS/
	 1/gL5hQJQ8jOBsi1Kh7aDqjycjqRVq0giTOSsLnFBG8OJP9cPZkulKgy4F/KbDx9Qq2O9
	 DPb/OLHT3tJ52WB8amegtYUguQ3I84UrFtnNQN3ZUDlDUu+/10E3nUeeErhFFuoRvSKIu
	 YaZztnRoG2UP1q+1eOfYfTQGETWRKl+IEyfDZW13KkLzWgaS87XRWmoKLeccwCAt/DVga
	 UrmhGbGlRxrlLDmm5P/a6ER+V7QABh9Obw6k0NLtDMN7xVWJa20iFahzYGLP/2Sb7bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=u4Iha/I6tfpvmVXoAD4Z46olhk/WRYOv6JFp+K8b4Jo=;
	b=yaVXuyuTOXiW1IH4eIcLEDQr0OVaTqAzlNs1RW+MS3iAVcea14PSmDTEUyP+2JP/wEGW
	 R5ZMAVZIU2PZmx1DkPhHDLtBAx+6ttPpFCmEKvBKBeENRfahgBX0OQk3EeSR6ofDPX6Ms
	 0hfzHh5KbHj6nghvS17mnhmMl+18J9xUhYSVvjgSiDtyYzhrK5QD6DCFmWJsaN5ikJvoE
	 NpSHDDkwtsRpRyTlF8EBagOZ+Rrjb66PgVuJS5fdaPJaFFtzo9nR3WYQtpQyYNoNNA+76
	 Oek/2j79xD9w67vyjkCdVaAoeM16KItv/Bwe4aQUGW12ue1EGdSs5swsxgL4fhhX78Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpxcwCrS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCB9606A32E;
	Thu, 17 Dec 2026 07:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpxcwCrS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4A561F00936;
	Thu, 17 Dec 2026 07:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492286;
	bh=u4Iha/I6tfpvmVXoAD4Z46olhk/WRYOv6JFp+K8b4Jo=;
	h=Date:From:To:Cc:Subject;
	b=cpxcwCrSZMlDS/DFDb3HThPXwy2t+OdCSiOiCbS3PMt1D6WTsEYpCdiADcnkFOE8M
	 rRUbaQZ8dBCkGHW3llo62GZw/bGZ1Uys7EaVJr0xsk3VIzY975De02lG2mgBKlLN1c
	 FT5tyRyN/pe1Jy3FOU69rFsqp3D15a4B6wJdZ0nHRSVSpWlN//2hi3+43so4obO6FF
	 EfWN3GsVgEqq843Mkmo6ZPDWB4ozJbKvYK7nlSP1NwULopnA6GaGdc48e28MBNcSLU
	 AOOf4/18voroIGShnf0l1nTxwh2avfg9Yj6kE3rJVVYtwQAc82W+Q4SlY1Gh4R684O
	 PLjSHYs42Ph2A==
Date: Wed, 16 Dec 2026 23:24:46 -0800
From: Kees Cook <kees@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Daniel Pereira <danielmaraboo@gmail.com>,
	Carlos Bilbao <carlos.bilbao@kernel.org>,
	Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	linux-hardening@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Dongliang Mu <dzm91@hust.edu.cn>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] Documentation: embargoed-hardware-issues.rst: Remove myself
Message-ID: <20261217071707.2135364-1-kees@kernel.org>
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

Remove myself as Google's ambassador for embargoed hardware issues, also
from the translations. Leave Google's entry empty until somebody else is
named, as was just done for Oracle.

Signed-off-by: Kees Cook <kees@kernel.org>
---
 Documentation/process/embargoed-hardware-issues.rst             | 2 +-
 .../translations/pt_BR/process/embargoed-hardware-issues.rst    | 2 +-
 .../translations/sp_SP/process/embargoed-hardware-issues.rst    | 2 +-
 .../translations/zh_CN/process/embargoed-hardware-issues.rst    | 2 +-
 .../translations/zh_TW/process/embargoed-hardware-issues.rst    | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/Documentation/process/embargoed-hardware-issues.rst b/Documentation/process/embargoed-hardware-issues.rst
index c588a71402930..284b21005be38 100644
--- a/Documentation/process/embargoed-hardware-issues.rst
+++ b/Documentation/process/embargoed-hardware-issues.rst
@@ -306,7 +306,7 @@ an involved disclosed party. The current ambassadors list:
   Red Hat	Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
-  Google	Kees Cook <keescook@google.com>
+  Google
 
   LLVM		Nick Desaulniers <ndesaulniers@google.com>
   ============= ========================================================
diff --git a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
index 4fdae43d99215..7b8fbf948131f 100644
--- a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
@@ -310,7 +310,7 @@ A lista atual de embaixadores:
   Red Hat       Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE          Jiri Kosina <jkosina@suse.cz>
 
-  Google        Kees Cook <keescook@google.com>
+  Google
 
   LLVM          Nick Desaulniers <ndesaulniers@google.com>
   ============= ========================================================
diff --git a/Documentation/translations/sp_SP/process/embargoed-hardware-issues.rst b/Documentation/translations/sp_SP/process/embargoed-hardware-issues.rst
index 15084a29e51e9..fc9e590a74243 100644
--- a/Documentation/translations/sp_SP/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/sp_SP/process/embargoed-hardware-issues.rst
@@ -285,7 +285,7 @@ revelada involucrada. La lista de embajadores actuales:
   Red Hat	Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
-  Google	Kees Cook <keescook@google.com>
+  Google
 
   LLVM		Nick Desaulniers <ndesaulniers@google.com>
   ============= ========================================================
diff --git a/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst b/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst
index c87d2ecda7d82..8fa47572e7b70 100644
--- a/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst
@@ -190,7 +190,7 @@ CVE分配
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
   Amazon
-  Google	Kees Cook <keescook@google.com>
+  Google
   ============= ========================================================
 
 如果要将您的组织添加到专使名单中，请与硬件安全小组联系。被提名的专使必须完全
diff --git a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst
index e8248217e5b04..306e3f354f231 100644
--- a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst
@@ -223,7 +223,7 @@ CVE分配
   Red Hat	Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
-  Google	Kees Cook <keescook@google.com>
+  Google
 
   LLVM		Nick Desaulniers <ndesaulniers@google.com>
   ============= ========================================================

base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
