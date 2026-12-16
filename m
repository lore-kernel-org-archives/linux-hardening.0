Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416625;
	b=AuFh+yMYT8D1xOruV5V+hQQ3hG+iCl6t2V4xWc9BCg3JImXQNNT/lQ6d1WTdkZ4GYBqT
	 utGGJUG2hXgfSoq+m70l4tmTEmGrHRQtXHl3u0g0n944kBryAqorCOCrmIbeEs3IAPK6e
	 phw4Qgwynr4lH3xYcxJihz8/pd3E9qvFXt262HO36mQevaBa/DWfGesjYLp6HiSCG3L5l
	 /qcxEqso0X5ZrvZtLG+yc5Puu7CNO5F05nPbg4Tj1EuJlPqNURxJJIjutLR+cgcaop2P4
	 iodSZ31wRo9f2Wt8ObLtZdFVjbvYdytP9msvWY0y6YkMv4RwAhhNh2iTOI+nY9+OZUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fXKI9BfCUDO2ccvpMv03sY/anIe1CIu+NxmprH01hyI=;
	b=POs/DeftCz57vmD9L2pySb0UHwMgLB8XPr8gE0rclM3bsh7dVrTd8QJV7mv+zfnBFa5P
	 6SX79fhVcelUC92ot4Ut1GwPjZw+MYY3/ccK7RYDkHde67XkdxYvyoDXHSSKUSRBsl+TA
	 irBa/cXPPrYPncHbAQ7igLZAhPMApgBFF9KCI9znImv37I6sx1CILxlqwxb/1WsoI4IEr
	 EyoEq4DLOYji3/Sj3b0OZ8hvOYbjNM20rKLkbtNOWb8Czu67mFtT9Vg1fB2aH17grvHNL
	 rU+dTJHGIAGz2/vbHXlnt/xZRswzzEQhTUbYr6L/4Uw0aB2Y/HYfjMOihk6puqxkY9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PezXPTmW;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFEE60A3816
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 10:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFEE60A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PezXPTmW
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-560292e4c75so34961291cf.3
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 02:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416624; x=1798021424; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXKI9BfCUDO2ccvpMv03sY/anIe1CIu+NxmprH01hyI=;
        b=PezXPTmWiDChaygJXz/VCLwKWyetscVgwZUnr8F+avvGEj+NwVo/BDGeOSr04eCsyo
         Iz7zktYXgnINDTS1eFAmoHgTDN9N2CDAwQDRPDPfw8s6dKsIi7boEHAl2WaLHGNRFy4v
         5KXBKsIr/OHJSvT4uR5PMtpPCjRcaMjIiFr378ZhqWNW/A2sIB7aSQwoLd2XkDLzQ4Ks
         z6qmsPyib1V14Br5c6W1cVhWziDfbaE5eZPo5vFJVsvYVD0BESPZipNv19P59f8nwYkI
         DQseskPIZIAcaMBe2HqaK4SEvilRBmZ5pMMfNXNYLCkFTHX2P2fhvTPE+2C/V/iNqRCG
         mq8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416624; x=1798021424;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fXKI9BfCUDO2ccvpMv03sY/anIe1CIu+NxmprH01hyI=;
        b=Ll27wRf4C+agz4fsWDRJPY8XNV0GQqfTv1DqisIOpan8TEZWbzfPg2FvvSK1kgwKpt
         WmCPdNROPLKaXCrtOIrn2rG4mYu1X7mZrP5EFYYfP6nEj0ieB2IA+0MuXfwcxhEVBh8/
         bvzqZBCL2+ju3Ac03aOU20VAOWs203VCcCyLWmfe0isUHyJqstzGtVXXcPhF+4VG1EvU
         nR2CPaTxdpFv+DQGyW+CpRJ6OlkKVFtEAfBuKMDngLdLS0FSSIfEY29bflrnxymZV5Aj
         cCOCJOb/JzBqSOI8eUlUF5APJS9x9E4PURvm3RFFTyozbKUKUyNh5RIhXnMzjOWi/hvG
         PBuw==
X-Forwarded-Encrypted: i=1; AL+hErH2qHobqhn8hRMtiX3CaMVd719PpbvXlqxPJDFjLyxZBqzCDRU46P5clW4ty87OgE91aPzT7tqXu/0MTuW/KKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT5A++YUpW+TB8qZr4R52W4MpcamBtvVura5opULs217iLJSxy
	mvAlS9Z1nEtLZloUeFKEDLYDtz9rrPtWS+CQNUKsvx08p/eUQwERlfj5DrzUsxdiw/bTa9l49Rf
	fNg==
