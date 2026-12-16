Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416626;
	b=vIbMLBedivwU+jaulnscy7MSsv4rDXjs/tqQ/qeqFHVlShr6sOel8ubwlvkfpvspUYww
	 vaoZcbj/cG3x9ATuwNIE2i0RL2829mY267RqG0FsJnIBKdBR7GFVIEbmpfZvAJsUY47uf
	 hXhjcZlke/svn07p6AH3zCOUJBGx2mtr0Nd44pTOVXSs/4OtHE9/Ytso5zdUqF0SSPSTo
	 7LyMefz8ucSm8ngd0JCProj9nMhTHrqbZGFpcDtpMCAnxH8dzhYm2pZ0gVNyYdMyMDY7E
	 Vri0X7fO6jktyHWbyqJtuxGnwf31HCFwMH1GdM2QeOq5+YnEBtyMMDepj/WHnhbrqFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FLN2gQy9QwESYKgQAni5M6pjnNzV5OyvZHS/WfoeraM=;
	b=qn5jKrxEBwKl5PeyWzlWHoprRATEMLPaOW5oyUzuW3Sdx3ebpmnbS1+cSPqgkGbmlpQE
	 fwAu4S+cHMiOQlY6LYyAH0PJCSyDYuQvUAf6fjmeCBAXoK4cJDWTdl5XoWUYzfqSecVZX
	 gFXIqgDc9p0jbwV5PHxC2sfTpGgPRLYUOp9mU+HIgXCy00WS8BGPQcc8XCrQmI3egvaI1
	 HT5juCqA+ORBI2bYuEk9QRsLalUrLidrMqUGJuaF6u4Cmc3vAP6p7llbt1KvLrURElXm8
	 xrgA7VIFEqFF+LIe7rEGKFEG3a8hZBy8izsMfrVDgMPf9GT45Jhk9u5NE1ul5nYq8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ur4bj0B2;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C47360A3834
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 10:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C47360A3834
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ur4bj0B2
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso281511085a.1
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 02:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416625; x=1798021425; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLN2gQy9QwESYKgQAni5M6pjnNzV5OyvZHS/WfoeraM=;
        b=Ur4bj0B2FirI60V0pXj2eaYlkITx0pmb0BQOQ9otpRzdZ4tR0vNwWEjg17inqyr3kN
         4lEj2iNu8n3SS3w5mXVJzQBLEpScNv8g0EPwiP7JfCzHd2LUSFdWiwS7oN39ynV3iK/z
         kOIN1qfTs9jDGosWwlCMA+k/JtutyYqjTdH/qU7KAh7rTWTY7siTUknFh88z3MKzh0LI
         ODadXFfTDF4uB3nIdE2o7jJTveNRxhUPYHwLwM6c7g0e8+gTbIIUwKmXdd7ij/gsj1Bb
         vIAoM6xNG+l6j/KHAs5Yvhl6stm6uKk08Ba7HaDm0upTNO/OtROLs9XE73U04E+NiLc6
         UKLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416625; x=1798021425;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FLN2gQy9QwESYKgQAni5M6pjnNzV5OyvZHS/WfoeraM=;
        b=ULgoBsYewxQbEhDYSnjXBCuByFqPWwtePO00ACIixS6iecuboYK9Mw9epjLDJhg0He
         yH3/aYEtaw8x88IWUlze/+9zF/tZ57Dw+PRIiM+cbMUoNSm8AmJNL6set8PU4mAgAVG4
         2psbwlZUh85kIpv7oftgrMeGyVckhCXE7XEZ8mxqTqg4UHKbzyRFUu8cqZ7oax20nv8A
         lIPIV7qpGWHFuTHjvJeEiRvpf3MMirKFj8DQ69AnOUJe7afXswzsezmOJd09gJh7K+gi
         djuwtfq7pBZXYomofnDgntI43E2AEgSEDvMm9QfU9ix04Bozgxf2OiyaBcyn/rta4XWL
         1yWw==
