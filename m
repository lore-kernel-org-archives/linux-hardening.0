Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416630;
	b=nq6DI8KttnnpJlBe0dQkVqPGu/r9PiqTeLkU3cXHjhViYVvaB0LQTKL8AdNl/e6uD0+9
	 KTzorcW50AARPW2vPrMwq205rG3nNI/MpGeBcZrPDp0Zc4XMubrueouSVAwFvdAhdaUZ7
	 mpxKhuQZUlRC2qyCd5tIKTxudtKM4p3oAgyUJ3alQMZOPiS6Ouh0brwjoynHeKd+KiTM5
	 k2qNWAVhDR1DC8+G7vuEP7FQWSgBBl4a5X+UXsfPL/hWhFkOWJssJlVgrtiKsesJlwvH+
	 6Esv+uKISVL7UjiqXp7Yw/qMWwajKityRFi0ap7QLlMljBirc53h4tlywlqrlqLqSZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xn7ekcX9PDoy6VO0flG5aiEJJTWmPUmblQoXcMs09qk=;
	b=Nlo0BAitbd+I3S+jlf9Z72UealPtiVYoY2okeBfSdwwmri4WxAcDc4vn0OLHjqxkr/Dp
	 TvZTyvGqbvny8k2APpcDXkCskWZJS/f7RENonaLpJ7iL/9HEI35sRwi1mCsrP0hM67041
	 Rm65GchVy+T7WVVpP2wQAYvf15XkdHgg/6QSP6XIr35f+MHkz99XqJaBSlXAYKRRmZszu
	 4APioypFeeUDmXok9GEdrqvAtJbxNugzcLW45wX2iIAorNpqN80fzw6ewatE8E8z0i1M1
	 zhS1HsZKiqzgRPzlu6jJElOjE8nfwV4skud5hNQdxfMgeM1Yfrh8+ZScSLK65lk+5pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cw94FfyU;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20232606A6A7
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 10:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20232606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cw94FfyU
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so394491685a.2
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 02:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416628; x=1798021428; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xn7ekcX9PDoy6VO0flG5aiEJJTWmPUmblQoXcMs09qk=;
        b=Cw94FfyU7ULTEtQ8kEx9mRr9SI1d0hkhHCpOOv87cBARVyFb6kQ/4ME+hEWMDxpYDZ
         t4NqiMP8BEHEVea3V0Le6BzU2if+SQ+EGCWtEDyWrR4fly5wpnZ/RQs1KAIyUUDbFqog
         O96Sq+4VJ1Rd8QdKKJcsDjZcf+zl1Gpt75P2JkZE0cEoSaOjiwobr4k+CP5alfFRRIER
         Wencz95sIHlcM1FS5httRmEVeoEVSEH8z+EEWiJM6t5l6vlcAQ/aIPP/XOtynnpUqAYG
         UpIe9SgeRvwtJ6d2dolha0efIPKwsDOtskVloglQzbDkPjfXJNd53S/DbBklfCVya/Fc
         VV9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416628; x=1798021428;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xn7ekcX9PDoy6VO0flG5aiEJJTWmPUmblQoXcMs09qk=;
        b=bRajUEDyQD0VYG4DT2uE1dKVqwjv4gRZH9JcD+r74bJlFrfxmowzVthfjPZNcSOuLQ
         7GKRqntHWCtKQCJdIENhwCIKHRRwk6k+gutBqFUypA3rCZvQ7/tkCf3hnaHryxYprSBj
         SqN4T/wCXwABga0sAqGnSc9p3so4898zrAxMs/RUxEcGHNCX2dQJ3H+JQvgnxndjMxkF
         BhkrfeS/dGJQGwXYOVJ1gyrg9nSpO53SD2Cy9KI4hI71+ci/0FoO0iVdv9yr4r4GNdbH
         cPnpTCY1Gsq+WyAAORqs7oxtu7cVjJy4mxvW2ujeB64VqXcIujytrEUHEPyRXN+FRYUk
         peow==
