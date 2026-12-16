Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416630;
	b=5Srg5V6yt7JPOdBtnBz6XeeittHY1dcOwKJwJiYLyI2/j518vxlunpE2S4chYDU8DSTI
	 e4GLlT7s1onIYykL1rqtSIugGlVAlPvORYMSo4Tbhc3LXIe2O3z1x7zxKMt8vFr+1O/nv
	 1kskIOSyEVE0psva53fmWJMmEXLTzBAZt4IVqcNdIRDoWd3d2u2xZVzhgcGhzJNQnRZA2
	 VluFOw6nhJTRYaz+fcIUkL6atpCBnSXlG3TaDRag7L7Tlif/LnuqW0SGujqxDqnJuwBXB
	 6sXGGHOygs0K2zm4LlASkT3tmRU7jgW2g5z4HqZ3cmAg9rY21+JiasSWUfarZpHLScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+lGDgEBIcNbwCZc4DshLmQn6g3qKwcon/+uSDYGs7QM=;
	b=dekWnLAgTC+Y9j8wLU5hXbKM9hJvYINfP+BAQQp0wpsBTTSdRJeuWxHrKeeEXYIRx5Q2
	 neEd/OvzGmhRpn6su72Sv1QYRnFx9xkVeLU922KSUZUovnkM4Y0Ubyi9wcZlbKkH8mU0T
	 gVzzMrpn2IxQjoFexH6Eyd+DFJfDOacqGbEymS7KlSoCkSrRp8B1ZTQhJ8NUxQM6agthm
	 C9UchPTo0u5/wJKHvrQ9zvfAGQE8GCy6FqYFFQAjT5xfBWLdiygxl0BS1W81e5UAOnE6z
	 HFYFSOcCC5lXoh5Wppkz58CpbbPiRV5R9GslVFaDZYK+3IUhDMs/xpVDtH8uB8fmjug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AncmwJkI;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8700606D6CA
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 10:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8700606D6CA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AncmwJkI
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921d44e2cebso22725246d6.2
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 02:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416629; x=1798021429; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+lGDgEBIcNbwCZc4DshLmQn6g3qKwcon/+uSDYGs7QM=;
        b=AncmwJkI/TDqaad5qJOqE4nrdeUfIShXSUTgMD5h8mBG1n15yhei7ENWu8G+AkmBvp
         SQB2xFVgo/019jaqnRtd7UAyurwfbbkeb9F1bwBxizCfBoYcwPUqaJEtM2Eqx3Ziwlbs
         tFAsmkTVNb7lvph/0QpvGulDQ/0v0jTpHORYaLrNp8ZILY1Qrpu4rrHPEPRDCC5o/CAV
         3YbIUPH19NogFd9pTWjsF4I2J1nZtu8G1fE84HQpWfUXb8XqB2qwxZGAyUF3m+98kZ7X
         mJlMp6mUBhWvYI8zRH4Ph1ng8nCrWjXdp0IzZWsMtE3KBrPa5/kByYVHQar96PftZfrP
         A9Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416629; x=1798021429;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+lGDgEBIcNbwCZc4DshLmQn6g3qKwcon/+uSDYGs7QM=;
        b=ULOq9JA+BZ5MOTjw/TbNRSVggzdTKVJ72VhuMDB+L7FGvFjz68o7LNtmjXFXMKB/JT
         ZGEopSOdUorxHJWdEYYOUQof7OLcWl5vcOS3k9tcJuXUd7bhIKeycVBtpJQ/Ka6JA/qo
         WCqIdp+pRWhXDflQsMUKwPvUA53ZULSiTEInwC8+04ImPRVl9jGLotB8MZy5oN4YkKFm
         fv4TYTfs+OQgy/ZHaYUQNrKuyvzia0owsGxcxC/gFpBrMOWmljpsg9lBg9RD9vkxhv+g
         G99WM+gmZua40ndHUi2kZaMmH53CYXXIT9+fUPd+KgxdTeyO4hfoHEMHd4w/D30i7DVy
         2R9w==
