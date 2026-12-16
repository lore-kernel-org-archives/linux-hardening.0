Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416629;
	b=hQIWDLJpYnKZD/z7oN4b06MVpURHp6E9geO9ab7Eqro0C4lZ3cH5JdgWZroMuMxqxVC1
	 kQBJj1xwCNQRBirDodWCDxq7Z39pM7vFHC38g30LLtFUBRULVlwYtmCPQEqOTqwgZ7gd1
	 nFhOP7YucpWJP4S0kaikipnQGvkutQVbNcLJI5xmJuaB2U/w4khyHWl7xX2Ir6OmyGZ2W
	 8XGcFMjbcliFq1VW+er3wHkZlfCNCVL1n4YuFTHE9MpQlzzibirO5CgLkD/RMX2giI4+X
	 aeDw2qH//NvIYjDf3Ld5a4JiBYa1FFff1atJqMqr11tk13TcgrdcYCS6S3H9QZJezuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sS0spyYM8BhAOG6l2Sb7xMk6wRQ28mcYGKtUBtsjjGk=;
	b=BDmzu55mFCWavZj8vl0hwJxqv1jhDoF7xVymDpeDOwYMwDJo7fcqsk+GoQoCy6cqIXDe
	 U2yNjIi9VVfVFfaFzG4hrG6ABwdrghDmwxZYRUAjBwpAAvJAfkZLa1LDx1cgQje6M/XWw
	 QMwBSX2zUNXnBT7c6U/ojRGin8dqHT+8vO2KRX+5JNnoQWCrQwLwJpkHxds2hlJW6vu4w
	 alBw15qRKDq1RY+71Cdf+b5ttaN68J0sQemELA7z579joYoQpfeWV3FJ22C1t6mDtUUB0
	 JOubUdW+XPNQJzLpTVvTTbPkhww4y0KseLvnMduF32I6HtdtnN9LS2z5txBSjk5UDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EIgKKCJJ;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8725460A6F52
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 10:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8725460A6F52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EIgKKCJJ
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso318925685a.1
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 02:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416627; x=1798021427; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sS0spyYM8BhAOG6l2Sb7xMk6wRQ28mcYGKtUBtsjjGk=;
        b=EIgKKCJJlFFAIwC1nAenasnq3MzQmTYAlY4sAAIPqk6PxCL2dtn4uReNzic50Dkzjr
         emyFBK5wrqCh5LCJE5OPI8EDTo6Zlinxw0aSWCgcSW4rpvkKrOzC/a0ozrl4Q6gWlroX
         t5EvgLNHSu2ljjLvidgZXK5yBQrpGC7vhHM/7Yi+hSRe+ZccMauOtqc8/OsjaqQLTBxc
         7LAVWQmJgVxZ6eequofOL1TIlM39ySfNyGOxKh2DWhYi6HkWsNJ7Rc1qrJ1pPQNA3mqA
         J7EASEPO5C4t0v97nWydqYUjEG9vhvSX8ATvmaVXAcA2yYGZfikyGsM2Vm3OnWGrJWQK
         Kg8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416627; x=1798021427;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sS0spyYM8BhAOG6l2Sb7xMk6wRQ28mcYGKtUBtsjjGk=;
        b=J7HpD2DfNYXrKIqgZ0M2LX4JwxPhaT7SgtoUuhIFGq4aMPhHa2LuhJZdBbovNWT9s6
         WLSHBz2pEwz4iWuQSdiV+5JCZ9hW1lzDQG2g/vxTgSFR+tDEgj4vUsqpHsbxm8smSi7d
         9BClhtXoDy92eFUr+CzW2HH+oUmwOswH+Zmu5cR75AFPOz5/FatZGnwFbvjGp4PSc7Se
         SC85fpZiW35xFW2r0JvOa2f+UJklhJA34WScYR27aW/MLBzlSZKOVPrnyLgXonB2gyll
         rkLlf4f0LN5DS2ZPL3Xrm3hU0pwxtdtpTHzyMuDODH5d9ZG56eEt5aAqSzYewlmvA8KT
         +/NA==
