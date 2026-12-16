Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416631;
	b=auBeqITZV7J4CDyLe/1yuB41iDszs3CBSXN1Q8MObRmqsrI1E7rF5cP1oDn9Lnx4v+GR
	 llfieRxCmQit5Rn4rbQVbGdSuLUuvfleWkOptDrzieZmzDpwfVN/KK+EhB+VIma2mxNwe
	 MsmhOq2wZNdBabpyKCdHhEhuhpsCYYc1W20eS8BngbVIBzb7W6MkvALT/esJxtob3uCjc
	 aqzPsRkdjHRXQ2efEltawxuCNR3Uxb7w2ZaZj0u+c9hQ9KlspsJQ+fhMjsgNrVRuHB4IO
	 acGYPLJmbq8JzFZXhnZUAeRzpjb6P/1H4kpFOVG/y0D7Vfm+07CpDTtBi8jtlgSa+Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kFKmAwdNxPsd3XCnPJyOI1Oiyo+zOuJ0JsU8wcYXwE4=;
	b=2DCf3ARuCoPlxiPnQNqgeamN79lX1h/7RQzCkrCNOhodvxePQWwp8TWlaHxLbAKUzttC
	 h5gKGVqBKDzI6O91LpwlSJbQtmgEFtHQQpv3myy94jykhkz57NkbYSW0LonlnQy3hgnFU
	 AJGg4mq4n41ciJLjFkfbj0Rm/I+cgyjPdfqTxDMckd3r4myXm2ZmAL5S/I+xliF6kq6Qz
	 gKn53uNLhbgNBXeqpEDZGtgV1Y9mroM408KCqukWobVLkTDW5VYxrC9qTEjBcrU0QdT7d
	 BjlGBQdeIBAzTcMQulYN5JKoKkNSmgQ15E0nPv5b5JRiqe9LDmRm1CvSNVlloCscUDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HTRChLsp;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB4D606D6E6
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 10:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB4D606D6E6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HTRChLsp
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363763b556so28953311cf.3
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 02:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416630; x=1798021430; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kFKmAwdNxPsd3XCnPJyOI1Oiyo+zOuJ0JsU8wcYXwE4=;
        b=HTRChLspTAth+T2D9Aiey88Cr7z3OBilcg+VgqQUeYLyPhSBJNS6vOjymJP6G7eKbo
         /6UBnuFqmgdkqsTD57URKRVyRWpA8mY3DjMYCD7l8K6EZ2fuYUuAYQtmwtE/RGTRnmdm
         3TxkuG7MZKk30nqHMJFc3Jqb37MtXIvXQ6Dss67PfuxtT42owP23RmfduVys2Vky0sum
         1TEHYPbPyTNA/I1TuxXiSwDwq1RzJXLa95FxcmlriP4Lh2MAjSjpU5BT2el+QR446u5r
         2Gh81qPNHw3uNgpXp8tIwbXT0xX4bsEUQsXRaIM9GFu6zlHtoQ68KP/so6ZCS/Kv2fyp
         eWtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416630; x=1798021430;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFKmAwdNxPsd3XCnPJyOI1Oiyo+zOuJ0JsU8wcYXwE4=;
        b=AlEEfHQghucqZMoUfdSWpBpznVmafaP+BlW8jW283oiJ3BmFKh9Kr+UrdcG9MMIrs7
         aFRSUt98WV8We8Bbf0VZdlvvqb4IVG1g6pbiQCvYf7/rdcos8OPCk6E0OjE7Q9geyCzV
         K0+m/j9+y2XMw/oR469VXecrfKiswkRdmcXwzOYsFEQ1PEwWFPIx39HmUWRBOCpuIymc
         KjbrfyQFTBvrTtvfnLJk8ouPyBphpHLfZr93OQlhQDX/v3sdOajNWqZuV115pr2IqmF7
         QTdQDs1hKjcYAi9+2IzotxFWEk8J/LomgAFY865Jyrv6ZI3EGbMQ3SmR1Jib2hLvcjcK
         axlw==
X-Forwarded-Encrypted: i=1; AL+hErF/uDbUvnmlcwb3rBQ49gU7RIInTN8dRQ16edjKX51Xo7a9cSLQTJHx18UJfa6d/i+mgzY649TeN75Su2jkxIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqVYujAx+Gd6rNEQKzBxOYqwDOgQ/slPsotQxP1BLaFImUwLNZ
	IfG6sQXB+dgwNZhYj81+afPYafxDqWbBc9uap52G5C68ApB0DB6lxEHqdARPuH3uI4IVpwzqQ5Q
	QMg==
