Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306928;
	b=K4MdXR7zOrAky6WFYQ7yKSZ9r2T/cruippooVZUV8KZ3sU6q4P4QUoWeTkwIoGYVHhCm
	 DDtmFMpN7YG/C3wjRhIogDc/Qyqy2/aFsVmfK7kxm+WGCjpmAzOfUH0lyUFOdkrirqDP/
	 pPF4NgqDF9SAE/8Yza0MuNVw83RHy3jtvJvyLdVUTfy6fNRnybXeS9NLobOSx3DjcqoeL
	 YHdwem5nQ5lZf4irDb3Z2+4hZ4h71L4tJv/vOUfBfWicrAtSsW564VZ6TG4W1JoZt4svd
	 aejTXuhwAUgdLG/2/0XJTAYjcWNR0u0YfqDmTlho0ov8ufm+WfhvrM0NKmrFjT968Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=46Ozr9IajPP3jzXejBpBVaGq9Mlbo2gfsyWmj45YHHc=;
	b=b8Hyi3rFPj6nTKP7W+1slkcU3tsFCKHloeYOrFWE6usq0i9T1G6ApUXkwLkLIkI4OW6N
	 cY/HnkvQ+4FkMdpgxPezlrz863NBoc31cdMBih1jXmUEaNrqvOdcKp82razyY22x8slkL
	 zgrdiR6DSS9q5e2rr2XCc1akQ41ODApsWEF+Xi+3wcPWaRPcxaGe8b3ITps6ZkRrXlac+
	 RfWxeX4chA/CdLR0KyKuZizCKguKB14Z4LdPzg2ZMGKg8zlB0+O6mvCbzisbJK5HjvM1S
	 4dwlmAg1Rw39tcPg7YFgxfa13AU/8uMTcnfuc/tVefXkOn8vRU+AEcTuW4fjxSSF9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWJCAu9Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D540F606A31D;
	Tue, 15 Dec 2026 03:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWJCAu9Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7289E1F00936;
	Tue, 15 Dec 2026 03:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306928;
	bh=46Ozr9IajPP3jzXejBpBVaGq9Mlbo2gfsyWmj45YHHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dWJCAu9QMpqW1joUXEWkyIuHBBQynlYSBAWmuIXwF6hbqv3OtjPvgU0HIqCbyC2ef
	 Ufv95OmX7L2PCI2OK3S4CdnLxxGtOQpR6Ov4cs3uvMpemo8WOJid7r/cH2+5ad1Uxa
	 XCyzYJtmZrcrWel548NIltAiJcqQ8xCdjroXoPX14xNuEH3hQxw3MOe9pwF5Tf8ljP
	 U85PJl6yfQJkkXJM2LHbdIyCfHa+p0mDoR7CwCiIcWhlAy9U2wB/qm2flToiqJIZNt
	 FtAIQjfyaHIKyXhsywAyprwqO95uZm2SmXl0SXe8cZclDT9UO82dJmIIw6C8EgJ9GH
	 fIHXjGXctnKJA==
From: Kees Cook <kees@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Kees Cook <kees@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Petr Mladek <pmladek@suse.com>,
	linux-hardening@vger.kernel.org,
	llvm@lists.linux.dev,
	oe-kbuild-all@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] seq_buf: always inline seq_buf_terminate() and the helpers around it
Date: Mon, 14 Dec 2026 19:55:16 -0800
Message-ID: <179730689678.3544338.10412772844099624794.b4-ty@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261116022004.2373108-1-sashal@kernel.org>
References: <20261116022004.2373108-1-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Sun, 15 Nov 2026 21:20:04 -0500, Sasha Levin wrote:
> Commit 7b8cd26b6aab8 ("seq_buf: Mark a seq_buf overflowed when terminating
> it loses a byte") made __seq_buf_terminate() bigger, and clang no longer
> inlines seq_buf_terminate() into its two callers in
> kernel/trace/trace_events.c. Both pass bootup_event_seq, which is
> __initdata, so the out-of-line copy sits in .text with that address in it
> and modpost warns:
> 
> [...]

Applied to for-linus/hardening, thanks!

[1/1] seq_buf: always inline seq_buf_terminate() and the helpers around it
      https://git.kernel.org/kees/c/47ddd141dad0

Take care,

-- 
Kees Cook

