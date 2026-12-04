Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343415;
	b=Fu9ftMGTbVPUz8+jXbbhbhVTyOhUuJHbPU0XSlW7hnJjwM1j98RwoVZNjzyNzTql0VNh
	 xzgn7auW51Kj8rM2dBv1WZM0mjsS/a3irmRFD2q77V2/y5rqApfOd1C6Md4tMf3pp70Fw
	 VI/WY2HQAwjZsF5FT5/jer2CzHuNYBvqUkM5f5qdeuVUJmjltz2eXJriEzH8zla7Wtlv6
	 /RmPkyoEydGnNpS0a7DOZQAHjOtkUGrdHaDk2oXDD0ftiycCCv/7y19TBBRHaqnI7bUwA
	 YCvSYU9iyCbKC3HYoy+LxVLmtO85QGyqS0uhB/GNIZx6EQgTrp9Zv2zgINMZWqx9PRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343415;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:X-Change-ID:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id;
	bh=ZKI0cCAwNBqrdWWpslAUx6h1xoStbAH6Oi572djOACQ=;
	b=Rv03Gqmt09d7i3NA8DdTsYDYtyqfjT7IjAlBj2eIDrHFVg9i9WH1eicbDlra3PET5lBl
	 MPffWXr+Y+Ut2YUjApbPcqybkV7vUiGMtHG7v+7K+wu2fkmPjAZZgBtSyT/8huyHfI1FG
	 aqJlsox84cSMHHwMlpiTf85Vwz6Pht7nonK1jEATdzBu6NTE6piKcntDZIEK+TTe3SdSB
	 XG2hwoK+DxgxSGd05WoOzJnQ+VWtj1r/QOMU4l+33Zw9uG9q/ZW3Uyy2GxuDiS2YvgeVC
	 Z8r0/E+Q7exiv5MLklSQPhbnzF8R5X1ZvNE0tq2KqEUm2aeLt1q4iPZEfd4tG3sRCNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=iRHV5LRT;
	arc=none smtp.remote-ip=95.215.58.208
Received: from mta1.migadu.com (out-208.mta1.migadu.com [95.215.58.208])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76438606A32C
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 00:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76438606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=iRHV5LRT
X-Envelope-To: linux-hardening@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gVHTuLfgoFmhXozEK79udTl5a49FGpx00ZidggXDYSw=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343411; v=1; x=1796948211;
 b=iRHV5LRT8Gfr2z7Du3PPOqB12WGrMFHXErmbVN39w95ZR2Bw5h8GVHRgBkyz2MX57w7IPXvF
 EwZ3wj5gIF/AND9BHEiZZ32mZIoCASFVx1kSI/ZigvhKI0TlfeUTx0q9zJIram2rhKCzTLG8S2G
 yGsWkqF0uCbXW0yBvXf+8wZrm6wRsidkX59SpngcTlrwYHbXWDQva4y+ilZUMckMCxMsmpPw5Fk
 HyBvMXierK4LK+Dmhsl/6ezA2cJTlqRIeYutNMFKibTAigky5LywmRPAwA+YaZ9Tl4plljTZTB0
 SO9h3XAZ/8VhqYD39c+Eps19g+NydXyG5hXbOOput7Ibw==
X-Envelope-To: linux-hardening@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 083ba1c7ab71828d;
	Fri, 04 Dec 2026 00:16:51 +0000
X-Mizu-Trace-ID: 083ba1c7ab71828d
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 00/11] clk: Set __counted_by counts before filling the
 arrays
X-Change-ID: 20261203-clk-onecell-count-order-90a91cb82afb
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Date: Thu, 03 Dec 2026 16:15:38 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

Ten clk drivers access an array annotated with __counted_by while its
count is still zero. CONFIG_UBSAN_BOUNDS reports those accesses, and
CONFIG_UBSAN_TRAP can stop the boot or the probe on them. In v7.4-rc5,
this affects Clang 20 and 21, where CONFIG_CC_HAS_BROKEN_COUNTED_BY_REF
keeps the flex allocators from setting the count. Nine of the drivers
are also affected in older releases.

The bm1880 driver needs two patches, because its array is also one
element short. Patch 9 fixes the size, and patch 10 sets the count
earlier.

The Cadence Sierra PHY driver has the same late count, and its fix goes
to linux-phy. On next-20261202, patch 3 needs a three-way merge.

Functional tests ran under QEMU TCG on arm64, with RAM-backed registers
and with stubs for the lmk04832 SPI bus and the zynqmp firmware.
Mainline with Clang 20 and 21 drew reports before the series and none
after it. So did backports to v7.3 (GCC 15, Clang 22) and 6.18.y (GCC
15). The clps711x, mmp, sifive and jh7100 drivers ran outside their
platforms, and were also built for their own architectures. The sifive
driver also ran on QEMU's sifive_u. Not tested on hardware.

Code and text developed with LLM assistance.

---
Ben Cressey (11):
      clk: anlogic: Assign .num before accessing .hws
      clk: lmk04832: Assign .num before accessing .hws
      clk: mmp: audio: Assign .num before accessing .hws
      clk: sifive: prci: Assign .num before accessing .hws
      clk: visconti: Assign .num before accessing .hws
      clk: clocking-wizard: Assign .num before accessing .hws
      clk: clps711x: Assign .num before accessing .hws
      clk: starfive: jh7100: Assign .num_reg before accessing .reg
      clk: bm1880: Size .hws by the highest clock id
      clk: bm1880: Assign .num before accessing .hws
      clk: zynqmp: Assign .num before accessing .hws

 drivers/clk/anlogic/cru_dr1.c              |  4 ++--
 drivers/clk/clk-bm1880.c                   | 11 ++++-------
 drivers/clk/clk-clps711x.c                 |  2 +-
 drivers/clk/clk-lmk04832.c                 |  3 ++-
 drivers/clk/mmp/clk-audio.c                |  2 +-
 drivers/clk/sifive/sifive-prci.c           |  4 ++--
 drivers/clk/starfive/clk-starfive-jh7100.c |  1 +
 drivers/clk/visconti/clkc.c                |  2 +-
 drivers/clk/xilinx/clk-xlnx-clock-wizard.c |  2 +-
 drivers/clk/zynqmp/clkc.c                  |  2 +-
 10 files changed, 16 insertions(+), 17 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-clk-onecell-count-order-90a91cb82afb

