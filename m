Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594396;
	b=plqROxua9EbJrlkZzpldWhXZhCsNmO1/AcUWS2xwyfct4Q/O7PkU7rrjjPpsMnpl5QVw
	 EZnGyh4sbOIS/THrkzljSYR4TUN79B3zGW9GcMKv1MJMlcyEFF8D6WSLaWVTruCebiSAo
	 eiirLyOFrBkzn4aQeP9ioaIno3JiivFVGTcALwQBXZhCErhAh/G9f+VdaX4Rooq7E+/oQ
	 W45CwlV+H8nYtf7a5di/MFWCBTKlrao4P366oyQLA1j0giv4k0/WvTk9dV/lRpV8LEN9j
	 Gjfnar4OuneYHxT2abSQZhKvqfte3cSBVtXtfiIuXhMP5M96ZTwYp91cs2gCNb/9liA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
	b=B/EkKwr36YsBcBrJTiw/FeUrWb8iqritnzE7oSjrF/hoSrzmr4YII38W9szvJll/9/by
	 D8XvhuE61dnsYXaDVekmUL6LY9ETfuNQNcx1Pd+hd12WH3O6Cqax+Quywn5/tfks/nqAg
	 RtqvwkoLFHgh7zvmXKJIgKqQg93ypS8/Bmlcon8afhKsHjcxHXW+fd7T9iGq4Dhj8z+lA
	 PIpgHjZdbabi7oJ6D6x/loNovf10QQzJkma7u/3exkpcSQgau4CVytzrpOWmE9+Dke4eI
	 F6tbpPRcNOjnoBMp/qGkfrGLoS7LORtmWxTYBhEWY5wocc7ul+CLjB2A22IktrPY08w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sjwe8X2r;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4829D606A331
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 11:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4829D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sjwe8X2r
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so5303867b3.1
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 03:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594394; x=1798199194; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
        b=Sjwe8X2r/ARQEV6aCE9I92BW3xFInjEic3uE60PD17nPOTHpdzEY/Lk2PKTuYCUlyy
         rup19yweMhhhoen89TpRk7s4SBlE0Al59NFyAfNekIDGA9LNNsYIR553fJADnkg7IRe0
         +o5E/oBjNDbpS4UKwFBRO8Vh54LRD3OoYg0yb+rij17Ty5bjQG8X6miz0eSs1lN0VFEJ
         axGulsz0/l78jDiyDVHvsbfImCKN8mwFBHXoqLfFts4BcWIF6H7vzsvVEQa22ydwUsxS
         2cvdFErH7J2kz4t3PVvKA1AOvxCXXpIq3pyFjZUQ3I/H08GNCbdi7XDM758FAWOJNIiy
         ddbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594394; x=1798199194;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
        b=NS2URxB7GIElso7WrSrh87tpi1eY4RMgp58yX6xQe5pX0vsmyBD8GtsjuZynErSqDD
         LHXIaIIipKRvMGKYCZmnH5+Axly2d2ifpZngolSu2A5D5ChFtyT2BIPITZVGqbqs3Rfb
         DXBQMRR2JOq8sh7Bih7XA5+zTaQa76Hs1TPexWmdG+G6Uv5fiVb2ahKx9+b4bXAIysqc
         Gc9kl0i5EgGreBWnm/bJdmakR/MZyEzc/bPmYVNLDrkX8WkEENBvnjJRALxTLAKeYyDN
         w4ex9+wI+GTF/LPrTiaOVfDVMoldkzSZCSmb6Xvr2x0pcanmnmPiJpaLNP2ZDSyLddbj
         r7lA==
X-Forwarded-Encrypted: i=1; AL+hErH7bGxApQG2pZEEzk3Gc2tjJNwNV67Npb8TR/HXxVHlpXQYBYYmR6La9N1eQ8YBU8K+aoLMvVxrNUvCfxm44Hk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRPYUGOnu/qNhSeLbwX7cXMGI455w4pbK+u6+XlsrlaOmPbAe3
	TjsLNt9aSLWGJek7Ewqmvcm3gt8BKBEiSo0AIP5lS+zJW/kmaJrysfwz
X-Gm-Gg: AZFdTZfXORTrkvjMvR5hZlsOBGlIS5Kup33Gd9ZQQg2e1q55bxSvK/++rqQgj9/n2K2
	SekWekcZLbZgD3Avv3kb8cV6tOERZqOQSIKz8d8qEJBw2F1kZqtgJu4ZhgrKPF0DFegdALS2Whu
	uAPbSXI5W4uFtmn2Ac1T1SVt1IQSHPUOB2AUbrTf9FmYrx79ZTCkSX6I2YLQme2OnZL0dxM2ync
	lN6i6QIIKiG/7wdh7mH5SFOyauCwiTEITbtPlgyPRRztaAjLAc3hhBlbUF0HCURqU65Rdd6O4GA
	Des1MEWCpn5PfCqZOnP1qVPQHpRGcAxZ9p7C6DMIUaSridkZFxkFZIFaG6qCfxwZQukrD3Txyk1
	9qPv/OvOo3ibY6osxm3PUWtY8RVe5LXAa5nVKbw6iv/HmxNuirFYhnFmn24f3hn9XvSxz/dIPpy
	cmFXNRwj7yHzlbUTRNFilMwENlGccfN3rERE4iD2e4DnznCIIZv/tXKUHSi1+Tje+F4BYx/Wy01
	kr3Vbu4P9zsI7cUOEETyW3OwHqaey5sIV0SYqB5Jc2LbVOIfrFGXeBdH8b+2C6pEDLXT8AFBGAj
	92t4Y7Pa+E7mxDmt3N3+oThKNc5RDroOuGP/gliKdaMdptvSCX0Q6641
X-Received: by 2002:a05:690c:6893:b0:8b7:cc38:d3c9 with SMTP id 00721157ae682-8b7d8a3e031mr21053677b3.66.1797594394305;
        Fri, 18 Dec 2026 03:46:34 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8462cf4sm53180827b3.26.2026.12.18.03.46.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:46:33 -0800 (PST)
Message-ID: <e3a7e0f0-f5b6-4783-b055-5be4a05d37bb@gmail.com>
Date: Fri, 18 Dec 2026 06:46:32 -0500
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
Subject: Re: [PATCH v10 05/11] nvme-auth: wait for authentication to finish
 when changing keys
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 04:30, Hannes Reinecke wrote:
> When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
> to complete on all queues. Otherwise the user might change the keys while
> authentication is in progress, causing the authentication to fail and
> I/O to be interrupted.
> 
> Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
> Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Tested-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/host/sysfs.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 35f871e3e0c0ae49b390f0fb64c538796207a98f..13f3229b36a5319f5cd66cbe662a3234df06f9a4 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
>  		struct nvme_dhchap_key *key, *host_key;
>  		int ret;
> @@ -854,17 +853,21 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_secret = dhchap_secret;
>  		host_key = ctrl->host_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->host_key = key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(host_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
>  
>  	return count;
>  }
> @@ -900,7 +903,6 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
>  		struct nvme_dhchap_key *key, *ctrl_key;
>  		int ret;
> @@ -911,17 +913,21 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_ctrl_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_ctrl_secret = dhchap_secret;
>  		ctrl_key = ctrl->ctrl_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->ctrl_key = key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(ctrl_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
>  
>  	return count;
>  }
> 

