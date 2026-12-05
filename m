Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468164;
	b=w/L3VbFL6to/PEKJQSJpifMHf6YEdPdaVH+GJU481kkiVd13EyYG/29rP66Rlpitpjs+
	 nmNnN+ryJWa8gGmpqzqI6dpifJVdz3fxPzuh1XUAEUXVCNMjXoNwBEaUlL8+gi4KiZanx
	 MHhhSaHylZsf1WsZH3tjiA6kng431iqGuRQoqYRLlNXTOg66Hm39nR81xS1CD/4J3S37r
	 ogaQK8e4KhaezuGeOhEVJS+4ds8US4TbGpYy4I8ku26AC237tTRBX6qkEM4LABNb3Ljud
	 bsGKxlkkj0i42Zi1t2W2c83iPlr3B5yRLg0JV7t0dL0E+MbFSBg2iJafDFYCj/N2KgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
	b=Z22kZ17tqitMuYlxgGR2RUguFqVqVTDYNgshjwqkJpys78SptHeT583WWDt58/5/wFaF
	 +iEk+UAzEDZT5f46pnElsjf9rpXhldCNjoT2NfCNL8adfU4N4eFLiCR8AGJxSDJJrIlcf
	 KLbKLyVK+xSWS/cLx41xUQQ9bU3EXxuVMqUm6Bh0uqlhU97mzdywyR6Vqum6SHASVhusY
	 y6KlUD338sZdPaLrQKnzdSl7ufJuBfnpOordVX54A7vmjKnVOs4ktzUIr7ikKMtBfGipu
	 CcJ6sEsVOQTGxM+QYYqXUFsfQoIQbPyMrMn+dTCso0Kp9E8Uf9KO67rMU3gLNUr64CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pujTyF9+;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9A6606A33E
	for <linux-hardening@vger.kernel.org>; Sat,  5 Dec 2026 10:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9A6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pujTyF9+
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso2239102eec.0
        for <linux-hardening@vger.kernel.org>; Sat, 05 Dec 2026 02:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468163; x=1797072963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
        b=pujTyF9+6z2iYzfzI7ryNiEd26GEFls7PLaHm3Mdt8gTb+VtDlYa2DlkPmBYJB7l0Y
         fuo9nVOM87IxylOz5/aSQ8G3IfL6lwP7HpZwq+LhyXbQ1eiillFw7pkLlJJ19KwRlZ1V
         9QcIzevNYEdBVMQDOaV3WkupnjP5SMwcjHPbpaEWZXNcx+dAHh9kyHv7EP2NZ9MWWIvf
         sAYoe7sFN61hrA4vzAUCcpEni1uig/ZqpkTqV95izF2aiCZBwpaAGZPuz1x/y4BduDoQ
         Y9A6Az5mT8rQXuZnvyd4ebSukf25syQaYRSb8RhSzyeAe+on+VXXa5XKzcacoL7WMfBZ
         cWaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468163; x=1797072963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
        b=HSBeXHEGxjUPPto1oyKPRSEkg0tlcAvYLWJsVK2m6nj/wj3dj1lsbA8Z0yE1uQ844p
         jj5ZjLRvNW+IdhnqQLkpzTAt0vW8vON9BwETNK6TGAPJsBW92M2iHSLMAVooByVa6v9v
         6BKaVso8+m3s3xGdyxLVoENTyPePtawGeP1Bicds/9yeHVSJxlc6kMeB1aPMSmRILQ8J
         fQBoiTJzY4P1MQMJy/tOpH0YxyB5k+9TrFwOcOKVXvOBKGBp4U6srdKsOCFrzLTiXBpF
         uZdyqcKdE00HX6rWp2+pMir8BeuS8ZgpEAglyjoFcJHDhfKjhrtEYP+FPUgTrY+vbYE4
         BnKA==
X-Forwarded-Encrypted: i=1; AL+hErEQGU+49BGjoU4Vk7B9Jec6N1dy3U7bnqHZNJsGmZHjdUn1fmSS+XANRkFP0BEckKmmkm/c9GdT6RmgtyfghSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1mKMaeOnXbZEpnAet28s1JE4lRofaKiMSTa6Ul9NbsYNekedB
	HTbF+B0nFKyL7dJZCMqvfktIu/+V5l3jdpSlbIdISpVfDjeMTA0CdEMk
