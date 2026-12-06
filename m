Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.160.252.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597474;
	b=GCDzsfXBLSAUzv+Px954sBiBvisvZwSsS7CxOB1HSJHWP8ugxHl9QAkULWt0gIWhR6Vo
	 nXLuILEbIrj25l7GVnCIg3N66oYrGjiVXHZUjf1nfSOGK26XiQJiIKzDII5VmuRPqO8U/
	 CDEE7tDh6MHn7lGtA19/6N8kEIqYA2XgpVf6EOGDMMc3Xvb51DMpqw2S7/y8zZ7T0kAwv
	 iGERRCYRDyHmK8gOZ674UYIb4g8SLGM4udIjrz8p6blB7Bijm0CTNjDqvb0irnOvRAKpv
	 Xk9tskkt7HNqWqRChYW8tvgWRWpJmjdWAWDKk82uvi7wjL4yuxY19B6Sfq/YhgKhqsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-Mailer:Thread-Index:
	 Thread-Topic:X-Spamd-Bar:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Rspamd-Queue-Id;
	bh=AexZAAg+k0gqqwMoyF1U8SyRDIMy5t53Qtn+mzHDGQI=;
	b=rH9qlwuq9xaTzsdKewA0i0s6/Bp1dArudjtmKlMEoS2X91AnWNGCml2EdIiJnc8wqsh6
	 lXw7aI+sD35j9GoI0D+OaJpXxZzqBON1P0Z+Xl7GUh9xb/5VH8VOxQdCwHGy/5EBpB+kE
	 TYWk09nN0o2SxDXL6mPThoRIXWeiNGXFWt8SPeWyvUuuOp4nxz+Z7tHZQ7kdzHe4QpUjq
	 iva5SPVRWmfkOLbwTLI0gBGzK6NjPf+2sWTBQYrCOlOA4JSL9tLEr61HtjFeZkiA6jPX6
	 MlJ3anMQhLRvemSFk5lolXk9rjZarJzjjvzLk0+/C1oyKEYsjbUJ8BA+0IXjQutSXpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ncf.ca;
	spf=pass smtp.mailfrom=ncf.ca;
	dkim=pass header.d=ncf.ca header.i=@ncf.ca header.a=rsa-sha256 header.s=mail header.b=owNiibex;
	arc=none smtp.remote-ip=104.160.252.19
