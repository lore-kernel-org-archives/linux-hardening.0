Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798334361;
	b=BWeGCR5vE2WEBOTasj8VuJa8iPVctUv4Bab56XtlkcuvomNICk7RXAtb+HISusws+E0H
	 ga07MGTyxQbPkFnwbz1+0gqyDgJ8ymj82/FNn6YCGpF7FXW4/wkIg0nLX7RL/27gtZRm5
	 sH2jID/Nxp8Q73ozo3Nw7VwH3So0ihTl6IbsNdKTMuFL0AtBuNzd+Yk1fZZFevxI4jEZI
	 Tz8wp3uk7IvZQ7SHSzIeNpo+0IwUm4t2nHFFJMU1cMhWDlGlan/esfrh+GVGEemcTDLY4
	 qDFJUK6BJTDPI8qbyn/iWWRW2hypp+63uC4VpYY2M76IW/3bBltCdlW2bQahFhJUekQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798334361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HIeAFuEbkNkkGw6lDUVs6Ol7J5u7MdBvQqVSlsGQlLA=;
	b=ovuW6VjHcoZ2C3uGybjsKWO/lbOHN1kgUrw/flS31wfBUAgV63kGTwQXH7Jnt0zQ1Xac
	 xFGTpqk74F0xIK2kZCi0ltzNuWoE/cfieiMTixwDFtFgIIjwqsVcR5y1htimFvUx86s6U
	 tjez2C+ue2/Xxdl/D1t7BeDd2AMZwjwsVx9re5sFF/Gd9zdNFHFPY8Q6XDj/YLemX0mu4
	 sEns+Ei1wOdfjGf+V+JBn3ZvE6mWwOphqBq3/+1crfgGUM41hFuiynm6qBD8ssM6E6p44
	 8v1xNFVzD1TZ/KLHCXMdKjbi/RH1dV5C/wZh9uZcERWBIPh/obdKWHviwe9cYpcQyLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqpwTLRS;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2AF606A31F
	for <linux-hardening@vger.kernel.org>; Sun, 27 Dec 2026 01:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqpwTLRS
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso1952384a91.2
        for <linux-hardening@vger.kernel.org>; Sat, 26 Dec 2026 17:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798334360; x=1798939160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIeAFuEbkNkkGw6lDUVs6Ol7J5u7MdBvQqVSlsGQlLA=;
        b=oqpwTLRSyncq4P+LFx5vh3m5LDSDSrnAvvFp4UoMIWkK6fyNOl1FS7QRvWfrQ5Lyw2
         lBiH03oMKjIM/GmqQpDvdTjZGGq1LlqKavsuZbYZHfM0zTc23ViXDaF2X/9E6uw5ZmX+
         hl2Ejn/cGwwQfPvHwXg330j4iogWZ0dIWgXpWRuIn3Cn33H7SddGUO7/Tw2IOAU3XDuq
         VM1irs0zS4H2I+eEbuYb7JzqCpLl0I2TCqo9IEl69H+HIvvz3jnT/PbzCi5rA3BExCEd
         R6FedyU8iAGbH0OpT0FX5J+x2Anc0DV78qQW12sEOg9fUyd/gPF4kHEVczk7oXyp+Yl1
         mNew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798334360; x=1798939160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIeAFuEbkNkkGw6lDUVs6Ol7J5u7MdBvQqVSlsGQlLA=;
        b=1W7qC4E/44DA8LqWYK8DKI/5bkN7sUXoo7bTKmFGwugrZLDyYFx9XoSR3eeD0VmTuF
         rQ6xf1AhOf4O2sOozMwJN5TTbXsRMPOzzgtniHn0FX40JZGl2Xla6zodW9uExtuZRiph
         OE/ew3YpOUFSZL5LeX1iHmNaJ+BG5IEQ7snh/gFXqDqlx1okt/0xERXgcNHkv1kRIdGL
         Ty8K1qh8Oh7DN+nVaw9w3a1CuDHY+KZEutBUouTpL8V/wW82wOXLODhkLyd9KhWnmzeU
         l474Rt58GdyslU7FBEaWMw1YnCpN2R0BSC43SM61hMOMaGYGw6bcnTChlaeBY3RXPY7P
         cqLQ==
