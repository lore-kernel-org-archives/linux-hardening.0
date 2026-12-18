Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615815;
	b=VnwJn6fx5rTa8uLrO0HK3kwNTadyOmtQVYIzi8Y5rHsoTraTLDlaFIV8NAwqY5D/5r/F
	 TIcLt5KdS0n3AZejWXap3A3MIb0L+CZBsH9YZDN2AOvwCGgbr0SceLcfmHJy0TVoEoQBh
	 H4IIkFYt9fENxa5+U6tbMVYGHAMhiak67HpGVYCubWuBjEdfDuuogwih+0olCZ+93LpoK
	 ZpFi0rN4Au4QcrCFlRo4nkGTnPXQhsIo2K0ZY9+FM/heiDYhUzHNgUpTi19yAhC9JqjOf
	 lC4RmGVFkEPhXErsKI5VBfxAh288eKjrEdkYgk/1KuTTZ2SwUL7OHPnmHlhTygHCGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615815;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=59nGjqMYCX7EQCUF/Fh/sLOuKhhRS1lzDIcEYmj74Vs=;
	b=lpB+t7G0KYSeOsOSJPQY6Spta0LxKy6BtApr93hwS/GbHpWcmhL1wAe6wpNniBVv5LnO
	 N3gNOfMA387cbl5Vobxu2L1KMoCgZ2vAJGg9PmMwwv+cACo1wsXhtfqTMxOtcuxlzuZUF
	 eIROsUIfeShy85HrmjRDHlkWY8MlcXyUDDLGj3fYMiZjIDvClATCpKBrqL2Zk8MpABu2g
	 wM/w5rGF1EdH/QJuMN5c3j6Zq/olmvvD0O50154PfOsM2oRR1xkRBMvrmR4vDztstEhuS
	 gleuPvVZQDHS9OdD3KZpoOyvql2RJKgdgvFaHbLXiSwtnsztZvviTpTfLgo2GaU2KrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMuXY0dZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BBB606A32D;
	Fri, 18 Dec 2026 17:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMuXY0dZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2DA1F000D9;
	Fri, 18 Dec 2026 17:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615815;
	bh=59nGjqMYCX7EQCUF/Fh/sLOuKhhRS1lzDIcEYmj74Vs=;
	h=Date:From:To:Cc:Subject;
	b=DMuXY0dZF5KNXxyoPiywKjB7BdsGaCgMd5k+CUeGpPDzxjXY2nyFzw7Q+ZpQDZmBB
	 i/ef6CucBZdVXmpr/ol3/JZVL3vShXPM4TjkbwOwLGBbGSXYsnPD9njaAnv9VyKG3c
	 rC2b/N3r1KA/Y+xPwimP7VyRVdrM3D4j0N6AreBmeclA1M02DQidnVOM3PrWI1IRxd
	 Wcmw7VlPW/TJpTa3vAThOLHH8tF6rRnPliHUKUccgcAxgMfMFKdJogsUDCCA5/VVFx
	 hnHEM+WN3H4WlPS8LB7SogVzlts9auiEvN+b+ES8MqhgFR2b93nVLeE4OLc4btGS44
	 N5iIKYgWaAAsg==
Date: Fri, 18 Dec 2026 09:43:35 -0800
From: Kees Cook <kees@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Will Deacon <will@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org
Subject: [PATCH] seccomp: Document that the filters run again after a tracer
Message-ID: <20261217103053.2607438-1-kees@kernel.org>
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

The documentation says that the seccomp check isn't run again after
a tracer is notified, and that ptracers can use this to escape from a
sandbox. That was true until v4.8. Since commit ce6526e8afa4b ("seccomp:
recheck the syscall after RET_TRACE"), the filters run again, on the
system call that the tracer leaves.

Describe that, and what remains of the warning: if the filters return
SECCOMP_RET_TRACE again, the system call is allowed, so a process that
can trace another one can let such calls through.

Written with an LLM's help.

Fixes: ce6526e8afa4b ("seccomp: recheck the syscall after RET_TRACE")
Signed-off-by: Kees Cook <kees@kernel.org>
---
 Documentation/userspace-api/seccomp_filter.rst | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/Documentation/userspace-api/seccomp_filter.rst b/Documentation/userspace-api/seccomp_filter.rst
index 0a00336d773af..89b419531580e 100644
--- a/Documentation/userspace-api/seccomp_filter.rst
+++ b/Documentation/userspace-api/seccomp_filter.rst
@@ -146,10 +146,13 @@ In precedence order, they are:
 	appear to return the value that the tracer puts in the return value
 	register.
 
-	The seccomp check will not be run again after the tracer is
-	notified.  (This means that seccomp-based sandboxes MUST NOT
-	allow use of ptrace, even of other sandboxed processes, without
-	extreme care; ptracers can use this mechanism to escape.)
+	Unless the tracer skips the system call, the filters are run again
+	after the tracer is notified, on the system call as the tracer left
+	it.  Their result is acted on as usual, except that
+	``SECCOMP_RET_TRACE`` then allows the system call, without notifying
+	the tracer again.  (This means that seccomp-based sandboxes that
+	allow use of ptrace, even if only of other sandboxed processes,
+	should not rely on ``SECCOMP_RET_TRACE`` to block a system call.)
 
 ``SECCOMP_RET_LOG``:
 	Results in the system call being executed after it is logged. This

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
