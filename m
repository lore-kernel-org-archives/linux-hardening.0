Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759413;
	b=aCTIrIMjGMcAoiK4dVK7Yh+aH8CCQUihq6yX/gDsvNdWZm3Wuz5zYeoxFaLIhUEQsMdr
	 szYGptMDnMJNae9wOD9uPL05/pYkble0vg3L/kGelOqySUD3N6TFWV5NpD8xU0gQ3R2ik
	 7fHGuq6xgEq7l3tDEjcKKHTKsH8TTtiuSmsl7dE/8V+1lybROPymOSuQABPJ3j3AnX1Ni
	 WyRFu8OatGEusczOard2R8daofQ8UMCFJTRIAGdpiZJoBMZzQxfYH1S3RzDaAJvBLiRQ4
	 6D6Ar3gQ8I8CQzzZ6UAEbL6tzakxonq1V9962MatWQxg+y0AGrmaMhMVt38x+W+CbKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8mGrd4e0v78V+zPJfak9YSwHzOY//hIxPDw2+JknVAA=;
	b=d/5Bp5wLHKPWx9AaPs7yAXMT4RobYPcjvUjMyYe28QttXQ4Cy4S6i83A2dUqvQFm35H6
	 avTSOvOgh+tWfWaVjHL3C7BhmoR7w9K9R++K33LPHxWK9fXZpdGH3RKCI25I1krnQj7uW
	 Hq6R0uK9+Zt5AXEa5WbZyUSbNcGjDlyqfE+8gXcfipbsUoqLK5DN0miDizs02j8/BPaIi
	 hATvw3pPlkvHASVEA+SryiXDjHROU9zq3Vq0e8zF8mxWg3bAodLyDx99TE2hofY08NCmz
	 BY0KtvPRnvzr1qmHTEVQMXTn+kN/WETF6EtgT7rUGA5RxIYjIjCzEWGezdcrd/5hhfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PCyV/rED";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32F1606A325
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 09:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D32F1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCyV/rED
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2222704b3a.0
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 01:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759412; x=1798364212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mGrd4e0v78V+zPJfak9YSwHzOY//hIxPDw2+JknVAA=;
        b=PCyV/rEDpQYNQ7P54gjAw9sSySuow3LOy4r7/BhWFO0CYqBnm+3CK2L/98A9HfhWrt
         S/otHgXOW/yW3UOhIxV3Ii6tN4/QnqXMMiUhLYdBiLuUAHGXbieS/elumu2S2ALmluiF
         hN4Woa0aOZ47kFT06aXXLp8rFTtkE7LKPJGtj2aSNXnlr1az+fjjwmSLMgvp4H6NCRMj
         reiqqxDC8xtAMtjNDCa3Od4fTD7eFVp2lECjiZUWw485UIEEW+rRjixoMVq0juxPGLiI
         SxFZxp4IvimvA5px2ebMNKCX/UqhlO9se8LchUMLuuAcR1d3XbGx+kFAyuzEFpNGhFcJ
         NgqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759412; x=1798364212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mGrd4e0v78V+zPJfak9YSwHzOY//hIxPDw2+JknVAA=;
        b=H7ax6TC3e7y7bqG2Xnlj/2BnC+mClDLVR9NXxKQ4W0UdwuBNrYIh1rVckeTMRsWShn
         rg/Y6X4w5ly/tNG3sTxRkZrJbxw4OzEA0hFE+qk+i6uvAqnck0FqsusD+dYCEncZL5/r
         Qlp1/PfmiBu++ccrWH3eVrLAXMqxRobFe/jsr5KC1b9UQnaR0GuK+f2X3yTXeSs4TkTT
         eahiNEd1fjInvqy58/mMXMOHyF+auewtp4PuQ2JXBbTzGSYIBsXPmruEwlQAEak0hF60
         VGd2jsT7Flp+Rhqvvmxk40+UsxVbN+tGAiObz1/rYEiPGByCS5gQ6A3QGAs0O8mMgodc
         6c5Q==
X-Forwarded-Encrypted: i=1; AL+hErFrh6yN68ksIyKvIUPjB7cvLR1mr23RnIdD+6KTalFKikuS4/7EFGeE13Ke982SL2FAflKRb0gbML4v9sIq7dc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVYtBFRdEeIkEYQ8FgIOpBC+dxWoQEEnBAitsitom3Jt/K0P6T
	y3pYA+FKI7AavFcUD7qpFKoKDWwVuV1W/qxQwexmuXJreLIDX/cxNLz4