X-Forwarded-Encrypted: i=1; AL+hErFhe+QsQOG7Q4nQbIWGaiO5ie53xVLOdUjgfRtNFXhx51VqxLqRWsOU7b9w6gVcimLwDzVNUKCKj+aAbNukVs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPoAHsc1iXlXvcbpy7SdIyURJnhoy9hRsNTjnmGvf2XqNiO/57
	Hc2OVNGaJO/6xxW4utBLCDSUQSlN0joXOr32Tg3/yDT5F1oi1Zv7pTrU1BsN+wbXNfKD0Z4w+qz
	hsA==
X-Received: from qknpc19.prod.google.com ([2002:a05:620a:8413:b0:940:9275:c508])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a8cb:10b0:93b:e5e9:23d9
 with SMTP id af79cd13be357-94d4762fb6emr286345285a.23.1797416627248; Wed, 16
 Dec 2026 02:23:47 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:28 +0000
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
Message-ID: <20261216102331.1525250-12-stani@google.com>
Subject: [PATCH iwl-next v2 11/14] idpf: psp: add support for psp tx key deletion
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

Add support for deleting TX keys from the SADB:
- Introduce VIRTCHNL2_OP_PSP_DELETE_KEYS (562) and
  struct virtchnl2_psp_delete_keys_request/_response.
- Add the delete queue, filled by idpf_psp_queue_delete(): a list of
  the TX keys whose SA index (hw_idx) must be deleted, which holds a
  reference on them. No deletion is queued during a reset or remove,
  as the SADB is flushed then.
- Implement idpf_send_delete_psp_keys(), which deletes up to
  IDPF_PSP_DELETE_KEYS_MAX (1018) SA indexes per request:
  - the SA indexes of a request the CP failed, e.g. because of an
    invalid SA index, are retried once each on their own;
  - only the num_sa_indexes_deleted SA indexes of the reply are
    removed, the others are counted as lost;
  - a request that timed out is not sent again, as the CP may have
    processed it: its SA indexes are counted as lost. A late reply,
    passed by libie to idpf_recv_event_msg(), moves the deleted ones
    to removed, at most the SA indexes counted as lost. A late reply
    received while a request is in flight may be the reply of that
    request once it timed out: the SA indexes beyond the ones counted
    as lost are held back, and counted once the request settled if it
    timed out. The counters are reset under del_lock, as the mailbox
    task runs during the core init;
  - a request that couldn't be sent is queued again.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_psp.c    |  44 ++++
 drivers/net/ethernet/intel/idpf/idpf_psp.h    |   3 +
 .../net/ethernet/intel/idpf/idpf_psp_def.h    |  30 +++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 240 +++++++++++++++++-
 .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |   1 +
 .../intel/idpf/idpf_psp_virtchnl_def.h        |  17 ++
 include/linux/net/intel/virtchnl2.h           |  30 +++
 7 files changed, 364 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h

diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
index 59a3e45b07cc..ba7e1dc567c6 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -100,6 +100,21 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 		return;
 	}
 
+	/* Initialized the first time PSP is negotiated */
+	if (!psp->initialized) {
+		spin_lock_init(&psp->del_lock);
+		INIT_LIST_HEAD(&psp->del_list);
+		psp->initialized = true;
+	}
+
+	/* Under del_lock: a late deletion reply may be handled meanwhile */
+	spin_lock_bh(&psp->del_lock);
+	psp->del_in_flight = false;
+	psp->del_late = 0;
+	atomic_set(&psp->keys_removed, 0);
+	atomic_set(&psp->keys_lost, 0);
+	spin_unlock_bh(&psp->del_lock);
+
 	/* The next PSP device starts at generation 0, the master keys of the
 	 * CP are learned again
 	 */
@@ -111,6 +126,7 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 
 	/* The counters cover the time since the core init */
 	atomic_set(&psp->keys_allocated, 0);
+	atomic_set(&psp->del_retries, 0);
 
 	WRITE_ONCE(psp->enabled, true);
 }
@@ -131,6 +147,8 @@ struct idpf_psp_tx_key *idpf_psp_tx_key_alloc(void)
 	kref_init(&key->ref);
 	spin_lock_init(&key->lock);
 	key->idx = IDPF_PSP_IDX_IN_PROG;
