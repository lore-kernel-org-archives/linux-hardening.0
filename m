Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615187;
	b=wiOYu6Nfkl7WdFCGxSJqEnaBxbD21TtjMkoaKQww8rruF1YvGMV8vVxfCAYgpEvFMCFp
	 E5MUa3GMwtH6lYBhu7Ain2nWoEP/LtWFNJ0XoxNJL6g8JBgq5LzlELSFUn7Wc2dY+wppp
	 pIR1iPoU2r0nkn66ecuey28Pr0qtm8tkcm30Y7niZ2vXiJpEVqPRKLoo+OI5hjuX8b0A8
	 N0Q3GtqjpTxYyiZGxdEC2uRSJ+L0qbyCcsd/GtAoWNwyeysMi1KzCV5fyBfNWpGORExju
	 1h9kVVRM7acoc9tNcAskLlBVQcSlA7B6i0uhLjHb3et3hKnbbutOXO28vTy0YuOSiag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615187;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=cCtQVMD4LJ27R6Xz3QTTOpYhLWx7B+uBzCTaEQwV4Lw=;
	b=eAEhMl4Rg1HLVu8HszZGCuMsMN4cd0WmbemakIeKnVkE0JY0dQFAKxRBJ0DDk0bHcAbx
	 7G6tdtX4EFZufO1duRjcY3c3PU/oGjeN87IPFzY601Klw2ZWI24VzGDcNnDpAR9+UU/4r
	 JdhxCUCv5ujDA/o986Wj9EuPr1aEc8FBSRmzqhWRdm+JrxZ7Y29Apo8/ObD1YFmDmRS6g
	 C9yWH4ygufyL3N08wu1bLsjWzDPw7cZs0YaSmy2KgFLVXXMYXDJfqhOvc6fwC1XdOVxr+
	 YaDgANQt99Vo+XVjULNhPl8YBCdUcXGuzhImyXIk3jwBwZIAWL4WG73oL+lo9bG1/UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSugPrRT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD4B606A32D;
	Fri, 18 Dec 2026 17:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSugPrRT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65BB51F000DA;
	Fri, 18 Dec 2026 17:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615187;
	bh=cCtQVMD4LJ27R6Xz3QTTOpYhLWx7B+uBzCTaEQwV4Lw=;
	h=Date:From:To:Cc:Subject;
	b=SSugPrRT1MGZVs7eD43DslCFlC+zazDNhXctXvUFi/HXAVfYUq0Al6NNKarIYMDkY
	 yoguzT3xkgxF6vsFloqMJQG1StkUhThMcvJ1CM7cnsnAX8QlOrIR5oW3/H5UVM3jol
	 r6mf8BC3u84lgn1RZxd1jt4l5TP1zrONmL4gFrKurFdX3Y8Tgci4AdOamx26OXbSaZ
	 BLzdw9RWM2S/mCEDrUG23n8yyPHMBoSyYOPmVQR0gAcb7ZWlQYkDUF/cekEWplnTal
	 PyoOjCriOtyM4qz7si3yAVWamFhlNEWTyWV0kueGlrp8SULS6hrUv82b4QIogIsRWp
	 La19Hv1nH1jBw==
Date: Fri, 18 Dec 2026 09:33:07 -0800
From: Kees Cook <kees@kernel.org>
To: Willy Tarreau <w@1wt.eu>
Cc: Security Officers <security@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] docs: security-bugs: ask for a fix up front for AI-found
 bugs
Message-ID: <20261217135322.3660927-1-kees@kernel.org>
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

The paragraph on AI-found bugs, which is the first thing an AI reporter
reads, says to treat the bug as public but doesn't ask for a fix. That
only comes much later, under "Propose a Fix", which also reads as
optional ("if a fix is proposed"), while coding-assistants.rst says that
writing the fix is not optional.

Ask for a tested fix in that first paragraph, rename the later point to
"Send a Fix" and say there that a fix is required, and rename its
section to include "and fix". And "resorted to" is weird; just say
"used".

The next paragraph still asks everybody who is unsure to report
privately. Ask that only of those who didn't use AI.

I found the line-wrapping hard to read the diff, so here's a trimmed
version of "git diff --word-diff":

  If you [-resorted to-]{+used+} AI assistance to identify a bug, you
  must treat it as public{+, and send a tested fix for it+}. While you
  may have valid reasons to believe it is not{+ public+}, [...]
  needless embargo. {+A tool able to find a bug is almost always able
  to fix it (see "Send a Fix" below), and the fix is posted publicly
  like any other fix (see "Sending a fix").+} This applies [...]

  If you {+did not use AI to find the issue and+} are unsure whether
  [-an issue-]{+it+} qualifies, err on the side of reporting privately:
  [...] Reporting ordinary {+or AI-discovered+} bugs to the security
  list, however, [...]

  Responsible use of AI to find {+and fix+} bugs

  [-Propose-]{+Send+} a Fix: [...] [-Please ask-]{+Ask+} your tool to
  [-propose-]{+write+} a fix and test it before reporting the
  problem{+: a fix is required, as the procedure in
  Documentation/process/coding-assistants.rst describes+}. [...] the
  issue is likely not a security bug{+, but still worth fixing+}.
  [-In any case, if a fix is proposed, it-]{+The fix+} must adhere to
  [...]