X-Forwarded-Encrypted: i=1; AL+hErEHvXP/kTfsQznzhLqqRvAOEbM1MAsC0bQDDuVfS79tsltEM9t/kdcsBDIIj9tZsMnRCVXTdemsQgTxmCVpO68=@vger.kernel.org
X-Gm-Message-State: AB4q+uErbS0rtJ/itlT3hPNElYY4Jl0Lg9lK7yLMvpVNnxuUnUxkJvKk
	51mStpcB4c97jX7wtfNYC9YgUk/Ryr1SOfA62en5zm+IPC5jcEuBmhDrBkP3Xg==
X-Gm-Gg: AZFdTZdh6xXq23VComsx2Hi1Fs+dkQ0bAcK7ENB1QKBF7arOoybizs4uca0rvd+A6Yf
	svaVLS17YO5oSSoukbCA3iqg+JV8j/25RdPtNkPRXS55Pk48vInfrE0kJima5v/OzhZBg+ssnQX
	r3l8KoAyHP9H6JZH7SCDUFlWKZP1tefWtxHe0xhizgU7MtUoUl4PD6i/eDhN4eIWw/gVFzaAb+z
	aY+vfziSeOyppFYSGR4HY1XylfynatNDBu4NePrazAi7tlHl0DKG1fOTU+9szNvpjZBDrTiZV/0
	Tt0gClG5+uDZlxPv3L6iCRTeu3Py47iEDJ3GF5RvlDP8oyDIZ2aVgixjSsRyVrUNEKsj9v50Wbg
	8S90ZO0zDQO4RNjWP03fAqe7EBryTPgiOqWPubjxM9X/RL6oG2kQXLXaforHaUtQozuUu4znKrt
	zSwNsWvWLeQEjtW4MSaum5vWF8nKWlcB4HEr16Y0rFlRXjcbuhg4RKUNoniypJYDY1/m2n4vDww
	R58h8TrbxEk2fw/6dlzr1GKi2lbTwmvfrTNJxS8SUYBnidVStaIpW1CId0KhclBfsal6C22UES1
	uBoEB2Ly/5k2lseJ4HE6ujgLBZrQFJzBvpC5zHwBfQYurFDibMJzK9EVG3+tcFhNyfv2V1ofvXT
	XRHtQ/gM7/dbRBQ4bZSj6ngElYa8Q/brz2YWcZA2uuC43Kyr8Ka9CP6eYKfPYMrJBFY8TA5xpCb
	UHef2IUI5K6FH5VhYAScag2txp79cu5hWIWtqyeWojZP2SwGFqYYWsf6SjIrSExmihQtHs15hQJ
	ZEmB6zU
X-Received: by 2002:a17:90b:3c83:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3bbbb42112dmr10239646a91.20.1798334359881;
        Sat, 26 Dec 2026 17:19:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm17928247a91.6.2026.12.26.17.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:19:19 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Kees Cook <kees@kernel.org>,
	"John W. Linville" <linville@tuxdriver.com>,
	Sujith Manoharan <Sujith.Manoharan@atheros.com>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-wireless@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: [PATCH ath-next] wifi: ath9k_htc: check the length of TX status events
Date: Sat, 26 Dec 2026 17:19:06 -0800
Message-ID: <20261227011906.1240846-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

ath9k_htc_txstatus() takes the number of entries in a WMI TX status event
from the event itself. It only checks that against the most entries an
event can hold, not against the number of bytes that the device sent. For
a short event, it parses uninitialised bytes of the USB buffer as TX
statuses, which can complete the wrong frame or queue bogus entries on
the pending event list.

Make the entries a flexible array counted by cnt and drop the event if it
is too short for them. That also bounds the count, so remove
HTC_MAX_TX_STATUS and the WARN_ON_ONCE() that the device could trigger.

The open firmware always sends events with room for all 12 entries, so
this does not reject any of its events. The problem was found by code
inspection with the help of an LLM and has not been seen in practice.

Fixes: 27876a29de22 ("ath9k_htc: Add support for TX completion")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/ath/ath9k/htc.h          | 3 ++-
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c | 9 ++++++---
 drivers/net/wireless/ath/ath9k/wmi.c          | 2 +-
 drivers/net/wireless/ath/ath9k/wmi.h          | 9 +--------
 4 files changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/htc.h b/drivers/net/wireless/ath/ath9k/htc.h