X-Received: from qtyy18-n2.prod.google.com ([2002:a05:622a:22d2:20b0:55e:ee16:f439])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:6542:0:b0:560:2144:8d6f
 with SMTP id d75a77b69052e-5603de0bee6mr38520641cf.62.1797416624227; Wed, 16
 Dec 2026 02:23:44 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:24 +0000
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
Message-ID: <20261216102331.1525250-8-stani@google.com>
Subject: [PATCH iwl-next v2 07/14] idpf: psp: add support for psp rx key allocation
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

Add support for allocating PSP RX keys on demand:
- Introduce VIRTCHNL2_OP_PSP_ALLOCATE_KEYS (560),
  enum virtchnl2_psp_allocate_response_flags,
  struct virtchnl2_psp_allocate_keys_request/_response and
  struct virtchnl2_allocate_psp_key_v0/_v1.
- Implement idpf_send_allocate_psp_key(), which allocates one V0 RX
  key with a synchronous request, validates the reply (key type,
  keys_size_bytes and length) and wipes the key from the mailbox
  buffer. The key, its SPI and the generation of its master key are
  returned in struct idpf_psp_rx_key.
- Implement the rx_spi_alloc PSP device op. It gets the adapter from
  the netdev of the PSP device.
- Keep a copy of the vport ID in adapter->psp.vport_id: the PSP requests
  are sent without vport_ctrl_lock, while a soft reset rewrites the
  vport and a hard reset frees it.
- Wipe the RX keys of late replies, which libie passes to
  idpf_recv_event_msg() after the request timed out.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_lib.c    |  3 +
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 43 ++++++++++
 drivers/net/ethernet/intel/idpf/idpf_psp.h    |  6 ++
 .../net/ethernet/intel/idpf/idpf_psp_def.h    | 20 +++++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 82 +++++++++++++++++++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  2 +
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   |  3 +
 include/linux/net/intel/virtchnl2.h           | 78 ++++++++++++++++++
 8 files changed, 237 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index 4491ab610c56..bb6bb1b0e666 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1145,6 +1145,9 @@ static struct idpf_vport *idpf_vport_alloc(struct idpf_adapter *adapter,
 	/* fill vport slot in the adapter struct */
 	adapter->vports[idx] = vport;
 	adapter->vport_ids[idx] = idpf_get_vport_id(vport);
+	/* Copy for the PSP requests, which are sent without vport_ctrl_lock */
+	if (IS_ENABLED(CONFIG_INET_PSP) && !idx)
+		WRITE_ONCE(adapter->psp.vport_id, adapter->vport_ids[idx]);
 
 	adapter->num_alloc_vports++;
 	/* prepare adapter->next_vport for next use */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
index 1164698a7060..50ef5c037a38 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -100,6 +100,9 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 		return;
 	}
 
+	/* The counters cover the time since the core init */
+	atomic_set(&psp->keys_allocated, 0);
+
 	WRITE_ONCE(psp->enabled, true);
 }
 
@@ -122,9 +125,49 @@ static int idpf_psp_set_config(struct psp_dev *psd, struct psp_dev_config *conf,
 	return 0;
 }
 
+/**
+ * idpf_psp_rx_spi_alloc - Allocate a PSP RX SPI and key
+ * @psd: PSP device
+ * @version: PSP version
+ * @key: filled with the allocated SPI and key
+ * @extack: netlink extended ack for error reporting
+ *
+ * Allocate one RX key with a synchronous VIRTCHNL2_OP_PSP_ALLOCATE_KEYS
+ * request.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+static int idpf_psp_rx_spi_alloc(struct psp_dev *psd, u32 version,
+				 struct psp_key_parsed *key,
+				 struct netlink_ext_ack *extack)
+{
+	struct idpf_adapter *adapter = idpf_netdev_to_adapter(psd->main_netdev);
+	struct idpf_psp_rx_key rx_key;
+	int err;
+
+	/* Only version 0 keys are allocated, see idpf_psp_register() */
+	if (psp_key_size(version) != sizeof(rx_key.key)) {
+		NL_SET_ERR_MSG_MOD(extack, "Unsupported PSP version");
+		return -EOPNOTSUPP;
+	}
+
+	err = idpf_send_allocate_psp_key(adapter, &rx_key);
+	if (err) {
+		NL_SET_ERR_MSG_MOD(extack, "Failed to allocate RX SPI and key");
+		return err;
+	}
+
+	key->spi = rx_key.spi;
+	memcpy(key->key, rx_key.key, sizeof(rx_key.key));
+	memzero_explicit(&rx_key, sizeof(rx_key));
+
+	return 0;
+}
+
 /* PSP device operations, see idpf_psp_register() */
 static struct psp_dev_ops idpf_psp_ops = {
 	.set_config	= idpf_psp_set_config,
+	.rx_spi_alloc	= idpf_psp_rx_spi_alloc,
 };
 
 /**
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.h b/drivers/net/ethernet/intel/idpf/idpf_psp.h
index 042f608ff483..4b51a7acf875 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.h
@@ -10,6 +10,8 @@
 void idpf_psp_init(struct idpf_adapter *adapter);
 void idpf_psp_register(struct idpf_adapter *adapter);
 void idpf_psp_unregister(struct idpf_adapter *adapter);
+void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
+			      const struct libie_ctlq_msg *ctlq_msg);
 
 #else /* !CONFIG_INET_PSP */
 