X-Received: from qtcpx4-n2.prod.google.com ([2002:a05:622a:e304:20b0:55f:5a2d:8a93])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5e4d:0:b0:560:4178:1bd7
 with SMTP id d75a77b69052e-5604178241amr19803081cf.67.1797416629383; Wed, 16
 Dec 2026 02:23:49 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:31 +0000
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
Message-ID: <20261216102331.1525250-15-stani@google.com>
Subject: [PATCH iwl-next v2 14/14] idpf: psp: add psp tx key registration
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

Add idpf_psp_queue_insert(), which queues a TX key for insertion:
- The key reserves a SADB entry, released if the insertion fails, or
  once its SA index was deleted. An SA index that couldn't be deleted
  keeps its SADB entry, as does the SA index of a late insertion reply
  until it is deleted.
- New TX keys are refused with -ENOSPC once the SADB or the insert
  queue (IDPF_PSP_INS_QUEUE_MAX keys) is full. The RX SPI allocation
  isn't refused then: an RX rekey needs no SADB entry.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 55 +++++++++++++++++++
 drivers/net/ethernet/intel/idpf/idpf_psp.h    |  2 +
 .../net/ethernet/intel/idpf/idpf_psp_def.h    |  4 ++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.c   |  4 ++
 4 files changed, 65 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
index bee8577845d6..795649798d37 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -11,6 +11,9 @@
 /* Delay before the PSP work sends again a request that couldn't be sent */
 #define IDPF_PSP_RETRY_MSEC		100
 
+/* Maximum number of TX keys queued for insertion */
+#define IDPF_PSP_INS_QUEUE_MAX		1024
+
 /**
  * idpf_queue_psp_work - Queue the PSP work
  * @adapter: private data struct
@@ -227,6 +230,7 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 	psp->del_stopped = false;
 	atomic_set(&psp->keys_removed, 0);
 	atomic_set(&psp->keys_lost, 0);
+	atomic_set(&psp->sadb_used, 0);
 	spin_unlock_bh(&psp->del_lock);
 
 	/* The next PSP device starts at generation 0, the master keys of the
@@ -244,6 +248,7 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 	atomic_set(&psp->keys_inserted, 0);
 	atomic_set(&psp->insert_errors, 0);
 	atomic_set(&psp->insert_late, 0);
+	atomic_set(&psp->keys_refused, 0);
 
 	WRITE_ONCE(psp->enabled, true);
 }
@@ -449,6 +454,8 @@ void idpf_psp_tx_key_failed(struct idpf_adapter *adapter,
 			    struct idpf_psp_tx_key *key)
 {
 	atomic_inc(&adapter->psp.insert_errors);
+	/* The SADB entry reserved for the key wasn't used */
+	atomic_dec(&adapter->psp.sadb_used);
 
 	spin_lock_bh(&key->lock);
 	if (key->idx == IDPF_PSP_IDX_IN_PROG)
@@ -456,6 +463,54 @@ void idpf_psp_tx_key_failed(struct idpf_adapter *adapter,
 	spin_unlock_bh(&key->lock);
 }
 
