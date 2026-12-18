Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616166;
	b=AzGPOhYrMV/hwEAcED3MxA1Oz3Pb+ranCMx4Oy1kyjycx4mytvA4MHVTRV9ePR/ZVGK+
	 l9Xo6b6ifTsljOdIx+CUHu/KIrYwHabhumP9h+Hu4Fx3clT8UT3wxrw5oS4DCoiEUnoYi
	 Ne7udzze79ZvXWsR1YNbjdG0D7K5iy9hFRN7F+Z3zzZe0W1dBBtDA7hV0yVxqDsTnESRO
	 Rwtx9bWn4rpPFYpvUezgV/jxoySij3leqR3flU/v/JDHci0K9q6fuvz7OCDjodAhhO/JO
	 11xwynjcs6aPCH72b0nN9CJGPt2EHcMZ2fAUwsWtgKjPbtDZZOwXnys0WKNdq53CHDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616166;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=4GdyCo/HOqvEkUgTl19bwBhA2lMtDmLXZAKAs0jGkKs=;
	b=zT4AhqGWSphJdTGygmrqE6kHlru9ba9yv5CuijND9E8aH7M7drFqXQiJF1c5djMAKVds
	 KU/GUrJ6xQ6xo7Rye5HJ4S3IJikQ4/yENpLZWyA884QAofTf6phrkHD86puRsZ4dCAYOH
	 OJTjj+7xRcC8Ip6QggPngAuSRn2bOFPHfcYtnhnQTompukbv+IyUQI8XAQmJVBD8XbIYb
	 twh5MC8a10asJY2O7B2yJSn9ttaluW3viQ7jF4XR3gO6UWck3w+ZwRaXB9a4znu8fHou4
	 nxPWecVQQb08i7T3CvjH+vQFNL026gP6w7sxRErxHa9qQ3sqTB18ETHVoQZZoYFu7aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dz3KETjW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B81606A32D;
	Fri, 18 Dec 2026 17:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dz3KETjW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D9AD1F000D9;
	Fri, 18 Dec 2026 17:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616166;
	bh=4GdyCo/HOqvEkUgTl19bwBhA2lMtDmLXZAKAs0jGkKs=;
	h=Date:From:To:Cc:Subject;
	b=dz3KETjWC8wqX/FvggxO7v2YnXyPmXgl6BfZ6Sjeab8Rs1/ZLSDc5WaWC8Q/nsvI4
	 okE5rFogIwmxUsrAPmEZAb3Sv57H4wziJdQv+m/V/wQXr9WbJrHqzzPPc+KFJspcKX
	 83ZXXm2b4LescyVy/WWULjU96R/8ayfb96/4tgZJY3wYiJH4zsYUesE7lbndtl3CIT
	 bSyOyb9UOCvlpIMHKonHsy9Opok8QW11pznj/J96opNY1ffGOmh4UqWrF4OAc+clYN
	 592TqoWxkeFXSfyHcSak/BxyUwuKWfSkNLwPOOT+3kPFIa7Q6mP6yUR5B8102f90DS
	 n9Z+r37v7AOWg==
Date: Fri, 18 Dec 2026 09:49:25 -0800
From: Kees Cook <kees@kernel.org>
To: Nimantha Kariyakarawana <nimantha.kariyakarawana@kuleuven.be>
Cc: linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] gcc-plugins: latent_entropy: Handle functions with several
 exits
Message-ID: <20261217104239.2664908-1-kees@kernel.org>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The plugin crashes GCC on a __latent_entropy function that returns a
value on some paths, but can also reach its end without a return:

    int __latent_entropy f(int a)
    {
            switch (a % 3) {
            case 0: return a;
            case 1: return -a;
            }
    }

    internal compiler error: in perturb_latent_entropy

GCC gives the missing return a block of its own, so the exit block has
two predecessors, but the plugin asserts that there is only one.

Mix the local entropy into the global variable in each predecessor
instead.

The kernel has no such functions, since it is built with
-Werror=return-type, so this isn't needed in stable kernels.

Tested with GCC 13.3 to 16.2, at -O0 to -O3 and -Os: such functions
compile, and have their entropy code on each path. The code of an
ARCH=x86_64 defconfig kernel with the plugin is the same with and
without this change.

Fixed with an LLM's help.

Reported-by: Nimantha Kariyakarawana <nimantha.kariyakarawana@kuleuven.be>
Closes: https://lore.kernel.org/all/MI9PR08MB234246EA8EF4C2A94F491418B6F34C2@MI9PR08MB234246.eurprd08.prod.outlook.com/
Fixes: 38addce8b600c ("gcc-plugins: Add latent_entropy plugin")
Signed-off-by: Kees Cook <kees@kernel.org>
---
 scripts/gcc-plugins/latent_entropy_plugin.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/scripts/gcc-plugins/latent_entropy_plugin.c b/scripts/gcc-plugins/latent_entropy_plugin.c
index ff0b192be91ff..cec339e4afda6 100644
--- a/scripts/gcc-plugins/latent_entropy_plugin.c
+++ b/scripts/gcc-plugins/latent_entropy_plugin.c
@@ -402,16 +402,12 @@ static bool handle_tail_calls(basic_block bb, tree local_entropy)
 	return false;
 }
 
-static void perturb_latent_entropy(tree local_entropy)
+static void perturb_latent_entropy(basic_block last_bb, tree local_entropy)
 {
 	edge_iterator ei;
-	edge e, last_bb_e;
-	basic_block last_bb;
+	edge e;
 
-	gcc_assert(single_pred_p(EXIT_BLOCK_PTR_FOR_FN(cfun)));
-	last_bb_e = single_pred_edge(EXIT_BLOCK_PTR_FOR_FN(cfun));
-
-	FOR_EACH_EDGE(e, ei, last_bb_e->src->preds) {
+	FOR_EACH_EDGE(e, ei, last_bb->preds) {
 		if (ENTRY_BLOCK_PTR_FOR_FN(cfun) == e->src)
 			continue;
 		if (EXIT_BLOCK_PTR_FOR_FN(cfun) == e->src)
@@ -420,7 +416,6 @@ static void perturb_latent_entropy(tree local_entropy)
 		handle_tail_calls(e->src, local_entropy);
 	}
 
-	last_bb = single_pred(EXIT_BLOCK_PTR_FOR_FN(cfun));
 	if (!handle_tail_calls(last_bb, local_entropy)) {
 		gimple_stmt_iterator gsi = gsi_last_bb(last_bb);
 
@@ -500,6 +495,8 @@ static bool create_latent_entropy_decl(void)
 
 static unsigned int latent_entropy_execute(void)
 {
+	edge_iterator ei;
+	edge e;
 	basic_block bb;
 	tree local_entropy;
 
@@ -533,7 +530,9 @@ static unsigned int latent_entropy_execute(void)
 	}
 
 	/* 4. mix local entropy into the global entropy variable */
-	perturb_latent_entropy(local_entropy);
+	FOR_EACH_EDGE(e, ei, EXIT_BLOCK_PTR_FOR_FN(cfun)->preds)
+		perturb_latent_entropy(e->src, local_entropy);
+
 	return 0;
 }
 

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
