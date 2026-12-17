Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483977;
	b=GqQXzv1gbOk9Trgih5uQBxQx8tXP+SoJWGACRW2XkEls8u/hPzE3KDFxRmpOzF7XnGlV
	 u7WMEnnetFo0mtfjb5qxmPCiZx7ZSZ17XxtzG3UEgkgwHbpBtPFMW4j1T0WbR2wyz+4v4
	 11F6fLyUunFQlmVPIjhYnsid3kJhu6hy/mEFthG+H7qR+KrLlAo1yRS6v9wp5QVtzvQfs
	 F8QxmJMt/O2F8E7xGmapfG86sWH20wkbmgk7d32kTEyc+0bbB2sRdPca1bCVATBVNpC1a
	 upmU4gDZ0veKuzzQK2SiQTMGpYb+xn1VKCBXtwhwgEUTVZdD2mLgDqVzZFsYiLAJQYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=sSDRj2t5BbIDhAT6nnMxXeyr0Ugl+hUqA5NHYBvFjYc=;
	b=baoqvlU4EuvnG+f6zaiyHJYmuMnrcPLGwPwh4Rb2jdT44z5zvEfop7gIdnqytHb2SLr5
	 ujwkFpBA2O1LhNsTV4WoLwJrUIwcDIjoB2uXQAWqYZRVUfIs5sKhGN4SbTgBI7djDqmdY
	 OBlU3yVwu8eaXOIUt+9ZdbiVUX8bTDs8fLXOiPQRoY6S583KNNKSoIBJE+esKJk/4RKkb
	 WmBmoMcwT/ukxAdzja+heeK9g+OBz5wQ6tPoTiZvo//v55/JY/OJVb6y5NKC7objDOj5B
	 Lqo48Feepk5osZGGEo0Dg1v9Eljbx3XTqXWRdxufJKKTkosGjo8aO37eCcmIpQzBd5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbi1f7wT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AA6606A320;
	Thu, 17 Dec 2026 05:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbi1f7wT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C0E1F00936;
	Thu, 17 Dec 2026 05:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797483976;
	bh=sSDRj2t5BbIDhAT6nnMxXeyr0Ugl+hUqA5NHYBvFjYc=;
	h=From:To:Cc:Subject:Date;
	b=nbi1f7wT1G7MROUhSPc04T6JsVHmJkq4iMGOq9ZuYdjy0Gkz6xGujRKcD5ucbr3Gy
	 8KPPcfCPBF9JZyA5DIQThfqCTZFKnMMvOPAj9kZ6rYD8Yzyvl5Y7bZEWKN8FVNpMOF
	 1P/DBsKqpPB3GGbbF7SdzS5AG2hfK/Tn6C1CXxd+aAXqiwgh2HeGPhffo3t4CnbKos
	 LEAdUnQj7qDPjFLg93jvWgaHD1yMq+mVDseQIhPCj4gtv84NhlndcX/GrftBZpKmiT
	 3l/+qb1PWlYyZbJ7ViMwp/lyLh8L8GyyD8+sAkmdjbyb6lZ013XG5bncWd1fVUapxQ
	 pcEl1C80p066g==
From: Kees Cook <kees@kernel.org>
To: Willy Tarreau <w@1wt.eu>
Cc: Kees Cook <kees@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Security Officers <security@kernel.org>,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: [PATCH] docs: security-bugs: ask for a fix up front for AI-found bugs
Date: Wed, 16 Dec 2026 21:06:12 -0800
Message-ID: <20261217050604.i.756-kees@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6483; i=kees@kernel.org; h=from:subject:message-id; bh=/So2Fo3Wvga++DeKz06KuE7n81P9W78B3M5NPuTb2i4=; b=owGbwMvMwCVmps19z/KJym7G02pJDNnKuUcepO54XSUZoG9539H+2HV7Zbevcv+3Jb5e67VQ2 r/JY7NRRykLgxgXg6yYIkuQnXuci8fb9nD3uYowc1iZQIYwcHEKwER+bmdk+HjtxWQ7G71Ulrnm N+6aKOxonSkitmOjJefCP6o29U1nZBgZ7nRkLt7Z9rpYT2jRUYXduhsWea5xmOBiWWCyyI0t+YY vAwA=
X-Developer-Key: i=kees@kernel.org; a=openpgp; fpr=A5C3F68F229DD60F723E6E138972F4DFDC6DC026
Content-Transfer-Encoding: 8bit

The paragraph on AI-found bugs, which is the first thing an AI reporter
reads, says to treat the bug as public but doesn't ask for a fix. That
only comes much later, under "Propose a Fix", which also reads as
optional ("if a fix is proposed"), while coding-assistants.rst says that
writing the fix is not optional.

Ask for a tested fix in that first paragraph, rename the later point to
"Send a Fix" and say there that a fix is required, and rename its
section to include "and fix". And "resorted to" is weird; just say
"used".

I found the line-wrapping hard to read the diff, so here's a trimmed
version of "git diff --word-diff":

  If you [-resorted to-]{+used+} AI assistance to identify a bug, you
  must treat it as public{+, and send a tested fix for it+}. While you
  may have valid reasons to believe it is not{+ public+}, [...]
  needless embargo. {+A tool able to find a bug is almost always able
  to fix it (see "Send a Fix" below), and the fix is posted publicly
  like any other fix (see "Sending a fix").+} This applies [...]

  Responsible use of AI to find {+and fix+} bugs

  [-Propose-]{+Send+} a Fix: [...] [-Please ask-]{+Ask+} your tool to
  [-propose-]{+write+} a fix and test it before reporting the
  problem{+: a fix is required, as the procedure in
  Documentation/process/coding-assistants.rst describes+}. [...] the
  issue is likely not a security bug{+, but still worth fixing+}.
  [-In any case, if a fix is proposed, it-]{+The fix+} must adhere to
  [...]

Built with "make SPHINXDIRS=process htmldocs" (Sphinx 9.2.0); the
changed text adds no warnings.

Signed-off-by: Kees Cook <kees@kernel.org>
---
 Documentation/process/security-bugs.rst | 47 +++++++++++++------------
 1 file changed, 25 insertions(+), 22 deletions(-)

diff --git a/Documentation/process/security-bugs.rst b/Documentation/process/security-bugs.rst
index b37d9ed94f6e..30bd0c6ae062 100644
--- a/Documentation/process/security-bugs.rst
+++ b/Documentation/process/security-bugs.rst
@@ -39,19 +39,21 @@ can be easily exploited, representing an imminent threat to many users.  Before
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
 
 If you are unsure whether an issue qualifies, err on the side of reporting
 privately: the security team would rather triage a borderline report than miss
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
-- 
2.55.0