X-Forwarded-Encrypted: i=1; AL+hErG7nwKx0WVUuEKI2eIVDnWUXkqH7lSUWywaP1QK3W1OTrt50U+04gLAeydSffwxdyOGhwj9inGzPGkvLgB3o8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRRIWPnf4Xh3tIZyGibBlO4lJXaQTLvPr2zVyXUwl6N4I2yKwr
	UsZGhI61kthB82Fuh0bnPAoTPX6BOvgnOKKdbqqUqzNLJvZI2iyzxnu/554wBmiXo4ZMNaCrx+V
	+NQ==
X-Received: from qtuu9-n1.prod.google.com ([2002:a05:622a:aa49:10b0:535:30f8:65ca])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:350:b0:55d:b673:cbbb
 with SMTP id d75a77b69052e-5603ff78524mr29421821cf.54.1797416628613; Wed, 16
 Dec 2026 02:23:48 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:30 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-14-stani@google.com>
Subject: [PATCH iwl-next v2 13/14] idpf: psp: add support for psp tx key insertion
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Daniel Zahka <daniel.zahka@gmail.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add support for inserting TX keys into the SADB:
- Introduce struct virtchnl2_insert_psp_key and
  struct virtchnl2_psp_insert_keys_request.
- Add the insert queue, a list of the TX keys to insert with their SPI
  and key.
- Implement idpf_send_insert_psp_keys(), called from the PSP work,
  which inserts up to IDPF_PSP_INSERT_KEYS_MAX (101) queued TX keys
  with one asynchronous request. A request that couldn't be sent puts
  its keys back in the queue, they are sent again after a delay.
- Implement its response callback idpf_psp_insert_keys_cb(): the CP
  inserts the keys in request order and stops at the first failure,
  the keys without a valid SA index in the reply are failed. The
  callback queues the work again for the next request, so the work
  doesn't wait for the insertion reply. The deletion request stays
  synchronous: the next pass of the work waits for its reply. The
  callback stops the insert request timer under insert_lock, so that it
  can't stop the timer of the next request.
- The keys are wiped once the request completed, the request buffer is
  freed with kfree_sensitive() by idpf_send_mb_msg_kfree().

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_psp.c    |  16 ++
 .../net/ethernet/intel/idpf/idpf_psp_def.h    |  12 +-
 .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 194 ++++++++++++++++++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |   1 +
 .../intel/idpf/idpf_psp_virtchnl_def.h        |   4 +
 include/linux/net/intel/virtchnl2.h           |  35 ++++
 6 files changed, 261 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
index 26527b27678c..bee8577845d6 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -51,6 +51,9 @@ void idpf_cancel_psp_work(struct idpf_adapter *adapter)
  *
  * Send at most one request of each kind. The work is queued again when there
  * is more to do, or after a delay when a request couldn't be sent.
+ *
+ * Only the insertion request is asynchronous. The deletion request is
+ * synchronous: the next pass of the work waits for its reply.
  */
 static void idpf_psp_work(struct work_struct *work)
 {
@@ -65,6 +68,7 @@ static void idpf_psp_work(struct work_struct *work)
 	    test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
 		return;
 
+	idpf_send_insert_psp_keys(adapter);
 	if (idpf_send_delete_psp_keys(adapter))
 		idpf_queue_psp_work(adapter);
 }
@@ -201,6 +205,7 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 		INIT_DELAYED_WORK(&psp->work, idpf_psp_work);
 		spin_lock_init(&psp->insert_lock);
 		timer_setup(&psp->insert_timer, idpf_psp_insert_timeout, 0);
+		INIT_LIST_HEAD(&psp->ins_list);
 		psp->initialized = true;
 	}
 
@@ -270,6 +275,8 @@ void idpf_psp_quiesce(struct idpf_adapter *adapter)
 	spin_lock_bh(&psp->insert_lock);
 	req = psp->insert_req;
 	psp->insert_req = NULL;
+	list_splice_init(&psp->ins_list, &keys);
+	WRITE_ONCE(psp->ins_queued, 0);
 	spin_unlock_bh(&psp->insert_lock);
 
 	if (req) {
@@ -280,6 +287,12 @@ void idpf_psp_quiesce(struct idpf_adapter *adapter)
 		kfree(req);
 	}
 