X-Forwarded-Encrypted: i=1; AL+hErHtlwQ2K+beq8+24OCJNdD8x1k/nWoFR/K5NMR3l0GWKWYSCD82WFyodMVxeNWxstUKCUbMBXhtloKY7m9oa3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2N1p1ep3k0w2dKc/xxgOMHNTdKkWb7WzM/n2I7Q3xhuRA29Wk
	q9GmNOryj8283aJoAIrUH68aife6bFmUvmcQnztk7oBkHUfxuSOwftYmj1CGCHMwj4kSzWglod5
	cXA==
X-Received: from qkoj16.prod.google.com ([2002:a05:620a:4110:b0:93e:56ae:e177])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4515:b0:949:b9db:f736
 with SMTP id af79cd13be357-94d487a0163mr426659885a.25.1797416624979; Wed, 16
 Dec 2026 02:23:44 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:25 +0000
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
Message-ID: <20261216102331.1525250-9-stani@google.com>
Subject: [PATCH iwl-next v2 08/14] idpf: psp: add support for psp key rotation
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

Add support for PSP master key rotation:
- Introduce VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST (563),
  struct virtchnl2_psp_rotate_keygen_request/_response,
  VIRTCHNL2_EVENT_PSP_ROTATE_KEY (4) and
  struct virtchnl2_psp_rotation_event/_data.
- Implement the key_rotate PSP device op with
  idpf_psp_rotation_request(), which fails with -EOPNOTSUPP if
  VIRTCHNL2_CAP_PSP_REQUEST_ROTATION was not granted.
- Make the PSP device generation follow the master key generation of
  the CP. The CP owns the two master keys and also rotates them on its
  own: a function may not even be allowed to request a rotation. It
  reports the generation of the master key with each RX key and in its
  reply to a rotation request. The PSP device generation advances when
  that generation does, instead of only when the PSP core rotates, so
  the generation of an association identifies the master key of its RX
  key whoever rotated. It advances by one whatever the number of
  rotations of the CP, as the PSP core only compares generations. The
  RX path, in a later patch, reports for each packet the generation of
  the master key that the key phase bit of its SPI selects: the
  associations of a master key that the CP discarded stop matching.
- The PSP core gives the generation to an association before the RX key
  is allocated. If the CP rotated on its own since the last RX key, that
  generation isn't the one of the new RX key: the allocation fails with
  -EAGAIN, once, as the generation is updated for the next one. An RX
  key of an older master key than the one already known is refused.
- A rotation request that failed or timed out doesn't change the
  generation, nor does one for which the CP doesn't report a newer
  master key generation, which fails with -EIO. If the CP still rotated
  after a timeout, the late reply is logged, and the rotation is handled
  as one that the CP did on its own.
- Handle VIRTCHNL2_EVENT_PSP_ROTATE_KEY in idpf_recv_event_msg() with
  idpf_psp_rotation_event(), which logs the new master key generation.
  The PSP core isn't told about the rotations it didn't request, like
  in mlx5: the associations aren't marked stale and no notification is
  sent. Document the limitation.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 129 ++++++++++++++++++
 drivers/net/ethernet/intel/idpf/idpf_psp.h    |   6 +
 .../net/ethernet/intel/idpf/idpf_psp_def.h    |   9 ++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 104 ++++++++++++++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |   1 +
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   |   3 +
 include/linux/net/intel/virtchnl2.h           |  53 +++++++
 7 files changed, 305 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
index 50ef5c037a38..94d508ba51f6 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -100,6 +100,12 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 		return;
 	}
 
+	/* The next PSP device starts at generation 0, the master keys of the
+	 * CP are learned again
+	 */
+	psp->generation = 0;
+	psp->cp_gen_valid = false;
+
 	/* The counters cover the time since the core init */
 	atomic_set(&psp->keys_allocated, 0);
 
