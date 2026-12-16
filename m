Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416620;
	b=gvPHmZJNvNk8AyKcXQR8n6cevfLxpo0/qs6xRe0Ez/IgwqtpMl7fXTG143+i8mWqD3FQ
	 yK9AwwH/bTe8Mw5jRkiaxbOU+6ndcbMZTn8KfvBz1ABDG76e6g9Qa4IioA5cJj5VNDrZv
	 BLgUr5rridocokoonlKo7REgqCeK2vsa1HxTLTavupZj/hqLIJ+Jz/U70LzRbOgcYaOJJ
	 Ova13wV198AgqMeHSYhTMKUtVDAiHjWC1Ral0MzIATHnotOdkryeSW9HNFtNuO+XHDL6S
	 t4Zv2PZ9/FAvO5y8MUyWAplanZuxRE+IE3RoVi2IMACPYzJozN0zk3N0vrUR4z9evHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mQweqIPq5xQNVuWbgGrP806nitFQRUWRtsSZsxaGcQg=;
	b=yOBYOQ8Kbv0UVJ8MizlhB6CoY4MeLXEEwibxuiyRr94wj3pvmpwFAi2aSLQSaxd+IP7W
	 Xa5uaAM0ozCjIAoeC5wnob8p/unMcpKCq0WK5YnjB6mfhIAgawvblfmzWwjZUWM2Ema/e
	 0j741b/93xFrpkQfMVWi4a/47WLIzTyX2z2ZkP7bGDgAikDqQby5QkvLvziDwMDhHdy3H
	 qqIHt0KyjW4lNh8cgxLQWwSTvmJwFQzDmNggOrlzl4Quy69E3YqE/MnmTcCf8Shw0n2cY
	 uaiz2kTT++XH4YD8nb4luCaGpRGgP7ldrqEpejNLkst4ofokDfeytqTHLm8NUAeGH8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h13Sta2D;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FAF606A338
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 10:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36FAF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h13Sta2D
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so394469185a.2
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 02:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416619; x=1798021419; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQweqIPq5xQNVuWbgGrP806nitFQRUWRtsSZsxaGcQg=;
        b=h13Sta2DtQLtrMCcSncALbkF/bQ9gwUzVJiVAwPqZGek79BSJxvyeAKQdhJLFKcDuW
         u0/TQvyhXwTqJCzQl9UfQOyir9YcehpSVSnMAyAR4i/km5j6ak7SAFzUQb0njyb8IYg9
         Jmg9bQk9mDkC6VplCPRrhOXlNfG0uR6CAcB0HAwWopTmZHILOSVaoU/mv7leUvW83iBv
         tBpsIeF3LugMDOLTW+9XGlr307aUPMdZLnL0jsT47LMTBTs9iUkod+3ZKkmk5LsEbLw5
         s+7yuKqP7BwekRuWZk2I3f4MOUvq7GbpQE5B/KFDHkIJUP7miik2p80py5difLNe3AzB
         tjLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416619; x=1798021419;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQweqIPq5xQNVuWbgGrP806nitFQRUWRtsSZsxaGcQg=;
        b=wrWhzxHpSDVVd7zPv4cwak284yeFOBL7PIRCJ3N66aFUUEXjuhT6ot1GODt8wbeHi7
         WnKpq6+waS6KHJlX/Dp2c3PqbdfV5hyP0pWKq6mcVf8Pk+23CQq1ezTNZhwcaoSwSB9l
         YOK2WN/r2LdWku62iUkgtv8Xc/a0Lk6yOv/23FiwjiunbLVdRgee5dFPkF0GN69NnMUi
         fj2GSLQUG9z/7US0rF8FeROOIsdMIr54qoxQHhy+Kow7r2SAeBSBA0qXtb5qghq2bvSl
         SuAZERmwf+qZVrI38W3J1Ovi0kDDBZtKRoN+uX/DORLxWR2+/iFtQftBjzUjCRImhtoj
         /oPw==
X-Forwarded-Encrypted: i=1; AL+hErEXLi2tajcDA0N+prct83uhSjZzEhtojLbdAasVbWsvrfAT+dHo/gAk95dsytRnWbJYBNC84doZcpy+fyRNFOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqBoJPNiCQAHL4xPejMNHmvLM/L4teqixD8RUQin4DX6oLieC5
	jpoFuFxZDgehLQBnU27RedxLwNIvCjnYiAsJi/uNN91sN5ViIxI5G9UIyPbwY83upljhP1n4iKr
	IgQ==
X-Received: from qkbcx13.prod.google.com ([2002:a05:620a:51cd:b0:94a:ce95:3f95])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4448:b0:94b:3ed7:2002
 with SMTP id af79cd13be357-94d80b055damr263335385a.59.1797416618810; Wed, 16
 Dec 2026 02:23:38 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:17 +0000
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-1-stani@google.com>
Subject: [PATCH iwl-next v2 00/14] idpf: add PSP offload support, part 1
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