X-Gm-Gg: AZFdTZeVs7yYjdZaXaoME8qfK0nI4Gk2VpOTkLQFW5lLkz3sTxOx8EqSWiiw2mAvWSu
	62gntKSY6EK7MWsibF+zATxZZaGbuoipMKoHWs/avx+wuwshj1FFOHVmspLG1rHgLzkZ/n0bU7P
	1sY3hNyosZpTx9Nw9Fmyt8lLgNah039rmtMKd8EfSjRmq0vNXtwNdrbYLQMqxPRoZ28K6vWB5Hv
	X0HkcJr1gWdCl5jj8r/NaTLIt1plh4NYP5IaGMaPeRe6CeAKrjFGprlhDGVboeCpHW1BJUTc/kv
	DeQexexCcccXZLv1p6Kz8SHmnsdq/kxpzDefPk0+i1dmFGgt8Chwt4d+2rcX1X/Wq6d2ybxUZwr
	mbbFSu3ukeGR2S1us9T+ah0o1jr+0sEWdYoekfw9iKf11Ad0+vJq6kNIX4rveV9mLC9Bu3vJv5x
	YIV1IiFWUK3hu/OlxCtbAtmAUA5/cjUR2g0c6MNKDvnx3FUrzE3kUPtJBXSiZWCTgLjzeTnNTRi
	ZaGQXbtcRUdp9+dXYpLMDC0rMGPkJSRwTgiP+XQbfW+stcvUFwOML3IzTp5KXeYg7uEifd+oVms
	WeaYFQ4Yi6RlHXc2zLHr4c0RVYDGdPPfyUlzrtCoxtZe3yR/uRdArw3uFXzW1+mI1O/UOOquka9
	jlJVKp+8UEtXkMibgE74=
X-Received: by 2002:a05:6a00:138b:b0:8f2:3b60:ff6b with SMTP id d2e1a72fcca58-8f2460f9900mr2841746b3a.23.1797759412151;
        Sun, 20 Dec 2026 01:36:52 -0800 (PST)
Received: from localhost.localdomain ([2405:1202:e10d:a400:c9d5:6084:9df9:1183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628adf7sm2848878b3a.42.2026.12.20.01.36.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 01:36:51 -0800 (PST)
From: Haruki Maekawa <mahaerukakiwa@gmail.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	linux-efi@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev
Subject: [PATCH] efi/libstub: Mark the hex digit table as nonstring
Date: Sun, 20 Dec 2026 18:32:05 +0900
Message-ID: <20261220093205.29219-1-mahaerukakiwa@gmail.com>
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

digits[] is a lookup table of exactly 16 characters that is only ever
indexed, never used as a C string, so it is deliberately not
NUL-terminated. With -Wunterminated-string-initialization enabled
(GCC 15+, Clang 21+), GCC reports:

  drivers/firmware/efi/libstub/vsprintf.c:117:32: warning: initializer-string for array of 'char' truncates NUL terminator but destination lacks 'nonstring' attribute (17 chars into 16 available) [-Wunterminated-string-initialization]

Annotate the array with __nonstring to document this and silence the
warning. No functional change.

This addresses one of the remaining warnings tracked by KSPP #385 ahead
of enabling -Wunterminated-string-initialization kernel-wide.

The change and this changelog were drafted with an AI coding assistant
(Claude Opus 5.5) and reviewed by the submitter. Compiled the affected
object with GCC 16.2 using allmodconfig for arm64, x86_64 and arm; no
Clang kernel build was performed.

Link: https://github.com/KSPP/linux/issues/376
Link: https://github.com/KSPP/linux/issues/385
Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
---
 drivers/firmware/efi/libstub/vsprintf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/efi/libstub/vsprintf.c b/drivers/firmware/efi/libstub/vsprintf.c
index 7fd6589f4..4528041e4 100644
--- a/drivers/firmware/efi/libstub/vsprintf.c
+++ b/drivers/firmware/efi/libstub/vsprintf.c
@@ -114,7 +114,7 @@ char *put_dec(char *end, unsigned long long n)
 }
 
 /* we are called with base 8, 10 or 16, only, thus don't need "G..."  */
-static const char digits[16] = "0123456789ABCDEF"; /* "GHIJKLMNOPQRSTUVWXYZ"; */
+static const char digits[16] __nonstring = "0123456789ABCDEF"; /* "GHIJKLMNOPQRSTUVWXYZ"; */
 
 static
 char *number(char *end, unsigned long long num, int base, char locase)
-- 
2.55.0

