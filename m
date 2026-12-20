Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759442;
	b=CPFBB+crljeRX6Rd1OS2HGiHxfJVViCWm1tyNMiDb1iINRT+KmhHMYZMlC7zOYXoghS6
	 cnFJlhe10EoTzRc03QxphOPTLKjVT5YfRd2/9sUH7LADXBzP6Wtuq5o8Lqb7rtkyeIOE1
	 yZdcvoUKzOHltIBf7SMHsBsqCqY4oeAPo3F/4xq4pL9esXHKtYQJmaObbmKKD7pPOiDyt
	 9oQ1oK4jZpuIk4MgdUw1XudUs6kCh/iRc9puccsOtGGhCelDwzUtYSvI9DXf7zjKv3fDi
	 51qgWw+yzuaVV1mtoPMPQSAnDekOvLh9mKfZlf6nbP+zQDMNXs4oaRcNQvpcK5O2lqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vMt0BMvRXeffuWdm0p51AnhFfk6gU9peyPvUC3vwYgM=;
	b=xvP/pEeRsI6t1bQYIJZs7N6NY0Eb9aP1OIVOo0cXe+ZZExB5n0pyPaubOluNUPBZlfD1
	 NeYex70Xz29I6mKjWJAXhU+MY3FYtQHRiUqJNyzo6pGpeRTgloFXVpcfDeaKbN/f/myHR
	 MNsgagewvxXPs23854DV/EcCBVjY3qJHoVRnLWGusGM9VPr3FpOnevHYWsqS4ze926yfD
	 oamhn8zoT9uQQau8KC1xoqqZv4MvtLdJqyMxy7UPPKqc8APnpRZ5z0c5fohnUMvMjUS76
	 fPw07/0ggKwBUYjO3UsrD+4FRvT4VW8Jza5vZopBWXmLFNJSzXE8RFc9q/+EbD7MpAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0A3yAhx;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875AE606A31A
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 09:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 875AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0A3yAhx
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so1223975a12.0
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 01:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759442; x=1798364242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMt0BMvRXeffuWdm0p51AnhFfk6gU9peyPvUC3vwYgM=;
        b=A0A3yAhxcJsjGwLAq+MR2Ao4V4mEt7fKvnuXLwwkXp/N75yBYCyuxzbgZS1XevY1T/
         8cDcoo83H5MWUpKZcbYT1JHb+ygZOZRn56CweWtC5l4zTN5XEBC9iSqaAT7jq0m+E34f
         YrP9gBuq05cpn9UHXVvw0hMW+IcRH4YJ8JNBxrG10GjkWF/38MjxztdanoT00357Z3yA
         rIplAZ6wgf7JXIf/yKiZD8klus4j7S6V+fJCMAAfB1tyRkVOEyPsmfoiDs7mrix5LykI
         lDuLcA1keTqJp2m55iubmsFi4S17CupwXNKOkkeehHAZx4yUMq7Z09a+KWFjVgy+0+Cv
         9m0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759442; x=1798364242;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vMt0BMvRXeffuWdm0p51AnhFfk6gU9peyPvUC3vwYgM=;
        b=A1VktBTi9vsVTm2j1DUdFYzu2BifkPWKOHcLA1J20wza4kCWS/v6nMYrtIqwRGbGQd
         crny9z4IoYoSN4p4/0OiSC1kWW08fhCp+qvGZZem6XON5gUzJxsvLt9J6rjmyFd+ShIm
         DYNWJairZbvG3cAF5WBf1pCgFq2ttGm1WwlqNcTplvo6vHExzG40d+MFHK8vnihDb2Du
         RKmYvrONJXwjuwDabELu9mXwVi6oMuAXlVgJ4yv7xIt/NM+XaxubdQ5WMr6HsXMzYXN9
         BbcEAuKnMSiNn9me7lo+ydTyx5RrKIumeKH/xZFG/q2zJkj9C6oxZoyXlt/Gk6DXi4OT
         2QoA==
X-Forwarded-Encrypted: i=1; AL+hErHxdv2wbHntxE9aDEqTrXpKD1XLZbffu0jwT+PveTchL2b09QwNCRK8auhKHtGEQKy9toBOqhfUGnitcVKCqOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNpzmataHjv22KOe/nO58Do42ZorrAyYFEtYJ7DzkpTn5/5/mK
	kTSOwwH8aEMd95Dd1Ns/PT6lqYUHROJTMNH7BrQlIKvURS0WsTVzNk4Z
