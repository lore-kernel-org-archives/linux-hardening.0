Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759811;
	b=3IQewGxmP+wUobNKOhck/KrIQiqaXpka+190bgrH7qmPDWOYS+gKXxPW+KARuQscpuon
	 NWbGMcOhoJ/cv73vhbjvWqO6KHsO7Bb54mtl61a9g4ozwJrZtwCj5YaqHQYkyYi4HxxeL
	 VuaNZTuAIF+qzu9GA+Dnegpk8v8F58IdHyYp3qFWPeP1yVmJ0MgZBlvaVKP+NP7qRxuC1
	 ZkRWjes9mxTExTVCO2oKFZgwipl9kBGH85v/dcC9166lZvCq3/ngpJazAHUWyfgTifYVL
	 HibtV2dkfkyDuOcF9UakdUhqY35yEsnXuxsbpFmuinUkmczpNSVGCweoaEyOiZw2SMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759811;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:X-Change-ID:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id;
	bh=tm594tK8nZWw80O0+004Rump+qjVXQc/u63R8qG0ggM=;
	b=GI0e9YBUWvZ806S47C53VtP9s9viJKK1m/lBBrhAWJVXCf/Vr16SVteQOWZC4WY5cAQ5
	 QvpzWpzPvI+iJ16zSbM3PcD51xhzBluQHnwluTg6HWtg9qRRKAQMZnfAUacYTWRY8bp93
	 bUd/FapgH54jZ/UfuBOPuNRO+c0IuLQYJiA/TSADbYMY2icwhjGYmpRDDT66/FIvUuSBO
	 2jj1KWLbKjrdKxotUKqF9NmL5BzYnnFS8oorpop5IXJj+NoJ4t+3FGsZMHIz6UWIiLyrq
	 FOfN/q5g0x8tw4WjUJJIh0880lGiiYOv8kLFmhZfLZ40C3r6ovAY9UUVEBIqJpYMeEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=FvsBfTKZ;
	arc=none smtp.remote-ip=91.218.175.136
Received: from mta0.migadu.com (out-136.mta0.migadu.com [91.218.175.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62E2606A32D
	for <linux-hardening@vger.kernel.org>; Tue,  8 Dec 2026 19:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C62E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=FvsBfTKZ
X-Envelope-To: linux-hardening@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DqIwZRVvp7M9euaTI+hPLiOYRoGBHBmvWqBD19mSAao=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796759808; v=1; x=1797364608;
 b=FvsBfTKZfuW+WnVR4975r//uSGu1OlEIlBF6hoNwgANelev4pMcv/b2yV3e8d8I9oaPHUyH4
 1b5HXh7bhZp+Ck4u1Tpej7L9SGkTtnSHfcgg0Ydu2EwfzXLIjCKkR1x/tzVuU9C1wakEQ38CQbW
 D0hdCqF7TnLpbYK9y9AAtJExstpSj3WtTo7GQm38EYm1PpaP4s21EvEgmCvOpWcCYsizSFLm5Ye
 wvpuIAO9yCMvlEiHbvao0Fx5FBlJEr6FAlI7r6j2gr9fI5wxDQhNlWyeTRpCt/jvq/eY9K5qLZH
 N7C3TD3VVDL/aGk90cMQB0njfpmIS80FXgfrDwRGl+y5g==
X-Envelope-To: linux-hardening@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 24fdf377cd17f2a4;
	Tue, 08 Dec 2026 19:56:48 +0000
X-Mizu-Trace-ID: 24fdf377cd17f2a4
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH] cred: annotate struct group_info with __counted_by
X-Change-ID: 20261202-cred-group-info-counted-by-d79851da8c72
To: Paul Moore <paul@paul-moore.com>, Kees Cook <kees@kernel.org>
Cc: Serge Hallyn <sergeh@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-security-module@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Date: Tue, 08 Dec 2026 11:56:39 -0800
Message-Id: <20261208-cred-group-info-counted-by-v1-1-11163d3c0bde@cressey.dev>

groups_alloc() allocates gid[] with gidsetsize elements and stores the
same number in ngroups. The static instance, init_groups, has no
elements and a count of zero. Annotate gid[] with __counted_by(ngroups)
so that CONFIG_UBSAN_BOUNDS can check indexes into the array at run
time.

Signed-off-by: Ben Cressey <ben@cressey.dev>
---
At v7.4-rc5, searches of the tree find no writer of ngroups outside
groups_alloc(), and no other struct with both __counted_by and
__randomize_layout.

With CONFIG_UBSAN_BOUNDS, groups_search() gains bounds checks, which
slow faccessat2() calls that need a group search. With 16 groups, the
largest slowdown for one search is from 204 to 211 ns per call. With
65536 groups, it is from 232 to 242 ns. For a path that needs nine
searches, it is from 522 to 552 ns with 16 groups, and from 661 to 725
ns with 65536. The timings are from Clang 20 and 21 builds in KVM guests
on a Xeon 8375C and Graviton4. GCC builds were not timed.

Tested under QEMU TCG with CONFIG_UBSAN_BOUNDS on x86-64, i386 (Clang
20) and arm64 (Clang 22). The x86-64 builds included
CONFIG_RANDSTRUCT_FULL with Clang 20 to 22 and GCC 15 and 16.
setgroups() and getgroups() with 0 to 65536 groups drew no report.
Neither did AUTH_SYS NFS loopback mounts on x86-64 and arm64. Some users
of gid[], such as ksmbd and Ceph, were built but not run. Not booted on
bare metal.

Code and text developed with LLM assistance.
---
 include/linux/cred.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/cred.h b/include/linux/cred.h
index 49c26af373490..f37ed994b7aca 100644
--- a/include/linux/cred.h
+++ b/include/linux/cred.h
@@ -28,7 +28,7 @@ extern struct task_struct init_task;
 struct group_info {
 	refcount_t	usage;
 	int		ngroups;
-	kgid_t		gid[];
+	kgid_t		gid[] __counted_by(ngroups);
 } __randomize_layout;
 
 /**

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261202-cred-group-info-counted-by-d79851da8c72

