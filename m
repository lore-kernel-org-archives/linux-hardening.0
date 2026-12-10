Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917168;
	b=gjTb7i9qoHw8xyLDCAUKp/0XptyTjWmeM3fkdV3fRLh/DnWOAUplVtxk2E7R9/nanuv8
	 GLPDJBdS0awoVP93mXCdhKsdGYHbNKGRE4n5/W/NBS2H/JaItjhFDe4d6VNgqwY6rdSfu
	 7tERYrn87zABzD7O2g2zClv4dIRgd7wr0SIx5VdA79yxA04dfLiL3fqTgnP9G+Xr1Jpn/
	 3x8A4iEZDAEPLrZcPGN/FVHmgWPAVHS8wlK6gUawm7S1C5w6vCllD2O5iiM4i9nGMcbpe
	 kL1rpLUJVSKsrK+K0mWzxaGyUb6avCttPn4sJmxNA0ITEJJPLWHgkmo38htytjNPScw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
	b=OKjX7myq6FUOxBrsgPfLF8pyyOFJ/TBql0YoBbMyhxdwvPiLwZ6e5AkKoCh3bmDHkrZJ
	 bq+RcFrStAfcdrhSeK53U9OrqS7FGCWUJi6dtr7HLPEW2xxrdSgKas9zqC3En1/ZigVix
	 V8II6+HPX9ME9o0hyAHSUv+OHliUkCKEzXde6VC0fw8wxg8OAguquu0NGBqAQqMFyEkgV
	 kF/SnuoM+CqS3FTGM7vUqsLP0aqckeqNOY6WJ9oEaNUqM6HqUVEjs/DQyOKfEmUz3KaTg
	 RLrkYkm7uY2LBGdU2mGPI8nbEycPJqXjr0rSClEHzHT/6obF7jKGbJgierAPu1m0low==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9gu+42i;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D73606A68C
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 15:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D73606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9gu+42i
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67de22b31edso877589d50.0
        for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 07:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917167; x=1797521967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
        b=o9gu+42i5jey9CKSCjggoaTjtdM2k0Oux9NoiAwzTqeOkwV+JREPumjWDa5O+TZ2wI
         a+d+2xCQuWPXVXNhHlWYVcq0AA5Dd5LIL3VZCaMb9bbQhe72W6r0NXt/vu/SotGLpsjV
         FTvvB/uZtr9zakzs7PwI1tMXwiWPk5q99jSSWeAJgGtMD4hTb607NqN+3rVwz+e9prrs
         PzWhwIELS45NMZ2nfmB2OQDGgxZkmA/cimBXIylTt/TglEsyJnfuD6JmIFfen+N/QDcN
         Mo5b5HT6TU1/PA6yZL32RYOgGIMy1z4Z7BG207OYtEntj+7P6ni+fpQJETCFY31FLQbq
         RZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917167; x=1797521967;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
        b=TUhkWkPF9o1y5ikzjLJcfWMLSFsY3JqXxux0EjUU5rUVQ4UTHrRVckMTJLfaaxgNr9
         rzlf84FYs9np4h1IQvw7d60AYfIjNVyKj3xkOz8QXCQKd/E3gvjxwo6n5xCBH24mv4wU
         kDvhi7pcl5o6I/I9RnXDX1m9pIJKgKMdRhiR1qkpEXZFUQgcKM9trdteb8SKIZjfmGGc
         f4+uzDQ6cn39oV0SupPA9ukmdrZdNX4mQMuvee3XWzM74Kfz2uK0HPD7iZDoxNWgJKmE
         RN7+7oJAAOGSy0OXfBjzQ7jqO7VU30Mmyq248fiJU8pKb8N5YZ4PI54G77fOUi4F/KOj
         11hA==