X-Forwarded-Encrypted: i=1; AL+hErHoN0sd9LcC9I6MujIk5Q204VHlDOB5jLFhUTwmF2zPp9IJyx5WIhrqCis8QpuAlnynzSyvW2+n8FWVrcHVGno=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/8H9x+OsYGxs6/i3+FD5K/kzAOHbaxMLDcanFAfVYhEIASAs8
	iMEoWt+iGJQHF09BRXEkEgGqkLSzKiD2BOS/r0Y9b4ui9zltMwcNYnE7KrKUhl1ti7o5uFS4+Ht
	M3A==
X-Received: from qvag7-n2.prod.google.com ([2002:a0c:f087:0:20b0:923:e591:a0a7])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:460d:b0:949:bed0:b895
 with SMTP id af79cd13be357-94d80fe3708mr298038685a.72.1797416627946; Wed, 16
 Dec 2026 02:23:47 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:29 +0000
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
Message-ID: <20261216102331.1525250-13-stani@google.com>
Subject: [PATCH iwl-next v2 12/14] idpf: psp: add psp work and tx key
 insertion completion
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

Add the PSP work and the completion of the asynchronous TX key
insertion requests:
- Add the PSP work on the PSP workqueue, allocated the first time PSP
  is negotiated and destroyed by idpf_psp_free() on remove, which sends
  the queued deletion requests. A request that couldn't be sent, e.g.
  because no mailbox transaction was free, is sent again after
  IDPF_PSP_RETRY_MSEC: the PSP work is a delayed work. It is cancelled
  during a reset.
- Introduce VIRTCHNL2_OP_PSP_INSERT_KEYS (561) and
  struct virtchnl2_psp_insert_keys_response.
- Add struct idpf_psp_insert_req, the context of an insertion request,
  which holds a reference on its keys: it binds the response callback
  to the keys the request was sent for. At most one request is in
  flight.
- Implement idpf_psp_tx_key_inserted(), which publishes the SA index
  of an inserted key, and idpf_psp_tx_key_failed(). A key deleted
  while its insertion was pending gets its SA index deleted.
- libie calls the response callback of a request once, after the
  reply or the timeout, except on shutdown: idpf_psp_quiesce(), called
  after libie_ctlq_xn_shutdown() in idpf_vc_core_deinit(), fails the
  request in flight and drops the delete queue. It also stops queueing
  deletions until the next core init, under del_lock: the mailbox task
  still runs, e.g. for late replies, and a deletion queued after the
  SADB flush of the reset could delete the SA index of a new key. libie
  only checks the timeouts in the mailbox task: a timer runs it once the
  request timed out, so that a lost reply in mailbox interrupt mode
  doesn't block the insertions.
- The SA indexes of late replies, passed by libie to
  idpf_recv_event_msg(), are queued for deletion, unless a reset or
  remove is in progress, which flushes the SADB.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_lib.c    |   4 +
 drivers/net/ethernet/intel/idpf/idpf_main.c   |   2 +
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 238 +++++++++++++++++-
 drivers/net/ethernet/intel/idpf/idpf_psp.h    |  16 ++
 .../net/ethernet/intel/idpf/idpf_psp_def.h    |  39 ++-
 .../ethernet/intel/idpf/idpf_psp_virtchnl.c   |  57 ++++-
 .../intel/idpf/idpf_psp_virtchnl_def.h        |   3 +
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   |   3 +
 include/linux/net/intel/virtchnl2.h           |  16 ++
 9 files changed, 372 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index bb6bb1b0e666..7c68980d9a89 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -6,6 +6,7 @@
 #include "idpf_ptp.h"
 #include "xdp.h"
 #include "xsk.h"
+#include "idpf_psp.h"
 
 static const struct net_device_ops idpf_netdev_ops;
 
@@ -1757,6 +1758,9 @@ static void idpf_init_hard_reset(struct idpf_adapter *adapter)
 
 	dev_info(dev, "Device HW Reset initiated\n");
 
