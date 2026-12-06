Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.160.252.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597476;
	b=lJQo5bqu4QTrkUJ0DcsSa/VSDsPCp8E9P/uUbqdTY/8EyGwwS6jk6iaGegPA+wxWZ3MQ
	 beJsBJwyOvUz5YX8Y9OtMZIOzkFRwhu7sMCpBU/tKlH14GKMX4j4WnaYkkgXz/Iukhf9T
	 GN73t9VyP9d0+QI993rGTiHgryJajgUizwNuPHY31fNDv30KA6gLBQCx04X95WZaIwl0O
	 0eH2ZJU22mAOBK8Ov7tTm0HvHymSxoTs0HkbybA+6rAq3HRZYSIiGXozY7TvLfeCFc8x8
	 mV86KWq7+ydqltI1pekWHrDY+TQUBjNUlE+IMqFAUIuJWV526QGX1cugJkqjzcMNplw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-Mailer:Thread-Index:
	 Thread-Topic:X-Spamd-Bar:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Rspamd-Queue-Id;
	bh=kLNH5DYOFckZaousEUVt6JMVZwh7tRApxJMFjoH7i6o=;
	b=T4n9JzIJrd7xS1bp2xiN8WBUW1oqLziwQzfGQQfOp4cvd63GrdfF+oPOZfNlJ0jan7dR
	 WZkd4s5EVvllZTX4hhnvG4vIcdmp3rXYG2pFOz6yYxf7GzXEozrGcMeFXnRuF26HxiVYs
	 AitCuacCOORe42M6RgNFUPdHacVhXGrgkhidaTCHQTFKm49zX6wYc4y+4PUppMJ0ZhdpW
	 W2O2ao2C5xPR1HYuWJtrdEQKeEJr6OAo6M75E/tNm9h60E2XYwaqiM9U0cLgNHD7QM2vw
	 2hNKqj0OptohVCQqG6qzKQLED9plT03XAOhXiFQz+zsE9euozVCYuxRxIV0xQVxXVQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ncf.ca;
	spf=pass smtp.mailfrom=ncf.ca;
	dkim=pass header.d=ncf.ca header.i=@ncf.ca header.a=rsa-sha256 header.s=mail header.b=TZMqs0Wk;
	arc=none smtp.remote-ip=104.160.252.19
