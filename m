Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468157;
	b=eUdaab1ac79Dqfv0WjFNoMX3oX1ojcEWucibnP5+yFmRzxL7GEm+QUUHt99QSJG8NXdc
	 +WCv3pWgTtdlOuuV35LrpuxzGVyyC8YtfWWJ7od4emxP2aScSI5c1HQWSBDq1GHWRz7CV
	 PnppWgAvwTOLAENqFIrebDNFOAA/ylKPJBUaWrwQBlbkS4MGOfkar7+XNthhvzHzJcmCk
	 3N0DlBRbkQ205tlItAO2nazy+nylY60949n8sVERGahwL33QYpbUw3pSEe4eKm+cKa0M7
	 s8Hzy4ApsFIHQVUOdtyXVj1LnwA6nh7utFpjGpf9UGy9V64PhkWIbxSTxqvbZQWsnuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YQK/Tfb/SLXbbavTjIYFSWU7QEhkW9fXeE5pwc72QEk=;
	b=TnWYu19tMIjB9TirS7nCyjt04sZwM9T7E+rjhivqP5evQOsvPZSqSL3Yh3kWc5JeE9wy
	 M37uSJJtdLM5kfsIq/RifEVy8/QiJsf5K2ONSv7WSHoBpS68kxziqPLqDQFTtcF/0olPZ
	 8pa+piR1S+JKgXVAKieuraCw01pV/GVpbIgOcRBBWdvXKx1l5n7mpKRXtk2X5O0Xuq1Ys
	 OjItlhFTLmjjUa9jrYbSijlvcSjmBkquaePPU++6aUyYjz5ueXx4LdNMlD2Av7Ut/hIPI
	 +vtp5rvKUzUlg2bbc1Zb6THtddw023pweySs9eKvGyq+pnqZRGTRCRgu5/bhn3wb5Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vz9hbG1p;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C37606A333
	for <linux-hardening@vger.kernel.org>; Sat,  5 Dec 2026 10:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C37606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vz9hbG1p
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so2538967eec.1
        for <linux-hardening@vger.kernel.org>; Sat, 05 Dec 2026 02:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468156; x=1797072956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQK/Tfb/SLXbbavTjIYFSWU7QEhkW9fXeE5pwc72QEk=;
        b=vz9hbG1pmEsagRg0Zls4E+ICieQaM10YAkT0osdBmazpLHMTvs2inRnahGgWYtaIVw
         AAZFbh2bIJbZMUerPMGp5OdstKzGlMhomnDWnnoiyy12ERlgq6NX1YU8zQG686WriWmL
         /WQBXZ+ntUcytSuTt/F+TXCXkMPZmkNNKfhKvOsZT8FjPJ6FrcSri/rxR32SdGygY1Zk
         rQ81NN9l1Fmp1M6Jvclxkd+gRL2PmGzeBSgaLok/jUxtaePW9C/oTutJ/m9id9sCR4Uh
         hPNL1uqQvIA4MeweIrCpPfGPVc8NDgy/vatoq0XThHRp0U1qHlzqYzMX4BjLjZ+E/kK7
         qmlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468156; x=1797072956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQK/Tfb/SLXbbavTjIYFSWU7QEhkW9fXeE5pwc72QEk=;
        b=1zjaNrMgRAxjDvO1yzP91lp10sLz7bzJmCBFDdkFrQg0+Mdvh1vEknV/ziY2d1ZtZA
         njrRRTSQlQKFkOzwz+NxYY/fgpDGhHnArWKJO9y+boaQLKRX93kmRr7xv7hGrANPsAG6
         K8efldL5XaZSNjIrNtddSJElsdN+dgsYSgexXa9UdYUtrKqdT+CSys5xKLPhTQyVDoep
         yKzcAzCg4K7wWekvGilg9wj0p3x/Sb/zrUqQ8PUZUmeMw9iv3ssHbRg1TZdCEFZ/aFo7
         OFs+VjiZZ4DW4v1DcBY3M8BBdBtRIa1rWyzCMzFCctfN1D6tbFNJ6DAVXmgvThZyvRcD
         gnzQ==
X-Forwarded-Encrypted: i=1; AL+hErHsWwFMv6Pq5nIWr2jLC+ZSFrojjEQtoPAffNWz21galyQ9duj7cYWXdrD3eS6pM8nxrPrFByPOV8LSIAE/ks4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeucNP5yKuAtl+ymc1FEXtSJY7oSsRaWfX1bj9YuZZK3qdTi7K
	WaU8y6kcQxDd78Y9/e3Ni0VxcVaSJ6T1eaUj8UtGGUQFSufPzyXAH2sh