X-Forwarded-Encrypted: i=1; AL+hErEq1pPbBqL5UhUjX5uigC7/Eq0NQR3facnJNLMOyJ+8M25H1nigFF6sEXv/q9iSvfCzcxdTuPQdlBsS+DWWgmg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iy97KqbPB0wHkrglc5GOLtCUQga9lUKgJJB8inb7dQHt7CJvJ
	3wY7hi2XOF99m2fM6h/kv46rQedMlv95EZOwSmBnSD94KoQlXS6zrijK
X-Gm-Gg: AZFdTZcwww4Piitm2rlVs6NnKJxQwnoJY3grkm9sEflqoOhexSC5ycc9+OLRdDuID78
	896g9x/RBY6WQ9ZuFNTqEA2Qw9TB7Hz9JaLw6kNP8VUFPePO1NWcWqX/eSzx5vtWZBucG0KfXaf
	XOHIjKXYy0MsVzWAjSPdlYQZUlalhquPf8tkNphxZ7oT7yEVv2mtg/smn2RjyF5Sr0lygFZKnmI
	vZZ7PxbwTfhHVArFt90ppCpsevk2Ee4KaIeQOxwO7NlbxGP5UQpZr1aIblpltB/bro2/FlHX9ra
	W8Tkb8GNnPqicUIIVA4+sMGDNOy3XeUvnzZFj9puUUbHUDPwd8yIcPxcTU73qAGImud7AK3LpAB
	H3ilRCZHawaIEbgHlkr/HIFE2SkNKVUgnmUrkBA1BWwdfUpt72Ti16YjYB6+UmO8Y9KfbdLdDRB
	ozGJIb5T/plonsAGZj5pRm/7QEo8eD9fzVunbY/96sPeCxGajrQLVwdSAHVsa1p8YqXKqDe5lRk
	CFw7TxlSZavt/K+nD/xRcPrFW7Ekvvs3VcKX7pCTJyaDyIZYdgZHjbnHtQH81VOV+5kJlgCKvcq
	4JismZF/PAUh3UGu9/nfZcQ7G6uUwSjK0cE=
X-Received: by 2002:a05:690e:1286:b0:67e:8104:676c with SMTP id 956f58d0204a3-6802db11579mr3509599d50.85.1796917166693;
        Thu, 10 Dec 2026 07:39:26 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb12cebsm3011696d50.19.2026.12.10.07.39.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:39:26 -0800 (PST)
Message-ID: <49dfb23a-4f22-464b-84e3-849755d4171d@gmail.com>
Date: Thu, 10 Dec 2026 10:39:25 -0500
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
Subject: Re: [PATCH v8 08/15] nvme: parse dhchap keys during option parsing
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
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 07:21, Hannes Reinecke wrote:
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -166,7 +166,9 @@ Description:
>  What:                /sys/class/nvme/nvmeX/dhchap_secret
> +What:                /sys/class/nvme/nvmeX/dhchap_key
>  What:                /sys/class/nvme/nvmeX/dhchap_ctrl_secret
> +What:                /sys/class/nvme/nvmeX/dhchap_ctrl_key
>  Date:                June 2022
>  KernelVersion:       6.0

Hannes,

I would like to come back to the names of dhchap_key and
dhchap_ctrl_key.

They are new ABI, and the file is Documentation/ABI/stable. After the
merge, the names cannot change any more. Before the merge, a rename
costs nothing.

I see two reasons to use kxchap_key and kxchap_ctrl_key:

- Base 2.4 renamed DH-HMAC-CHAP to KX-HMAC-CHAP. New attributes should
  use the current name.
- nvmet configfs already has dhchap_key and dhchap_ctrl_key, and there
  they hold the secret itself. In host sysfs, the same names would
  hold the key serial. The same name with two meanings will confuse
  users.

The existing dhchap_secret and dhchap_ctrl_secret attributes keep
their names, of course.

Also, the new attributes are added to the existing dhchap_secret
entry. That entry has "Date: June 2022" and "KernelVersion: 6.0", so
the documentation says that the new attributes exist since 6.0. A
separate entry for the new attributes would give them the correct
date and kernel version.

Martin