Received: from mx5.ncf.ca (mx5.ncf.ca [104.160.252.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB2360A2635
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 22:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB2360A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ncf.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncf.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ncf.ca header.i=@ncf.ca header.a=rsa-sha256 header.s=mail header.b=TZMqs0Wk
Received: from mail.ncf.ca (mail.ncf.ca [104.160.252.45])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx5.ncf.ca (Postfix) with ESMTPS id B715E10822
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 17:51:07 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ncf.ca; s=mail;
	t=1796597467;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=kLNH5DYOFckZaousEUVt6JMVZwh7tRApxJMFjoH7i6o=;
	b=TZMqs0WkyFPEFzUEGSSWKasUQp5KgfjRoOQRm/8oHZOWCynapgFRleA4JNJpQEAI1Yhn+c
	lVrh2eCRZcIY6nWZnAzCtMTDdJaA7EVhjon2KEMMv7yBQNwvtgKF3oXkrb604OSQWbS4QR
	kSihfAH1ZbRR+5FnuYBU0EHqN8WSzBc=
Authentication-Results: mx5.ncf.ca;
	dkim=none;
	spf=pass (mx5.ncf.ca: domain of SebTardif@ncf.ca designates 104.160.252.45 as permitted sender) smtp.mailfrom=SebTardif@ncf.ca;
	dmarc=pass (policy=none) header.from=ncf.ca
Received: from mail.ncf.ca (localhost [127.0.0.1])
	by mail.ncf.ca (Postfix) with ESMTP id F103E60244;
	Sun,  6 Dec 2026 17:51:06 -0500 (EST)
Date: Sun, 6 Dec 2026 17:51:06 -0500 (EST)
From: Sebastien Tardif <SebTardif@ncf.ca>
To: linux-security-module@vger.kernel.org
Cc: mic@digikod.net, gnoack@google.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, 
	paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com, 
	kees@kernel.org, gustavoars@kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-hardening@vger.kernel.org
Message-ID: <1012700751.97240666.1796597466946.JavaMail.zimbra@ncf.ca>
Subject: [PATCH 2/2] landlock: apply name exclusions to create, remove, and
 lower allows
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
Content-Transfer-Encoding: 7bit
X-Mailer: Zimbra 8.8.15_GA_4652 (ZimbraWebClient - GC158 (Mac)/8.8.15_GA_4652)
Thread-Index: ROkuiUBUEIES5IgFiA2brEIHDxOeFA==
Thread-Topic: landlock: apply name exclusions to create, remove, and lower allows
X-Spamd-Bar: /
X-Spamd-Result: default: False [-0.80 / 20.00];
	DMARC_POLICY_ALLOW(-0.50)[ncf.ca,none];
	R_SPF_ALLOW(-0.20)[+ip4:104.160.252.0/24];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_COUNT_ONE(0.00)[1];
	SUSPICIOUS_AUTH_ORIGIN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[104.160.252.45:from];
	ASN(0.00)[asn:397168, ipnet:104.160.252.0/24, country:CA];
	ARC_NA(0.00)[];
	R_DKIM_NA(0.00)[];
	NEURAL_HAM(-0.00)[-0.997];
	DKIM_SIGNED(0.00)[ncf.ca:s=mail];
	DCC_FAIL(0.00)[failed to scan and retransmits exceed];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	HAS_XOIP(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[mail.ncf.ca:rdns,mail.ncf.ca:helo,ncf.ca:mid,ncf.ca:email]
X-Rspamd-Action: no action
X-Rspamd-Server: mx5
X-Rspamd-Queue-Id: B715E10822

MAKE and REMOVE hooks walked only the parent directory, so an
excluded child name could still be created or removed.  The access
walk also stopped once a lower path-beneath allow granted the
request, which skipped an excluded ancestor.

Start those hooks at the named dentry.  When the domain has name
exclusions, keep walking so the ancestor hit is recorded and applied
after the allow.

The new kselftests cover creation and removal of the excluded name, the
same operations on a sibling, a file created under the excluded
directory, and an open of a file that has its own allow under that
directory.

Link: https://github.com/landlock-lsm/linux/issues/71
Assisted-by: LLM
Signed-off-by: Sebastien Tardif <SebTardif@ncf.ca>
---
 Documentation/userspace-api/landlock.rst   |   6 +-
 include/uapi/linux/landlock.h              |   7 +-
 security/landlock/fs.c                     |  51 +++++--
 tools/testing/selftests/landlock/fs_test.c | 158 +++++++++++++++++++++
 4 files changed, 207 insertions(+), 15 deletions(-)

diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
index bef0a9b345f0..1df79afae708 100644
--- a/Documentation/userspace-api/landlock.rst
+++ b/Documentation/userspace-api/landlock.rst
@@ -1066,7 +1066,11 @@ Starting with the Landlock ABI version 13,
 access rights for one child name of a directory.  The name does not
 have to exist when the rule is added.  A sibling that is not named by
 the exclusion stays covered by the directory allow.  The match is one
-exact component.  It is not a prefix and it is not a pattern.
+exact component.  It is not a prefix and it is not a pattern.  A
+path-beneath allow on a file beneath that name does not put the
+removed rights back.  When the excluded rights include creation or
+removal, creating or removing that name fails with ``EACCES``, and the
+same operation on a sibling still follows the directory allow.
 
 ``rename(2)`` and ``link(2)`` fail with ``EACCES`` when the source path
 matches an exclusion, or when the destination name matches one.  That
diff --git a/include/uapi/linux/landlock.h b/include/uapi/linux/landlock.h
index 1001a0823638..b3792f004225 100644
--- a/include/uapi/linux/landlock.h
+++ b/include/uapi/linux/landlock.h
@@ -393,8 +393,11 @@ struct landlock_capability_attr {
  * directory identified by @parent_fd, and for everything beneath that
  * child.  The child does not need to exist when the rule is added or
  * when the ruleset is enforced.  A later create of the same name is
- * covered.  The rule does not grant access by itself.  A sibling whose
- * name does not match stays covered by the directory allow.
+ * covered.  When @excluded_access includes a creation or removal right,
+ * that operation on this name fails.  A path-beneath allow on a file
+ * beneath the excluded name does not restore the removed rights.  The
+ * rule does not grant access by itself.  A sibling whose name does not
+ * match stays covered by the directory allow.
  *
  * @name is one exact path component.  It is not a prefix and it is not
  * a pattern.  It must be NUL-terminated, must not contain a slash, and
diff --git a/security/landlock/fs.c b/security/landlock/fs.c
index 6f417eb16b42..1135dc59430d 100644
--- a/security/landlock/fs.c
+++ b/security/landlock/fs.c
@@ -1004,7 +1004,8 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 			   struct dentry *const dentry_child2)
 {
 	bool allowed_parent1 = false, allowed_parent2 = false, is_dom_check,
-	     child1_is_directory = true, child2_is_directory = true;
+	     child1_is_directory = true, child2_is_directory = true,
+	     has_name_exclude;
 	struct path walker_path;
 	struct landlock_id id = {
 		.type = LANDLOCK_KEY_INODE,
@@ -1097,8 +1098,10 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 	path_get(&walker_path);
 	/*
 	 * We need to walk through all the hierarchy to not miss any relevant
-	 * restriction.
+	 * restriction.  A name exclusion higher than a matching allow is one
+	 * of those restrictions, so that walk cannot stop early.
 	 */
+	has_name_exclude = domain && !list_empty(&domain->rules.fs_excludes);
 	while (true) {
 		/*
 		 * If at least all accesses allowed on the destination are
@@ -1136,7 +1139,8 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 						 layer_masks_parent2);
 
 			/* Stops when all accesses are granted. */
-			if (allowed_parent1 && allowed_parent2)
+			if (allowed_parent1 && allowed_parent2 &&
+			    !has_name_exclude)
 				break;
 		}
 
@@ -1158,7 +1162,7 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 		}
 
 		/* Stops when a rule from each layer grants access. */
-		if (allowed_parent1 && allowed_parent2)
+		if (allowed_parent1 && allowed_parent2 && !has_name_exclude)
 			break;
 
 jump_up:
@@ -1367,10 +1371,12 @@ static bool collect_domain_accesses(const struct landlock_domain *const domain,
 				     layer_masks_dom, dir)) {
 			/*
 			 * Stops when all handled accesses are allowed by at
-			 * least one rule in each layer.
+			 * least one rule in each layer.  Keep walking when a
+			 * name exclusion may still sit above this directory.
 			 */
 			ret = true;
-			break;
+			if (list_empty(&domain->rules.fs_excludes))
+				break;
 		}
 
 		/*
@@ -1867,37 +1873,58 @@ static int hook_path_rename(const struct path *const old_dir,
 					!!(flags & RENAME_WHITEOUT));
 }
 
+/*
+ * Creation and removal rights live on the parent directory.  The name
+ * being created or removed is a different dentry, and a child-name
+ * exclusion is keyed by that name.  The walk has to start there.
+ */
+static int current_check_named_dentry(const struct path *const parent,
+				      struct dentry *const dentry,
+				      const access_mask_t access_request)
+{
+	const struct path named = {
+		.mnt = parent->mnt,
+		.dentry = dentry,
+	};
+
+	return current_check_access_path(&named, access_request);
+}
+
 static int hook_path_mkdir(const struct path *const dir,
 			   struct dentry *const dentry, const umode_t mode)
 {
-	return current_check_access_path(dir, LANDLOCK_ACCESS_FS_MAKE_DIR);
+	return current_check_named_dentry(dir, dentry,
+					  LANDLOCK_ACCESS_FS_MAKE_DIR);
 }
 
 static int hook_path_mknod(const struct path *const dir,
 			   struct dentry *const dentry, const umode_t mode,
 			   const unsigned int dev)
 {
-	return current_check_access_path(
-		dir, get_mode_access(mode, new_decode_dev(dev)));
+	return current_check_named_dentry(dir, dentry,
+					  get_mode_access(mode, new_decode_dev(dev)));
 }
 
 static int hook_path_symlink(const struct path *const dir,
 			     struct dentry *const dentry,
 			     const char *const old_name)
 {
-	return current_check_access_path(dir, LANDLOCK_ACCESS_FS_MAKE_SYM);
+	return current_check_named_dentry(dir, dentry,
+					  LANDLOCK_ACCESS_FS_MAKE_SYM);
 }
 
 static int hook_path_unlink(const struct path *const dir,
 			    struct dentry *const dentry)
 {
-	return current_check_access_path(dir, LANDLOCK_ACCESS_FS_REMOVE_FILE);
+	return current_check_named_dentry(dir, dentry,
+					  LANDLOCK_ACCESS_FS_REMOVE_FILE);
 }
 
 static int hook_path_rmdir(const struct path *const dir,
 			   struct dentry *const dentry)
 {
-	return current_check_access_path(dir, LANDLOCK_ACCESS_FS_REMOVE_DIR);
+	return current_check_named_dentry(dir, dentry,
+					  LANDLOCK_ACCESS_FS_REMOVE_DIR);
 }
 
 static int hook_path_truncate(const struct path *const path)
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 52adbe43e001..035a6a40b8d8 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -11104,6 +11104,164 @@ TEST_F(layout0, exclude_child_name)
 	ASSERT_EQ(0, test_open(sibling_link, O_RDONLY));
 }
 
+/*
+ * Creation and removal of the excluded name fail when those rights are
+ * handled.  The same operations on a sibling follow the directory allow.
+ * A file created under the excluded directory is a descendant, so it is
+ * denied too.
+ */
+TEST_F(layout0, exclude_child_name_create_remove)
+{
+	const char *const dir_path = TMP_DIR "/workspace";
+	const char *const hidden = TMP_DIR "/workspace/.env";
+	const char *const sibling = TMP_DIR "/workspace/notes.txt";
+	const char *const fresh = TMP_DIR "/workspace/fresh.env";
+	const char *const created_sibling = TMP_DIR "/workspace/notes-new.txt";
+	const char *const vault = TMP_DIR "/workspace/vault";
+	const char *const vault_file = TMP_DIR "/workspace/vault/later";
+	const char *const ok_dir = TMP_DIR "/workspace/okdir";
+	const char *const blocked_dir = TMP_DIR "/workspace/blocked";
+	struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_MAKE_REG |
+				     LANDLOCK_ACCESS_FS_REMOVE_FILE |
+				     LANDLOCK_ACCESS_FS_MAKE_DIR |
+				     LANDLOCK_ACCESS_FS_REMOVE_DIR,
+	};
+	struct landlock_path_beneath_attr path_beneath = {
+		.allowed_access = LANDLOCK_ACCESS_FS_MAKE_REG |
+				  LANDLOCK_ACCESS_FS_REMOVE_FILE |
+				  LANDLOCK_ACCESS_FS_MAKE_DIR |
+				  LANDLOCK_ACCESS_FS_REMOVE_DIR,
+	};
+	struct landlock_fs_exclude_name_attr exclude = {
+		.excluded_access = LANDLOCK_ACCESS_FS_MAKE_REG |
+				   LANDLOCK_ACCESS_FS_REMOVE_FILE |
+				   LANDLOCK_ACCESS_FS_MAKE_DIR |
+				   LANDLOCK_ACCESS_FS_REMOVE_DIR,
+	};
+	int abi, ruleset_fd, dir_fd;
+
+	abi = landlock_create_ruleset(NULL, 0, LANDLOCK_CREATE_RULESET_VERSION);
+	ASSERT_LE(13, abi);
+
+	create_directory(_metadata, dir_path);
+	create_directory(_metadata, vault);
+	create_file(_metadata, hidden);
+	create_file(_metadata, sibling);
+
+	ruleset_fd =
+		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
+	ASSERT_LE(0, ruleset_fd);
+
+	dir_fd = open(dir_path, O_PATH | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_LE(0, dir_fd);
+	path_beneath.parent_fd = dir_fd;
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_PATH_BENEATH,
+				       &path_beneath, 0));
+
+	exclude.parent_fd = dir_fd;
+	strcpy(exclude.name, ".env");
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+				       &exclude, 0));
+	strcpy(exclude.name, "fresh.env");
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+				       &exclude, 0));
+	strcpy(exclude.name, "vault");
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+				       &exclude, 0));
+	strcpy(exclude.name, "blocked");
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+				       &exclude, 0));
+	ASSERT_EQ(0, close(dir_fd));
+
+	enforce_ruleset(_metadata, ruleset_fd);
+	ASSERT_EQ(0, close(ruleset_fd));
+
+	ASSERT_EQ(-1, unlink(hidden));
+	ASSERT_EQ(EACCES, errno);
+	ASSERT_EQ(0, unlink(sibling));
+
+	ASSERT_EQ(-1, mknod(fresh, S_IFREG | 0700, 0));
+	ASSERT_EQ(EACCES, errno);
+	ASSERT_EQ(0, mknod(created_sibling, S_IFREG | 0700, 0));
+	ASSERT_EQ(0, unlink(created_sibling));
+
+	ASSERT_EQ(-1, mknod(vault_file, S_IFREG | 0700, 0));
+	ASSERT_EQ(EACCES, errno);
+	ASSERT_EQ(-1, rmdir(vault));
+	ASSERT_EQ(EACCES, errno);
+
+	ASSERT_EQ(-1, mkdir(blocked_dir, 0700));
+	ASSERT_EQ(EACCES, errno);
+	ASSERT_EQ(0, mkdir(ok_dir, 0700));
+	ASSERT_EQ(0, rmdir(ok_dir));
+}
+
+/*
+ * A path-beneath allow on a file under the excluded directory must not
+ * skip the exclusion.  The directory allow is above that name, and the
+ * file allow is below it.
+ */
+TEST_F(layout0, exclude_child_name_lower_allow)
+{
+	const char *const dir_path = TMP_DIR "/workspace";
+	const char *const nested = TMP_DIR "/workspace/secret";
+	const char *const inside = TMP_DIR "/workspace/secret/inside";
+	const char *const sibling = TMP_DIR "/workspace/notes.txt";
+	struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE |
+				     LANDLOCK_ACCESS_FS_WRITE_FILE,
+	};
+	struct landlock_path_beneath_attr path_beneath = {
+		.allowed_access = LANDLOCK_ACCESS_FS_READ_FILE |
+				  LANDLOCK_ACCESS_FS_WRITE_FILE,
+	};
+	struct landlock_fs_exclude_name_attr exclude = {
+		.excluded_access = LANDLOCK_ACCESS_FS_READ_FILE |
+				   LANDLOCK_ACCESS_FS_WRITE_FILE,
+	};
+	int abi, ruleset_fd, dir_fd, file_fd;
+
+	abi = landlock_create_ruleset(NULL, 0, LANDLOCK_CREATE_RULESET_VERSION);
+	ASSERT_LE(13, abi);
+
+	create_directory(_metadata, dir_path);
+	create_directory(_metadata, nested);
+	create_file(_metadata, inside);
+	create_file(_metadata, sibling);
+
+	ruleset_fd =
+		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
+	ASSERT_LE(0, ruleset_fd);
+
+	dir_fd = open(dir_path, O_PATH | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_LE(0, dir_fd);
+	path_beneath.parent_fd = dir_fd;
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_PATH_BENEATH,
+				       &path_beneath, 0));
+
+	file_fd = open(inside, O_PATH | O_CLOEXEC);
+	ASSERT_LE(0, file_fd);
+	path_beneath.parent_fd = file_fd;
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_PATH_BENEATH,
+				       &path_beneath, 0));
+	ASSERT_EQ(0, close(file_fd));
+
+	exclude.parent_fd = dir_fd;
+	strcpy(exclude.name, "secret");
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+				       &exclude, 0));
+	ASSERT_EQ(0, close(dir_fd));
+
+	enforce_ruleset(_metadata, ruleset_fd);
+	ASSERT_EQ(0, close(ruleset_fd));
+
+	ASSERT_EQ(EACCES, test_open(inside, O_RDONLY));
+	ASSERT_EQ(EACCES, test_open(inside, O_WRONLY));
+	ASSERT_EQ(0, test_open(sibling, O_RDONLY));
+	ASSERT_EQ(0, test_open(sibling, O_WRONLY));
+}
+
 TEST_F(layout0, exclude_child_name_inval)
 {
 	struct landlock_ruleset_attr ruleset_attr = {
-- 
2.56.1