Received: from mx5.ncf.ca (mx5.ncf.ca [104.160.252.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1907860A261B
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 22:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1907860A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ncf.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncf.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ncf.ca header.i=@ncf.ca header.a=rsa-sha256 header.s=mail header.b=owNiibex
Received: from mail.ncf.ca (mail.ncf.ca [104.160.252.45])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx5.ncf.ca (Postfix) with ESMTPS id 4D84B1077A
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 17:51:06 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ncf.ca; s=mail;
	t=1796597466;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=AexZAAg+k0gqqwMoyF1U8SyRDIMy5t53Qtn+mzHDGQI=;
	b=owNiibexveJyHO6VbvngZGNu5E95C1x1GqO2UYbbtUOQffsRyoU7Js8hxQm4TaJpk6ADjo
	C2xeJBo6/jqCgYT0iUwTz4M/VCYGFGGlGPiR+MAJEMyPSiZv23WpM6QXJM+OyWOl3sdgGm
	zp1/fNE8mM3cavamJzOAQ4mjQF7uN08=
Authentication-Results: mx5.ncf.ca;
	dkim=none;
	spf=pass (mx5.ncf.ca: domain of SebTardif@ncf.ca designates 104.160.252.45 as permitted sender) smtp.mailfrom=SebTardif@ncf.ca;
	dmarc=pass (policy=none) header.from=ncf.ca
Received: from mail.ncf.ca (localhost [127.0.0.1])
	by mail.ncf.ca (Postfix) with ESMTP id 1671860243;
	Sun,  6 Dec 2026 17:51:06 -0500 (EST)
Date: Sun, 6 Dec 2026 17:51:05 -0500 (EST)
From: Sebastien Tardif <SebTardif@ncf.ca>
To: linux-security-module@vger.kernel.org
Cc: mic@digikod.net, gnoack@google.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, 
	paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com, 
	kees@kernel.org, gustavoars@kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-hardening@vger.kernel.org
Message-ID: <2060059887.97240664.1796597465984.JavaMail.zimbra@ncf.ca>
Subject: [PATCH 1/2] landlock: exclude one child name from a directory allow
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
Thread-Index: SaznrgRBvp8tieL6pqhkIkmsCfiOdA==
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
	NEURAL_HAM(-0.00)[-0.995];
	DKIM_SIGNED(0.00)[ncf.ca:s=mail];
	DCC_FAIL(0.00)[failed to scan and retransmits exceed];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	HAS_XOIP(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[ncf.ca:mid,ncf.ca:email,mail.ncf.ca:rdns,mail.ncf.ca:helo,exclude_name_attr.name:url,exclude.name:url]
X-Rspamd-Action: no action
X-Rspamd-Server: mx5
X-Rspamd-Queue-Id: 4D84B1077A

A directory path-beneath allow covers every descendant.  A rule on
the child inode does not override that ancestor, and a second
ruleset only intersects the whole layer.  Issue 71 asks for a way
to keep the directory allow and exclude one child name, including a
name created after landlock_restrict_self().

Add LANDLOCK_RULE_FS_EXCLUDE_NAME.  The rule is a parent directory
file descriptor plus one exact child component, the shape discussed
on issue 69, used here to deny rather than to grant.  The component
does not need an inode yet.  In that layer the named access rights
are removed for the child and for everything beneath it.  A sibling
keeps the directory allow.

rename() and link() fail with EACCES when the source path matches
an exclusion, or when the new name matches one.  A sandboxed
process cannot reveal the excluded object by moving it onto an
allowed path, or by moving an allowed file onto the excluded name.

The match is one exact component.  A prefix such as "auth*" needs
another attribute and is left in issue 71.

mic/next already uses ABI 12 for namespace and capability rules, so
this rule is ABI 13.

The kselftest covers an existing excluded name, a sibling, that same
name created after restrict_self, a new sibling, a descendant of an
excluded directory, and the rename and link cases above.

Link: https://github.com/landlock-lsm/linux/issues/71
Assisted-by: LLM
Signed-off-by: Sebastien Tardif <SebTardif@ncf.ca>
---
 Documentation/userspace-api/landlock.rst     |  30 ++-
 include/uapi/linux/landlock.h                |  62 +++++
 security/landlock/domain.c                   |   7 +-
 security/landlock/fs.c                       | 229 +++++++++++++++++++
 security/landlock/fs.h                       |   5 +
 security/landlock/ruleset.c                  | 212 +++++++++++++++++
 security/landlock/ruleset.h                  |  57 ++++-
 security/landlock/syscalls.c                 |  86 ++++++-
 tools/testing/selftests/landlock/base_test.c |   2 +-
 tools/testing/selftests/landlock/fs_test.c   | 199 ++++++++++++++++
 10 files changed, 881 insertions(+), 8 deletions(-)

diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
index 1608292c898b..bef0a9b345f0 100644
--- a/Documentation/userspace-api/landlock.rst
+++ b/Documentation/userspace-api/landlock.rst
@@ -53,6 +53,11 @@ Namespace rules (since ABI v12)
     :manpage:`namespaces(7)`) the process may use; the action is defined
     with `permission flags`.
 
+Exclude-name rules (since ABI v13)
+    The rule names one child of a directory.  A directory path-beneath
+    allow covers every descendant unless this exception excludes that
+    name.  See :ref:`exclude_child_name`.
+
 Defining and enforcing a security policy
 ----------------------------------------
 
@@ -825,7 +830,7 @@ Extending a ruleset
 .. kernel-doc:: include/uapi/linux/landlock.h
     :identifiers: landlock_rule_type landlock_path_beneath_attr
                   landlock_net_port_attr landlock_capability_attr
-                  landlock_namespace_attr
+                  landlock_namespace_attr landlock_fs_exclude_name_attr
 
 Enforcing a ruleset
 -------------------
@@ -1047,6 +1052,29 @@ reassociation (:manpage:`setns(2)`) by namespace type (see
 :manpage:`namespaces(7)`).  Creation is covered even when it returns a file
 descriptor without reassociating the caller.
 
+.. _exclude_child_name:
+
+Excluding one child name (ABI < 13)
+-----------------------------------
+
+A directory path-beneath allow covers every descendant.  There was no
+way to keep that allow and drop one child, including a name created
+after ``landlock_restrict_self()``.
+
+Starting with the Landlock ABI version 13,
+``LANDLOCK_RULE_FS_EXCLUDE_NAME`` removes the selected filesystem
+access rights for one child name of a directory.  The name does not
+have to exist when the rule is added.  A sibling that is not named by
+the exclusion stays covered by the directory allow.  The match is one
+exact component.  It is not a prefix and it is not a pattern.
+
+``rename(2)`` and ``link(2)`` fail with ``EACCES`` when the source path
+matches an exclusion, or when the destination name matches one.  That
+keeps a sandboxed process from reading the excluded object by moving it
+onto an allowed path, or by moving an allowed file onto the excluded
+name.  A hard link that already exists under a different name is not
+itself excluded.  Creating such a link inside the domain is denied.
+
 .. _kernel_support:
 
 Kernel support
diff --git a/include/uapi/linux/landlock.h b/include/uapi/linux/landlock.h
index bab3f034a793..1001a0823638 100644
--- a/include/uapi/linux/landlock.h
+++ b/include/uapi/linux/landlock.h
@@ -243,6 +243,13 @@ enum landlock_rule_type {
 	 * landlock_capability_attr .
 	 */
 	LANDLOCK_RULE_CAPABILITY,
+	/**
+	 * @LANDLOCK_RULE_FS_EXCLUDE_NAME: Type of a &struct
+	 * landlock_fs_exclude_name_attr.  Excludes one child name from the
+	 * directory allows in the same ruleset.  Available since Landlock
+	 * ABI version 13.
+	 */
+	LANDLOCK_RULE_FS_EXCLUDE_NAME,
 };
 
 /**
@@ -367,6 +374,57 @@ struct landlock_capability_attr {
 	__u64 quiet_capabilities;
 };
 
+/*
+ * Longest child name an exclude-name rule can store.  This is the
+ * kernel NAME_MAX.  struct landlock_fs_exclude_name_attr stores that
+ * many bytes plus a trailing NUL.
+ */
+#define LANDLOCK_NAME_MAX 255
+
+/**
+ * struct landlock_fs_exclude_name_attr - Exclude one child name
+ *
+ * Argument of sys_landlock_add_rule() for
+ * %LANDLOCK_RULE_FS_EXCLUDE_NAME.  Available since Landlock ABI version
+ * 13.
+ *
+ * A directory path-beneath allow covers every descendant.  This rule
+ * removes @excluded_access from that grant for one direct child of the
+ * directory identified by @parent_fd, and for everything beneath that
+ * child.  The child does not need to exist when the rule is added or
+ * when the ruleset is enforced.  A later create of the same name is
+ * covered.  The rule does not grant access by itself.  A sibling whose
+ * name does not match stays covered by the directory allow.
+ *
+ * @name is one exact path component.  It is not a prefix and it is not
+ * a pattern.  It must be NUL-terminated, must not contain a slash, and
+ * must not be "." or "..".  Bytes after the NUL are ignored.
+ *
+ * The exclusion is tied to the parent inode and the child name, not to
+ * an inode that already has another hard link.  In a domain that carries
+ * the rule, :manpage:`rename(2)` and :manpage:`link(2)` fail with
+ * ``EACCES`` when the source path matches an exclusion, or when the new
+ * name matches one.  A sandboxed process therefore cannot make the
+ * excluded object readable by moving it onto an allowed path, or by
+ * moving an allowed file onto the excluded name.
+ *
+ * @excluded_access: Bitmask of filesystem actions to remove for this
+ * name (cf. `Filesystem flags`_).  Must be a non-empty subset of the
+ * ruleset's handled filesystem accesses.
+ * @parent_fd: File descriptor, preferably opened with ``O_PATH``,
+ * identifying the parent directory.
+ * @name: NUL-terminated child name, at most %LANDLOCK_NAME_MAX bytes.
+ */
+struct landlock_fs_exclude_name_attr {
+	__u64 excluded_access;
+	__s32 parent_fd;
+	char name[LANDLOCK_NAME_MAX + 1];
+	/*
+	 * Packed so the size is the sum of the members on every
+	 * architecture.  Cf. security/landlock/syscalls.c:build_check_abi().
+	 */
+} __attribute__((packed));
+
 /**
  * DOC: fs_access
  *
@@ -380,6 +438,10 @@ struct landlock_capability_attr {
  * files and directories.  Files or directories opened before the sandboxing
  * are not subject to these restrictions.
  *
+ * A directory path-beneath allow covers every descendant unless a
+ * %LANDLOCK_RULE_FS_EXCLUDE_NAME rule excludes one child name.  See
+ * &struct landlock_fs_exclude_name_attr.
+ *
  * The following access rights apply only to files:
  *
  * - %LANDLOCK_ACCESS_FS_EXECUTE: Execute a file.
diff --git a/security/landlock/domain.c b/security/landlock/domain.c
index 71756c68d08e..38f58471c0a2 100644
--- a/security/landlock/domain.c
+++ b/security/landlock/domain.c
@@ -57,6 +57,7 @@ static struct landlock_domain *create_domain(const u32 num_layers)
 
 	refcount_set(&new_domain->usage, 1);
 	new_domain->rules.root_inode = RB_ROOT;
+	INIT_LIST_HEAD(&new_domain->rules.fs_excludes);
 
 #if IS_ENABLED(CONFIG_INET)
 	new_domain->rules.root_net_port = RB_ROOT;
@@ -343,7 +344,7 @@ static int merge_ruleset(struct landlock_domain *const dst,
 		return err;
 #endif /* IS_ENABLED(CONFIG_INET) */
 
-	return 0;
+	return landlock_merge_fs_excludes(dst, src);
 }
 
 static int inherit_tree(struct landlock_domain *const parent,
@@ -398,6 +399,10 @@ static int inherit_ruleset(struct landlock_domain *const parent,
 		return err;
 #endif /* IS_ENABLED(CONFIG_INET) */
 
+	err = landlock_inherit_fs_excludes(parent, child);
+	if (err)
+		return err;
+
 	if (WARN_ON_ONCE(child->num_layers <= parent->num_layers))
 		return -EINVAL;
 
diff --git a/security/landlock/fs.c b/security/landlock/fs.c
index 2ab67bcad198..6f417eb16b42 100644
--- a/security/landlock/fs.c
+++ b/security/landlock/fs.c
@@ -375,6 +375,40 @@ int landlock_append_fs_rule(struct landlock_ruleset *const ruleset,
 	return err;
 }
 
+/*
+ * @path: Directory checked by the caller of sys_landlock_add_rule().
+ * @name: One child component, not necessarily NUL-terminated.
+ */
+int landlock_append_fs_exclude(struct landlock_ruleset *const ruleset,
+			       const struct path *const path,
+			       const char *const name, const size_t name_len,
+			       const access_mask_t excluded_access,
+			       const u32 flags)
+{
+	struct landlock_object *object;
+	int err;
+
+	if (!d_is_dir(path->dentry))
+		return -ENOTDIR;
+	if (!name_len || name_len > NAME_MAX)
+		return -EINVAL;
+
+	object = get_inode_object(d_backing_inode(path->dentry));
+	if (IS_ERR(object))
+		return PTR_ERR(object);
+
+	mutex_lock(&ruleset->lock);
+	err = landlock_insert_fs_exclude(ruleset, object, name, name_len,
+					 excluded_access, flags);
+	mutex_unlock(&ruleset->lock);
+	/*
+	 * insert_fs_exclude() takes its own reference when it stores a
+	 * new exclusion.  Drop the reference from get_inode_object().
+	 */
+	landlock_put_object(object);
+	return err;
+}
+
 /* Access-control management */
 
 /**
@@ -751,6 +785,172 @@ static void test_is_eacces_with_write(struct kunit *const test)
 #undef IE_TRUE
 #undef IE_FALSE
 
+/*
+ * Accesses a child-name exclusion removes, per layer.  Filled while
+ * walking a path, then applied after ancestor allows have been ORed in.
+ * Applying during the walk would lose the exclusion: a later ancestor
+ * allow clears the same bits.
+ */
+struct landlock_exclude_hits {
+	access_mask_t access[LANDLOCK_MAX_NUM_LAYERS];
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+	bool quiet[LANDLOCK_MAX_NUM_LAYERS];
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+};
+
+static void record_fs_exclude(const struct landlock_domain *const domain,
+			      struct dentry *const dentry,
+			      struct landlock_exclude_hits *const hits)
+{
+	struct landlock_object *parent_obj;
+	struct landlock_fs_exclude *exclude;
+	struct dentry *parent;
+	struct list_head *head;
+	unsigned char name[NAME_MAX];
+	u32 len;
+	size_t layer_index;
+
+	if (!domain || !dentry || !hits)
+		return;
+
+	spin_lock(&dentry->d_lock);
+	if (dentry->d_parent == dentry) {
+		spin_unlock(&dentry->d_lock);
+		return;
+	}
+	parent = dentry->d_parent;
+	dget(parent);
+	len = dentry->d_name.len;
+	if (!len || len > NAME_MAX) {
+		spin_unlock(&dentry->d_lock);
+		dput(parent);
+		return;
+	}
+	memcpy(name, dentry->d_name.name, len);
+	spin_unlock(&dentry->d_lock);
+
+	if (!d_is_positive(parent)) {
+		dput(parent);
+		return;
+	}
+
+	/*
+	 * The pointer is a lookup key, same as get_inode_id().  The
+	 * domain holds its own reference, so the object stays allocated.
+	 */
+	parent_obj = rcu_access_pointer(landlock_inode(d_backing_inode(parent))->object);
+	dput(parent);
+	if (!parent_obj)
+		return;
+
+	/* Domains are immutable.  The list is not mutated on this path. */
+	head = (struct list_head *)&domain->rules.fs_excludes;
+	list_for_each_entry(exclude, head, node) {
+		if (exclude->parent != parent_obj ||
+		    exclude->name_len != len ||
+		    memcmp(exclude->name, name, len) != 0)
+			continue;
+
+		for (layer_index = 0; layer_index < exclude->num_layers;
+		     layer_index++) {
+			const struct landlock_layer *const layer =
+				&exclude->layers[layer_index];
+			const u8 level = layer->level;
+
+			if (WARN_ON_ONCE(!level ||
+					 level > LANDLOCK_MAX_NUM_LAYERS))
+				continue;
+			hits->access[level - 1] |= layer->access;
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+			if (layer->flags.quiet)
+				hits->quiet[level - 1] = true;
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+		}
+	}
+}
+
+static void apply_exclude_hits(const struct landlock_domain *const domain,
+			       const struct landlock_exclude_hits *const hits,
+			       const access_mask_t access_masked,
+			       struct layer_masks *const masks)
+{
+	size_t layer_index;
+
+	if (!domain || !hits || !masks || !access_masked)
+		return;
+
+	for (layer_index = 0; layer_index < domain->num_layers; layer_index++) {
+		const access_mask_t deny =
+			hits->access[layer_index] &
+			landlock_get_fs_access_mask(domain, layer_index) &
+			access_masked;
+
+		masks->layers[layer_index].access |= deny;
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+		if (deny && hits->quiet[layer_index])
+			masks->layers[layer_index].quiet = true;
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+	}
+}
+
+/*
+ * Deny rename and link when @dentry, or one of its ancestors on @mnt,
+ * matches a child-name exclusion.  Returns -EACCES and logs, or 0.
+ */
+static int deny_if_name_excluded(const struct landlock_cred_security *subject,
+				 struct vfsmount *const mnt,
+				 struct dentry *const dentry)
+{
+	struct landlock_exclude_hits hits = {};
+	struct layer_masks masks = {};
+	struct landlock_request request = {};
+	struct dentry *cursor;
+	access_mask_t access = 0;
+	size_t layer_index;
+
+	if (!subject || !subject->domain || !mnt || !dentry)
+		return 0;
+
+	cursor = dget(dentry);
+	while (cursor) {
+		struct dentry *parent;
+
+		record_fs_exclude(subject->domain, cursor, &hits);
+		if (cursor == mnt->mnt_root || IS_ROOT(cursor))
+			break;
+		parent = dget_parent(cursor);
+		dput(cursor);
+		cursor = parent;
+	}
+	dput(cursor);
+
+	for (layer_index = 0; layer_index < subject->domain->num_layers;
+	     layer_index++) {
+		const access_mask_t deny =
+			hits.access[layer_index] &
+			landlock_get_fs_access_mask(subject->domain,
+						    layer_index);
+
+		masks.layers[layer_index].access = deny;
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+		if (deny && hits.quiet[layer_index])
+			masks.layers[layer_index].quiet = true;
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+		access |= deny;
+	}
+	if (!access)
+		return 0;
+
+	request.type = LANDLOCK_REQUEST_FS_ACCESS;
+	request.audit.type = LSM_AUDIT_DATA_PATH;
+	request.audit.u.path.dentry = dentry;
+	request.audit.u.path.mnt = mnt;
+	request.access = access;
+	request.layer_masks = &masks;
+	landlock_log_denial(subject, &request);
+	return -EACCES;
+}
+
 /**
  * is_access_to_paths_allowed - Check accesses for requests with a common path
  *
@@ -813,6 +1013,7 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 	struct layer_masks _layer_masks_child1, _layer_masks_child2;
 	struct layer_masks *layer_masks_child1 = NULL,
 			   *layer_masks_child2 = NULL;
+	struct landlock_exclude_hits exclude_hits = {};
 
 	if (!access_request_parent1 && !access_request_parent2)
 		return true;
@@ -939,6 +1140,8 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 				break;
 		}
 
+		record_fs_exclude(domain, walker_path.dentry, &exclude_hits);
+
 		if (get_inode_id(walker_path.dentry, &id)) {
 			allowed_parent1 =
 				allowed_parent1 ||
@@ -959,6 +1162,7 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 			break;
 
 jump_up:
+		record_fs_exclude(domain, walker_path.dentry, &exclude_hits);
 		if (walker_path.dentry == walker_path.mnt->mnt_root) {
 			if (follow_up(&walker_path)) {
 				/* Ignores hidden mount points. */
@@ -999,6 +1203,14 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 			walker_path.dentry = parent_dentry;
 		}
 	}
+	apply_exclude_hits(domain, &exclude_hits, access_masked_parent1,
+			   layer_masks_parent1);
+	allowed_parent1 = is_layer_masks_allowed(layer_masks_parent1);
+	if (layer_masks_parent2) {
+		apply_exclude_hits(domain, &exclude_hits, access_masked_parent2,
+				   layer_masks_parent2);
+		allowed_parent2 = is_layer_masks_allowed(layer_masks_parent2);
+	}
 	path_put(&walker_path);
 
 	/*
@@ -1125,6 +1337,7 @@ static bool collect_domain_accesses(const struct landlock_domain *const domain,
 				    struct dentry *dir,
 				    struct layer_masks *layer_masks_dom)
 {
+	struct landlock_exclude_hits exclude_hits = {};
 	bool ret = false;
 	access_mask_t access_masked_dom;
 
@@ -1146,6 +1359,8 @@ static bool collect_domain_accesses(const struct landlock_domain *const domain,
 			.type = LANDLOCK_KEY_INODE,
 		};
 
+		record_fs_exclude(domain, dir, &exclude_hits);
+
 		/* Gets all layers allowing all domain accesses. */
 		if (get_inode_id(dir, &id) &&
 		    unmask_layers_fs(domain, id, access_masked_dom,
@@ -1169,6 +1384,10 @@ static bool collect_domain_accesses(const struct landlock_domain *const domain,
 		dput(dir);
 		dir = parent_dentry;
 	}
+	apply_exclude_hits(domain, &exclude_hits, access_masked_dom,
+			   layer_masks_dom);
+	if (!is_layer_masks_allowed(layer_masks_dom))
+		ret = false;
 	dput(dir);
 	return ret;
 }
@@ -1253,6 +1472,16 @@ static int current_check_refer_path(struct dentry *const old_dentry,
 	} else {
 		access_request_parent1 = 0;
 	}
+
+	/*
+	 * An excluded name must not become readable by moving it onto an
+	 * allowed path, or by moving an allowed file onto that name.
+	 * Same-directory rename does not consult the refer matrix, so
+	 * this check is what keeps that case closed.
+	 */
+	if (deny_if_name_excluded(subject, new_dir->mnt, old_dentry) ||
+	    deny_if_name_excluded(subject, new_dir->mnt, new_dentry))
+		return -EACCES;
 	access_request_parent2 = get_dentry_access(old_dentry);
 	if (removable) {
 		access_request_parent1 |= maybe_remove(old_dentry);
diff --git a/security/landlock/fs.h b/security/landlock/fs.h
index 50b3ddb8ac1c..32baf6739916 100644
--- a/security/landlock/fs.h
+++ b/security/landlock/fs.h
@@ -156,6 +156,11 @@ int landlock_append_fs_rule(struct landlock_ruleset *const ruleset,
 			    const struct path *const path,
 			    access_mask_t access_hierarchy, const u32 flags);
 
+int landlock_append_fs_exclude(struct landlock_ruleset *const ruleset,
+			       const struct path *const path,
+			       const char *const name, const size_t name_len,
+			       access_mask_t excluded_access, const u32 flags);
+
 /**
  * resolve_path_for_trace - Resolve a path for tracepoint display
  *
diff --git a/security/landlock/ruleset.c b/security/landlock/ruleset.c
index 11776b138a56..d28da99d1576 100644
--- a/security/landlock/ruleset.c
+++ b/security/landlock/ruleset.c
@@ -14,6 +14,7 @@
 #include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/mutex.h>
 #include <linux/overflow.h>
@@ -21,9 +22,11 @@
 #include <linux/refcount.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
+#include <linux/string.h>
 #include <uapi/linux/landlock.h>
 
 #include "access.h"
+#include "domain.h"
 #include "id.h"
 #include "limits.h"
 #include "object.h"
@@ -49,6 +52,7 @@ struct landlock_ruleset *landlock_create_ruleset(
 	refcount_set(&new_ruleset->usage, 1);
 	mutex_init(&new_ruleset->lock);
 	new_ruleset->rules.root_inode = RB_ROOT;
+	INIT_LIST_HEAD(&new_ruleset->rules.fs_excludes);
 
 #if IS_ENABLED(CONFIG_INET)
 	new_ruleset->rules.root_net_port = RB_ROOT;
@@ -333,11 +337,219 @@ int landlock_insert_rule(struct landlock_ruleset *const ruleset,
 	return err;
 }
 
+static void free_fs_exclude(struct landlock_fs_exclude *const exclude)
+{
+	if (!exclude)
+		return;
+
+	landlock_put_object(exclude->parent);
+	kfree(exclude->name);
+	kfree(exclude);
+}
+
+static struct landlock_fs_exclude *
+find_fs_exclude(struct landlock_rules *const rules,
+		struct landlock_object *const parent, const char *const name,
+		const size_t name_len)
+{
+	struct landlock_fs_exclude *exclude;
+
+	list_for_each_entry(exclude, &rules->fs_excludes, node) {
+		if (exclude->parent != parent)
+			continue;
+		if (exclude->name_len != name_len)
+			continue;
+		if (memcmp(exclude->name, name, name_len) != 0)
+			continue;
+		return exclude;
+	}
+	return NULL;
+}
+
+static struct landlock_fs_exclude *
+alloc_fs_exclude(struct landlock_object *const parent, const char *const name,
+		 const size_t name_len,
+		 const struct landlock_layer *const layers,
+		 const u32 num_layers, const struct landlock_layer *const extra)
+{
+	struct landlock_fs_exclude *exclude;
+	u32 total = num_layers;
+	char *name_copy;
+
+	if (extra) {
+		if (num_layers >= LANDLOCK_MAX_NUM_LAYERS)
+			return ERR_PTR(-E2BIG);
+		total = num_layers + 1;
+	}
+	if (WARN_ON_ONCE(!total || !parent || !name || !name_len))
+		return ERR_PTR(-EINVAL);
+	if (name_len > NAME_MAX)
+		return ERR_PTR(-EINVAL);
+
+	name_copy = kmemdup(name, name_len, GFP_KERNEL_ACCOUNT);
+	if (!name_copy)
+		return ERR_PTR(-ENOMEM);
+
+	exclude = kzalloc_flex(*exclude, layers, total, GFP_KERNEL_ACCOUNT);
+	if (!exclude) {
+		kfree(name_copy);
+		return ERR_PTR(-ENOMEM);
+	}
+
+	landlock_get_object(parent);
+	exclude->parent = parent;
+	exclude->name = name_copy;
+	exclude->name_len = (u16)name_len;
+	exclude->num_layers = total;
+	if (num_layers)
+		memcpy(exclude->layers, layers,
+		       flex_array_size(exclude, layers, num_layers));
+	if (extra)
+		exclude->layers[total - 1] = *extra;
+	return exclude;
+}
+
+/**
+ * landlock_insert_fs_exclude - Add or extend a child-name exclusion
+ *
+ * @ruleset: Ruleset to extend.  Caller holds @ruleset->lock.
+ * @parent: Parent directory object.  The caller holds a reference.
+ * @name: Child component.  Not necessarily NUL-terminated.
+ * @name_len: Byte length of @name.
+ * @access: Handled filesystem accesses to deny for this name.
+ * @flags: %LANDLOCK_ADD_RULE_QUIET or 0.
+ *
+ * A second insert of the same parent and name ORs @access into the
+ * existing ruleset entry.  Ruleset entries use layer level 0.
+ *
+ * Return: 0 on success, or a negative errno.
+ */
+int landlock_insert_fs_exclude(struct landlock_ruleset *const ruleset,
+			       struct landlock_object *const parent,
+			       const char *const name, const size_t name_len,
+			       const access_mask_t access, const u32 flags)
+{
+	struct landlock_fs_exclude *exclude;
+
+	lockdep_assert_held(&ruleset->lock);
+	if (WARN_ON_ONCE(!parent || !name || !name_len))
+		return -EINVAL;
+
+	exclude = find_fs_exclude(&ruleset->rules, parent, name, name_len);
+	if (exclude) {
+		if (WARN_ON_ONCE(exclude->num_layers != 1))
+			return -EINVAL;
+		if (WARN_ON_ONCE(exclude->layers[0].level != 0))
+			return -EINVAL;
+		exclude->layers[0].access |= access;
+		exclude->layers[0].flags.quiet |=
+			!!(flags & LANDLOCK_ADD_RULE_QUIET);
+	} else {
+		struct landlock_layer layer = {
+			.access = access,
+			.level = 0,
+			.flags = {
+				.quiet = !!(flags & LANDLOCK_ADD_RULE_QUIET),
+			},
+		};
+
+		if (ruleset->rules.num_rules >= LANDLOCK_MAX_NUM_RULES)
+			return -E2BIG;
+
+		exclude = alloc_fs_exclude(parent, name, name_len, NULL, 0,
+					   &layer);
+		if (IS_ERR(exclude))
+			return PTR_ERR(exclude);
+		list_add_tail(&exclude->node, &ruleset->rules.fs_excludes);
+		ruleset->rules.num_rules++;
+	}
+
+#ifdef CONFIG_TRACEPOINTS
+	ruleset->version++;
+#endif /* CONFIG_TRACEPOINTS */
+	return 0;
+}
+
+int landlock_inherit_fs_excludes(struct landlock_domain *const parent,
+				 struct landlock_domain *const child)
+{
+	struct landlock_fs_exclude *exclude;
+
+	if (!parent)
+		return 0;
+
+	list_for_each_entry(exclude, &parent->rules.fs_excludes, node) {
+		struct landlock_fs_exclude *copy;
+
+		if (child->rules.num_rules >= LANDLOCK_MAX_NUM_RULES)
+			return -E2BIG;
+		copy = alloc_fs_exclude(exclude->parent, exclude->name,
+					exclude->name_len, exclude->layers,
+					exclude->num_layers, NULL);
+		if (IS_ERR(copy))
+			return PTR_ERR(copy);
+		list_add_tail(&copy->node, &child->rules.fs_excludes);
+		child->rules.num_rules++;
+	}
+	return 0;
+}
+
+int landlock_merge_fs_excludes(struct landlock_domain *const dst,
+			       struct landlock_ruleset *const src)
+{
+	struct landlock_fs_exclude *exclude;
+
+	lockdep_assert_held(&src->lock);
+
+	list_for_each_entry(exclude, &src->rules.fs_excludes, node) {
+		struct landlock_fs_exclude *found, *updated;
+		struct landlock_layer layer = {
+			.level = dst->num_layers,
+		};
+
+		if (WARN_ON_ONCE(exclude->num_layers != 1))
+			return -EINVAL;
+		if (WARN_ON_ONCE(exclude->layers[0].level != 0))
+			return -EINVAL;
+
+		layer.access = exclude->layers[0].access;
+		layer.flags = exclude->layers[0].flags;
+		found = find_fs_exclude(&dst->rules, exclude->parent,
+					exclude->name, exclude->name_len);
+		if (found) {
+			updated = alloc_fs_exclude(found->parent, found->name,
+						   found->name_len,
+						   found->layers,
+						   found->num_layers, &layer);
+			if (IS_ERR(updated))
+				return PTR_ERR(updated);
+			list_replace(&found->node, &updated->node);
+			free_fs_exclude(found);
+			continue;
+		}
+
+		if (dst->rules.num_rules >= LANDLOCK_MAX_NUM_RULES)
+			return -E2BIG;
+		updated = alloc_fs_exclude(exclude->parent, exclude->name,
+					   exclude->name_len, NULL, 0, &layer);
+		if (IS_ERR(updated))
+			return PTR_ERR(updated);
+		list_add_tail(&updated->node, &dst->rules.fs_excludes);
+		dst->rules.num_rules++;
+	}
+	return 0;
+}
+
 void landlock_free_rules(struct landlock_rules *const rules)
 {
 	struct landlock_rule *freeme, *next;
+	struct landlock_fs_exclude *exclude, *next_exclude;
 
 	might_sleep();
+	list_for_each_entry_safe(exclude, next_exclude, &rules->fs_excludes,
+				 node)
+		free_fs_exclude(exclude);
+
 	rbtree_postorder_for_each_entry_safe(freeme, next, &rules->root_inode,
 					     node)
 		free_rule(freeme, LANDLOCK_KEY_INODE);
diff --git a/security/landlock/ruleset.h b/security/landlock/ruleset.h
index 3a38d7079dc2..c817cfd67c30 100644
--- a/security/landlock/ruleset.h
+++ b/security/landlock/ruleset.h
@@ -12,6 +12,7 @@
 
 #include <linux/cleanup.h>
 #include <linux/err.h>
+#include <linux/list.h>
 #include <linux/mutex.h>
 #include <linux/rbtree.h>
 #include <linux/refcount.h>
@@ -118,6 +119,40 @@ struct landlock_rule {
 	struct landlock_layer layers[] __counted_by(num_layers);
 };
 
+/**
+ * struct landlock_fs_exclude - One child name removed from a layer grant
+ *
+ * Keyed by the parent directory object and the child component.  The
+ * child does not need an inode.  @layers lists the denied access per
+ * domain layer.  A ruleset holds a single layer with level 0 until merge.
+ */
+struct landlock_fs_exclude {
+	/**
+	 * @node: Node in &landlock_rules.fs_excludes.
+	 */
+	struct list_head node;
+	/**
+	 * @parent: Parent directory object.  A reference is held.
+	 */
+	struct landlock_object *parent;
+	/**
+	 * @name: Child component, not NUL-terminated.  Length is @name_len.
+	 */
+	char *name;
+	/**
+	 * @name_len: Byte length of @name.  At most NAME_MAX.
+	 */
+	u16 name_len;
+	/**
+	 * @num_layers: Number of entries in @layers.
+	 */
+	u32 num_layers;
+	/**
+	 * @layers: Denied access per layer, newest layer last.
+	 */
+	struct landlock_layer layers[] __counted_by(num_layers);
+};
+
 /**
  * struct landlock_rules - Red-black tree storage for Landlock rules
  *
@@ -139,10 +174,15 @@ struct landlock_rules {
 #endif /* IS_ENABLED(CONFIG_INET) */
 
 	/**
-	 * @num_rules: Number of non-overlapping (i.e. not for the same object)
-	 * rules in this tree storage.
+	 * @num_rules: Number of non-overlapping rules in this storage,
+	 * including inode rules, network-port rules, and exclude-name rules.
 	 */
 	u32 num_rules;
+	/**
+	 * @fs_excludes: Child-name exclusions.  Immutable for domains.
+	 * Empty until landlock_insert_fs_exclude() or a domain merge.
+	 */
+	struct list_head fs_excludes;
 };
 
 /**
@@ -222,6 +262,19 @@ int landlock_store_rule(struct landlock_rules *const rules,
 
 void landlock_free_rules(struct landlock_rules *const rules);
 
+struct landlock_domain;
+
+int landlock_insert_fs_exclude(struct landlock_ruleset *const ruleset,
+			       struct landlock_object *const parent,
+			       const char *const name, const size_t name_len,
+			       const access_mask_t access, const u32 flags);
+
+int landlock_inherit_fs_excludes(struct landlock_domain *const parent,
+				 struct landlock_domain *const child);
+
+int landlock_merge_fs_excludes(struct landlock_domain *const dst,
+			       struct landlock_ruleset *const src);
+
 /**
  * landlock_get_rule_root - Get the root of a rule tree by key type
  *
diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
index 29e9d5d7399d..674bb16c3c73 100644
--- a/security/landlock/syscalls.c
+++ b/security/landlock/syscalls.c
@@ -26,6 +26,7 @@
 #include <linux/sched/signal.h>
 #include <linux/security.h>
 #include <linux/stddef.h>
+#include <linux/string.h>
 #include <linux/syscalls.h>
 #include <linux/types.h>
 #include <linux/uaccess.h>
@@ -103,8 +104,9 @@ static void build_check_abi(void)
 	struct landlock_net_port_attr net_port_attr;
 	struct landlock_namespace_attr namespace_attr;
 	struct landlock_capability_attr capability_attr;
+	struct landlock_fs_exclude_name_attr exclude_name_attr;
 	size_t ruleset_size, path_beneath_size, net_port_size;
-	size_t namespace_size, capability_size;
+	size_t namespace_size, capability_size, exclude_name_size;
 
 	/*
 	 * For each user space ABI structures, first checks that there is no
@@ -137,6 +139,13 @@ static void build_check_abi(void)
 	BUILD_BUG_ON(sizeof(namespace_attr) != namespace_size);
 	BUILD_BUG_ON(sizeof(namespace_attr) != 24);
 
+	exclude_name_size = sizeof(exclude_name_attr.excluded_access);
+	exclude_name_size += sizeof(exclude_name_attr.parent_fd);
+	exclude_name_size += sizeof(exclude_name_attr.name);
+	BUILD_BUG_ON(sizeof(exclude_name_attr) != exclude_name_size);
+	BUILD_BUG_ON(sizeof(exclude_name_attr) != 268);
+	BUILD_BUG_ON(LANDLOCK_NAME_MAX != NAME_MAX);
+
 	capability_size = sizeof(capability_attr.permissions);
 	capability_size += sizeof(capability_attr.allowed_capabilities);
 	capability_size += sizeof(capability_attr.quiet_capabilities);
@@ -191,7 +200,7 @@ static const struct file_operations ruleset_fops = {
  * If the change involves a fix that requires userspace awareness, also update
  * the errata documentation in Documentation/userspace-api/landlock.rst .
  */
-const int landlock_abi_version = 12;
+const int landlock_abi_version = 13;
 
 /**
  * sys_landlock_create_ruleset - Create a new ruleset
@@ -359,6 +368,7 @@ static int get_path_from_fd(const s32 fd, struct path *const path)
 
 	BUILD_BUG_ON(!__same_type(
 		fd, ((struct landlock_path_beneath_attr *)NULL)->parent_fd));
+	BUILD_BUG_ON(!__same_type(fd, ((struct landlock_fs_exclude_name_attr *)NULL)->parent_fd));
 
 	if (fd_empty(f))
 		return -EBADF;
@@ -609,6 +619,68 @@ static int add_rule_capability(struct landlock_ruleset *const ruleset,
 	return 0;
 }
 
+static int check_exclude_name(const char *const name, size_t *const len_out)
+{
+	size_t len;
+
+	/* The attribute is fixed-size.  Reject a missing terminator. */
+	if (!memchr(name, '\0', LANDLOCK_NAME_MAX + 1))
+		return -EINVAL;
+
+	len = strnlen(name, LANDLOCK_NAME_MAX);
+	if (!len || len > NAME_MAX)
+		return -EINVAL;
+	if (memchr(name, '/', len))
+		return -EINVAL;
+	if (name[0] == '.' && (len == 1 || (len == 2 && name[1] == '.')))
+		return -EINVAL;
+
+	*len_out = len;
+	return 0;
+}
+
+static int add_rule_fs_exclude_name(struct landlock_ruleset *const ruleset,
+				    const void __user *const rule_attr,
+				    const u32 flags)
+{
+	struct landlock_fs_exclude_name_attr exclude_attr;
+	struct path path;
+	size_t name_len;
+	int err;
+	access_mask_t mask;
+
+	if (copy_from_user(&exclude_attr, rule_attr, sizeof(exclude_attr)))
+		return -EFAULT;
+
+	/*
+	 * An exclusion with no bits does not change the directory allow.
+	 * Reject it the same way as an empty path-beneath allow.
+	 */
+	if (!exclude_attr.excluded_access)
+		return -ENOMSG;
+
+	mask = ruleset->layer.handled.fs;
+	if ((exclude_attr.excluded_access | mask) != mask)
+		return -EINVAL;
+
+	if (flags & LANDLOCK_ADD_RULE_QUIET && !ruleset->quiet_access.fs)
+		return -EINVAL;
+
+	err = check_exclude_name(exclude_attr.name, &name_len);
+	if (err)
+		return err;
+
+	err = get_path_from_fd(exclude_attr.parent_fd, &path);
+	if (err)
+		return err;
+
+	err = landlock_append_fs_exclude(ruleset, &path, exclude_attr.name,
+					 name_len, exclude_attr.excluded_access,
+					 flags);
+	path_put(&path);
+	return err;
+}
+
 /**
  * sys_landlock_add_rule - Add a new rule to a ruleset
  *
@@ -616,7 +688,8 @@ static int add_rule_capability(struct landlock_ruleset *const ruleset,
  *		with the new rule.
  * @rule_type: Identify the structure type pointed to by @rule_attr:
  *             %LANDLOCK_RULE_PATH_BENEATH, %LANDLOCK_RULE_NET_PORT,
- *             %LANDLOCK_RULE_NAMESPACE, or %LANDLOCK_RULE_CAPABILITY.
+ *             %LANDLOCK_RULE_NAMESPACE, %LANDLOCK_RULE_CAPABILITY, or
+ *             %LANDLOCK_RULE_FS_EXCLUDE_NAME.
  * @rule_attr: Pointer to a rule (matching the @rule_type).
  * @flags: Must be 0 or %LANDLOCK_ADD_RULE_QUIET.
  *
@@ -639,6 +712,9 @@ static int add_rule_capability(struct landlock_ruleset *const ruleset,
  * - %EINVAL: A nonzero &landlock_capability_attr.permissions is not
  *   %LANDLOCK_PERMISSION_CAPABILITY_USE or is not handled by the ruleset;
  * - %EINVAL: &landlock_net_port_attr.port is greater than 65535;
+ * - %EINVAL: %LANDLOCK_RULE_FS_EXCLUDE_NAME name is empty, missing a
+ *   NUL, longer than %LANDLOCK_NAME_MAX, contains a slash, or is "."
+ *   or "..";
  * - %EINVAL: LANDLOCK_ADD_RULE_QUIET is passed but the ruleset has no
  *   quiet access bits set for the corresponding rule type.
  * - %ENOMSG: Empty accesses (e.g. &landlock_path_beneath_attr.allowed_access is
@@ -649,6 +725,8 @@ static int add_rule_capability(struct landlock_ruleset *const ruleset,
  * - %ENOMSG: &landlock_capability_attr.permissions is 0, or both
  *   &landlock_capability_attr.allowed_capabilities and
  *   &landlock_capability_attr.quiet_capabilities are 0;
+ * - %ENOMSG: &landlock_fs_exclude_name_attr.excluded_access is 0;
+ * - %ENOTDIR: %LANDLOCK_RULE_FS_EXCLUDE_NAME parent is not a directory;
  * - %EBADF: @ruleset_fd is not a file descriptor for the current thread, or a
  *   member of @rule_attr is not a file descriptor as expected;
  * - %EBADFD: @ruleset_fd is not a ruleset file descriptor, or a member of
@@ -685,6 +763,8 @@ SYSCALL_DEFINE4(landlock_add_rule, const int, ruleset_fd,
 		return add_rule_namespace(ruleset, rule_attr, flags);
 	case LANDLOCK_RULE_CAPABILITY:
 		return add_rule_capability(ruleset, rule_attr, flags);
+	case LANDLOCK_RULE_FS_EXCLUDE_NAME:
+		return add_rule_fs_exclude_name(ruleset, rule_attr, flags);
 	default:
 		return -EINVAL;
 	}
diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index 9a1d5b8aacb8..00d115b8b3c5 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -76,7 +76,7 @@ TEST(abi_version)
 	const struct landlock_ruleset_attr ruleset_attr = {
 		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE,
 	};
-	ASSERT_EQ(12, landlock_create_ruleset(NULL, 0,
+	ASSERT_EQ(13, landlock_create_ruleset(NULL, 0,
 					      LANDLOCK_CREATE_RULESET_VERSION));
 
 	ASSERT_EQ(-1, landlock_create_ruleset(&ruleset_attr, 0,
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 26acf6435b27..52adbe43e001 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -10974,4 +10974,203 @@ TEST_F(trace_layout1, check_rule_fs_empty_grant)
 	free(buf);
 }
 
+/*
+ * A directory path-beneath allow covers every descendant unless an
+ * exclude-name rule says otherwise.  The excluded name is denied when it
+ * already exists and when it is created after landlock_restrict_self().
+ * Rename and link fail closed: the excluded object must not become
+ * readable on an allowed path, and an allowed file must not take the
+ * excluded name.
+ *
+ * "auth.json" stays allowed.  A prefix such as auth* is a different rule
+ * and is not part of this interface.
+ */
+TEST_F(layout0, exclude_child_name)
+{
+	const char *const dir_path = TMP_DIR "/workspace";
+	const char *const hidden = TMP_DIR "/workspace/.env";
+	const char *const sibling = TMP_DIR "/workspace/notes.txt";
+	const char *const plain = TMP_DIR "/workspace/plain.txt";
+	const char *const nested = TMP_DIR "/workspace/secret";
+	const char *const inside = TMP_DIR "/workspace/secret/inside";
+	const char *const auth = TMP_DIR "/workspace/auth.json";
+	const char *const stolen = TMP_DIR "/workspace/stolen.txt";
+	const char *const moved = TMP_DIR "/workspace/other/moved.txt";
+	const char *const alias = TMP_DIR "/workspace/.env-alias";
+	const char *const created_sibling = TMP_DIR "/workspace/notes-new.txt";
+	const char *const later = TMP_DIR "/workspace/secret/later";
+	const char *const plain_renamed = TMP_DIR "/workspace/plain-renamed.txt";
+	const char *const sibling_link = TMP_DIR "/workspace/notes-link.txt";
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
+	int abi, ruleset_fd, dir_fd;
+
+	abi = landlock_create_ruleset(NULL, 0, LANDLOCK_CREATE_RULESET_VERSION);
+	ASSERT_LE(13, abi);
+
+	create_directory(_metadata, dir_path);
+	create_directory(_metadata, TMP_DIR "/workspace/other");
+	create_directory(_metadata, nested);
+	create_file(_metadata, hidden);
+	create_file(_metadata, sibling);
+	create_file(_metadata, plain);
+	create_file(_metadata, inside);
+	create_file(_metadata, auth);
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
+	ASSERT_LT(strlen(".env"), sizeof(exclude.name));
+	strcpy(exclude.name, ".env");
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+				       &exclude, 0));
+	strcpy(exclude.name, "secret");
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+				       &exclude, 0));
+	ASSERT_EQ(0, close(dir_fd));
+
+	enforce_ruleset(_metadata, ruleset_fd);
+	ASSERT_EQ(0, close(ruleset_fd));
+
+	ASSERT_EQ(EACCES, test_open(hidden, O_RDONLY));
+	ASSERT_EQ(EACCES, test_open(hidden, O_WRONLY));
+	ASSERT_EQ(0, test_open(sibling, O_RDONLY));
+	ASSERT_EQ(0, test_open(sibling, O_WRONLY));
+	ASSERT_EQ(0, test_open(auth, O_RDONLY));
+	ASSERT_EQ(EACCES, test_open(inside, O_RDONLY));
+	ASSERT_EQ(EACCES, test_open(inside, O_WRONLY));
+
+	ASSERT_EQ(-1, rename(hidden, stolen));
+	ASSERT_EQ(EACCES, errno);
+	ASSERT_EQ(ENOENT, test_open(stolen, O_RDONLY));
+	ASSERT_EQ(EACCES, test_open(hidden, O_RDONLY));
+
+	ASSERT_EQ(-1, rename(sibling, hidden));
+	ASSERT_EQ(EACCES, errno);
+	ASSERT_EQ(0, test_open(sibling, O_RDONLY));
+	ASSERT_EQ(EACCES, test_open(hidden, O_RDONLY));
+
+	ASSERT_EQ(-1, rename(hidden, moved));
+	ASSERT_EQ(EACCES, errno);
+	ASSERT_EQ(ENOENT, test_open(moved, O_RDONLY));
+
+	ASSERT_EQ(-1, link(hidden, alias));
+	ASSERT_EQ(EACCES, errno);
+	ASSERT_EQ(ENOENT, test_open(alias, O_RDONLY));
+
+	/*
+	 * link() to a name that already exists returns EEXIST before
+	 * Landlock.  Remove the excluded file first, then try to link an
+	 * allowed file onto that name.
+	 */
+	ASSERT_EQ(0, unlink(hidden));
+	ASSERT_EQ(-1, link(sibling, hidden));
+	ASSERT_EQ(EACCES, errno);
+	ASSERT_EQ(ENOENT, test_open(hidden, O_RDONLY));
+	ASSERT_EQ(0, test_open(sibling, O_RDONLY));
+
+	ASSERT_EQ(0, mknod(hidden, S_IFREG | 0700, 0));
+	ASSERT_EQ(EACCES, test_open(hidden, O_RDONLY));
+	ASSERT_EQ(EACCES, test_open(hidden, O_WRONLY));
+
+	ASSERT_EQ(0, mknod(created_sibling, S_IFREG | 0700, 0));
+	ASSERT_EQ(0, test_open(created_sibling, O_RDONLY));
+	ASSERT_EQ(0, test_open(created_sibling, O_WRONLY));
+
+	ASSERT_EQ(0, mknod(later, S_IFREG | 0700, 0));
+	ASSERT_EQ(EACCES, test_open(later, O_RDONLY));
+
+	ASSERT_EQ(0, rename(plain, plain_renamed));
+	ASSERT_EQ(0, test_open(plain_renamed, O_RDONLY));
+	ASSERT_EQ(0, link(sibling, sibling_link));
+	ASSERT_EQ(0, test_open(sibling_link, O_RDONLY));
+}
+
+TEST_F(layout0, exclude_child_name_inval)
+{
+	struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	struct landlock_fs_exclude_name_attr exclude = {
+		.excluded_access = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	int abi, ruleset_fd, fd;
+
+	abi = landlock_create_ruleset(NULL, 0, LANDLOCK_CREATE_RULESET_VERSION);
+	ASSERT_LE(13, abi);
+
+	create_directory(_metadata, TMP_DIR "/workspace");
+	create_file(_metadata, TMP_DIR "/workspace/file");
+
+	ruleset_fd =
+		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
+	ASSERT_LE(0, ruleset_fd);
+
+	fd = open(TMP_DIR "/workspace", O_PATH | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_LE(0, fd);
+	exclude.parent_fd = fd;
+
+	exclude.excluded_access = 0;
+	strcpy(exclude.name, "file");
+	ASSERT_EQ(-1, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+					&exclude, 0));
+	ASSERT_EQ(ENOMSG, errno);
+
+	exclude.excluded_access = LANDLOCK_ACCESS_FS_WRITE_FILE;
+	ASSERT_EQ(-1, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+					&exclude, 0));
+	ASSERT_EQ(EINVAL, errno);
+
+	exclude.excluded_access = LANDLOCK_ACCESS_FS_READ_FILE;
+	strcpy(exclude.name, ".");
+	ASSERT_EQ(-1, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+					&exclude, 0));
+	ASSERT_EQ(EINVAL, errno);
+
+	strcpy(exclude.name, "..");
+	ASSERT_EQ(-1, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+					&exclude, 0));
+	ASSERT_EQ(EINVAL, errno);
+
+	strcpy(exclude.name, "a/b");
+	ASSERT_EQ(-1, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+					&exclude, 0));
+	ASSERT_EQ(EINVAL, errno);
+
+	memset(exclude.name, 'a', sizeof(exclude.name));
+	ASSERT_EQ(-1, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+					&exclude, 0));
+	ASSERT_EQ(EINVAL, errno);
+	ASSERT_EQ(0, close(fd));
+
+	strcpy(exclude.name, "nope");
+	fd = open(TMP_DIR "/workspace/file", O_PATH | O_CLOEXEC);
+	ASSERT_LE(0, fd);
+	exclude.parent_fd = fd;
+	ASSERT_EQ(-1, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_FS_EXCLUDE_NAME,
+					&exclude, 0));
+	ASSERT_EQ(ENOTDIR, errno);
+
+	ASSERT_EQ(0, close(fd));
+	ASSERT_EQ(0, close(ruleset_fd));
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1