@@ -17,6 +19,10 @@ static inline void idpf_psp_init(struct idpf_adapter *adapter) { }
 static inline void idpf_psp_register(struct idpf_adapter *adapter) { }
 static inline void idpf_psp_unregister(struct idpf_adapter *adapter) { }
 
+static inline void
+idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
+			 const struct libie_ctlq_msg *ctlq_msg) { }
+
 #endif /* CONFIG_INET_PSP */
 
 #endif /* !_IDPF_PSP_H_ */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
index 0829d0bbd92b..5de8119959d3 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -3,6 +3,7 @@
 #ifndef _IDPF_PSP_DEF_H_
 #define _IDPF_PSP_DEF_H_
 
+#include <linux/net/intel/virtchnl2.h>
 #include <net/psp.h>
 
 /* SA index widths supported by the driver, negotiated per adapter with
@@ -11,6 +12,18 @@
 #define IDPF_PSP_SAIDX_WIDTH_21		21
 #define IDPF_PSP_SAIDX_WIDTH_26		26
 
+/**
+ * struct idpf_psp_rx_key - PSP RX key allocated by the CP
+ * @spi: SPI of the key
+ * @generation: generation of the master key of the CP that derives the key
+ * @key: the key
+ */
+struct idpf_psp_rx_key {
+	__be32 spi;
+	u32 generation;
+	u8 key[VIRTCHNL2_PSP_KEY_SIZE_V0];
+};
+
 /**
  * struct idpf_adapter_psp - PSP offload state of an adapter
  * @enabled: PSP was negotiated with the CP in the last core init, see
@@ -19,6 +32,11 @@
  * @saidx_width: SA index width granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
  * @psp_caps: PSP capabilities granted by VIRTCHNL2_OP_PSP_GET_CAPS, see
  *	      enum virtchnl2_psp_caps
+ * @vport_id: ID of adapter->vports[0] for the PSP requests. A copy, as the
+ *	      requests are sent without vport_ctrl_lock, while a soft reset
+ *	      rewrites the vport and a hard reset frees it. Set in
+ *	      idpf_vport_alloc().
+ * @keys_allocated: RX keys allocated
  * @psp_dev: the PSP device, see idpf_psp_register()
  * @caps: capabilities of @psp_dev
  */
@@ -27,6 +45,8 @@ struct idpf_adapter_psp {
 	u32 sadb_entries;
 	u8 saidx_width;
 	u32 psp_caps;
+	u32 vport_id;
+	atomic_t keys_allocated;
 	struct psp_dev *psp_dev;
 	struct psp_dev_caps caps;
 };
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
index ba114324d818..84f2bb7491d8 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
@@ -135,3 +135,85 @@ int idpf_send_get_psp_caps(struct idpf_adapter *adapter,
 	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
 	return err;
 }
