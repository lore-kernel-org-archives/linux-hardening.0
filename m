Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447621;
	b=cU3zX12GJlL/kb+68Sex1Au+ssFIh6y0AeCTYziqGPYyOri94Zugq7F7VXKl2YmIZToM
	 duOaLuIjnrPanz2ZEUvVEEfUOJfIoLLOtQmEMIPUC6qh7AsPmOE7w1OriLHW3FPwKOkzr
	 +fkpEA1kPfBc47lfUVsIHWy6QFX1GVQx/wqlvNWDvoN+N7QeFygjD2L29gALb0Cfp7Msc
	 GEAekRDL91IzPuvUNOL7AuJAXWxlWfUEc89SkqeI+I43PPOSzWbrDJ5e2tgP7HsQAHXAk
	 xSU79/5G5aiploB7gO0pmXMSfg8GKhiHp0NMhS2Vpm35DzH4/O5XSJvdsVe/AmdWemQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
	b=5gHox6ybqf8KcmkEOdJslChVyuDm0Xdq5lJla1k3or7/QFeH1T6gP/eX/ma6BmJEz2TD
	 ycpuENYJr1Rk6tsnrlfkCCRjHqaIma9mICJcezAN3agJrS+DR87WlVm4b0iVCfraSa/Ks
	 6dOQlhcmItkmBg03sE2g97kLbSR0wWP2JDk0DsfN+KrbN3cAUGKAMr17AcmbHKdd3eZU+
	 OlOdIsPYmVtKv1jsmLzG1cNibk7Ww7z7JWvUgZMCwJ3FONZ4HuJNE+7oBY0/JSUSNE3dM
	 074kK0xHQLg9WzHjHRgaCB+iUHWenA4CKTixMMqn1N/YnAkcGfivGgOxcPDG9JA9KfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvwwyg58;
	arc=none smtp.remote-ip=74.125.230.194
Received: from mail-qk2-f2.google.com (mail-qk2-f2.google.com [74.125.230.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240A0606A683
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 19:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240A0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvwwyg58
Received: by mail-qk2-f2.google.com with SMTP id d75a77b69052e-55dca649a63so12524181cf.1
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 11:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447616; x=1798052416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
        b=kvwwyg58gwdtYw2lC3OGc8d4Eg6cRZ1Gwp+2E3M2wHLIugsL7G21myLHgr8BXqWg27
         PdAN70C9toMXfzDLjdHkGh9Arjwl8kn7bxj+10vBVeuICs1UfzT+cGzAo+cbUeOk0i/t
         qNvY1D5P81YNL1e70kxKaaTnp4u1P+5kFfd0OMbnV8Q1QZeU37PCtLdhujt1k6ZML9ey
         FEq3Sy2NsDGK5Nr0+lEsiGW5guWnxJzailHeiF8am/1ZSi56GPvXfiUDluA8/OSDOv79
         Cxvw34xmp0S62ZKqj6sNF94EtHmiVGYpZJwJ71syQdnFjXgcSX3gkW5HbGfhz6281Qet
         Svmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447616; x=1798052416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
        b=0GAZPx81NSoorC+YQf9pT1y/yS0cgAv1EOD9tCGMnSI/uJWRsDnaO+meOYORE/jhAH
         r8Zvl+VUpIeIJR6sf9979qqO/GtQr1fg/4llTDkkTemPEYaJa3TIzMcpNFZ8JXELXVvH
         5uQneb07iEBAKejmflajFWV3dWKCuCxLUkW0NRIXUdfudRasudAI+z16FZ4x/IOQt4mU
         xI7k2jCPV6AJu/J4it4LjKa0/j7L59mF93p9NmYCniXmdwU1gM3IctrN9fH93XxvFtx3
         hflNwqd8jfiv1L1Br/0CPyUSClU7/OlLNFxKSS5SMMlI87ht+RxUkj62+ufUm1pORAQf
         t4Aw==
X-Forwarded-Encrypted: i=1; AL+hErHIiFJThGgLN1hy888XBjS+4EBI7nwuzKVmZ/KD/+2Q0f8PVMMKQVwsE7pahd480p0riugbqab5REJTEKImQS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYstToayrTGyismG0/6It6Zmslv98SbxKCKrqvjs2ZJ8IUNypX
	y5wpe1sVN44XD5Y4nmptCEO8C4dH++sQgwn0zf5G/jgB/O/mPl4czK1P
X-Gm-Gg: AZFdTZc4Jv/xOnl2NgSAozNvcZ4ha5f90cioOr4Q2iaG7Gd1dX51gSx2xNCPnU0OU2D
	+XJ5LIaD3fTBjJrUPPWzD9XBY0jzLuH3pjSc+WiLoQIe9dv7FA9bK1i+oyoOaqLcTXIxXWPAOwe
	Y7lYmLA/+M3ZZ9pVlaUPK4UDCUlJhdOUYIz02lgIyVBF4MMjGq67ac0nBb45k/B9wo7FbvCDK4k
	nBf/Fb2D++Etuxxx+llRhrTKjaHfChco8bSXLQnavX/i0Sh43eyiJM5hfHCxLKL/T20Orwwbqse
	0yfj9GfEnMmsWFQ3lgoHjq3LMvX1xcwMLS+MabjE4eosb+0jNqBPQLwtAkHzZiXi5RmjK9h1nv1
	/xdsCL/VALaC+z09dqr1i7ONT5qCKiPJUa3GsYV7gyp5kq9xYSKYL6e/u0zXzAL+jo5V9dNQlgo
	73dhj1ThiIq4KR0DTsWaIQFOrlQDiueN5sIAPP+6Ru7LwPZZY85H5MiPgLCacpJLlvm4D/0vPiI
	v4G1oMdEv+4S2SlYlmd5eCWU3+hAHkzx9lRNi2Lz0nNfTb5z6v3lFRn+ysm8et42KdDEgboBBji
	TbvYJT1aCZznkKWkaJO9BYq+OaJKMtBTaDxvyyt+sEHUABhBRhdDuaMEvm/9wt4AAX5lD1YZO+u
	A4w==
X-Received: by 2002:a05:6214:dc6:b0:924:4a58:456a with SMTP id 6a1803df08f44-9244a58458dmr5443566d6.39.1797447615550;
        Wed, 16 Dec 2026 11:00:15 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435841f84sm24463936d6.33.2026.12.16.11.00.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 11:00:14 -0800 (PST)
Message-ID: <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
Date: Wed, 16 Dec 2026 14:00:13 -0500
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/11] nvme-auth: switch to use the kernel keyring
To: Jarkko Sakkinen <jarkko@kernel.org>, Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <ayLcjNY4B3mUHORX@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 13:46, Jarkko Sakkinen wrote:
> I think it would make sense to support provisioning a dhchap key from an
> encrypted key backed by a TPM trusted key.

Some background on where the keys come from today. nvme-cli has a
daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
them from a KMS (over KMIP) or from systemd credentials. A systemd
credential can be bound to the TPM, including a PCR policy.

The plaintext is in user space for a short time in both cases. With your
proposal, nvme-keysd could load an encrypted blob instead, and only the
kernel would see the plaintext. That would help for locally stored keys.
With a KMS, the secret arrives in user space anyway.

I think this can be a follow-up: another way to create a dhchap key,
while the NVMe code still finds the key by its serial. Hannes, do you
agree?

Martin