X-Gm-Gg: AZFdTZeTtlpixV8uZK7Bq41smPY+P8r/BTVnES0pnc0mWRtQZtSO72K3FKl+RLbsKDL
	tZDtHzr9Us9SmiqzCb2Xym1y8jzxbc0NMppxhdDYK0yL6GjJ3f+5P8ZAwIDiMorpnmFAATOuPsD
	bPnO3gqRCuVZRArJDjSmpRdKC+wandYIvIZsQqplx8sXWuJ8zd9G+XjcL1eE0rQkyP/fuiMk54h
	u1XPQhKjep/pOTujyg6lTZoFLTecbOAWQRXoOL+YTCXhiskqy9epP/fsyILrfsVpGS0VxaOR+kC
	tkvOn9j9vghUAvxFZ5DJTu35p5ZpMKBIDOBxme0SiVvfgfIRsAl6c5JZ9zPiG+eh7POcSBw1qDB
	xZUcyz1ESSHf5SKXo6AdZuMgQufAfMnbymhBm4nkaL494xxfhkj5W3vTkk6QCsLST5f2v26G2aM
	VbesnuBB8ATZ6MO5P7vblrcoOQc223is8SAbpS0MF/vZI+dN/VBHMTMrA7ZY9oMEmoJ/1Z8JQ8s
	XUZ+mOM3B8KXFNQpKK71beFyTHqtBoUgHabl8oRDU9NzExk6XkPZGvzqlF7fmTtKIbTCmlj2jtZ
	DkdqExfGDCkxvL8js/wTwZTUCsgNGt2qyoifk5skh/JoWxnq96z1IcLjuH7y7k7Vv9v7
X-Received: by 2002:a05:7301:f23:b0:386:d310:4c1c with SMTP id 5a478bee46e88-3875216e25dmr4900564eec.21.1796468162668;
        Sat, 05 Dec 2026 02:56:02 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:56:01 -0800 (PST)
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
Subject: [PATCH 1/2] exec: don't honor PT_GNU_STACK PF_X under MDWE
Date: Sat,  5 Dec 2026 10:55:46 +0000
Message-ID: <20261205105547.1251214-2-hang.zhengyang1010@gmail.com>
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

With MDWE (PR_MDWE_REFUSE_EXEC_GAIN), mmap() and mprotect() refuse to
make memory writable and executable, and MDWE is inherited across
execve() by default. But a program whose PT_GNU_STACK has PF_X still
gets a writable and executable stack: setup_arg_pages() adds VM_EXEC
with mprotect_fixup(), which doesn't check map_deny_write_exec().

Under MDWE, clear VM_EXEC for EXSTACK_ENABLE_X as for EXSTACK_DISABLE_X,
and warn once. Don't fail the exec: the marking can be an accident, as
in the first example of commit 47a2ebb7f505 ("execve: warn if process
starts with executable stack"). A marked program that runs code from
its stack gets SIGSEGV instead.

Fixes: b507808ebce2 ("mm: implement memory-deny-write-execute as a prctl")
Cc: <stable+noautosel@kernel.org> # code run from the stack gets SIGSEGV under MDWE
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 fs/exec.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..d23f87301abf 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -660,12 +660,21 @@ int setup_arg_pages(struct linux_binprm *bprm,
 	/*
 	 * Adjust stack execute permissions; explicitly enable for
 	 * EXSTACK_ENABLE_X, disable for EXSTACK_DISABLE_X and leave alone
-	 * (arch default) otherwise.
+	 * (arch default) otherwise. MDWE refuses writable and executable
+	 * memory, so under MDWE treat EXSTACK_ENABLE_X as EXSTACK_DISABLE_X.
+	 * The marking can be an accident, so don't fail the exec.
 	 */
-	if (unlikely(executable_stack == EXSTACK_ENABLE_X))
-		vm_flags |= VM_EXEC;
-	else if (executable_stack == EXSTACK_DISABLE_X)
+	if (unlikely(executable_stack == EXSTACK_ENABLE_X)) {
+		if (mm_flags_test(MMF_HAS_MDWE, mm)) {
+			pr_warn_once("process '%pD4' asked for an executable stack, not granted under MDWE\n",
+				     bprm->file);
+			vm_flags &= ~VM_EXEC;
+		} else {
+			vm_flags |= VM_EXEC;
+		}
+	} else if (executable_stack == EXSTACK_DISABLE_X) {
 		vm_flags &= ~VM_EXEC;
+	}
 	vm_flags |= mm->def_flags;
 	vm_flags |= VM_STACK_INCOMPLETE_SETUP;
 
-- 
2.53.0