+	/* Stop sending PSP requests */
+	idpf_cancel_psp_work(adapter);
+
 	/* Prepare for reset */
 	if (test_bit(IDPF_HR_DRV_LOAD, adapter->flags)) {
 		reg_ops->trigger_reset(adapter, IDPF_HR_DRV_LOAD);
diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index 566d5804c8c1..2fab58f4b02b 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -5,6 +5,7 @@
 #include "idpf_devids.h"
 #include "idpf_devlink.h"
 #include "idpf_lan_vf_regs.h"
+#include "idpf_psp.h"
 #include "idpf_virtchnl.h"
 
 #define DRV_SUMMARY	"Intel(R) Infrastructure Data Path Function Linux Driver"
@@ -180,6 +181,7 @@ static void idpf_remove(struct pci_dev *pdev)
 	}
 	kfree(adapter->vport_config);
 	adapter->vport_config = NULL;
+	idpf_psp_free(adapter);
 	kfree(adapter->netdevs);
 	adapter->netdevs = NULL;
 
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
index ba7e1dc567c6..26527b27678c 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -5,6 +5,100 @@
 #include "idpf_psp.h"
 #include "idpf_psp_virtchnl.h"
 
+/* Delay of the insert request timer after the request timeout */
+#define IDPF_PSP_INSERT_TIMER_SLACK_MSEC	1000
+
+/* Delay before the PSP work sends again a request that couldn't be sent */
+#define IDPF_PSP_RETRY_MSEC		100
+
+/**
+ * idpf_queue_psp_work - Queue the PSP work
+ * @adapter: private data struct
+ */
+void idpf_queue_psp_work(struct idpf_adapter *adapter)
+{
+	if (adapter->psp.wq)
+		mod_delayed_work(adapter->psp.wq, &adapter->psp.work, 0);
+}
+
+/**
+ * idpf_retry_psp_work - Queue the PSP work after a request couldn't be sent
+ * @adapter: private data struct
+ *
+ * The request is sent again after IDPF_PSP_RETRY_MSEC, unless the PSP work is
+ * queued earlier.
+ */
+void idpf_retry_psp_work(struct idpf_adapter *adapter)
+{
+	if (adapter->psp.wq)
+		queue_delayed_work(adapter->psp.wq, &adapter->psp.work,
+				   msecs_to_jiffies(IDPF_PSP_RETRY_MSEC));
+}
+
+/**
+ * idpf_cancel_psp_work - Cancel the PSP work and wait for it to finish
+ * @adapter: private data struct
+ */
+void idpf_cancel_psp_work(struct idpf_adapter *adapter)
+{
+	if (adapter->psp.wq)
+		cancel_delayed_work_sync(&adapter->psp.work);
+}
+
+/**
+ * idpf_psp_work - Send the PSP key insertion and deletion requests
+ * @work: work of struct idpf_adapter_psp
+ *
+ * Send at most one request of each kind. The work is queued again when there
+ * is more to do, or after a delay when a request couldn't be sent.
+ */
+static void idpf_psp_work(struct work_struct *work)
+{
+	struct idpf_adapter *adapter = container_of(to_delayed_work(work),
+						    struct idpf_adapter,
+						    psp.work);
+
+	/* The mailbox is initialized again on reset, and released on remove
+	 * and shutdown, see idpf_psp_quiesce()
+	 */
+	if (idpf_is_reset_in_prog(adapter) ||
+	    test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
+		return;
+
+	if (idpf_send_delete_psp_keys(adapter))
+		idpf_queue_psp_work(adapter);
+}
+
+/**
+ * idpf_psp_insert_timeout - Insert request timer
+ * @t: insert_timer of struct idpf_adapter_psp
+ *
+ * libie times out asynchronous requests in the mailbox task, which only runs
+ * when the CP sends a message in mailbox interrupt mode. Run it once the insert
+ * request in flight timed out, so that a lost reply doesn't block the key
+ * insertions.
+ */
+static void idpf_psp_insert_timeout(struct timer_list *t)
+{
+	struct idpf_adapter_psp *psp = timer_container_of(psp, t, insert_timer);
+	struct idpf_adapter *adapter = container_of(psp, struct idpf_adapter,
+						    psp);
+
+	queue_delayed_work(adapter->mbx_wq, &adapter->mbx_task, 0);
+}
+
+/**
+ * idpf_psp_insert_timer_arm - Start the insert request timer
+ * @adapter: private data struct
+ * @timeout_ms: timeout of the insert request
+ */
+void idpf_psp_insert_timer_arm(struct idpf_adapter *adapter, u32 timeout_ms)
+{
+	mod_timer(&adapter->psp.insert_timer,
+		  jiffies + msecs_to_jiffies(timeout_ms +
+					     IDPF_PSP_INSERT_TIMER_SLACK_MSEC));
+}
+
 /**
  * idpf_psp_negotiate_caps - Negotiate the crypto and PSP capabilities
  * @adapter: private data struct
@@ -104,13 +198,28 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 	if (!psp->initialized) {
 		spin_lock_init(&psp->del_lock);
 		INIT_LIST_HEAD(&psp->del_list);
+		INIT_DELAYED_WORK(&psp->work, idpf_psp_work);
+		spin_lock_init(&psp->insert_lock);
+		timer_setup(&psp->insert_timer, idpf_psp_insert_timeout, 0);
 		psp->initialized = true;
 	}
 
+	if (!psp->wq) {
+		psp->wq = alloc_workqueue("%s-%s-psp",
+					  WQ_UNBOUND | WQ_MEM_RECLAIM | WQ_SYSFS,
+					  0, dev_driver_string(dev),
+					  dev_name(dev));
+		if (!psp->wq) {
+			dev_warn(dev, "PSP disabled, failed to allocate the workqueue\n");
+			return;
+		}
+	}
+
 	/* Under del_lock: a late deletion reply may be handled meanwhile */
 	spin_lock_bh(&psp->del_lock);
 	psp->del_in_flight = false;
 	psp->del_late = 0;
+	psp->del_stopped = false;
 	atomic_set(&psp->keys_removed, 0);
 	atomic_set(&psp->keys_lost, 0);
 	spin_unlock_bh(&psp->del_lock);
@@ -127,10 +236,79 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 	/* The counters cover the time since the core init */
 	atomic_set(&psp->keys_allocated, 0);
 	atomic_set(&psp->del_retries, 0);
+	atomic_set(&psp->keys_inserted, 0);
+	atomic_set(&psp->insert_errors, 0);
+	atomic_set(&psp->insert_late, 0);
 
 	WRITE_ONCE(psp->enabled, true);
 }
 