+/**
+ * idpf_psp_sadb_full - Check if new PSP TX keys must be refused
+ * @adapter: private data struct
+ *
+ * Return: true if the SADB or the insertion queue is full, false otherwise.
+ */
+static bool idpf_psp_sadb_full(struct idpf_adapter *adapter)
+{
+	/* sadb_entries fits in 26 bits, see idpf_psp_negotiate_caps() */
+	return atomic_read(&adapter->psp.sadb_used) >=
+	       (int)adapter->psp.sadb_entries ||
+	       READ_ONCE(adapter->psp.ins_queued) >= IDPF_PSP_INS_QUEUE_MAX;
+}
+
+/**
+ * idpf_psp_queue_insert - Queue a TX key for insertion into the SADB
+ * @adapter: private data struct
+ * @key: the TX key, with its SPI and key set
+ *
+ * Reserve a SADB entry for the key and queue it for insertion. The PSP work
+ * inserts the queued keys, see idpf_send_insert_psp_keys(), and releases the
+ * reference taken on @key once the insertion completed.
+ *
+ * Return: 0 on success, -ENOSPC if the SADB or the insertion queue is full.
+ */
+int idpf_psp_queue_insert(struct idpf_adapter *adapter,
+			  struct idpf_psp_tx_key *key)
+{
+	struct idpf_adapter_psp *psp = &adapter->psp;
+
+	spin_lock_bh(&psp->insert_lock);
+	if (idpf_psp_sadb_full(adapter)) {
+		spin_unlock_bh(&psp->insert_lock);
+		atomic_inc(&psp->keys_refused);
+		return -ENOSPC;
+	}
+
+	atomic_inc(&psp->sadb_used);
+	idpf_psp_tx_key_get(key);
+	list_add_tail(&key->ins_node, &psp->ins_list);
+	WRITE_ONCE(psp->ins_queued, psp->ins_queued + 1);
+	spin_unlock_bh(&psp->insert_lock);
+
+	idpf_queue_psp_work(adapter);
+
+	return 0;
+}
+
 /**
  * idpf_psp_set_config - Set the PSP device configuration
  * @psd: PSP device
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.h b/drivers/net/ethernet/intel/idpf/idpf_psp.h
index 0b2ae019b4a0..377cd4889f51 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.h
@@ -59,6 +59,8 @@ void idpf_psp_tx_key_inserted(struct idpf_adapter *adapter,
 			      struct idpf_psp_tx_key *key, u32 saidx);
 void idpf_psp_tx_key_failed(struct idpf_adapter *adapter,
 			    struct idpf_psp_tx_key *key);
+int idpf_psp_queue_insert(struct idpf_adapter *adapter,
+			  struct idpf_psp_tx_key *key);
 
 #else /* !CONFIG_INET_PSP */
 
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
index e503f3cd6cfe..ea8ddde5cee2 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -127,6 +127,7 @@ struct idpf_psp_rx_key {
  *		  see idpf_psp_insert_timeout()
  * @ins_list: TX keys queued for insertion
  * @ins_queued: number of keys in @ins_list
+ * @sadb_used: SADB entries used, or reserved by keys queued for insertion
  * @keys_allocated: RX keys allocated
  * @keys_inserted: TX keys inserted into the SADB
  * @insert_errors: TX keys whose insertion failed
@@ -134,6 +135,7 @@ struct idpf_psp_rx_key {
  * @keys_removed: SA indexes deleted
  * @keys_lost: SA indexes that couldn't be deleted
  * @del_retries: SA indexes retried after a failed deletion request
+ * @keys_refused: TX keys refused, SADB or insertion queue full
  * @psp_dev: the PSP device, see idpf_psp_register()
  * @caps: capabilities of @psp_dev
  */
@@ -170,6 +172,7 @@ struct idpf_adapter_psp {
 	struct timer_list insert_timer;
 	struct list_head ins_list;
 	u32 ins_queued;
+	atomic_t sadb_used;
 	atomic_t keys_allocated;
 	atomic_t keys_inserted;
 	atomic_t insert_errors;
@@ -177,6 +180,7 @@ struct idpf_adapter_psp {
 	atomic_t keys_removed;
 	atomic_t keys_lost;
 	atomic_t del_retries;
+	atomic_t keys_refused;
 	struct psp_dev *psp_dev;
 	struct psp_dev_caps caps;
 };
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
index 846d5047cbfc..12eee48446af 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
@@ -360,6 +360,7 @@ static u32 idpf_psp_keys_deleted(struct idpf_adapter *adapter, u32 deleted)
 	sub = min_t(u32, deleted, max(atomic_read(&psp->keys_lost), 0));
 	atomic_sub(sub, &psp->keys_lost);
 	atomic_add(sub, &psp->keys_removed);
+	atomic_sub(sub, &psp->sadb_used);
 
 	return sub;
 }
@@ -404,6 +405,7 @@ static void idpf_psp_delete_done(struct idpf_adapter *adapter,
 	struct idpf_psp_tx_key *key, *tmp;
 
 	atomic_add(removed, &adapter->psp.keys_removed);
+	atomic_sub(removed, &adapter->psp.sadb_used);
 	idpf_psp_delete_settled(adapter, lost, timed_out);
 	if (lost)
 		net_warn_ratelimited("%s: %u SA indexes couldn't be deleted\n",
@@ -661,6 +663,8 @@ static void idpf_psp_insert_late(struct idpf_adapter *adapter,
 			continue;
 
 		atomic_inc(&adapter->psp.insert_late);
+		/* The SA index is used until it is deleted */
+		atomic_inc(&adapter->psp.sadb_used);
 		key = idpf_psp_tx_key_alloc();
 		if (!key) {
 			atomic_inc(&adapter->psp.keys_lost);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

