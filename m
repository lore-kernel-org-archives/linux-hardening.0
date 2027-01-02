Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891749;
	b=xDWLeJGRSY+lRQ3w/AM+qIi4JGc0EnKWK8991SIaPwstwyN5aAchhbZKCAIjIG9dsnkT
	 uYee4JbBQsDhM8qJGL0qtvlK+i9p6LUb9HYeJ8XaRqm5CL7kfSSQrLzrp94mM41FdkZJk
	 7rshaboqBkn891M9gCqZHi/S8JKP3st1e7D6oRHEgg9HG1k0bcCPaxOAfj+PTLu4zDkzj
	 JgYgoWCL0E1tsydxu3as0WLdmR+eTDs72radQjNC1nFpZYHRvYYJlYfSAF5W2+1YAnO0b
	 uBQE9SU2vmJVf3klbJ5RkcVRLK15QVVYHJVKe5kgHaRDHW879CV+O9UQCd9qMAUCNAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PlpYT3Vl+HjAf52bKijdBL4LV0tQKsgc9k/BBlV7/UA=;
	b=kiTNv9ls8VfRjhhMAa+g4SKnPCN0XrLLxa8JyyFwnE9w4fs8pJzaLecj0zjVO9Zdr1qk
	 Gq87YJVFV1OU8R9n1NOo/eU/m3TpoFodn//pRRASy8AJirUJszfGapXhAoAg08t6WrXtn
	 UvQLD3rr+ySZoNzdNFdAlT+ozDGNe0PYNnZA4x012ExheLZMZaurOXnTlymRQHvnOxL+d
	 dLfx6Gd9yt1Rj2eHKvbfE7kKMcVzrJeRBnPKnpbob14Wyqx6bZxTIHNWlba3cd54Iu2Qi
	 ny0P3p1cuGq+kQK1uWXpYP3WlYkcNuMBxA/ofIZSY9Yk1RDe+zeC7fczEIpEGGyQ0cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2pwdVWp;
	arc=none smtp.remote-ip=74.125.225.75