+/**
+ * idpf_psp_quiesce - Stop the PSP work and drop the pending requests
+ * @adapter: private data struct
+ *
+ * Called after libie_ctlq_xn_shutdown(), which discards the asynchronous
+ * transactions without calling their response callback: the keys of the
+ * insert request in flight are failed here. The SA indexes queued for deletion
+ * are dropped, as the SADB is flushed by the reset or remove that follows, see
+ * idpf_psp_queue_delete().
+ */
+void idpf_psp_quiesce(struct idpf_adapter *adapter)
+{
+	struct idpf_adapter_psp *psp = &adapter->psp;
+	struct idpf_psp_insert_req *req;
+	struct idpf_psp_tx_key *key, *tmp;
+	LIST_HEAD(keys);
+	u32 i;
+
+	if (!psp->wq)
+		return;
+
+	cancel_delayed_work_sync(&psp->work);
+	timer_delete_sync(&psp->insert_timer);
+
+	spin_lock_bh(&psp->insert_lock);
+	req = psp->insert_req;
+	psp->insert_req = NULL;
+	spin_unlock_bh(&psp->insert_lock);
+
+	if (req) {
+		for (i = 0; i < req->num_keys; i++) {
+			idpf_psp_tx_key_failed(adapter, req->keys[i]);
+			idpf_psp_tx_key_put(req->keys[i]);
+		}
+		kfree(req);
+	}
+
+	/* The mailbox task can still queue deletions, e.g. of late insertions */
+	spin_lock_bh(&psp->del_lock);
+	psp->del_stopped = true;
+	list_splice_init(&psp->del_list, &keys);
+	spin_unlock_bh(&psp->del_lock);
+
+	list_for_each_entry_safe(key, tmp, &keys, del_node) {
+		list_del_init(&key->del_node);
+		idpf_psp_tx_key_put(key);
+	}
+}
+
+/**
+ * idpf_psp_free - Release the PSP offload resources
+ * @adapter: private data struct
+ *
+ * Called on remove, after idpf_vc_core_deinit(). The PSP device was
+ * unregistered before.
+ */
+void idpf_psp_free(struct idpf_adapter *adapter)
+{
+	if (!adapter->psp.wq)
+		return;
+
+	idpf_psp_quiesce(adapter);
+	destroy_workqueue(adapter->psp.wq);
+	adapter->psp.wq = NULL;
+}
+
 /**
  * idpf_psp_tx_key_alloc - Allocate the state of a PSP TX key
  *
@@ -192,22 +370,74 @@ void idpf_psp_tx_key_put(struct idpf_psp_tx_key *key)
  * The deletion requests are sent by the PSP work, which releases the
  * reference taken on @key once the SA index was deleted, see
  * idpf_send_delete_psp_keys(). No deletion is queued during a reset or
- * remove: the SADB is flushed by the reset, and by the function reset on
- * remove.
+ * remove, nor once idpf_psp_quiesce() dropped the queued ones: the SADB is
+ * flushed by the reset, and by the function reset on remove.
  */
 void idpf_psp_queue_delete(struct idpf_adapter *adapter,
 			   struct idpf_psp_tx_key *key)
 {
 	struct idpf_adapter_psp *psp = &adapter->psp;
+	bool queued;
 
 	if (idpf_is_reset_in_prog(adapter) ||
 	    test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
 		return;
 
-	idpf_psp_tx_key_get(key);
 	spin_lock_bh(&psp->del_lock);
-	list_add_tail(&key->del_node, &psp->del_list);
+	queued = !psp->del_stopped;
+	if (queued) {
+		idpf_psp_tx_key_get(key);
+		list_add_tail(&key->del_node, &psp->del_list);
+	}
 	spin_unlock_bh(&psp->del_lock);
+
+	if (queued)
+		idpf_queue_psp_work(adapter);
+}
+
+/**
+ * idpf_psp_tx_key_inserted - Complete the insertion of a TX key
+ * @adapter: private data struct
+ * @key: TX key of an insert request
+ * @saidx: SA index the key was inserted at, see idpf_psp_saidx_ok()
+ *
+ * Called from the insert response callback, must not sleep.
+ */
+void idpf_psp_tx_key_inserted(struct idpf_adapter *adapter,
+			      struct idpf_psp_tx_key *key, u32 saidx)
+{
+	bool deleted;
+
+	atomic_inc(&adapter->psp.keys_inserted);
+
+	spin_lock_bh(&key->lock);
+	key->hw_idx = saidx;
+	deleted = key->idx == IDPF_PSP_IDX_DELETED;
+	if (!deleted)
+		WRITE_ONCE(key->idx, saidx);
+	spin_unlock_bh(&key->lock);
+
+	/* The key was deleted while its insertion was pending */
+	if (deleted)
+		idpf_psp_queue_delete(adapter, key);
+}
+
+/**
+ * idpf_psp_tx_key_failed - Fail the insertion of a TX key
+ * @adapter: private data struct
+ * @key: TX key of an insert request
+ *
+ * Called from the insert response callback, must not sleep.
+ */
+void idpf_psp_tx_key_failed(struct idpf_adapter *adapter,
+			    struct idpf_psp_tx_key *key)
+{
+	atomic_inc(&adapter->psp.insert_errors);
+
+	spin_lock_bh(&key->lock);
+	if (key->idx == IDPF_PSP_IDX_IN_PROG)
+		WRITE_ONCE(key->idx, IDPF_PSP_IDX_ERROR);
+	spin_unlock_bh(&key->lock);
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.h b/drivers/net/ethernet/intel/idpf/idpf_psp.h
index 1a49a4961494..0b2ae019b4a0 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.h
@@ -8,6 +8,7 @@
 #if IS_ENABLED(CONFIG_INET_PSP)
 
 void idpf_psp_init(struct idpf_adapter *adapter);
+void idpf_psp_free(struct idpf_adapter *adapter);
 void idpf_psp_register(struct idpf_adapter *adapter);
 void idpf_psp_unregister(struct idpf_adapter *adapter);
 void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
@@ -49,9 +50,20 @@ static inline bool idpf_psp_idx_valid(u32 idx)
 void idpf_psp_queue_delete(struct idpf_adapter *adapter,
 			   struct idpf_psp_tx_key *key);
 
+void idpf_queue_psp_work(struct idpf_adapter *adapter);
+void idpf_retry_psp_work(struct idpf_adapter *adapter);
+void idpf_cancel_psp_work(struct idpf_adapter *adapter);
+void idpf_psp_quiesce(struct idpf_adapter *adapter);
+void idpf_psp_insert_timer_arm(struct idpf_adapter *adapter, u32 timeout_ms);
+void idpf_psp_tx_key_inserted(struct idpf_adapter *adapter,
+			      struct idpf_psp_tx_key *key, u32 saidx);
+void idpf_psp_tx_key_failed(struct idpf_adapter *adapter,
+			    struct idpf_psp_tx_key *key);
+
 #else /* !CONFIG_INET_PSP */
 
 static inline void idpf_psp_init(struct idpf_adapter *adapter) { }
+static inline void idpf_psp_free(struct idpf_adapter *adapter) { }
 static inline void idpf_psp_register(struct idpf_adapter *adapter) { }
 static inline void idpf_psp_unregister(struct idpf_adapter *adapter) { }
 
@@ -63,6 +75,10 @@ static inline void
 idpf_psp_rotation_event(struct idpf_adapter *adapter,
 			const struct libie_ctlq_msg *ctlq_msg) { }
 
+static inline void idpf_queue_psp_work(struct idpf_adapter *adapter) { }
+static inline void idpf_cancel_psp_work(struct idpf_adapter *adapter) { }
+static inline void idpf_psp_quiesce(struct idpf_adapter *adapter) { }
+
 #endif /* CONFIG_INET_PSP */
 
 #endif /* !_IDPF_PSP_H_ */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
index 2a3e99f3ad53..1af08092e8f8 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -6,6 +6,8 @@
 #include <linux/kref.h>
 #include <linux/list.h>
 #include <linux/spinlock.h>
+#include <linux/timer.h>
+#include <linux/workqueue.h>
 #include <linux/net/intel/virtchnl2.h>
 #include <net/psp.h>
 
@@ -52,6 +54,21 @@ struct idpf_psp_tx_key {
 	struct rcu_head rcu;
 };
 
+/**
+ * struct idpf_psp_insert_req - VIRTCHNL2_OP_PSP_INSERT_KEYS request
+ * @adapter: adapter the request was sent for
+ * @num_keys: number of keys in the request
+ * @keys: keys of the request in request order, with a reference each
+ *
+ * The request is the context of the response callback: it binds the response
+ * to the keys it was sent for, see idpf_psp_insert_keys_cb().
+ */
+struct idpf_psp_insert_req {
+	struct idpf_adapter *adapter;
+	u32 num_keys;
+	struct idpf_psp_tx_key *keys[] __counted_by(num_keys);
+};
+
 /**
  * struct idpf_psp_rx_key - PSP RX key allocated by the CP
  * @spi: SPI of the key
@@ -87,14 +104,25 @@ struct idpf_psp_rx_key {
  *	   lock, see idpf_psp_get_stats()
  * @initialized: the locks and lists below were initialized, the first time
  *		 PSP was negotiated
- * @del_lock: protects @del_list, @del_in_flight and @del_late
+ * @del_lock: protects @del_list, @del_in_flight, @del_late and @del_stopped
  * @del_list: TX keys whose SA index is queued for deletion
  * @del_in_flight: a deletion request is in flight, see
  *		   idpf_send_delete_psp_keys()
  * @del_late: SA indexes reported deleted by late replies received while
  *	      @del_in_flight, beyond the ones counted as lost, see
  *	      idpf_psp_recv_late_reply()
+ * @del_stopped: no deletion is queued, from idpf_psp_quiesce() until the next
+ *		 core init
+ * @wq: workqueue of @work
+ * @work: sends the insertion and deletion requests
+ * @insert_lock: protects @insert_req
+ * @insert_req: the VIRTCHNL2_OP_PSP_INSERT_KEYS request in flight, if any
+ * @insert_timer: makes the mailbox task time out a lost insert request,
+ *		  see idpf_psp_insert_timeout()
  * @keys_allocated: RX keys allocated
+ * @keys_inserted: TX keys inserted into the SADB
+ * @insert_errors: TX keys whose insertion failed
+ * @insert_late: SA indexes of late insertion replies, queued for deletion
  * @keys_removed: SA indexes deleted
  * @keys_lost: SA indexes that couldn't be deleted
  * @del_retries: SA indexes retried after a failed deletion request
@@ -126,7 +154,16 @@ struct idpf_adapter_psp {
 	struct list_head del_list;
 	bool del_in_flight;
 	u32 del_late;
+	bool del_stopped;
+	struct workqueue_struct *wq;
+	struct delayed_work work;
+	spinlock_t insert_lock;		/* protects the insertions */
+	struct idpf_psp_insert_req *insert_req;
+	struct timer_list insert_timer;
 	atomic_t keys_allocated;
+	atomic_t keys_inserted;
+	atomic_t insert_errors;
+	atomic_t insert_late;
 	atomic_t keys_removed;
 	atomic_t keys_lost;
 	atomic_t del_retries;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
index 6b1b48ddc200..d0b2727e4153 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
@@ -431,7 +431,8 @@ static void idpf_psp_delete_done(struct idpf_adapter *adapter,
  *   idpf_psp_recv_late_reply(). A late reply received while the request is in
  *   flight may be its own, once it timed out: it is counted once the request
  *   settled, see idpf_psp_delete_settled();
- * - a request that couldn't be sent is retried the next time the PSP work runs.
+ * - a request that couldn't be sent is sent again after a delay, see
+ *   idpf_retry_psp_work().
  *
  * Return: true if SA indexes are still queued for deletion, false otherwise.
  */
@@ -549,10 +550,52 @@ bool idpf_send_delete_psp_keys(struct idpf_adapter *adapter)
 	list_splice(&batch, &psp->del_list);
 	spin_unlock_bh(&psp->del_lock);
 	net_warn_ratelimited("%s: request not sent: %d\n", __func__, err);
+	idpf_retry_psp_work(adapter);
 
 	return false;
 }
 
+/**
+ * idpf_psp_insert_late - Delete the SA indexes of a late insertion reply
+ * @adapter: Driver specific private structure
+ * @buff: VIRTCHNL2_OP_PSP_INSERT_KEYS reply
+ *
+ * The keys of the request were failed when it timed out: delete the SA indexes
+ * they were inserted at.
+ */
+static void idpf_psp_insert_late(struct idpf_adapter *adapter,
+				 const struct kvec *buff)
+{
+	const struct virtchnl2_psp_insert_keys_response *resp = buff->iov_base;
+	struct idpf_psp_tx_key *key;
+	u32 i, num_sa_indexes;
+
+	if (!resp || buff->iov_len < sizeof(*resp))
+		return;
+
+	num_sa_indexes = min_t(size_t, le32_to_cpu(resp->num_sa_indexes),
+			       (buff->iov_len - sizeof(*resp)) /
+			       sizeof(resp->sa_indexes[0]));
+
+	for (i = 0; i < num_sa_indexes; i++) {
+		u32 saidx = le32_to_cpu(resp->sa_indexes[i]);
+
+		if (!idpf_psp_saidx_ok(adapter, saidx))
+			continue;
+
+		atomic_inc(&adapter->psp.insert_late);
+		key = idpf_psp_tx_key_alloc();
+		if (!key) {
+			atomic_inc(&adapter->psp.keys_lost);
+			continue;
+		}
+
+		key->hw_idx = saidx;
+		idpf_psp_queue_delete(adapter, key);
+		idpf_psp_tx_key_put(key);
+	}
+}
+
 /**
  * idpf_psp_recv_late_reply - Handle a late reply to a PSP request
  * @adapter: Driver specific private structure
@@ -564,6 +607,8 @@ bool idpf_send_delete_psp_keys(struct idpf_adapter *adapter)
  * are counted as removed. The ones beyond the SA indexes counted as lost may
  * be the ones of the deletion request in flight: they are counted once it
  * settled.
+ * The SA indexes of an insertion reply are deleted, see idpf_psp_insert_late(),
+ * unless a reset or remove is in progress, which flushes the SADB.
  * A key rotation reply is logged: the request failed, see
  * idpf_psp_key_rotate(), so a rotation applied late is handled as one that
  * the CP did on its own.
@@ -607,6 +652,16 @@ void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
 					      U32_MAX);
 		spin_unlock_bh(&psp->del_lock);
 		break;
+	case VIRTCHNL2_OP_PSP_INSERT_KEYS:
+		/* Not during a reset or remove: the SADB is flushed, and the
+		 * SA indexes can't be queued for deletion, see
+		 * idpf_psp_queue_delete()
+		 */
+		if (idpf_is_psp_ena(adapter) && !ctlq_msg->chnl_retval &&
+		    !idpf_is_reset_in_prog(adapter) &&
+		    !test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
+			idpf_psp_insert_late(adapter, buff);
+		break;
 	default:
 		break;
 	}
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h
index c2be65e541be..69a61fa421e0 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h
@@ -6,6 +6,9 @@
 #include <linux/net/intel/libie/controlq.h>
 #include <linux/net/intel/virtchnl2.h>
 
+/* Timeout of the asynchronous VIRTCHNL2_OP_PSP_INSERT_KEYS requests */
+#define IDPF_VC_XN_PSP_RESPONSE_TIMEOUT_MSEC	(60 * 1000)
+
 /* PSP key insertion and deletion requests must fit in one mailbox buffer,
  * which limits the number of TX keys and SA indexes per request.
  */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index a36e8f4c0fca..c7e685d829d7 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -3284,6 +3284,9 @@ void idpf_vc_core_deinit(struct idpf_adapter *adapter)
 	if (remove_in_prog)
 		libie_ctlq_xn_shutdown(adapter->xnm);
 
+	/* The mailbox transactions were shut down in both cases */
+	idpf_psp_quiesce(adapter);
+
 	cancel_delayed_work_sync(&adapter->serv_task);
 	cancel_delayed_work_sync(&adapter->mbx_task);
 
diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/intel/virtchnl2.h
index b3609f66761d..a0a6c840b273 100644
--- a/include/linux/net/intel/virtchnl2.h
+++ b/include/linux/net/intel/virtchnl2.h
@@ -86,6 +86,7 @@ enum virtchnl2_op {
 	VIRTCHNL2_OP_DEL_FLOW_RULE			= 553,
 	/* Crypto/PSP opcodes */
 	VIRTCHNL2_OP_PSP_ALLOCATE_KEYS			= 560,
+	VIRTCHNL2_OP_PSP_INSERT_KEYS			= 561,
 	VIRTCHNL2_OP_PSP_DELETE_KEYS			= 562,
 	VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST		= 563,
 	VIRTCHNL2_OP_CRYPTO_GET_CAPS			= 564,
@@ -1989,6 +1990,21 @@ struct virtchnl2_psp_allocate_keys_response {
 };
 VIRTCHNL2_CHECK_STRUCT_LEN(16, virtchnl2_psp_allocate_keys_response);
 
+/**
+ * struct virtchnl2_psp_insert_keys_response - Insert PSP TX keys response
+ * @vport_id: Virtual port ID
+ * @num_sa_indexes: Number of allocated SA indexes, at most the number of keys
+ *		    requested. On partial success the insertion stops at the
+ *		    first failure.
+ * @sa_indexes: Flexible array of allocated SA indexes
+ */
+struct virtchnl2_psp_insert_keys_response {
+	__le32 vport_id;
+	__le32 num_sa_indexes;
+	__le32 sa_indexes[] __counted_by_le(num_sa_indexes);
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(8, virtchnl2_psp_insert_keys_response);
+
 /**
  * struct virtchnl2_psp_delete_keys_request - Delete PSP TX keys request
  * @vport_id: Virtual port ID
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

