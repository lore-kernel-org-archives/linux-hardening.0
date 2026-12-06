Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.160.252.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597733;
	b=TjAWE44qATTOizsSakWQ/+Hae7vEAwXpdSW31/XGeMuJELGdrtK96lOYsXHxhwCCXoQf
	 glnwCcmDDvKjSGdU2yfWBd/484hUKMyGmiY9AjxVaUNjRS7UoymEdw13VhmLYntiZw4BC
	 emGejvNunt30uD1bb50vsnP3yVttYS44CKAur5d+XychBh/alizmxiojKsYVXXmu/qrJE
	 /PqQPpkzpY5w6EWiByj/VGK+VCAT1C0m4BGnW/OfgUVdcrzWEpLcZXKYfRpW46HNtXZsH
	 XHEJpSGr+30QJJk5vgr2DWPen9GouKBoNGo4Fx0N5dYyXNpNtfhFhCFSXI2MJwLpBAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-Mailer:Thread-Index:
	 Thread-Topic:X-Spamd-Bar:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Rspamd-Queue-Id;
	bh=B2ymLfFuqV9LFSm6Q/jQlaRfJu2Oo2pSz5szF9Frca4=;
	b=c4mm9/rwui0swWwSkUprNI2HIjcok+4eugI9PzxdRLkojraw2TMtajtoYcAA+IyVp1pL
	 F+KYpKhoEpY4l5ISkt1kA0HdAhU+e8dKnUkfsHMcRrTT6tfZzfGzI+kIhc6m9UTovx8Qe
	 zMqDJIwj+hio+GfwisbLIfThpVy1xTks/kk2ZWXYgN8RZUfUiFEf19v3CqKm29yUCCwXn
	 lBkKoeaBmxDLV4AGZlyme2NA+GX++aSh5F93Suj4jaDJ8aEiC28LqEJBb1fH3e3ilcVYf
	 lTTj5+ndSb9ardNWcfmY4dCHLPjxd69qpQxV2EWHuLX0FhmvOb6HL3PiR+8VsU8CBLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ncf.ca;
	spf=pass smtp.mailfrom=ncf.ca;
	dkim=pass header.d=ncf.ca header.i=@ncf.ca header.a=rsa-sha256 header.s=mail header.b=cdboYGzb;
	arc=none smtp.remote-ip=104.160.252.19