X-Gm-Gg: AZFdTZdiepmalz4nepUTPOELr4+ZmiMjpX4BC7M7XT7Qb6+qedNPOO18xI1X7i+Q/D8
	9r5+hikzwSjfcx9BEBip/PCaFJSBgxNGUycrSVVlXRWXEzhAlBkZJR/G7xibqMR8ULNgUDQqFnG
	sTOcdCFs91CErqjgwQtNcs7FsGZBcKTUGuTI8JuMTHnulHU+xLezouJ+t6VqfGvtBxqV4uoFzti
	EkyqXLsc5xg9aYr4ii+7bYEODnCM8bJKhjNSzqMIN0qDI46C0ImHlfXZhgGN5tj4f6HbMtQ0nLV
	K63FW5OyJP7uzEZr/n2XvnzYSTQCBN9Erl4JxCMuNxcQ3+tdYyF5Te5dFm/MUgxne3zGti9FJJS
	2PoDBLtAH3gW15VprD9VEjPogd1n9lyFtIUm+CVuvOM3A3aaELOGkjX6VBrCgEZhOpWqTrj1nTb
	5n4Etxvi5KU5JVGWgmT1T0hnRFnItapCPYvKzSVycur3uaabAWTn1PQolo9VHP5B6MqGwvKdpIa
	rPtX4z6I+g3HEfrzVXvjwK5b5faOwUaIQTcWWneiPZuChYVYbXkrW3HvbIJSO0kjTz9RZXIG2q4
	iSdysmVp0teDG6IMhKz/XaTJfCM0moPGm9Tc1BA+34WqqzfNdc2CzzF+/H98opa/2bOUg7Imu4z
	BSJ7iTU4npwqtJ5a6phc=
X-Received: by 2002:a05:6a20:7483:b0:424:f94b:5067 with SMTP id adf61e73a8af0-42cb6caf817mr2693278637.26.1797759441812;
        Sun, 20 Dec 2026 01:37:21 -0800 (PST)
Received: from localhost.localdomain ([2405:1202:e10d:a400:c9d5:6084:9df9:1183])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm3039293a12.24.2026.12.20.01.37.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 01:37:21 -0800 (PST)
From: Haruki Maekawa <mahaerukakiwa@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Hannes Reinecke <hare@suse.de>,
	linux-nvme@lists.infradead.org,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev
Subject: [PATCH] nvme-auth: Mark the TLS PSK derivation label as nonstring
Date: Sun, 20 Dec 2026 18:32:30 +0900
Message-ID: <20261220093230.30342-1-mahaerukakiwa@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The HKDF-Expand-Label label in nvme_auth_derive_tls_psk() is copied
into the HMAC input with sizeof(label), so it is intentionally stored
without a terminating NUL. With -Wunterminated-string-initialization
enabled (GCC 15+, Clang 21+), GCC reports:

  drivers/nvme/common/auth.c:697:39: warning: initializer-string for array of 'char' truncates NUL terminator but destination lacks 'nonstring' attribute (19 chars into 18 available) [-Wunterminated-string-initialization]

Annotate the array with __nonstring to document this and silence the
warning. No functional change.

This addresses one of the remaining warnings tracked by KSPP #385 ahead
of enabling -Wunterminated-string-initialization kernel-wide.

The change and this changelog were drafted with an AI coding assistant
(Claude Opus 5.5) and reviewed by the submitter. Compiled the affected
object with GCC 16.2 using allmodconfig for arm64, x86_64 and arm; no
Clang kernel build was performed.

Link: https://github.com/KSPP/linux/issues/379
Link: https://github.com/KSPP/linux/issues/385
Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
---
 drivers/nvme/common/auth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
index 1fdc4e4ed..ff0385a7b 100644
--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -694,7 +694,7 @@ int nvme_auth_derive_tls_psk(int hmac_id, const u8 *psk, size_t psk_len,
 			     const char *psk_digest, u8 **ret_psk)
 {
 	static const u8 default_salt[NVME_AUTH_MAX_DIGEST_SIZE];
-	static const char label[18] = "tls13 nvme-tls-psk";
+	static const char label[18] __nonstring = "tls13 nvme-tls-psk";
 	u8 prk[NVME_AUTH_MAX_DIGEST_SIZE];
 	size_t hash_len, ctx_len;
 	u8 *hmac_data = NULL, *tls_key;
-- 
2.55.0