This series adds PSP (PSP Security Protocol) [1] inline crypto offload
to idpf, through the PSP device API of the PSP core [2]. It comes in two
parts. This is part 1, which adds the control path.

The device encrypts and decrypts the PSP packets. Its control plane
(CP) holds the master keys and the security association database
(SADB) of the TX keys. idpf manages them with new virtchnl2 commands
over the mailbox:
- the CP derives an RX key from a master key and the SPI it allocates,
  one synchronous request per rx_spi_alloc;
- the TX keys are inserted into the SADB asynchronously, in batches of
  up to 101 keys. The SA index that the CP returns for a key goes into
  a TX context descriptor of each of its packets (part 2);
- the SA indexes of the released associations are deleted in batches.

Part 1:
- patches 1-2 wipe the mailbox send buffers on release, as some of the
  messages carry keys;
- patch 3 makes the mailbox workqueue visible in sysfs, like the PSP
  workqueue added later;
- patches 4-6 add the PSP initialization and negotiate the crypto
  offload capabilities and the PSP capabilities;
- patches 7-9 implement the rx_spi_alloc, key_rotate and get_stats
  PSP device ops;
- patches 10-14 add the TX key state, and the insertion of the TX keys
  into the SADB and their deletion.

Part 2 makes idpf_tso() run after the splitq TX resource check,
implements the tx_key_add and tx_key_del PSP device ops and the TX and
RX datapath, makes the idpf netdevs "ops locked" and registers the PSP
device. Until then, the only change visible on a device with the crypto
offload is the capability negotiation.

Both parts, 25 patches on dev-queue, are also in this branch, for those
who want to test the whole series:
  https://github.com/staniliev/linux.git idpf-psp-v2

PSP is only enabled if the CP grants the new VIRTCHNL2_CAP_CRYPTO
capability, idpf works as before otherwise. The crypto offload API of
the CP uses the virtchnl2 opcodes 560 to 566, the
VIRTCHNL2_EVENT_PSP_ROTATE_KEY event and the VIRTCHNL2_PROTO_HDR_PSP
protocol ID.

Limitations:
- PSP version 0 (AES-GCM-128) and the splitq queue model only;
- the RX datapath only recognizes the IPv6 PSP packet type, the only one
  the device reports today;
- the PSP statistics are those of the whole device: it has no per
  function PSP counters, so they also count the PSP traffic of its other
  functions (patch 9);
- the CP also rotates the master keys on its own. The PSP device
  generation follows the master key generation of the CP, so the
  associations of a discarded master key stop matching, but such a
  rotation isn't reported to the PSP core (no notification), as in
  mlx5, and the RX key allocation which first sees it fails with
  -EAGAIN, once (patch 8);
- the PSP state doesn't survive a hard reset: the PSP device is
  unregistered during the reset and registered again once the reset is
  done, as in mlx5.

Changes since v1 [3]:
- rebased on the current dev-queue (v7.4-rc6), which has the deferred TX
  key deletion of the PSP core, see part 2;
- "idpf: psp: add support for fips compliance status" is dropped from
  this series: it will come in a series after the PSP support, with a
  netlink attribute instead of the log message (Daniel);
- patch 4: say why set_config() only returns 0 (Daniel); idpf_psp_free()
  comes with the PSP work in patch 12 and doesn't unregister the PSP
  device (sashiko); idpf_psp_register() checks max_vports;
- patch 5: Reviewed-by of Aleksandr;
- patch 7: no check of the key ID of the SPI (Daniel); say why the vport
  ID is copied (sashiko); don't wipe a reply without a buffer;
- patch 8: the per key phase tracking moves to the RX datapath patch of
  part 2, next to its reader (Daniel). The PSP device generation isn't
  pinned to 0: it follows the master key generation that the CP reports,
  see the patch and my reply to the review of v1. A rotation request
  that times out fails, and its late reply is logged (Madhu);
- patch 9: virtchnl2 names requested by Intel:
  VIRTCHNL2_OP_GET_PSP_STATS, struct virtchnl2_psp_stats_request,
  struct virtchnl2_psp_common_stats, struct virtchnl2_psp_addon_stats,
  master_key_generation_id and active_master_key_generation_id; the OEM
  ranges of the PSP capabilities and key domains are gone;
- patch 9: the cached statistics are cleared when PSP is initialized
  again, and the add-on statistics don't depend on the common ones
  (sashiko); say that the statistics are device wide;
- patch 11: count the SA indexes of late deletion replies once the
  deletion request in flight settled (sashiko, Madhu);