Received: from mx5.ncf.ca (mx5.ncf.ca [104.160.252.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330C1606A336
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 22:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330C1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ncf.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncf.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ncf.ca header.i=@ncf.ca header.a=rsa-sha256 header.s=mail header.b=cdboYGzb
Received: from mail.ncf.ca (mail.ncf.ca [104.160.252.45])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx5.ncf.ca (Postfix) with ESMTPS id 9555A1091A
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 17:55:26 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ncf.ca; s=mail;
	t=1796597726;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=B2ymLfFuqV9LFSm6Q/jQlaRfJu2Oo2pSz5szF9Frca4=;
	b=cdboYGzbJpfHpKxmpI+gZsIaVcTHW/+DCf4LFr79aRAycp8g5bS6sGW+6M46gcpg4cpt4q
	hjylAhuoa/RTAqsjMoIUgeMfko2KGgfKDXxZ04WrohrFKp1N5POJojzoK/6DZJ5zqcKgdw
	WpoQtjCyBGkFqjr+cWd2s4j5XJSrz+I=
Authentication-Results: mx5.ncf.ca;
	dkim=none;
	spf=pass (mx5.ncf.ca: domain of SebTardif@ncf.ca designates 104.160.252.45 as permitted sender) smtp.mailfrom=SebTardif@ncf.ca;
	dmarc=pass (policy=none) header.from=ncf.ca
Received: from mail.ncf.ca (localhost [127.0.0.1])
	by mail.ncf.ca (Postfix) with ESMTP id 4AD89626A0;
	Sun,  6 Dec 2026 17:55:26 -0500 (EST)
Date: Sun, 6 Dec 2026 17:55:26 -0500 (EST)
From: Sebastien Tardif <SebTardif@ncf.ca>
To: linux-security-module@vger.kernel.org
Cc: mic@digikod.net, gnoack@google.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, 
	paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com, 
	kees@kernel.org, gustavoars@kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-hardening@vger.kernel.org
Message-ID: <509976246.97242029.1796597726247.JavaMail.zimbra@ncf.ca>
Subject: [PATCH 0/2] landlock: exclude one child name from a directory allow
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailer: Zimbra 8.8.15_GA_4652 (ZimbraWebClient - GC158 (Mac)/8.8.15_GA_4652)
Thread-Index: l2A2bqf8gW1tigJIdiqtbi9dSjbwNw==
Thread-Topic: landlock: exclude one child name from a directory allow
X-Spamd-Bar: /
X-Spamd-Result: default: False [-0.80 / 20.00];
	DMARC_POLICY_ALLOW(-0.50)[ncf.ca,none];
	R_SPF_ALLOW(-0.20)[+ip4:104.160.252.0/24];
	MIME_GOOD(-0.10)[text/plain];
	MID_RHS_MATCH_FROM(0.00)[];
	SUSPICIOUS_AUTH_ORIGIN(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[104.160.252.45:from];
	ASN(0.00)[asn:397168, ipnet:104.160.252.0/24, country:CA];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_ONE(0.00)[1];
	R_DKIM_NA(0.00)[];
	NEURAL_HAM(-0.00)[-0.996];
	DKIM_SIGNED(0.00)[ncf.ca:s=mail];
	DCC_FAIL(0.00)[failed to scan and retransmits exceed];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	HAS_XOIP(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[ncf.ca:mid,ncf.ca:email,digikod.net:email,checkpatch.pl:url,mail.ncf.ca:rdns,mail.ncf.ca:helo]
X-Rspamd-Action: no action
X-Rspamd-Server: mx5
X-Rspamd-Queue-Id: 9555A1091A

A directory path-beneath allow covers every descendant.  Issue 71
asks for a way to keep that allow and exclude one child name,
including a name created after landlock_restrict_self().

An inode exception cannot name a file that does not exist yet.
Issue 60, a non-inheriting rule on the parent, would drop every
other child and would not cover a later create.  The exclusion is
the parent directory file descriptor plus the child name, the shape
discussed on issue 69, used here to deny rather than to grant.

LANDLOCK_RULE_FS_EXCLUDE_NAME removes selected access rights for
that one component and for everything beneath it.  A sibling stays
allowed.  rename() and link() return EACCES when the source path is
excluded or the new name is excluded, so the sandboxed process
cannot reveal the object by moving it.

Creation and removal rights are stored on the parent directory.  The
second patch starts those checks at the named child, so an excluded
name cannot be created or removed when those rights are part of the
exclusion.  A path-beneath allow on a file beneath the excluded name
does not restore the removed rights: the walk keeps going until that
ancestor name has been recorded.

A prefix such as auth* does not fall out of this attribute.  It
stays in issue 71.  This series does not close issues 28, 60, or 69.

This is ABI 13.  mic/next already uses ABI 12 for namespace and
capability rules.

Base: 5288b149f412 ("selftests/landlock: Size the audit domain ID
buffer for 16 hex digits"), branch next of
https://git.kernel.org/pub/scm/linux/kernel/git/mic/linux.git

An LLM assistant drafted the series from issue 71 and those
discussions.  Assisted-by: LLM is the tag required by
Documentation/process/coding-assistants.rst.  Both commits carry
Signed-off-by: Sebastien Tardif <SebTardif@ncf.ca>.

Tests:
- scripts/checkpatch.pl --strict on each commit diff, before the
  message trailers: clean (0 errors, 0 warnings, 0 checks).
- scripts/checkpatch.pl --strict on the formatted patches: no missing
  Signed-off-by.  Each patch still warns that Assisted-by is a
  non-standard signature and errors on the unrecognized address
  "LLM".  checkpatch.pl in this tree has no Assisted-by pattern.
- arm64 defconfig in a Debian bookworm container, after the second
  patch: make security/landlock/ rebuilt with no compiler warnings
  from those files.  fs_test compiled and linked.  The kselftest
  binary was not executed.
- The BLK* and fcntl macro redefinition warnings in fs_test.c come
  from that file's existing includes.

Not run:
- The kselftests were not executed.  This host is macOS and has no
  QEMU.  The container kernel is not this tree.

Not sent.  scripts/get_maintainer.pl listed:
  Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
  G=C3=BCnther Noack <gnoack@google.com>
  linux-security-module@vger.kernel.org
  plus linux-doc, linux-kselftest, and linux-hardening because the
  diff touches Documentation and the kselftest.

Link: https://github.com/landlock-lsm/linux/issues/71
Signed-off-by: Sebastien Tardif <SebTardif@ncf.ca>
---
Sebastien Tardif (2):
  landlock: exclude one child name from a directory allow
  landlock: apply name exclusions to create, remove, and lower allows

 Documentation/userspace-api/landlock.rst     |  34 +-
 include/uapi/linux/landlock.h                |  65 ++++
 security/landlock/domain.c                   |   7 +-
 security/landlock/fs.c                       | 280 ++++++++++++++-
 security/landlock/fs.h                       |   5 +
 security/landlock/ruleset.c                  | 212 +++++++++++
 security/landlock/ruleset.h                  |  57 ++-
 security/landlock/syscalls.c                 |  86 ++++-
 tools/testing/selftests/landlock/base_test.c |   2 +-
 tools/testing/selftests/landlock/fs_test.c   | 357 +++++++++++++++++++
 10 files changed, 1085 insertions(+), 20 deletions(-)

--=20
2.56.1