Built with "make SPHINXDIRS=process htmldocs" (Sphinx 9.1.0); the
changed text adds no warnings.

Reviewed-by: Willy Tarreau <w@1wt.eu>
Signed-off-by: Kees Cook <kees@kernel.org>
---
v2:
- Only ask those who didn't use AI to report privately when unsure (James
  Bottomley)
v1: https://lore.kernel.org/all/20261217050604.i.756-kees@kernel.org/

 Documentation/process/security-bugs.rst | 59 +++++++++++++------------
 1 file changed, 31 insertions(+), 28 deletions(-)

diff --git a/Documentation/process/security-bugs.rst b/Documentation/process/security-bugs.rst
index b37d9ed94f6e7..af1951379b2e5 100644
--- a/Documentation/process/security-bugs.rst
+++ b/Documentation/process/security-bugs.rst
@@ -39,25 +39,27 @@ can be easily exploited, representing an imminent threat to many users.  Before
 reporting, consider whether the issue actually crosses a trust boundary on such
 a system.
 
-**If you resorted to AI assistance to identify a bug, you must treat it as
-public**. While you may have valid reasons to believe it is not, the security
-team's experience shows that bugs discovered this way systematically surface
-simultaneously across multiple researchers, often on the same day. Others are
-then likely to be already working on exploiting the same bug, so keeping it
-private would protect nobody, while handling it publicly lets everyone fix it
-quickly without wasting time in a needless embargo. This applies even when the
-bug falls within the threat model: only the fix and its description are made
-public, and reporters following this procedure will never be blamed for it. In
-any case, do not publicly share a reproducer, as this could cause unintended
-harm; just mention that one is available and maintainers might ask for it
-privately if they need it, or better, send it upfront in a separate message to
-maintainers only.
-
-If you are unsure whether an issue qualifies, err on the side of reporting
-privately: the security team would rather triage a borderline report than miss
-a real vulnerability.  Reporting ordinary bugs to the security list, however,
-does not make them move faster and consumes triage capacity that other reports
-need.
+**If you used AI assistance to identify a bug, you must treat it as public,
+and send a tested fix for it**. While you may have valid reasons to believe it
+is not public, the security team's experience shows that bugs discovered this
+way systematically surface simultaneously across multiple researchers, often
+on the same day. Others are then likely to be already working on exploiting
+the same bug, so keeping it private would protect nobody, while handling it
+publicly lets everyone fix it quickly without wasting time in a needless
+embargo. A tool able to find a bug is almost always able to fix it (see "Send
+a Fix" below), and the fix is posted publicly like any other fix (see "Sending
+a fix"). This applies even when the bug falls within the threat model: only
+the fix and its description are made public, and reporters following this
+procedure will never be blamed for it. In any case, do not publicly share a
+reproducer, as this could cause unintended harm; just mention that one is
+available and maintainers might ask for it privately if they need it, or
+better, send it upfront in a separate message to maintainers only.
+
+If you did not use AI to find the issue and are unsure whether it qualifies,
+err on the side of reporting privately: the security team would rather triage a
+borderline report than miss a real vulnerability.  Reporting ordinary or
+AI-discovered bugs to the security list, however, does not make them move
+faster and consumes triage capacity that other reports need.
 
 Preparing your report
 ---------------------
@@ -122,8 +124,8 @@ In addition, the following information are highly desirable:
     the issue appear. It is useful to share them, as they can be helpful to
     keep end users protected during the time it takes them to apply the fix.
 
-Responsible use of AI to find bugs
-----------------------------------
+Responsible use of AI to find and fix bugs
+------------------------------------------
 
 A significant fraction of bug reports submitted to the security team are
 actually the result of code reviews assisted by AI tools. While this can be an
@@ -161,13 +163,14 @@ handle:
     report will be posted to a public list, the reproducer must only be
     shared privately with the maintainers.
 
-  * **Propose a Fix**: Many AI tools are actually better at writing code than
-    evaluating it. Please ask your tool to propose a fix and **test it** before
-    reporting the problem. If the fix cannot be tested because it relies on
-    rare hardware or almost extinct network protocols, the issue is likely not
-    a security bug. In any case, if a fix is proposed, it must adhere to
-    Documentation/process/submitting-patches.rst and include a 'Fixes:' tag
-    designating the commit that introduced the bug.
+  * **Send a Fix**: Many AI tools are actually better at writing code than
+    evaluating it. Ask your tool to write a fix and **test it** before
+    reporting the problem: a fix is required, as the procedure in
+    Documentation/process/coding-assistants.rst describes. If the fix cannot be
+    tested because it relies on rare hardware or almost extinct network
+    protocols, the issue is likely not a security bug, but still worth fixing.
+    The fix must adhere to Documentation/process/submitting-patches.rst and
+    include a 'Fixes:' tag designating the commit that introduced the bug.
 
 Failure to consider these points exposes your report to the risk of being
 ignored.

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