+	list_for_each_entry_safe(key, tmp, &keys, ins_node) {
+		list_del_init(&key->ins_node);
+		idpf_psp_tx_key_failed(adapter, key);
+		idpf_psp_tx_key_put(key);
+	}
+
 	/* The mailbox task can still queue deletions, e.g. of late insertions */
 	spin_lock_bh(&psp->del_lock);
 	psp->del_stopped = true;
@@ -327,6 +340,7 @@ struct idpf_psp_tx_key *idpf_psp_tx_key_alloc(void)
 	key->idx = IDPF_PSP_IDX_IN_PROG;
 	key->hw_idx = IDPF_PSP_IDX_NONE;
 	INIT_LIST_HEAD(&key->del_node);
+	INIT_LIST_HEAD(&key->ins_node);
 
 	return key;
 }
@@ -340,6 +354,8 @@ static void idpf_psp_tx_key_free(struct kref *ref)
 	struct idpf_psp_tx_key *key = container_of(ref, struct idpf_psp_tx_key,
 						   ref);
 
+	/* In case the key was never copied into an insert request */
+	memzero_explicit(key->key, sizeof(key->key));
 	/* The TX path may still read the SA index of the key */
 	kfree_rcu(key, rcu);
 }
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
index 1af08092e8f8..e503f3cd6cfe 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -39,6 +39,9 @@
  * @idx: SA index the TX path uses, or IDPF_PSP_IDX_IN_PROG,
  *	 IDPF_PSP_IDX_ERROR or IDPF_PSP_IDX_DELETED. Read without @lock.
  * @hw_idx: SA index of the key in the SADB, IDPF_PSP_IDX_NONE if it has none
+ * @spi: SPI of the key
+ * @key: the key, wiped once copied into the insert request
+ * @ins_node: entry in the insert queue, see idpf_psp_queue_insert()
  * @del_node: entry in the delete queue, see idpf_psp_queue_delete()
  * @del_single: delete @hw_idx in a request of its own, after a request that
  *		failed