+	key->hw_idx = IDPF_PSP_IDX_NONE;
+	INIT_LIST_HEAD(&key->del_node);
 
 	return key;
 }
@@ -166,6 +184,32 @@ void idpf_psp_tx_key_put(struct idpf_psp_tx_key *key)
 	kref_put(&key->ref, idpf_psp_tx_key_free);
 }
 
+/**
+ * idpf_psp_queue_delete - Queue the deletion of the SA index of a TX key
+ * @adapter: private data struct
+ * @key: the TX key, whose hw_idx is the SA index to delete
+ *
+ * The deletion requests are sent by the PSP work, which releases the
+ * reference taken on @key once the SA index was deleted, see
+ * idpf_send_delete_psp_keys(). No deletion is queued during a reset or
+ * remove: the SADB is flushed by the reset, and by the function reset on
+ * remove.
+ */
+void idpf_psp_queue_delete(struct idpf_adapter *adapter,
+			   struct idpf_psp_tx_key *key)
+{
+	struct idpf_adapter_psp *psp = &adapter->psp;
+
+	if (idpf_is_reset_in_prog(adapter) ||
+	    test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
+		return;
+
+	idpf_psp_tx_key_get(key);
+	spin_lock_bh(&psp->del_lock);
+	list_add_tail(&key->del_node, &psp->del_list);
+	spin_unlock_bh(&psp->del_lock);
+}
+
 /**
  * idpf_psp_set_config - Set the PSP device configuration
  * @psd: PSP device
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.h b/drivers/net/ethernet/intel/idpf/idpf_psp.h
index cf67064ee023..1a49a4961494 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.h
@@ -46,6 +46,9 @@ static inline bool idpf_psp_idx_valid(u32 idx)
 	return idx <= IDPF_PSP_IDX_MAX;
 }
 
+void idpf_psp_queue_delete(struct idpf_adapter *adapter,
+			   struct idpf_psp_tx_key *key);
+
 #else /* !CONFIG_INET_PSP */
 
 static inline void idpf_psp_init(struct idpf_adapter *adapter) { }
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
index bb83441bcca3..2a3e99f3ad53 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -4,10 +4,13 @@
 #define _IDPF_PSP_DEF_H_
 
 #include <linux/kref.h>
+#include <linux/list.h>
 #include <linux/spinlock.h>
 #include <linux/net/intel/virtchnl2.h>
 #include <net/psp.h>
 
+#include "idpf_psp_virtchnl_def.h"
+
 /* SA index widths supported by the driver, negotiated per adapter with
  * VIRTCHNL2_OP_CRYPTO_GET_CAPS, see idpf_psp_negotiate_caps().
  */
@@ -33,12 +36,19 @@
  * @lock: protects @idx and @hw_idx updates, and @tx_queue
  * @idx: SA index the TX path uses, or IDPF_PSP_IDX_IN_PROG,
  *	 IDPF_PSP_IDX_ERROR or IDPF_PSP_IDX_DELETED. Read without @lock.
+ * @hw_idx: SA index of the key in the SADB, IDPF_PSP_IDX_NONE if it has none
+ * @del_node: entry in the delete queue, see idpf_psp_queue_delete()
+ * @del_single: delete @hw_idx in a request of its own, after a request that
+ *		failed
  * @rcu: for freeing the key after the RCU readers of the TX path
  */
 struct idpf_psp_tx_key {
 	struct kref ref;
 	spinlock_t lock;		/* protects the SA indexes and tx_queue */
 	u32 idx;
+	u32 hw_idx;
+	struct list_head del_node;
+	bool del_single;
 	struct rcu_head rcu;
 };
 
@@ -75,7 +85,19 @@ struct idpf_psp_rx_key {
  * @stats: last PSP device statistics read with
  *	   VIRTCHNL2_OP_GET_PSP_STATS, protected by the PSP device
  *	   lock, see idpf_psp_get_stats()
+ * @initialized: the locks and lists below were initialized, the first time
+ *		 PSP was negotiated
+ * @del_lock: protects @del_list, @del_in_flight and @del_late
+ * @del_list: TX keys whose SA index is queued for deletion
+ * @del_in_flight: a deletion request is in flight, see
+ *		   idpf_send_delete_psp_keys()
+ * @del_late: SA indexes reported deleted by late replies received while
+ *	      @del_in_flight, beyond the ones counted as lost, see
+ *	      idpf_psp_recv_late_reply()
  * @keys_allocated: RX keys allocated
+ * @keys_removed: SA indexes deleted
+ * @keys_lost: SA indexes that couldn't be deleted
+ * @del_retries: SA indexes retried after a failed deletion request
  * @psp_dev: the PSP device, see idpf_psp_register()
  * @caps: capabilities of @psp_dev
  */
@@ -99,7 +121,15 @@ struct idpf_adapter_psp {
 		u64 tx_error;
 		u64 tx_inv_sa;
 	} stats;
+	bool initialized;
+	spinlock_t del_lock;		/* protects the deletions */
+	struct list_head del_list;
+	bool del_in_flight;
+	u32 del_late;
 	atomic_t keys_allocated;
+	atomic_t keys_removed;
+	atomic_t keys_lost;
+	atomic_t del_retries;
 	struct psp_dev *psp_dev;
 	struct psp_dev_caps caps;
 };
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
index cf4f6ee65fab..6b1b48ddc200 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
@@ -339,13 +339,231 @@ int idpf_send_get_psp_stats(struct idpf_adapter *adapter,
 	return err;
 }
 
+/**
+ * idpf_psp_keys_deleted - Count SA indexes counted as lost as deleted
+ * @adapter: Driver specific private structure
+ * @deleted: number of SA indexes the CP deleted
+ *
+ * Called with del_lock held, which serializes it with the reset of the
+ * counters by idpf_psp_init().
+ *
+ * Return: number of SA indexes counted as deleted, at most the ones counted
+ * as lost.
+ */
+static u32 idpf_psp_keys_deleted(struct idpf_adapter *adapter, u32 deleted)
+{
+	struct idpf_adapter_psp *psp = &adapter->psp;
+	u32 sub;
+
+	lockdep_assert_held(&psp->del_lock);
+
+	sub = min_t(u32, deleted, max(atomic_read(&psp->keys_lost), 0));
+	atomic_sub(sub, &psp->keys_lost);
+	atomic_add(sub, &psp->keys_removed);
+
+	return sub;
+}
+
+/**
+ * idpf_psp_delete_settled - End a deletion request
+ * @adapter: Driver specific private structure
+ * @lost: number of SA indexes of the request that couldn't be deleted
+ * @timed_out: the request timed out
+ *
+ * The SA indexes reported deleted by the late replies received while the
+ * request was in flight can only be the ones of the request if it timed out:
+ * count them once its SA indexes are counted as lost. Otherwise its own reply
+ * was received, those late replies were stray and are discarded.
+ */
+static void idpf_psp_delete_settled(struct idpf_adapter *adapter, u32 lost,
+				    bool timed_out)
+{
+	struct idpf_adapter_psp *psp = &adapter->psp;
+
+	spin_lock_bh(&psp->del_lock);
+	atomic_add(lost, &psp->keys_lost);
+	psp->del_in_flight = false;
+	if (timed_out)
+		idpf_psp_keys_deleted(adapter, psp->del_late);
+	psp->del_late = 0;
+	spin_unlock_bh(&psp->del_lock);
+}
+
+/**
+ * idpf_psp_delete_done - Release the TX keys of a deletion request
+ * @adapter: Driver specific private structure
+ * @batch: TX keys of the request
+ * @removed: number of SA indexes the CP deleted
+ * @lost: number of SA indexes that couldn't be deleted
+ * @timed_out: the request timed out
+ */
+static void idpf_psp_delete_done(struct idpf_adapter *adapter,
+				 struct list_head *batch, u32 removed,
+				 u32 lost, bool timed_out)
+{
+	struct idpf_psp_tx_key *key, *tmp;
+
+	atomic_add(removed, &adapter->psp.keys_removed);
+	idpf_psp_delete_settled(adapter, lost, timed_out);
+	if (lost)
+		net_warn_ratelimited("%s: %u SA indexes couldn't be deleted\n",
+				     __func__, lost);
+
+	list_for_each_entry_safe(key, tmp, batch, del_node) {
+		list_del_init(&key->del_node);
+		idpf_psp_tx_key_put(key);
+	}
+}
+
+/**
+ * idpf_send_delete_psp_keys - Delete queued SA indexes from the SADB
+ * @adapter: Driver specific private structure
+ *
+ * Send one synchronous VIRTCHNL2_OP_PSP_DELETE_KEYS request for the SA indexes
+ * queued by idpf_psp_queue_delete():
+ * - the CP fails the request if any SA index is invalid: the SA indexes of a
+ *   failed request are retried once each, in a request of their own;
+ * - the CP stops the deletion at the first hardware or config queue error:
+ *   the SA indexes it didn't delete stay in use and are counted as lost;
+ * - a request that timed out is not sent again, as the CP may have processed
+ *   it and its SA indexes may be in use by new keys: they are counted as lost,
+ *   a late reply moves the deleted ones to removed, see
+ *   idpf_psp_recv_late_reply(). A late reply received while the request is in
+ *   flight may be its own, once it timed out: it is counted once the request
+ *   settled, see idpf_psp_delete_settled();
+ * - a request that couldn't be sent is retried the next time the PSP work runs.
+ *
+ * Return: true if SA indexes are still queued for deletion, false otherwise.
+ */
+bool idpf_send_delete_psp_keys(struct idpf_adapter *adapter)
+{
+	struct libie_ctlq_xn_send_params xn_params = {
+		.chnl_opcode	= VIRTCHNL2_OP_PSP_DELETE_KEYS,
+		.timeout_ms	= IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC,
+	};
+	const struct virtchnl2_psp_delete_keys_response *del_resp;
+	struct virtchnl2_psp_delete_keys_request *del_req;
+	struct idpf_adapter_psp *psp = &adapter->psp;
+	struct idpf_psp_tx_key *key, *tmp;
+	u32 i, removed, num_keys = 0;
+	bool single = false, more;
+	LIST_HEAD(batch);
+	size_t buf_size;
+	int err;
+
+	BUILD_BUG_ON(struct_size_t(struct virtchnl2_psp_delete_keys_request,
+				   sa_indexes, IDPF_PSP_DELETE_KEYS_MAX) >
+		     LIBIE_CTLQ_MAX_BUF_LEN);
+
+	spin_lock_bh(&psp->del_lock);
+	list_for_each_entry_safe(key, tmp, &psp->del_list, del_node) {
+		/* SA indexes of a failed request are deleted on their own */
+		if (num_keys == IDPF_PSP_DELETE_KEYS_MAX ||
+		    (num_keys && key->del_single))
+			break;
+
+		list_move_tail(&key->del_node, &batch);
+		num_keys++;
+		if (key->del_single) {
+			single = true;
+			break;
+		}
+	}
+	more = !list_empty(&psp->del_list);
+	spin_unlock_bh(&psp->del_lock);
+
+	if (!num_keys)
+		return false;
+
+	buf_size = struct_size(del_req, sa_indexes, num_keys);
+	del_req = kzalloc(buf_size, GFP_KERNEL);
+	if (!del_req) {
+		err = -ENOMEM;
+		goto requeue;
+	}
+
+	del_req->vport_id = cpu_to_le32(READ_ONCE(psp->vport_id));
+	del_req->num_sa_indexes = cpu_to_le32(num_keys);
+	/* del_req->domain stays zeroed: VIRTCHNL2_PSP_DOMAIN_NONE */
+	i = 0;
+	list_for_each_entry(key, &batch, del_node)
+		del_req->sa_indexes[i++] = cpu_to_le32(key->hw_idx);
+
+	spin_lock_bh(&psp->del_lock);
+	psp->del_in_flight = true;
+	spin_unlock_bh(&psp->del_lock);
+	err = idpf_send_mb_msg_kfree(adapter, &xn_params, del_req, buf_size);
+	switch (err) {
+	case 0:
+		/* The reply has the number of deleted SA indexes, a reply
+		 * without it counts all SA indexes as deleted
+		 */
+		del_resp = xn_params.recv_mem.iov_base;
+		removed = num_keys;
+		if (xn_params.recv_mem.iov_len >= sizeof(*del_resp))
+			removed = min(num_keys,
+				      le32_to_cpu(del_resp->num_sa_indexes_deleted));
+		else
+			net_warn_ratelimited("%s: short reply %zu\n", __func__,
+					     xn_params.recv_mem.iov_len);
+		libie_ctlq_release_rx_buf(&xn_params.recv_mem);
+
+		idpf_psp_delete_done(adapter, &batch, removed,
+				     num_keys - removed, false);
+		return more;
+	case -EBADMSG:
+		/* The CP failed the request, e.g. because of an invalid SA
+		 * index: retry each SA index on its own, once. On purpose,
+		 * the SA index of a request of one is sent once more as well,
+		 * in case the failure was transient.
+		 */
+		if (single)
+			break;
+
+		idpf_psp_delete_settled(adapter, 0, false);
+		list_for_each_entry(key, &batch, del_node)
+			key->del_single = true;
+		atomic_add(num_keys, &psp->del_retries);
+		spin_lock_bh(&psp->del_lock);
+		list_splice(&batch, &psp->del_list);
+		spin_unlock_bh(&psp->del_lock);
+
+		return true;
+	case -ETIMEDOUT:
+		break;
+	default:
+		idpf_psp_delete_settled(adapter, 0, false);
+		goto requeue;
+	}
+
+	/* The request timed out, or failed again on its own */
+	idpf_psp_delete_done(adapter, &batch, 0, num_keys, err == -ETIMEDOUT);
+
+	return more;
+
+requeue:
+	/* The request wasn't sent, e.g. no mailbox transaction was free. A
+	 * reset flushes the queue.
+	 */
+	spin_lock_bh(&psp->del_lock);
+	list_splice(&batch, &psp->del_list);
+	spin_unlock_bh(&psp->del_lock);
+	net_warn_ratelimited("%s: request not sent: %d\n", __func__, err);
+
+	return false;
+}
+
 /**
  * idpf_psp_recv_late_reply - Handle a late reply to a PSP request
  * @adapter: Driver specific private structure
  * @ctlq_msg: reply, its receive buffer is released by the caller
  *
  * libie passes the replies to requests that timed out to idpf_recv_event_msg().
- * The RX key of an allocation reply is wiped.
+ * The RX key of an allocation reply is wiped. The SA indexes deleted by a
+ * deletion reply were counted as lost, see idpf_send_delete_psp_keys(): they
+ * are counted as removed. The ones beyond the SA indexes counted as lost may
+ * be the ones of the deletion request in flight: they are counted once it
+ * settled.
  * A key rotation reply is logged: the request failed, see
  * idpf_psp_key_rotate(), so a rotation applied late is handled as one that
  * the CP did on its own.
@@ -355,6 +573,9 @@ void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
 {
 	const struct kvec *buff = &ctlq_msg->recv_mem;
 	const struct virtchnl2_psp_rotate_keygen_response *rot_resp;
+	const struct virtchnl2_psp_delete_keys_response *del_resp;
+	struct idpf_adapter_psp *psp = &adapter->psp;
+	u32 deleted;
 
 	switch (ctlq_msg->chnl_opcode) {
 	case VIRTCHNL2_OP_PSP_ALLOCATE_KEYS:
@@ -369,6 +590,23 @@ void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
 			net_warn_ratelimited("PSP key rotation applied after timeout, master key generation %u\n",
 					     le32_to_cpu(rot_resp->master_key_generation_id));
 		break;
+	case VIRTCHNL2_OP_PSP_DELETE_KEYS:
+		del_resp = buff->iov_base;
+		if (!idpf_is_psp_ena(adapter) || ctlq_msg->chnl_retval ||
+		    !del_resp || buff->iov_len < sizeof(*del_resp))
+			break;
+
+		deleted = min_t(u32, le32_to_cpu(del_resp->num_sa_indexes_deleted),
+				IDPF_PSP_DELETE_KEYS_MAX);
+
+		spin_lock_bh(&psp->del_lock);
+		deleted -= idpf_psp_keys_deleted(adapter, deleted);
+		/* The rest may be the SA indexes of the request in flight */
+		if (psp->del_in_flight)
+			psp->del_late = min_t(u64, (u64)psp->del_late + deleted,
+					      U32_MAX);
+		spin_unlock_bh(&psp->del_lock);
+		break;
 	default:
 		break;
 	}
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
index 6e7df5c797f2..c8b243fed34a 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
@@ -16,5 +16,6 @@ int idpf_send_allocate_psp_key(struct idpf_adapter *adapter,
 int idpf_psp_rotation_request(struct idpf_adapter *adapter, u32 *cp_gen);
 int idpf_send_get_psp_stats(struct idpf_adapter *adapter,
 			    struct virtchnl2_psp_global_stats_response *stats);
+bool idpf_send_delete_psp_keys(struct idpf_adapter *adapter);
 
 #endif /* !_IDPF_PSP_VIRTCHNL_H_ */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h
new file mode 100644
index 000000000000..c2be65e541be
--- /dev/null
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef _IDPF_PSP_VIRTCHNL_DEF_H_
+#define _IDPF_PSP_VIRTCHNL_DEF_H_
+
+#include <linux/net/intel/libie/controlq.h>
+#include <linux/net/intel/virtchnl2.h>
+
+/* PSP key insertion and deletion requests must fit in one mailbox buffer,
+ * which limits the number of TX keys and SA indexes per request.
+ */
+#define IDPF_PSP_DELETE_KEYS_MAX					\
+	((LIBIE_CTLQ_MAX_BUF_LEN -					\
+	  sizeof(struct virtchnl2_psp_delete_keys_request)) /		\
+	 sizeof(__le32))
+
+#endif /* !_IDPF_PSP_VIRTCHNL_DEF_H_ */
diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/intel/virtchnl2.h
index d0094d58b329..b3609f66761d 100644
--- a/include/linux/net/intel/virtchnl2.h
+++ b/include/linux/net/intel/virtchnl2.h
@@ -86,6 +86,7 @@ enum virtchnl2_op {
 	VIRTCHNL2_OP_DEL_FLOW_RULE			= 553,
 	/* Crypto/PSP opcodes */
 	VIRTCHNL2_OP_PSP_ALLOCATE_KEYS			= 560,
+	VIRTCHNL2_OP_PSP_DELETE_KEYS			= 562,
 	VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST		= 563,
 	VIRTCHNL2_OP_CRYPTO_GET_CAPS			= 564,
 	VIRTCHNL2_OP_PSP_GET_CAPS			= 565,
@@ -1988,6 +1989,35 @@ struct virtchnl2_psp_allocate_keys_response {
 };
 VIRTCHNL2_CHECK_STRUCT_LEN(16, virtchnl2_psp_allocate_keys_response);
 
+/**
+ * struct virtchnl2_psp_delete_keys_request - Delete PSP TX keys request
+ * @vport_id: Virtual port ID
+ * @num_sa_indexes: Number of SA indexes to delete
+ * @domain: Key domain, must be zero-filled if VIRTCHNL2_CAP_PSP_DOMAIN was
+ *	    not granted
+ * @sa_indexes: Flexible array of SA indexes to delete
+ */
+struct virtchnl2_psp_delete_keys_request {
+	__le32 vport_id;
+	__le32 num_sa_indexes;
+	struct virtchnl2_psp_key_domain domain;
+	__le32 sa_indexes[] __counted_by_le(num_sa_indexes);
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(24, virtchnl2_psp_delete_keys_request);
+
+/**
+ * struct virtchnl2_psp_delete_keys_response - Delete PSP TX keys response
+ * @vport_id: Virtual port ID
+ * @num_sa_indexes_deleted: Number of SA indexes deleted. The request fails if
+ *			    any SA index is invalid, and the deletion stops at
+ *			    the first hardware/config queue error.
+ */
+struct virtchnl2_psp_delete_keys_response {
+	__le32 vport_id;
+	__le32 num_sa_indexes_deleted;
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(8, virtchnl2_psp_delete_keys_response);
+
 /**
  * struct virtchnl2_psp_rotate_keygen_request - Request master key rotation
  * @vport_id: Virtual port ID
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