+
+/**
+ * idpf_send_allocate_psp_key - Allocate a PSP RX key
+ * @adapter: Driver specific private structure
+ * @key: filled with the allocated SPI and key and their master key generation
+ *
+ * Allocate one RX key with a synchronous VIRTCHNL2_OP_PSP_ALLOCATE_KEYS
+ * request. The caller must be allowed to sleep.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int idpf_send_allocate_psp_key(struct idpf_adapter *adapter,
+			       struct idpf_psp_rx_key *key)
+{
+	struct libie_ctlq_xn_send_params xn_params = {
+		.chnl_opcode	= VIRTCHNL2_OP_PSP_ALLOCATE_KEYS,
+		.timeout_ms	= IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC,
+	};
+	const struct virtchnl2_psp_allocate_keys_response *vc_reply;
+	struct virtchnl2_psp_allocate_keys_request key_req = { };
+	const struct virtchnl2_allocate_psp_key_v0 *v0_key;
+	size_t reply_sz;
+	int err;
+
+	BUILD_BUG_ON(sizeof(key->key) != sizeof(v0_key->v0_key));
+
+	key_req.vport_id = cpu_to_le32(READ_ONCE(adapter->psp.vport_id));
+	key_req.num_keys = cpu_to_le32(1);
+	key_req.key_type = VIRTCHNL2_PSP_KEY_TYPE_V0;
+	/* key_req.domain stays zeroed: VIRTCHNL2_PSP_DOMAIN_NONE */
+
+	err = idpf_send_mb_msg_stack(adapter, &xn_params, &key_req);
+	if (err)
+		return err;
+
+	reply_sz = xn_params.recv_mem.iov_len;
+	vc_reply = xn_params.recv_mem.iov_base;
+	if (reply_sz < sizeof(*vc_reply) + sizeof(*v0_key) ||
+	    vc_reply->key_type != VIRTCHNL2_PSP_KEY_TYPE_V0 ||
+	    le32_to_cpu(vc_reply->keys_size_bytes) != sizeof(*v0_key)) {
+		net_warn_ratelimited("%s: invalid reply of %zu bytes\n",
+				     __func__, reply_sz);
+		err = -EIO;
+		goto release_rx;
+	}
+
+	v0_key = (const struct virtchnl2_allocate_psp_key_v0 *)vc_reply->keys;
+	key->spi = cpu_to_be32(le32_to_cpu(v0_key->spi));
+	key->generation = le32_to_cpu(vc_reply->master_key_generation);
+	memcpy(key->key, v0_key->v0_key, sizeof(key->key));
+	atomic_inc(&adapter->psp.keys_allocated);
+
+release_rx:
+	/* Don't leave the RX key in the recycled mailbox buffer */
+	if (reply_sz)
+		memzero_explicit(xn_params.recv_mem.iov_base, reply_sz);
+	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
+	return err;
+}
+
+/**
+ * idpf_psp_recv_late_reply - Handle a late reply to a PSP request
+ * @adapter: Driver specific private structure
+ * @ctlq_msg: reply, its receive buffer is released by the caller
+ *
+ * libie passes the replies to requests that timed out to idpf_recv_event_msg().
+ * The RX key of an allocation reply is wiped.
+ */
+void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
+			      const struct libie_ctlq_msg *ctlq_msg)
+{
+	const struct kvec *buff = &ctlq_msg->recv_mem;
+
+	switch (ctlq_msg->chnl_opcode) {
+	case VIRTCHNL2_OP_PSP_ALLOCATE_KEYS:
+		if (buff->iov_base)
+			memzero_explicit(buff->iov_base, buff->iov_len);
+		break;
+	default:
+		break;
+	}
+}
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
index b1c64575b417..36c8d48ca8e5 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
@@ -11,5 +11,7 @@ int idpf_send_get_crypto_caps(struct idpf_adapter *adapter,
 			      struct virtchnl2_crypto_get_caps *caps);
 int idpf_send_get_psp_caps(struct idpf_adapter *adapter,
 			   struct virtchnl2_psp_get_caps *caps);