X-Gm-Gg: AZFdTZftt90QezoCY81G8lwnXX2slBQUMSGEoTLUdw+6gO53JX3jNN+DfKRhzJ9WeZm
	66MkVu2bfyd86RBZQe9UHXePTNZx0g+X/kfEhi39bmNP1JT1A05yfk8575jIl+S/VV7JtFJh62X
	b8AJp3OXD8XuhpMjSQaakbcWHo+0vCG15b/kajZRmWRPGNe4V7l3Jw0Ev2IcmAb5JQm+LJAdfX1
	p7NUCQR8q8/upNr61HVWsrKOrKfcOQjR3isSpUXYnwrEPjJ0XimMVrb9M41otN0TI9JTCuZe8dH
	SbUw7bh6xUSoKPegj1yllbwuK4ALLzq8bE56kpQ1fOT9LfaDSpVdMQhdgJ+/YLYLUPOJjOnaY6N
	VRujxPK9tqEu3m4NGxBFM6v1ANRcSjVmHb3K5f2Splg9GWOtMuWY6C5xDw0mRIsVGmloLTqENH0
	lFDu4rjofwj5wmLsARf4OXnNxKPlsOZivW958Vh2aTs3qTKemINMcL7NVOrXVoBPxYHv1mIMvFa
	OZAyPMydiYgyzGgB/PY9CjlbREGcAH9a3m/TFcPsRVd6fOBSqsy5dh0QybxXq4+fK0ODDA9alrE
	RTOziqZD2N+zR5mLzgPBVx6w/xKHfUZriNdi1umljibVBWY9MGgvorbp3JlGgldsUkt1nvGWVTR
	CwBDgC8Z8QgI=
X-Received: by 2002:a05:7300:1c1b:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38751e4fc8fmr4326726eec.0.1796468155986;
        Sat, 05 Dec 2026 02:55:55 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:55:55 -0800 (PST)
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
Subject: [PATCH 0/2] exec: don't honor PT_GNU_STACK PF_X under MDWE
Date: Sat,  5 Dec 2026 10:55:45 +0000
Message-ID: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Under MDWE, a program whose PT_GNU_STACK has PF_X still gets a writable
and executable stack at execve(). Patch 1 drops VM_EXEC there, and
patch 2 adds a test.

Failing the exec is the other choice, and the one Kees Cook suggested
for such programs on the RFC that led to MDWE [1]. I chose to drop
VM_EXEC because the marking can be an accident, and today such a
program runs under MDWE unless it creates threads with glibc. The cost
is that a program that runs code from its stack gets SIGSEGV instead of
failing to start. I can switch to failing the exec.

Patch 1 leaves the arch default alone, so a program without
PT_GNU_STACK can still get an executable stack where that is the
default. "mm/vma: make brk mappings non-executable under MDWE" [2] in
mm-unstable drops VM_EXEC for brk() in that case too. I can do the same
for the stack.

Tested on mm-unstable in an x86_64 KVM guest: under MDWE, the stack of
a -z execstack program goes from rwxp to rw-p, and the new test cases
under MDWE fail without patch 1 and pass with it.

[1] https://lore.kernel.org/all/202204200952.F2B1F58D6B@keescook/
[2] https://patch.msgid.link/20261121-some-more-ai-fixes-v1-7-236e925d9b64@kernel.org

I used Claude Code to find the issue, write the patches and run the
tests. I reviewed the patches.

Hang Zhengyang (2):
  exec: don't honor PT_GNU_STACK PF_X under MDWE
  selftests/mm: test exec of a PT_GNU_STACK PF_X program under MDWE

 fs/exec.c                                   | 17 ++++++--
 tools/testing/selftests/mm/Makefile         |  3 ++
 tools/testing/selftests/mm/mdwe_execstack.c | 44 +++++++++++++++++++++
 tools/testing/selftests/mm/mdwe_test.c      | 43 ++++++++++++++++++++
 4 files changed, 103 insertions(+), 4 deletions(-)
 create mode 100644 tools/testing/selftests/mm/mdwe_execstack.c


base-commit: 2d2d9f22c9c7ae457ba93480ba82ebf57cbf0df8
-- 
2.53.0