Received: from mail-wr2-f11.google.com (mail-wr2-f11.google.com [74.125.225.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B77A606A683
	for <linux-hardening@vger.kernel.org>; Sat,  2 Jan 2027 12:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B77A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2pwdVWp
Received: by mail-wr2-f11.google.com with SMTP id ffacd0b85a97d-4ef70e93884so1575357f8f.1
        for <linux-hardening@vger.kernel.org>; Sat, 02 Jan 2027 04:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798891747; x=1799496547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PlpYT3Vl+HjAf52bKijdBL4LV0tQKsgc9k/BBlV7/UA=;
        b=n2pwdVWpp9s96zon5fEGD7Jqcxr7BxWLP3YoVjmHv4KL9sueuPuLZOmWceUjQwGgNG
         0M3rPoF3NGJpMZ2rmgwKOFU8C+kWHn9D0F5EML9EMuN+UaPIkq+lOUeX3V1+VdRBrYGP
         M3MeP65Ea/AXxF8/TUbxwVKTs/qPpFUNd6i0OPjvxAO1XszHfbGS4GChm5STpYaPItBv
         Odxf2Ybfoib30qJHGcjYd5FCSnrHNrJkGBOQ51hAaEqMUwRQHiYnxyv3oTKtbLPkDldD
         MsSntZWy+AJSLk2l+DYHpb+vE775p7o9LGoPi3Mo2xGg4gfYurn94beCBSiT6Au0AQla
         SRDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798891747; x=1799496547;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PlpYT3Vl+HjAf52bKijdBL4LV0tQKsgc9k/BBlV7/UA=;
        b=TZiDNWLiQfo3gjJzLnPLVdZHIqDxTu6bdLfekzb/BJuuKwrRAkfVDu/m2I7gu7yIca
         UZoFHSROV3xAZUyv56d0O+OmlyQ8la7JcXLgtxsWrWtYf1F72vKB8/kqzPvwn5lL6rhm
         PVMUU+EujYRu57XwxuGrmtSBzww3NbBRU4PlsPbaAG64VMBSxupGf0Cw77CL5wIGUngG
         uFb0GaBwGKlcmzEDXLTICeRidWp2vFnHrRhkEaGJcfO3NgqqRAcNvcmHvg/2VkR1jEVl
         X/0zvqw0aSTJpiVul7KDhpBsRn4FskzrmDCwUeQ+CrOgvTrdAX9dPq9eDjgvO6kHzzpz
         wUng==
X-Forwarded-Encrypted: i=1; AL+hErFMPVebQ1ODpLA2uWYM3RPHy/VqZndjLsskKTrKELH3uKvBDAfs4OTHdLXs14gM/kw8QSBW7iYb3edVyroXD6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRJFyNr+uviUh9KL9dKWeVVKfHJDxUmVtqvY3/Fxk9HP9joYEM
	nSZxvPMzhMuTx7/n3jXp8JHMykRdQ9/7TQU4kkAQtopRffjVfzgAmJZZ
X-Gm-Gg: AZFdTZf/k1Rxhc8HDRXuYW9FROxJ4FmSuOwUTxR8Rqs17ngGA1m18wVzTsSG1D86BhH
	01kjJ3yUE2Usus+Xx3a3Tw/pxrzTXBLdUsMv6h+ELd7rH4VR9rvBU+T3j9vWED73E5zSKECz0na
	mGfv0dbar8kKaHTHKcbqebeu/EqCRbA7lrtiPvAyekaCqyX1CClasIV3RYHh/VQoskFTE+eQqK4
	vB9LQIlAJp1FdN/tn2idHslof1KjbWAEXuCuiPjWp+AUwDIgfi5cFq45qMmgla2v6lAy0AyTTcK
	S+enZWthfNjeouQG/InFfnAFUF/zFFIJRip//3Labj+ZXQ0Kq4IvdJa8g35GpJUjE3wYyzXf+6J
	QuBlJi/wYhAdqLTNFErgUaZTnyjTTpy97c51L84z+9AreQSuCCiV9P/Zn8mA6svcszNzI+Zhu7N
	ofYB1AGZGDiYhc6L3pbl2Xpo3rtsqVRwbjYTs4Ob7fod0ZYjD1lP/NQIjzf4AXz1cuC4aAN6wg+
	OsA8tr3ch6g/noNs7zmCDrlaj05eKs04gfYMd1gOypPDG9Cd14tvgDiNVpsVXXrBH8IaODjZKmv
	wEe010/eMcAfyraeFSAQ/C6EZu953I2uauHlawGUTMYolRl5fyICor+4maqOQJgNRES8aOii/Hm
	7ps4c0+siipPGSFjmxAW2HWTzA/s=
X-Received: by 2002:a05:6000:613:b0:4f1:5df0:3f2e with SMTP id ffacd0b85a97d-4f15df040b0mr30741082f8f.57.1798891747226;
        Sat, 02 Jan 2027 04:09:07 -0800 (PST)
Received: from DESKTOP-6M0DCTC.localdomain ([154.192.130.144])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm65672634f8f.15.2027.01.02.04.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:09:06 -0800 (PST)
From: Muhammad Abdullah Maaz <krnlbash@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Len Brown <lenb@kernel.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ACPI: APEI: EINJ: Set component_arr_count before filling the array
Date: Sat,  2 Jan 2027 17:08:14 +0500
Message-ID: <20270102120814.28206-1-krnlbash@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

component_arr[] is marked with __counted_by(component_arr_count),
but __einj_error_inject() fills the array before setting the
count. Until the loop finishes, the count still has the old
value copied from firmware memory.

With CONFIG_UBSAN_BOUNDS and a compiler that supports
counted_by (GCC 15.1+ or Clang 22.1+), an old count that is
too small makes valid writes get reported as out of bounds.

Set component_arr_count to max_nr_components before the loop.
This matches the size the buffer was allocated for. The final
count remains the same.

I wrote the fix, built it with GCC 15.3, GCC 16.2 and Clang
23.1.7, and tested it with a small userspace copy of the loop.
All three show the false reports without the fix and none with
it. I have not tested this on real hardware.

Claude, an AI assistant, found the problem and guided the work.

Fixes: b47610296d17 ("ACPI: APEI: EINJ: Enable EINJv2 error injections")
Signed-off-by: Muhammad Abdullah Maaz <krnlbash@gmail.com>
---
 drivers/acpi/apei/einj-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/acpi/apei/einj-core.c b/drivers/acpi/apei/einj-core.c
index 947f32812..d1c8c2a16 100644
--- a/drivers/acpi/apei/einj-core.c
+++ b/drivers/acpi/apei/einj-core.c
@@ -594,6 +594,7 @@ static int __einj_error_inject(u32 type, u32 flags, u64 param1, u64 param2,
 			v5param->memory_address_range = param2;
 
 			if (is_v2) {
+				v5param->einjv2_struct.component_arr_count = max_nr_components;
 				for (i = 0; i < max_nr_components; i++) {
 					if (is_end_of_list(syndrome_data[i].comp_id.acpi_id))
 						break;
-- 
2.53.0

