Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076185;
	b=kdJMptZYY0siNip4YGNVKLQXlNESlOdHttx5DyLsGn5Gket+Zi/DIuSL7viQO4FpJcyd
	 gr6ZTJPc3YMkkgFn5xGO3G+VaVTuViGwQ79STiYS5S2CwS4rqHsv7AkVQhiU53d73oc6t
	 M/esd6hUMwO/Wqa6YdFKicMTqLKkhSYyGfhrXmqf7+bnnm58a6k547N+xlhXw6Z5GH/Ft
	 f12hNq4S9GSxgBxCVPZPQDocRMN9YdC9et2pMzoKXGx9XzOwQ13UW9fTmpSCf+RLLmCDr
	 u+vkqV9/CzfTpBOoyA9PnJY1A2FjeWE5Wcd3OVn6WJwEb7TayeIU8zgRBez8W8zaJxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076185;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=619eBpVetlMsrgJeCpQ6LAgCNjCXQKCm1WUkM46H62w=;
	b=XCOxRqdDk9Ej+SQIL0A23SHSfn233XBh/DenG+gjj/1YTyrDO4BN5equn8JCaMOGOFEP
	 YHLA30/OenS50+OY8pzR65ueXSADnSA3EL8vqfQUwbUB40k38UbEF66B2yB8LrmW/pzzP
	 0NaVG9RhRYcQ6wGU668ha0pEidqf27SU9rj4vK0ZqJtlPun3GrXWmwH4o/eeHSDrJgn7V
	 gYC1uOSpV3VzJYKUdG86qV+n30bTQZR95biRdrvwNX8nzm49ZZvQuNRbZ7ePNX4/A9IYn
	 qQ0iDuuqtUv2SkqHGXL2VWGtFLw9Bm5j0zViqoLn41cuG6uftHFmiEHMhIfWITVevUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EO3eiWf7;
	arc=none smtp.remote-ip=95.215.58.133
Received: from mta1.migadu.com (out-133.mta1.migadu.com [95.215.58.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0874606A325
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 11:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0874606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EO3eiWf7
X-Envelope-To: linux-hardening@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TtvmZTbkjb+x12GPYx3jxXszGqlGZAAe5GiZN9r0OeI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797076182; v=1; x=1797680982;
 b=EO3eiWf7A/3rPRT4KiFIxskKjg4AxUPaQuph5Ufceb4AeVQfvIjKzeroHOs5hqNY4XDXzOqV
 4iN12yYlplC5GnfZOOaw/Q1Rq9TsA3SOkoDkYk7FebHxH3hj02ESYbwE5CXtZD1CgrT1TiK3RpB
 tMR6xJdOcYnVVVjdSReFooJk=
X-Envelope-To: linux-hardening@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dd0a38cb5d48068e;
	Sat, 12 Dec 2026 11:49:42 +0000
X-Mizu-Trace-ID: dd0a38cb5d48068e
X-Migadu-Flow: FLOW_OUT
Date: Sat, 12 Dec 2026 11:49:41 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: lwmacct@icloud.com
CC: brauner@kernel.org, kees@kernel.org, linux-hardening@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 luto@amacapital.net, oleg@redhat.com, shuah@kernel.org, tycho@tycho.pizza,
 wad@chromium.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_0/2=5D_seccomp=3A_avoid_spuri?=
 =?US-ASCII?Q?ous_EPOLLERR_in_seccomp=5Fnotify=5Fpoll=28=29?=
In-Reply-To: <20261212052654.422921-1-lwmacct@icloud.com>
Message-ID: <3C50887C-111E-4C12-BEA4-4C6F0306A15F@linux.dev>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 12 December 2026 05:26:52 GMT, Wenmeng Luo <lwmacct@icloud.com> wrote:
>This series fixes a bug in seccomp_notify_poll() where a signal
>interrupting mutex_lock_interruptible(&filter->notify_lock) causes
>->poll() to return EPOLLERR on a healthy seccomp user notification
>listener file descriptor, and adds a kselftest regression test.
>
>In real-world Go-based container supervisors (which receive frequent
>SIGURG asynchronous preemption signals and SIGCHLD), concurrent
>notification traffic under filter->notify_lock contention triggers
>spurious POLLERR on poll(2) / epoll_wait(2). Supervisors that treat
>POLLERR as a fatal listener error close the notify fd, leaving all
>traced processes permanently failing trapped syscalls with -ENOSYS.
>
>Patch 1 switches seccomp_notify_poll() from mutex_lock_interruptible()
>to mutex_lock(), matching other core ->poll() implementations
>(perf_poll(), ep_eventpoll_poll()) and preserving exact readiness
>reporting for poll(2), epoll(7), select(2), and io_uring.
>
>Patch 2 adds a user_notification_poll_signal test to seccomp_bpf.c.
>
>Verification (arm64 4-vCPU QEMU on kees/linux.git for-next/seccomp,
>e32008340585):
>- Before patch 1: user_notification_poll_signal fails reliably with
>  spurious POLLERR (reproduced in <0.2s).
>- After patch 1: user_notification_poll_signal passes cleanly alongside
>  user_notification_{basic,signal,filter_empty}, while poll(2) still
>  returns -EINTR on pending signals when no events are ready.
>
>Wenmeng Luo (2):
>  seccomp: do not return EPOLLERR when seccomp_notify_poll() is
>    interrupted
>  selftests/seccomp: test that poll() does not return spurious POLLERR
>    on signal

Whole series:

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

>
> kernel/seccomp.c                              |   3 +-
> tools/testing/selftests/seccomp/seccomp_bpf.c | 192 ++++++++++++++++++
> 2 files changed, 193 insertions(+), 2 deletions(-)
>
>
>base-commit: e32008340585a12783045c4426fbb963cfa11b7e
>


--- Thanks!