index 6fc681ae3edb..12fc659093bc 100644
--- a/drivers/net/wireless/ath/ath9k/htc.h
+++ b/drivers/net/wireless/ath/ath9k/htc.h
@@ -585,7 +585,8 @@ void ath9k_htc_check_wake_queues(struct ath9k_htc_priv *priv);
 int ath9k_htc_tx_get_slot(struct ath9k_htc_priv *priv);
 void ath9k_htc_tx_clear_slot(struct ath9k_htc_priv *priv, int slot);
 void ath9k_htc_tx_drain(struct ath9k_htc_priv *priv);
-void ath9k_htc_txstatus(struct ath9k_htc_priv *priv, void *wmi_event);
+void ath9k_htc_txstatus(struct ath9k_htc_priv *priv,
+			struct wmi_event_txstatus *txs, u32 len);
 void ath9k_tx_failed_tasklet(struct tasklet_struct *t);
 void ath9k_htc_tx_cleanup_timer(struct timer_list *t);
 
diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
index 31ddbc1c7c03..ee69a37b4010 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
@@ -651,16 +651,19 @@ static struct sk_buff* ath9k_htc_tx_get_packet(struct ath9k_htc_priv *priv,
 	return NULL;
 }
 
-void ath9k_htc_txstatus(struct ath9k_htc_priv *priv, void *wmi_event)
+void ath9k_htc_txstatus(struct ath9k_htc_priv *priv,
+			struct wmi_event_txstatus *txs, u32 len)
 {
-	struct wmi_event_txstatus *txs = wmi_event;
+	struct ath_common *common = ath9k_hw_common(priv->ah);
 	struct __wmi_event_txstatus *__txs;
 	struct sk_buff *skb;
 	struct ath9k_htc_tx_event *tx_pend;
 	int i;
 
-	if (WARN_ON_ONCE(txs->cnt > HTC_MAX_TX_STATUS))
+	if (len < sizeof(*txs) || len < struct_size(txs, txstatus, txs->cnt)) {
+		ath_dbg(common, WMI, "Short TX status event: %u bytes\n", len);
 		return;
+	}
 
 	for (i = 0; i < txs->cnt; i++) {
 		__txs = &txs->txstatus[i];
diff --git a/drivers/net/wireless/ath/ath9k/wmi.c b/drivers/net/wireless/ath/ath9k/wmi.c
index d35dffd3483d..43265fe92e7e 100644
--- a/drivers/net/wireless/ath/ath9k/wmi.c
+++ b/drivers/net/wireless/ath/ath9k/wmi.c
@@ -185,7 +185,7 @@ void ath9k_wmi_event_tasklet(struct tasklet_struct *t)
 			}
 			spin_unlock_bh(&priv->tx.tx_lock);
 
-			ath9k_htc_txstatus(priv, wmi_event);
+			ath9k_htc_txstatus(priv, wmi_event, skb->len);
 			break;
 		default:
 			break;
diff --git a/drivers/net/wireless/ath/ath9k/wmi.h b/drivers/net/wireless/ath/ath9k/wmi.h
index f9c0fe54a884..dfca37c73156 100644
--- a/drivers/net/wireless/ath/ath9k/wmi.h
+++ b/drivers/net/wireless/ath/ath9k/wmi.h
@@ -41,13 +41,6 @@ struct wmi_event_swba {
 	u8 beacon_pending;
 } __packed;
 
-/*
- * 64 - HTC header - WMI header - 1 / txstatus
- * And some other hdr. space is also accounted for.
- * 12 seems to be the magic number.
- */
-#define HTC_MAX_TX_STATUS 12
-
 #define ATH9K_HTC_TXSTAT_ACK        BIT(0)
 #define ATH9K_HTC_TXSTAT_FILT       BIT(1)
 #define ATH9K_HTC_TXSTAT_RTC_CTS    BIT(2)
@@ -75,7 +68,7 @@ struct __wmi_event_txstatus {
 
 struct wmi_event_txstatus {
 	u8 cnt;
-	struct __wmi_event_txstatus txstatus[HTC_MAX_TX_STATUS];
+	struct __wmi_event_txstatus txstatus[] __counted_by(cnt);
 } __packed;
 
 enum wmi_cmd_id {
-- 
2.98.0