+int idpf_send_allocate_psp_key(struct idpf_adapter *adapter,
+			       struct idpf_psp_rx_key *key);
 
 #endif /* !_IDPF_PSP_VIRTCHNL_H_ */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index 68ca83c4bb43..155ef14357dd 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -91,6 +91,9 @@ void idpf_recv_event_msg(struct libie_ctlq_ctx *ctx,
 
 	adapter = container_of(ctx, struct idpf_adapter, ctlq_ctx);
 	if (ctlq_msg->chnl_opcode != VIRTCHNL2_OP_EVENT) {
+		/* Late reply to a PSP request that timed out */
+		idpf_psp_recv_late_reply(adapter, ctlq_msg);
+
 		dev_dbg(&adapter->pdev->dev,
 			"Unhandled message with opcode %u from CP\n",
 			ctlq_msg->chnl_opcode);
diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/intel/virtchnl2.h
index 98f6795ae534..ace4cfe2b28f 100644
--- a/include/linux/net/intel/virtchnl2.h
+++ b/include/linux/net/intel/virtchnl2.h
@@ -85,6 +85,7 @@ enum virtchnl2_op {
 	VIRTCHNL2_OP_GET_FLOW_RULE			= 552,
 	VIRTCHNL2_OP_DEL_FLOW_RULE			= 553,
 	/* Crypto/PSP opcodes */
+	VIRTCHNL2_OP_PSP_ALLOCATE_KEYS			= 560,
 	VIRTCHNL2_OP_CRYPTO_GET_CAPS			= 564,
 	VIRTCHNL2_OP_PSP_GET_CAPS			= 565,
 };
@@ -1889,6 +1890,15 @@ enum virtchnl2_psp_domain_type {
 	/* 0x8000 to 0xFFFF are reserved */
 };
 
+/* VIRTCHNL2_PSP_ALLOC_KEY_EXHAUSTED: the keys derived from the current master
+ * key are exhausted and a master key rotation will be performed
+ * automatically. Only set on partial success, i.e. if fewer keys than
+ * requested, but at least one, were allocated.
+ */
+enum virtchnl2_psp_allocate_response_flags {
+	VIRTCHNL2_PSP_ALLOC_KEY_EXHAUSTED		= BIT(0),
+};
+
 /**
  * struct virtchnl2_psp_key_domain - PSP key domain
  * @type: See enum virtchnl2_psp_domain_type
@@ -1907,4 +1917,72 @@ struct virtchnl2_psp_key_domain {
 };
 VIRTCHNL2_CHECK_STRUCT_LEN(16, virtchnl2_psp_key_domain);
 
+/**
+ * struct virtchnl2_psp_allocate_keys_request - Allocate PSP RX keys request
+ * @vport_id: Virtual port ID
+ * @num_keys: Number of keys requested, 0 only reads the active master key
+ *	      generation
+ * @key_type: See enum virtchnl2_psp_key_type
+ * @pad: Reserved/padding
+ * @domain: Key domain, must be zero-filled if VIRTCHNL2_CAP_PSP_DOMAIN was
+ *	    not granted
+ */
+struct virtchnl2_psp_allocate_keys_request {
+	__le32 vport_id;
+	__le32 num_keys;
+	u8 key_type;
+	u8 pad[7];
+	struct virtchnl2_psp_key_domain domain;
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(32, virtchnl2_psp_allocate_keys_request);
+
+/**
+ * struct virtchnl2_allocate_psp_key_v0 - Allocated PSP V0 key entry
+ * @spi: Security parameter index
+ * @pad: Reserved/padding
+ * @v0_key: 128-bit key
+ */
+struct virtchnl2_allocate_psp_key_v0 {
+	__le32 spi;
+	u8 pad[4];
+	u8 v0_key[VIRTCHNL2_PSP_KEY_SIZE_V0];
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(24, virtchnl2_allocate_psp_key_v0);
+
+/**
+ * struct virtchnl2_allocate_psp_key_v1 - Allocated PSP V1 key entry
+ * @spi: Security parameter index
+ * @pad: Reserved/padding
+ * @v1_key: 256-bit key
+ */
+struct virtchnl2_allocate_psp_key_v1 {
+	__le32 spi;
+	u8 pad[4];
+	u8 v1_key[VIRTCHNL2_PSP_KEY_SIZE_V1];
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(40, virtchnl2_allocate_psp_key_v1);
+
+/**
+ * struct virtchnl2_psp_allocate_keys_response - Allocate PSP RX keys response
+ * @vport_id: Virtual port ID
+ * @key_type: See enum virtchnl2_psp_key_type
+ * @allocate_response_flags: See enum virtchnl2_psp_allocate_response_flags
+ * @pad1: Reserved/padding
+ * @master_key_generation: Master key generation, increased by 1 every time
+ *			   the set of active master keys changes
+ * @keys_size_bytes: Total size of keys payload in bytes
+ * @keys: Flexible array of struct virtchnl2_allocate_psp_key_v0 or
+ *	  struct virtchnl2_allocate_psp_key_v1 entries
+ */
+struct virtchnl2_psp_allocate_keys_response {
+	__le32 vport_id;
+	u8 key_type;
+	u8 allocate_response_flags;
+	u8 pad1[2];
+	__le32 master_key_generation;
+	__le32 keys_size_bytes;
+	u8 keys[] __counted_by_le(keys_size_bytes);
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(16, virtchnl2_psp_allocate_keys_response);
+
 #endif /* _VIRTCHNL_2_H_ */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

