Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898554;
	b=rCqnz8iqdI5ZQPJonHG90/0fuPGQo6aFq3i5Qe8t3D8GDbf9afWL3A+r3+4lBIlu1cMb
	 jFlvriQIOY8yA6VsI6cQOgOi3NLqL5p2xkhoajATF1BrftCi1/rf1wGxaNOCECu0Ohsd1
	 X2aZUEtqatECbenNrUpqf/LcFxIzvQxYk2d5H1hEIlIigrecRXVkXE9YxbE3UkoE9iOvn
	 DdtPQfK09sinKQExZXJNlVnahsjF5vlZ7wLmkdKbifMzrZ7kfkM1s5dM3qMe6ZW+47jT+
	 4WEb4An8E5GBIMA2QDWGSu9wECGlGEyN3PkxCoNM20CylVbcCWHAt+xpxWdSrNKA1dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QZBQ6gD5FzddezQ7B+Dlg7Ii5R0sJvihJdutRj9S37w=;
	b=TLibQX5tfe8W2aG1gH2svSInyNnTgRdBYNHgip7s+rS/riX5FmHiKi5YmNJpvglmdv2F
	 dm35n9VCbSSb343rX7l1pwd4Og13KOU3bAskq4LXQidEzqyzx/t+1MmjuORmAKyVQwwIM
	 wM6BbdSNJTJlDDSPIQSnh+wukwyq67oTAN+dNS6HH8hwRMb1SUtk6wzWS1raZW2i7vi2i
	 wwQGlpO5lM5CdtPfNFxTt2qbCSEdzFsNSgWUJ40JywYy501dq1RQkTa+ShenBLnU7QUd5
	 iV6Y9sUt+wmLVRpmlkPR2WWXpWG9L7f7plylO7s7b8Vdp/oPGkT1NAPtySq3DGkyOaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pjdHT/OR";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A13606A684
	for <linux-hardening@vger.kernel.org>; Sat,  2 Jan 2027 14:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A13606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjdHT/OR
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab8092b33so14119263eec.1
        for <linux-hardening@vger.kernel.org>; Sat, 02 Jan 2027 06:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898552; x=1799503352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QZBQ6gD5FzddezQ7B+Dlg7Ii5R0sJvihJdutRj9S37w=;
        b=pjdHT/ORF5r2rbpYKft/ro7WfUlu6EMYNKI79+inOUyYnNMgPm4wvFugMJNdEgFrMt
         DadzlHoazsjDW4Ljeqm/qUqLrpRl/CLRNRc7cvjga4wSTaru8MYrNC14yfcP3kayAnre
         a1fUCbCgcVlWBiEb3r/nTrr/PqtjiYmkzLfYHmEA61YQh6Ojol5HwlXUVPwuy5UnusEk
         B9Je//FknxqjaX1EeGZwpDJIolW/N2u3TYy4uWL19LxmDHBL7ydIYHSExlgSMZ5tVWZj
         wpBTM7nppk1o97rj3eXjhGob9bs8pXV6lJa6Bu+p3E3OwJyj6ZR+fu79q9+p0lJgTV/S
         S8FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898552; x=1799503352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QZBQ6gD5FzddezQ7B+Dlg7Ii5R0sJvihJdutRj9S37w=;
        b=X8f68ErqWRt5FvrYktCucEnaDMMISuAhQyhm0+C6vWR0j242+/xqY3TEQw+BKPvgHS
         6XyE7KvLAzkfEDszzaICHukJhxtjp+1RVbaGr5ur8YeeTyRVVrv/APPDiOB/g48xeIKy
         vj+Er9HYdw3yvE8iVKKekCxdieWOsktDL9TLGNrKKthDJBLfG5A/o45gyxqGI/vXL8IP
         8SOfFd6kN8n32WHQPY1mpgmffBZeAE25h7iucmGjRjCeHZo1gl3iS961j7EqbjqtSDsn
         +ol9+baP+2kV+zk4CCdWdizsUZKJV9ywR3GYFPwaJZ8k9KAykg/XBetXTncGJCOGTGGr
         ApcQ==
X-Forwarded-Encrypted: i=1; AL+hErHEQCPibJbUt/4+Hwb/BS5FTgauXg/dF8ccSSh+DtZVt37pww2KemzpVEGGHId3OF3CdXAq3YicvHwgYVIMD6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9GacHS1Z61KSutK9AVH0u99FUqMLRBxu1rdwdElkP/RRfBwSY
	yF3p2rfQbzbmeBBbOXyMHav+gOnck6CHrjUf6LB/gc6d8fQA0gPYNfdy
X-Gm-Gg: AZFdTZdbJIaiGBwmso+p3WalZCUu1UtnIqTlU3HoH7ZQpVj1pEvl9AwKqKrB+8TQMT9
	l3Svq9zSX8L4exdeJ2go42VjD/74kH405zl83nF8gEGmU0zb/SNMAYlQMiL7IoikWizo3VKzhTd
	P9Lqp3A8Psqz6kl79+6Ho2F/6KcGZqpC2u371EeiqVije8s4NMmZ/cx1MtWU08zDt2DleC8RDR2
	B7QQJTpUmViaT9HBUI7DihPMQJik0v2xWxAXnjox/VrRtH2mMfL9ogz0/O7qGTlVmAup4/bF4ag
	gDVX2x8YBmju+TXFNlW8TRh2Ik0tPz6Rv7qjYvf70INj3jPm2CXpuA+w+NsYqKSb/CWcMsejAIv
	eqhvYpVHMrItv/rU1wCsO6ocfMq6TFODcwDQQ4+ouEbPhK/iLBXQFp/gttqL+lO3LZoza1Y4w+0
	G0tLLGG6Xe/k1BhhyTgEeVBUQC1SSYDUy7eVwpOI7AOVpCXinYKWyD8T7moTYNb29q8ChBV4aGV
	iiNZwrQRKXnirISCf9dvOfYYeWk+JCLm+aMao7VRBlvX6qZhtauHhR6y61kGiRRYDr+FrAYE52u
	ObVOix+ic8m6CHUxL4Ki09J4c7ZICsvQAEqy7pvaJIzQOPdLn5Cre4+E24aPpQ+sFbn4DCQDat2
	KwZuPBoFsmUDpiF7x
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr53223271eec.5.1798898552079;
        Sat, 02 Jan 2027 06:02:32 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm93678492eec.23.2027.01.02.06.02.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:02:31 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Chuanhong Guo <gch981213@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Nam Tran <trannamatk@gmail.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/4] dt-bindings: vendor-prefixes: Add Xinglight
Date: Sat,  2 Jan 2027 19:32:11 +0530
Message-ID: <20270102140204.17c4ebb369d935b9@lapis-mainline>
In-Reply-To: <20270102140204.027e74fabc082e1e@lapis-mainline>
References: <20270102140204.027e74fabc082e1e@lapis-mainline>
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

Shenzhen Chengxing Electronic Technology Co., Ltd. sells LEDs under
the Xinglight brand, including addressable RGB LEDs with a built-in
controller.

Link: https://www.xinglight.cn/index.php?c=category&id=88
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 07a1fb35e1b4..a458854173a8 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1985,6 +1985,8 @@ patternProperties:
     description: Xillybus Ltd.
   "^xingbangda,.*":
     description: Shenzhen Xingbangda Display Technology Co., Ltd
+  "^xinglight,.*":
+    description: Shenzhen Chengxing Electronic Technology Co., Ltd.
   "^xinpeng,.*":
     description: Shenzhen Xinpeng Technology Co., Ltd
   "^xiphera,.*":
-- 
2.98.0