- patch 12: stop queueing deletions once the PSP requests are quiesced
  for a reset, and don't cancel the PSP work on a soft reset (Madhu);
  ignore the late insertion replies during a reset (sashiko);
- patch 13: the timer of an insertion request is deleted under the lock
  which the next request is published with (sashiko);
- patch 14: the RX key allocation no longer fails when the SADB is full:
  the PSP core also calls it for RX rekeys, which need no SADB entry.
  The TX key of a new connection is refused instead (sashiko).

Testing, of both parts on next-queue/dev-queue:
- each patch built with W=1 (allmodconfig) with gcc, the last one also
  with clang and with gcc without CONFIG_INET_PSP: no warnings in idpf,
  libie, libeth and ixd, and no new kernel-doc warnings. checkpatch
  --strict only asks for blank lines between the new virtchnl2.h
  structures and their VIRTCHNL2_CHECK_STRUCT_LEN(), which would break
  the style of the file;
- tools/testing/selftests/drivers/net/psp.py between two hosts with
  Intel IPU devices (idpf PF, PCI ID 8086:1452), in both directions, on
  a kernel with CONFIG_PROVE_LOCKING: pass:24 fail:3 xfail:2 skip:23,
  no lockdep report. The 3 failures are the "tx-packets unchanged"
  checks of data_send_ipv6_exthdr: the PSP statistics of these devices
  are device wide (see Limitations), they also move without PSP traffic
  of the host. The other checks of these cases pass: the packets
  with extension headers are dropped and nothing reaches the peer. The
  skips are the IPv4 cases (no IPv4 on these hosts), PSP versions 1 to
  3 and kTLS, the xfails need netdevsim. The routes between these hosts
  have mtu 4220 and advmss 4108; advmss was raised to 4160 for the run,
  as data_mss_adjust fails otherwise since commit 3c6e29760c13 ("tcp:
  Subtract psp_sk_overhead() in __tcp_mtu_to_mss() and
  tcp_mss_to_mtu().");
- these hosts reach the network through a bond over the idpf netdev, so
  psp.py ran on the bond, with a local patch (not posted) which gives
  bonding a PSP device that forwards the PSP device ops to its slave;
- a local test which makes the CP rotate its master keys without a
  key-rotate request: the RX key allocation fails once with -EAGAIN, a
  connection survives one rotation and stops receiving after the second
  one, new connections work;
- after the tests, the TX keys inserted into the SADB were all deleted
  once their sockets were gone;
- with part 1 only, the hosts boot and negotiate the crypto offload,
  without a PSP device.

  An AI coding assistant was used to rework parts of the code and of the
  commit messages of this series after an internal review, and an AI
  code review tool (Sashiko) reviewed the series. I reviewed and tested
  all the changes.

[1] https://raw.githubusercontent.com/google/psp/main/doc/PSP_Arch_Spec.pdf
[2] https://docs.kernel.org/networking/psp.html
[3] https://patchwork.ozlabs.org/project/intel-wired-lan/list/?series=534361&state=*

Stan Iliev (14):
  libie: wipe copied small send buffers on release
  idpf: wipe mailbox send buffers on release
  idpf: make the mailbox workqueue visible in sysfs
  idpf: psp: add psp offload initialization
  idpf: psp: add support for crypto capabilities
  idpf: psp: add support for psp capabilities
  idpf: psp: add support for psp rx key allocation
  idpf: psp: add support for psp key rotation
  idpf: psp: add support for psp statistics
  idpf: psp: add psp tx key state
  idpf: psp: add support for psp tx key deletion
  idpf: psp: add psp work and tx key insertion completion
  idpf: psp: add support for psp tx key insertion
  idpf: psp: add psp tx key registration

 drivers/net/ethernet/intel/idpf/Makefile      |   2 +
 drivers/net/ethernet/intel/idpf/idpf.h        |  15 +
 drivers/net/ethernet/intel/idpf/idpf_lib.c    |   7 +
 drivers/net/ethernet/intel/idpf/idpf_main.c   |   5 +-
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 806 ++++++++++++++++
 drivers/net/ethernet/intel/idpf/idpf_psp.h    |  86 ++
 .../net/ethernet/intel/idpf/idpf_psp_def.h    | 188 ++++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 866 ++++++++++++++++++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  22 +
 .../intel/idpf/idpf_psp_virtchnl_def.h        |  24 +
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   |  24 +-
 drivers/net/ethernet/intel/libie/controlq.c   |  28 +-
 include/linux/net/intel/virtchnl2.h           | 376 ++++++++
 13 files changed, 2440 insertions(+), 9 deletions(-)
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp.c
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp.h
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_def.h
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h


base-commit: 5bf8651d89590da0b489ff56250e2b8cd3aa0cc5
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