@@ -49,6 +52,9 @@ struct idpf_psp_tx_key {
 	spinlock_t lock;		/* protects the SA indexes and tx_queue */
 	u32 idx;
 	u32 hw_idx;
+	__be32 spi;
+	u8 key[VIRTCHNL2_PSP_KEY_SIZE_V0];
+	struct list_head ins_node;
 	struct list_head del_node;
 	bool del_single;
 	struct rcu_head rcu;
@@ -115,10 +121,12 @@ struct idpf_psp_rx_key {
  *		 core init
  * @wq: workqueue of @work
  * @work: sends the insertion and deletion requests
- * @insert_lock: protects @insert_req
+ * @insert_lock: protects @insert_req, @ins_list and @ins_queued
  * @insert_req: the VIRTCHNL2_OP_PSP_INSERT_KEYS request in flight, if any
  * @insert_timer: makes the mailbox task time out a lost insert request,
  *		  see idpf_psp_insert_timeout()
+ * @ins_list: TX keys queued for insertion
+ * @ins_queued: number of keys in @ins_list
  * @keys_allocated: RX keys allocated
  * @keys_inserted: TX keys inserted into the SADB
  * @insert_errors: TX keys whose insertion failed
@@ -160,6 +168,8 @@ struct idpf_adapter_psp {
 	spinlock_t insert_lock;		/* protects the insertions */
 	struct idpf_psp_insert_req *insert_req;
 	struct timer_list insert_timer;
+	struct list_head ins_list;
+	u32 ins_queued;
 	atomic_t keys_allocated;
 	atomic_t keys_inserted;
 	atomic_t insert_errors;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
index d0b2727e4153..846d5047cbfc 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
@@ -555,6 +555,83 @@ bool idpf_send_delete_psp_keys(struct idpf_adapter *adapter)
 	return false;
 }
 
+/**
+ * idpf_psp_insert_keys_cb - VIRTCHNL2_OP_PSP_INSERT_KEYS response callback
+ * @ctx: struct idpf_psp_insert_req of the request
+ * @buff: reply, NULL if the request timed out
+ * @status: 0 on success, -EFAULT if the CP failed the request, -ETIMEDOUT if
+ *	    the request timed out
+ *
+ * libie calls the response callback once per request that was sent, except on
+ * shutdown, see idpf_psp_quiesce(). It is called from the mailbox task with the
+ * transaction locked, it must not sleep. The CP inserts the keys in request
+ * order and stops at the first failure: the keys without an SA index in the
+ * reply failed.
+ */
+static void idpf_psp_insert_keys_cb(void *ctx, struct kvec *buff, int status)
+{
+	const struct virtchnl2_psp_insert_keys_response *resp = NULL;
+	struct idpf_psp_insert_req *req = ctx;
+	struct idpf_adapter *adapter = req->adapter;
+	struct idpf_adapter_psp *psp = &adapter->psp;
+	u32 i, num_sa_indexes = 0;
+
+	if (!status) {
+		size_t reply_sz = buff && buff->iov_base ? buff->iov_len : 0;
+
+		if (reply_sz >= sizeof(*resp)) {
+			resp = buff->iov_base;
+			num_sa_indexes = min3(le32_to_cpu(resp->num_sa_indexes),
+					      (u32)((reply_sz - sizeof(*resp)) /
+						    sizeof(resp->sa_indexes[0])),
+					      req->num_keys);
+		} else {
+			net_warn_ratelimited("%s: short reply %zu\n", __func__,
+					     reply_sz);
+		}
+	} else {
+		net_warn_ratelimited("%s: request %s\n", __func__,
+				     status == -ETIMEDOUT ? "timed out" :
+							    "failed");
+	}
+
+	spin_lock_bh(&psp->insert_lock);
+	if (psp->insert_req == req) {
+		/* Under insert_lock: the PSP work arms the timer for the next
+		 * request once insert_req is clear
+		 */
+		timer_delete(&psp->insert_timer);
+		psp->insert_req = NULL;
+	}
+	spin_unlock_bh(&psp->insert_lock);
+
+	for (i = 0; i < req->num_keys; i++) {
+		struct idpf_psp_tx_key *key = req->keys[i];
+		u32 saidx = IDPF_PSP_IDX_NONE;
+
+		if (i < num_sa_indexes)
+			saidx = le32_to_cpu(resp->sa_indexes[i]);
+
+		if (idpf_psp_saidx_ok(adapter, saidx)) {
+			idpf_psp_tx_key_inserted(adapter, key, saidx);
+		} else {
+			if (i < num_sa_indexes)
+				net_warn_ratelimited("%s: invalid SA index %u\n",
+						     __func__, saidx);
+			idpf_psp_tx_key_failed(adapter, key);
+		}
+
+		/* The key was copied into the request */
+		memzero_explicit(key->key, sizeof(key->key));
+		idpf_psp_tx_key_put(key);
+	}
+
+	kfree(req);
+
+	/* Send the next request */
+	idpf_queue_psp_work(adapter);
+}
+
 /**
  * idpf_psp_insert_late - Delete the SA indexes of a late insertion reply
  * @adapter: Driver specific private structure
@@ -596,6 +673,123 @@ static void idpf_psp_insert_late(struct idpf_adapter *adapter,
 	}
 }
 
+/**
+ * idpf_psp_insert_requeue - Queue the TX keys of an unsent request again
+ * @adapter: Driver specific private structure
+ * @req: insert request that couldn't be sent
+ *
+ * The keys are sent again after a delay, see idpf_retry_psp_work().
+ */
+static void idpf_psp_insert_requeue(struct idpf_adapter *adapter,
+				    struct idpf_psp_insert_req *req)
+{
+	struct idpf_adapter_psp *psp = &adapter->psp;
+	u32 i;
+
+	spin_lock_bh(&psp->insert_lock);
+	if (psp->insert_req == req)
+		psp->insert_req = NULL;
+	/* In request order, at the head of the queue */
+	for (i = req->num_keys; i; i--)
+		list_add(&req->keys[i - 1]->ins_node, &psp->ins_list);
+	WRITE_ONCE(psp->ins_queued, psp->ins_queued + req->num_keys);
+	spin_unlock_bh(&psp->insert_lock);
+
+	kfree(req);
+	idpf_retry_psp_work(adapter);
+}
+
+/**
+ * idpf_send_insert_psp_keys - Insert queued TX keys into the SADB
+ * @adapter: Driver specific private structure
+ *
+ * Send one asynchronous VIRTCHNL2_OP_PSP_INSERT_KEYS request for the TX keys
+ * queued by idpf_psp_queue_insert(), at most as many as fit in one message.
+ * At most one request is in flight: the response callback queues the PSP work
+ * again, see idpf_psp_insert_keys_cb(). Called from the PSP work.
+ */
+void idpf_send_insert_psp_keys(struct idpf_adapter *adapter)
+{
+	struct libie_ctlq_xn_send_params xn_params = {
+		.chnl_opcode	= VIRTCHNL2_OP_PSP_INSERT_KEYS,
+		.timeout_ms	= IDPF_VC_XN_PSP_RESPONSE_TIMEOUT_MSEC,
+		.resp_cb	= idpf_psp_insert_keys_cb,
+	};
+	struct virtchnl2_psp_insert_keys_request *key_req;
+	struct idpf_adapter_psp *psp = &adapter->psp;
+	struct idpf_psp_insert_req *req;
+	u32 i, num_keys;
+	size_t buf_size;
+	int err;
+
+	BUILD_BUG_ON(struct_size_t(struct virtchnl2_psp_insert_keys_request,
+				   keys, IDPF_PSP_INSERT_KEYS_MAX) >
+		     LIBIE_CTLQ_MAX_BUF_LEN);
+
+	spin_lock_bh(&psp->insert_lock);
+	num_keys = psp->insert_req ? 0 :
+		   min_t(u32, psp->ins_queued, IDPF_PSP_INSERT_KEYS_MAX);
+	spin_unlock_bh(&psp->insert_lock);
+	if (!num_keys)
+		return;
+
+	req = kzalloc(struct_size(req, keys, num_keys), GFP_KERNEL);
+	if (!req) {
+		idpf_retry_psp_work(adapter);
+		return;
+	}
+
+	req->adapter = adapter;
+
+	/* Keys may have been deleted meanwhile */
+	spin_lock_bh(&psp->insert_lock);
+	req->num_keys = min(num_keys, psp->ins_queued);
+	for (i = 0; i < req->num_keys; i++) {
+		req->keys[i] = list_first_entry(&psp->ins_list,
+						struct idpf_psp_tx_key,
+						ins_node);
+		list_del_init(&req->keys[i]->ins_node);
+	}
+	WRITE_ONCE(psp->ins_queued, psp->ins_queued - req->num_keys);
+	if (req->num_keys)
+		psp->insert_req = req;
+	spin_unlock_bh(&psp->insert_lock);
+
+	if (!req->num_keys) {
+		kfree(req);
+		return;
+	}
+
+	buf_size = struct_size(key_req, keys, req->num_keys);
+	key_req = kzalloc(buf_size, GFP_KERNEL);
+	if (!key_req) {
+		idpf_psp_insert_requeue(adapter, req);
+		return;
+	}
+
+	key_req->vport_id = cpu_to_le32(READ_ONCE(psp->vport_id));
+	key_req->num_keys = cpu_to_le32(req->num_keys);
+	/* key_req->domain stays zeroed: VIRTCHNL2_PSP_DOMAIN_NONE */
+	for (i = 0; i < req->num_keys; i++) {
+		key_req->keys[i].spi = cpu_to_le32(be32_to_cpu(req->keys[i]->spi));
+		key_req->keys[i].key_type = VIRTCHNL2_PSP_KEY_TYPE_V0;
+		memcpy(key_req->keys[i].v0_key, req->keys[i]->key,
+		       VIRTCHNL2_PSP_KEY_SIZE_V0);
+	}
+
+	/* The request can complete as soon as it is sent */
+	xn_params.send_ctx = req;
+	idpf_psp_insert_timer_arm(adapter, xn_params.timeout_ms);
+	err = idpf_send_mb_msg_kfree(adapter, &xn_params, key_req, buf_size);
+	if (err) {
+		/* libie only calls the response callback of sent requests */
+		timer_delete(&psp->insert_timer);
+		net_warn_ratelimited("%s: request not sent: %d\n", __func__,
+				     err);
+		idpf_psp_insert_requeue(adapter, req);
+	}
+}
+
 /**
  * idpf_psp_recv_late_reply - Handle a late reply to a PSP request
  * @adapter: Driver specific private structure
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
index c8b243fed34a..cab0c6a6c02c 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
@@ -17,5 +17,6 @@ int idpf_psp_rotation_request(struct idpf_adapter *adapter, u32 *cp_gen);
 int idpf_send_get_psp_stats(struct idpf_adapter *adapter,
 			    struct virtchnl2_psp_global_stats_response *stats);
 bool idpf_send_delete_psp_keys(struct idpf_adapter *adapter);
+void idpf_send_insert_psp_keys(struct idpf_adapter *adapter);
 
 #endif /* !_IDPF_PSP_VIRTCHNL_H_ */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h
index 69a61fa421e0..76b00946119b 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h
@@ -12,6 +12,10 @@
 /* PSP key insertion and deletion requests must fit in one mailbox buffer,
  * which limits the number of TX keys and SA indexes per request.
  */
+#define IDPF_PSP_INSERT_KEYS_MAX					\
+	((LIBIE_CTLQ_MAX_BUF_LEN -					\
+	  sizeof(struct virtchnl2_psp_insert_keys_request)) /		\
+	 sizeof(struct virtchnl2_insert_psp_key))
 #define IDPF_PSP_DELETE_KEYS_MAX					\
 	((LIBIE_CTLQ_MAX_BUF_LEN -					\
 	  sizeof(struct virtchnl2_psp_delete_keys_request)) /		\
diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/intel/virtchnl2.h
index a0a6c840b273..223792853db4 100644
--- a/include/linux/net/intel/virtchnl2.h
+++ b/include/linux/net/intel/virtchnl2.h
@@ -1990,6 +1990,41 @@ struct virtchnl2_psp_allocate_keys_response {
 };
 VIRTCHNL2_CHECK_STRUCT_LEN(16, virtchnl2_psp_allocate_keys_response);
 
+/**
+ * struct virtchnl2_insert_psp_key - PSP TX key entry to insert into SADB
+ * @spi: Security parameter index
+ * @key_type: See enum virtchnl2_psp_key_type
+ * @pad: Reserved/padding
+ * @v0_key: 128-bit key for V0
+ * @v1_key: 256-bit key for V1
+ */
+struct virtchnl2_insert_psp_key {
+	__le32 spi;
+	u8 key_type;
+	u8 pad[3];
+	union {
+		u8 v0_key[VIRTCHNL2_PSP_KEY_SIZE_V0];
+		u8 v1_key[VIRTCHNL2_PSP_KEY_SIZE_V1];
+	};
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(40, virtchnl2_insert_psp_key);
+
+/**
+ * struct virtchnl2_psp_insert_keys_request - Insert PSP TX keys request
+ * @vport_id: Virtual port ID
+ * @num_keys: Number of keys to insert
+ * @domain: Key domain, must be zero-filled if VIRTCHNL2_CAP_PSP_DOMAIN was
+ *	    not granted
+ * @keys: Flexible array of keys to insert
+ */
+struct virtchnl2_psp_insert_keys_request {
+	__le32 vport_id;
+	__le32 num_keys;
+	struct virtchnl2_psp_key_domain domain;
+	struct virtchnl2_insert_psp_key keys[] __counted_by_le(num_keys);
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(24, virtchnl2_psp_insert_keys_request);
+
 /**
  * struct virtchnl2_psp_insert_keys_response - Insert PSP TX keys response
  * @vport_id: Virtual port ID
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