@@ -125,6 +131,51 @@ static int idpf_psp_set_config(struct psp_dev *psd, struct psp_dev_config *conf,
 	return 0;
 }
 
+/**
+ * idpf_psp_gen_sync - Make the PSP device generation follow the CP
+ * @adapter: private data struct
+ * @psd: PSP device, locked
+ * @cp_gen: master key generation reported by the CP
+ *
+ * The CP owns the two master keys which derive the RX keys. It rotates them
+ * when the PSP device asks, see idpf_psp_key_rotate(), and on its own: a
+ * function may not even be allowed to ask. It reports the generation of the
+ * master key with each RX key, and the new one in its reply to a rotation
+ * request.
+ *
+ * The PSP device generation advances when the master key generation of the CP
+ * does, so that the generation which the PSP core gives to an association
+ * identifies the master key of its RX key, whoever rotated the master keys.
+ * It advances by one whatever the number of rotations of the CP: the PSP core
+ * only compares generations, and a multiple of the 7 bit range of the PSP
+ * device generation must not look like no rotation.
+ *
+ * Return: true if the PSP device generation advanced.
+ */
+static bool idpf_psp_gen_sync(struct idpf_adapter *adapter,
+			      struct psp_dev *psd, u32 cp_gen)
+{
+	struct idpf_adapter_psp *psp = &adapter->psp;
+
+	lockdep_assert_held(&psd->lock);
+
+	if (!psp->cp_gen_valid) {
+		psp->cp_gen = cp_gen;
+		psp->cp_gen_valid = true;
+		return false;
+	}
+
+	/* Not newer, e.g. an RX key of the master key already known */
+	if ((s32)(cp_gen - psp->cp_gen) <= 0)
+		return false;
+
+	psp->cp_gen = cp_gen;
+	psp->generation = (psp->generation + 1) & PSP_GEN_VALID_MASK;
+	psd->generation = psp->generation;
+
+	return true;
+}
+
 /**
  * idpf_psp_rx_spi_alloc - Allocate a PSP RX SPI and key
  * @psd: PSP device
@@ -135,6 +186,13 @@ static int idpf_psp_set_config(struct psp_dev *psd, struct psp_dev_config *conf,
  * Allocate one RX key with a synchronous VIRTCHNL2_OP_PSP_ALLOCATE_KEYS
  * request.
  *
+ * The PSP core gave the generation of the PSP device to the association
+ * before calling this op. If the CP rotated the master keys on its own since
+ * the last RX key, that generation isn't the one of the master key of the new
+ * RX key, whose packets would be dropped: fail with -EAGAIN. The generation of
+ * the PSP device was updated, so the next allocation succeeds.
+ * An RX key of a master key older than the one already known is refused.
+ *
  * Return: 0 on success, negative error code on failure.
  */
 static int idpf_psp_rx_spi_alloc(struct psp_dev *psd, u32 version,
@@ -143,6 +201,7 @@ static int idpf_psp_rx_spi_alloc(struct psp_dev *psd, u32 version,
 {
 	struct idpf_adapter *adapter = idpf_netdev_to_adapter(psd->main_netdev);
 	struct idpf_psp_rx_key rx_key;
+	u8 gen = psd->generation;
 	int err;
 
 	/* Only version 0 keys are allocated, see idpf_psp_register() */
@@ -157,6 +216,19 @@ static int idpf_psp_rx_spi_alloc(struct psp_dev *psd, u32 version,
 		return err;
 	}
 
+	idpf_psp_gen_sync(adapter, psd, rx_key.generation);
+	if (rx_key.generation != adapter->psp.cp_gen) {
+		memzero_explicit(&rx_key, sizeof(rx_key));
+		NL_SET_ERR_MSG_MOD(extack, "PSP RX key of a stale master key");
+		return -EIO;
+	}
+
+	if (psd->generation != gen) {
+		memzero_explicit(&rx_key, sizeof(rx_key));
+		NL_SET_ERR_MSG_MOD(extack, "PSP master keys rotated by CP, try again");
+		return -EAGAIN;
+	}
+
 	key->spi = rx_key.spi;
 	memcpy(key->key, rx_key.key, sizeof(rx_key.key));
 	memzero_explicit(&rx_key, sizeof(rx_key));
@@ -164,10 +236,67 @@ static int idpf_psp_rx_spi_alloc(struct psp_dev *psd, u32 version,
 	return 0;
 }
 
+/**
+ * idpf_psp_key_rotate - Rotate the PSP master keys
+ * @psd: PSP device
+ * @extack: netlink extended ack for error reporting
+ *
+ * The PSP core suggests the next generation before calling this op. The
+ * generation follows the master key generation of the CP instead, see
+ * idpf_psp_gen_sync(). The rotation fails if the CP doesn't report a newer
+ * master key generation than the one already known.
+ *
+ * If the request fails, the generation doesn't change. If it timed out, the CP
+ * may still have rotated: the outcome is logged, see
+ * idpf_psp_recv_late_reply(), and a rotation is handled as one that the CP did
+ * on its own, see idpf_psp_rx_spi_alloc().
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+static int idpf_psp_key_rotate(struct psp_dev *psd,
+			       struct netlink_ext_ack *extack)
+{
+	struct idpf_adapter *adapter = idpf_netdev_to_adapter(psd->main_netdev);
+	struct idpf_adapter_psp *psp = &adapter->psp;
+	bool known = psp->cp_gen_valid;
+	u8 gen = psp->generation;
+	u32 cp_gen;
+	int err;
+
+	psd->generation = gen;
+
+	err = idpf_psp_rotation_request(adapter, &cp_gen);
+	if (err) {
+		if (err == -EOPNOTSUPP)
+			NL_SET_ERR_MSG_MOD(extack, "PSP key rotation request not granted by CP");
+		else
+			NL_SET_ERR_MSG_MOD(extack, "PSP key rotation request failed");
+
+		return err;
+	}
+
+	if (idpf_psp_gen_sync(adapter, psd, cp_gen))
+		return 0;
+
+	if (known) {
+		NL_SET_ERR_MSG_MOD(extack, "PSP master key generation not advanced by CP");
+		return -EIO;
+	}
+
+	/* The first master key generation that the CP reported, no RX key
+	 * was allocated before: the rotation still starts a new generation
+	 */
+	psp->generation = (gen + 1) & PSP_GEN_VALID_MASK;
+	psd->generation = psp->generation;
+
+	return 0;
+}
+
 /* PSP device operations, see idpf_psp_register() */
 static struct psp_dev_ops idpf_psp_ops = {
 	.set_config	= idpf_psp_set_config,
 	.rx_spi_alloc	= idpf_psp_rx_spi_alloc,
+	.key_rotate	= idpf_psp_key_rotate,
 };
 
 /**
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.h b/drivers/net/ethernet/intel/idpf/idpf_psp.h
index 4b51a7acf875..f4f7dd735498 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.h
@@ -12,6 +12,8 @@ void idpf_psp_register(struct idpf_adapter *adapter);
 void idpf_psp_unregister(struct idpf_adapter *adapter);
 void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
 			      const struct libie_ctlq_msg *ctlq_msg);
+void idpf_psp_rotation_event(struct idpf_adapter *adapter,
+			     const struct libie_ctlq_msg *ctlq_msg);
 
 #else /* !CONFIG_INET_PSP */
 
@@ -23,6 +25,10 @@ static inline void
 idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
 			 const struct libie_ctlq_msg *ctlq_msg) { }
 
+static inline void
+idpf_psp_rotation_event(struct idpf_adapter *adapter,
+			const struct libie_ctlq_msg *ctlq_msg) { }
+
 #endif /* CONFIG_INET_PSP */
 
 #endif /* !_IDPF_PSP_H_ */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
index 5de8119959d3..f6618b564faa 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -36,6 +36,12 @@ struct idpf_psp_rx_key {
  *	      requests are sent without vport_ctrl_lock, while a soft reset
  *	      rewrites the vport and a hard reset frees it. Set in
  *	      idpf_vport_alloc().
+ * @generation: PSP device generation. A copy, as the PSP core overwrites the
+ *		one of the PSP device before a key rotation.
+ * @cp_gen: master key generation of the CP that @generation stands for, see
+ *	    idpf_psp_gen_sync()
+ * @cp_gen_valid: @cp_gen is set. The three are protected by the PSP device
+ *		  lock.
  * @keys_allocated: RX keys allocated
  * @psp_dev: the PSP device, see idpf_psp_register()
  * @caps: capabilities of @psp_dev
@@ -46,6 +52,9 @@ struct idpf_adapter_psp {
 	u8 saidx_width;
 	u32 psp_caps;
 	u32 vport_id;
+	u8 generation;
+	u32 cp_gen;
+	bool cp_gen_valid;
 	atomic_t keys_allocated;
 	struct psp_dev *psp_dev;
 	struct psp_dev_caps caps;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
index 84f2bb7491d8..7be110ded7c9 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
@@ -195,6 +195,98 @@ int idpf_send_allocate_psp_key(struct idpf_adapter *adapter,
 	return err;
 }
 
+/**
+ * idpf_psp_rotation_request - Request a PSP master key rotation
+ * @adapter: Driver specific private structure
+ * @cp_gen: filled with the master key generation of the CP after the rotation
+ *
+ * Return: 0 on success, -EOPNOTSUPP if VIRTCHNL2_CAP_PSP_REQUEST_ROTATION was
+ * not granted, other negative error code on failure.
+ */
+int idpf_psp_rotation_request(struct idpf_adapter *adapter, u32 *cp_gen)
+{
+	struct libie_ctlq_xn_send_params xn_params = {
+		.chnl_opcode	= VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST,
+		.timeout_ms	= IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC,
+	};
+	const struct virtchnl2_psp_rotate_keygen_response *resp;
+	struct virtchnl2_psp_rotate_keygen_request req = { };
+	int err;
+
+	if (!(adapter->psp.psp_caps & VIRTCHNL2_CAP_PSP_REQUEST_ROTATION))
+		return -EOPNOTSUPP;
+
+	req.vport_id = cpu_to_le32(READ_ONCE(adapter->psp.vport_id));
+	/* req.domain stays zeroed: VIRTCHNL2_PSP_DOMAIN_NONE */
+
+	err = idpf_send_mb_msg_stack(adapter, &xn_params, &req);
+	if (err) {
+		net_warn_ratelimited("%s: err %d\n", __func__, err);
+		return err;
+	}
+
+	resp = xn_params.recv_mem.iov_base;
+	if (xn_params.recv_mem.iov_len >= sizeof(*resp)) {
+		*cp_gen = le32_to_cpu(resp->master_key_generation_id);
+	} else {
+		net_warn_ratelimited("%s: invalid reply of %zu bytes\n",
+				     __func__, xn_params.recv_mem.iov_len);
+		err = -EIO;
+	}
+	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
+
+	return err;
+}
+
+/**
+ * idpf_psp_rotation_event - Handle a VIRTCHNL2_EVENT_PSP_ROTATE_KEY event
+ * @adapter: Driver specific private structure
+ * @ctlq_msg: event message, its receive buffer is released by the caller
+ *
+ * The CP rotated the master keys, it reports the generation of the new active
+ * master key, which is logged. The CP also sends the event for the rotations
+ * that the driver requested.
+ *
+ * The PSP device generation follows a rotation that the PSP core didn't
+ * request when the next RX key is allocated, see idpf_psp_rx_spi_alloc(): the
+ * associations whose master key the rotation discarded stop matching the
+ * packets of their key phase once the first RX key of the new master key is
+ * handed out. The PSP device lock, which protects the generation, can't be
+ * taken here: it is held across synchronous mailbox requests that are
+ * completed by the mailbox task running this handler.
+ *
+ * The PSP core itself is not told: these associations aren't marked stale and
+ * no key rotation notification is sent. mlx5 has the same limitation, see "no
+ * support for protecting against external rotations" in
+ * mlx5e_psp_key_rotate(). A PSP core helper for drivers, doing what
+ * psp_nl_key_rotate_doit() does after the ->key_rotate() op succeeded, would
+ * lift it.
+ */
+void idpf_psp_rotation_event(struct idpf_adapter *adapter,
+			     const struct libie_ctlq_msg *ctlq_msg)
+{
+	const struct virtchnl2_psp_rotation_event *rt_event;
+	const struct kvec *buff = &ctlq_msg->recv_mem;
+	u32 gen;
+
+	if (!idpf_is_psp_ena(adapter)) {
+		net_warn_ratelimited("PSP not enabled, ignoring PSP rotation event.\n");
+		return;
+	}
+
+	if (!buff->iov_base || buff->iov_len < sizeof(*rt_event)) {
+		net_warn_ratelimited("Invalid payload size for PSP rotation event, payload size: %zu, expected min: %zu\n",
+				     buff->iov_len, sizeof(*rt_event));
+		return;
+	}
+
+	rt_event = buff->iov_base;
+	gen = le32_to_cpu(rt_event->psp_rotate_event.active_master_key_generation_id);
+
+	net_info_ratelimited("PSP Rotation Event processed, active master key generation %u.\n",
+			     gen);
+}
+
 /**
  * idpf_psp_recv_late_reply - Handle a late reply to a PSP request
  * @adapter: Driver specific private structure
@@ -202,17 +294,29 @@ int idpf_send_allocate_psp_key(struct idpf_adapter *adapter,
  *
  * libie passes the replies to requests that timed out to idpf_recv_event_msg().
  * The RX key of an allocation reply is wiped.
+ * A key rotation reply is logged: the request failed, see
+ * idpf_psp_key_rotate(), so a rotation applied late is handled as one that
+ * the CP did on its own.
  */
 void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
 			      const struct libie_ctlq_msg *ctlq_msg)
 {
 	const struct kvec *buff = &ctlq_msg->recv_mem;
+	const struct virtchnl2_psp_rotate_keygen_response *rot_resp;
 
 	switch (ctlq_msg->chnl_opcode) {
 	case VIRTCHNL2_OP_PSP_ALLOCATE_KEYS:
 		if (buff->iov_base)
 			memzero_explicit(buff->iov_base, buff->iov_len);
 		break;
+	case VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST:
+		rot_resp = buff->iov_base;
+		if (ctlq_msg->chnl_retval)
+			net_warn_ratelimited("PSP key rotation failed after timeout\n");
+		else if (rot_resp && buff->iov_len >= sizeof(*rot_resp))
+			net_warn_ratelimited("PSP key rotation applied after timeout, master key generation %u\n",
+					     le32_to_cpu(rot_resp->master_key_generation_id));
+		break;
 	default:
 		break;
 	}
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
index 36c8d48ca8e5..c8a92baf85d0 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
@@ -13,5 +13,6 @@ int idpf_send_get_psp_caps(struct idpf_adapter *adapter,
 			   struct virtchnl2_psp_get_caps *caps);
 int idpf_send_allocate_psp_key(struct idpf_adapter *adapter,
 			       struct idpf_psp_rx_key *key);
+int idpf_psp_rotation_request(struct idpf_adapter *adapter, u32 *cp_gen);
 
 #endif /* !_IDPF_PSP_VIRTCHNL_H_ */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index 155ef14357dd..a36e8f4c0fca 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -114,6 +114,9 @@ void idpf_recv_event_msg(struct libie_ctlq_ctx *ctx,
 	case VIRTCHNL2_EVENT_LINK_CHANGE:
 		idpf_handle_event_link(adapter, v2e);
 		break;
+	case VIRTCHNL2_EVENT_PSP_ROTATE_KEY:
+		idpf_psp_rotation_event(adapter, ctlq_msg);
+		break;
 	default:
 		dev_err(&adapter->pdev->dev,
 			"Unknown event %d from PF\n", event);
diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/intel/virtchnl2.h
index ace4cfe2b28f..9edaa9dfb3fa 100644
--- a/include/linux/net/intel/virtchnl2.h
+++ b/include/linux/net/intel/virtchnl2.h
@@ -86,6 +86,7 @@ enum virtchnl2_op {
 	VIRTCHNL2_OP_DEL_FLOW_RULE			= 553,
 	/* Crypto/PSP opcodes */
 	VIRTCHNL2_OP_PSP_ALLOCATE_KEYS			= 560,
+	VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST		= 563,
 	VIRTCHNL2_OP_CRYPTO_GET_CAPS			= 564,
 	VIRTCHNL2_OP_PSP_GET_CAPS			= 565,
 };
@@ -301,6 +302,7 @@ enum virtchnl2_event_codes {
 	VIRTCHNL2_EVENT_UNKNOWN			= 0,
 	VIRTCHNL2_EVENT_LINK_CHANGE		= 1,
 	/* Event type 2, 3 are reserved */
+	VIRTCHNL2_EVENT_PSP_ROTATE_KEY		= 4,
 };
 
 /* Transmit and Receive queue types are valid in legacy as well as split queue
@@ -1985,4 +1987,55 @@ struct virtchnl2_psp_allocate_keys_response {
 };
 VIRTCHNL2_CHECK_STRUCT_LEN(16, virtchnl2_psp_allocate_keys_response);
 
+/**
+ * struct virtchnl2_psp_rotate_keygen_request - Request master key rotation
+ * @vport_id: Virtual port ID
+ * @pad: Reserved/padding
+ * @domain: Key domain, must be zero-filled if VIRTCHNL2_CAP_PSP_DOMAIN was
+ *	    not granted
+ */
+struct virtchnl2_psp_rotate_keygen_request {
+	__le32 vport_id;
+	u8 pad[4];
+	struct virtchnl2_psp_key_domain domain;
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(24, virtchnl2_psp_rotate_keygen_request);
+
+/**
+ * struct virtchnl2_psp_rotate_keygen_response - Master key rotation response
+ * @vport_id: Virtual port ID
+ * @master_key_generation_id: Master key generation id
+ */
+struct virtchnl2_psp_rotate_keygen_response {
+	__le32 vport_id;
+	__le32 master_key_generation_id;
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(8, virtchnl2_psp_rotate_keygen_response);
+
+/**
+ * struct virtchnl2_psp_rotation_data - Master key rotation async event payload
+ * @active_master_key_generation_id: Active master key generation id
+ * @pad: Reserved/padding
+ * @domain: Key domain
+ */
+struct virtchnl2_psp_rotation_data {
+	__le32 active_master_key_generation_id;
+	u8 pad[4];
+	struct virtchnl2_psp_key_domain domain;
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(24, virtchnl2_psp_rotation_data);
+
+/**
+ * struct virtchnl2_psp_rotation_event - Master key rotation async event
+ * @event: Event opcode (VIRTCHNL2_EVENT_PSP_ROTATE_KEY = 4)
+ * @pad: Reserved/padding, aligns @psp_rotate_event to 8 bytes
+ * @psp_rotate_event: Rotation event payload
+ */
+struct virtchnl2_psp_rotation_event {
+	__le32 event;
+	u8 pad[4];
+	struct virtchnl2_psp_rotation_data psp_rotate_event;
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(32, virtchnl2_psp_rotation_event);
+
 #endif /* _VIRTCHNL_2_H_ */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

