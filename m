Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619309;
	b=CqqWaIFTg5lbAB1fjxjs7ZBIFMWc0/gIkeraHdq62piligcYzCpgFVgcSLDQqJYAjA48
	 9rJr7CHC0qCv/cHlEgdpHYPCJtC9KvhpKwmJp4QAqeQAZzjeBJ2ZoI011RKFbX+dAMh7P
	 OLBcKSJYkExEYr3wuO+Ltg5Vqv5+i3zZnIUUyjSbG0qi6smoug6B8Cp5ONgUmyVjRgUkP
	 rT2tPg0khie5twG9ZZVmbQX1/5Sq2Ui30zavkrQ2BvWIo0zdMMYQFGvbV6iryKej4pD14
	 p740oT1gZtggzltDofqLRKQ8yLK6JArD9/fA0o2zOWCSaJmTf22ns3SKUuaqmvdw3DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619309;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5feq/n8n4qKKIOAVYtVHUSA6T/cg6i+XeldQjCt2dT0=;
	b=FJfkc/RfKM/2GX5Ldkm4zfQucfYWpi9oieZCmZ+K2vqIzqawNv5VvrdO1QsfEI2uVM2o
	 GAsnDMJfUWqgJ2QQtE4krANpblyNCoExunRmMukGdI2b1QU+dWNoNyPHYnp10KB1HzB5t
	 in8Ix5lhX7q1CMstqihF/W4hMz6ocV3ebJuSQ1eIPgxunuE2W6ZKU/yZegIfrcFrPiryO
	 3J144jLSe4yA26B4BhUkt56j7VF4TJR1O0wOHX+QqgYMjZ7rcDUp8wa3ap+AUVEz9Wmjf
	 kQBaDFDDjDwf4/tt+5TqVKqzZdg6Molc+CnICDvHpZXET+N+ZDAKEJT8SWthBC3PPVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcbFhm2o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABC2606A32D;
	Fri, 18 Dec 2026 18:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcbFhm2o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB1BE1F000D9;
	Fri, 18 Dec 2026 18:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619309;
	bh=5feq/n8n4qKKIOAVYtVHUSA6T/cg6i+XeldQjCt2dT0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FcbFhm2oiNB5XCldhRBoBh99ABl8akanX6KV5vmO1vEHIz99GMxDP0sVE9aenL/RG
	 KVEOjHaTEPVkjwt61sKKL+SoejGnYsHAUFVv22UlvS/kbZIEQNLfIrjAESMeg3s9Xj
	 nVC3SD30NlmMH86VtdzM8R+l2n89a0ZU8fk+e0UuFmLHuwSpqRRZ9D/VDXCI7c52HE
	 hMRY7r7i6Mf4+HdutI3tSY4BJTI0STGqRuLrL3zUGmaL7W0ebAJbZorcGkLYwi8P+q
	 pl6CTAQpA25vPlELYKH2NVDZma1qwlxjtnQ5h5XfXS6B26/DaYHmIsngv5SjJ1N4GB
	 Gx3SQdfWRmOrg==
Date: Fri, 18 Dec 2026 10:41:48 -0800
From: Kees Cook <kees@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 1/1] string: Add missing Return sections
Message-ID: <1797489676.e67c86a2087786ff@kernel.org>
References: <20260714193557.868356-1-andriy.shevchenko@linux.intel.com>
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
In-Reply-To: <20260714193557.868356-1-andriy.shevchenko@linux.intel.com>

On Tue, Jul 14, 2026 at 09:34:56PM +0200, Andy Shevchenko wrote:
> Address both problems here. Choose Returns over Return as it will be
> less invasive change.

Sorry for the slow reply! I've taken this and sorted the conflict against
your patch that groups the zero helpers[1], which I've also just added
to the tree.

-Kees

[1] https://lore.kernel.org/all/20260422155824.769913-1-andriy.shevchenko@linux.intel.com/

-- 
Kees Cook
