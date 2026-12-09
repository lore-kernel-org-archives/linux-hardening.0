Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832470;
	b=k2PieFafPkzz16B/pVbBcHg29K+Im6r2nr4AXczhW6kpPRXNszT91d2JmvyWIHgVsZXk
	 Lhf1OW5EoPb4azZm9HbHMv3KWVm/AvlY9q+LoyKzG+apReWt/lVI3b8p2ryM5H2+Vo77Y
	 bkgSd5OPDaN5opI0vjWQPvszDIVR++GXDyf6Vu35Y99EO9BvfYAYVamMvaK0EICKZe4L3
	 WIltJTJzZ6UtTtiNpo5AqwonksGwroSFFd7nWDQ6+CLJ6dnBxk71ZQlYbqnREQ7HDJZuw
	 +oYe4GqDzpPH6J7BGWZ96zZKTy0d2aOPHQDaSD1d7F2jhpb/IA3xJDW1EpqwFxD95tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=2AUNMI8CfdLcaVVzn05tH2MnqzHl1NwB7Di5i3IVdEw=;
	b=2wATNCf1RJVPfptZShxCO4lEKDrIz/OhY4pSbM5npnoPzUO0jScosqktv8cJYAPjs5o+
	 Uc0iCeIxkESAD525hDTIzZpfrED5vuXwaHJ2sNkqo10nYvNO7MEUw0YHcbzCiXcwWoQQm
	 XwiIcgguwFaH/UcfBfl9tHr0ToxcFDEp65L9CmjDTeQoCmQ2b4g9apBFo9DUfbhm/smtD
	 vbcCh4H1jRY2jpj7FoSaK8YxO9aapQ238n1roX2EcAvnTmMHw5M8rMeqy+LiMnLBuvMm7
	 9Qj3UBVYkHYoRA2qm2FRVcIJf6qy6kwuvEv0U50WQJoYsmDeImGYRgnUsFXv9zm0oNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1yyB0J2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5BB606A32D;
	Wed,  9 Dec 2026 16:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1yyB0J2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5DD91F0092B;
	Wed,  9 Dec 2026 16:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832470;
	bh=2AUNMI8CfdLcaVVzn05tH2MnqzHl1NwB7Di5i3IVdEw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=f1yyB0J247nutaM/dZGQDt09SxrgxOcPjJ5K7ZbM5IcizfJ2CpisBbgBPamc9s//y
	 2dQSBxA+CPKNv1TOAUVGNBkNOMtzFfhR1zLKKDVmV8GyUctSGdXG2cgohg+tYlFukc
	 vCH3WX5rYmwvXzt4BscYYERsV4fyqESqlj+gTGQsBF0hYNk9N9kMQA9nELeU0zm0pu
	 +AGHs5CQjogJacMCsbfIfVQscRqcxCmDX2LafkVsGGA/S7stPbugB4zHxdamLjW5D9
	 qMK2KNnt5KHLW0lOuCVnXWFTl/Yayj4BTqPbUnBebWlY4S29NIX3YHNvsdeV0R60V7
	 hCVGpdtr0/6Pw==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Hans Verkuil <hverkuil+cisco@kernel.org>, Michael Riesch
 <michael.riesch@collabora.com>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, Kieran Bingham
 <kieran.bingham@ideasonboard.com>, Sakari Ailus
 <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Andy Walls <awalls@md.metrocast.net>, Kees Cook
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufres@collabora.com>, Hans de Goede
 <hansg@kernel.org>, Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Maxime Ripard <mripard@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, Laurent
 Pinchart <laurent.pinchart+renesas@ideasonboard.com>
Subject: Re: [PATCH RFC v2 00/16] media: Fault-Tolerant V4L2
In-Reply-To: <72bc2063-1f62-4efc-9d69-268252867e89@kernel.org>
References: <20261118-v4l2-sensor-detect-v2-0-1bb1a445b556@kernel.org>
 <87ea11b5-54f1-4c61-9707-9ce0d0b2d0fa@kernel.org>
 <3c7168d4-db76-4b51-867a-3ffff99be5e0@collabora.com>
 <13f3e977-ebcf-4713-991d-a1eb09c8ce75@kernel.org>
 <65f59a49-ee59-4004-9547-ed295b548958@collabora.com>
 <72bc2063-1f62-4efc-9d69-268252867e89@kernel.org>
Date: Wed, 09 Dec 2026 17:07:48 +0100
Message-ID: <xhkdbzeueo2sr.fsf@mkorpers-koolstof.csb>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Tue, Dec 08, 2026 at 11:46, Hans Verkuil <hverkuil+cisco@kernel.org> wrote:

[...]

>>>
>>> So will you write the RFC? Or Mattijs? Or someone else? I want to see an RFC for
>>> this feature, I've been asking for that for years. It's very frustrating that this
>>> RFC is still not written.
>> 
>> Mattijs and I will write a text-only (no patches) RFC and send it out.
>> Let's continue the discussion in the new thread then.

Hey Hans,

Thanks for your feedback on v2 and for your review time.

>
> Excellent! Looking forward to reading it.
>
> But take your time, I'm on vacation from Dec 12 - Jan 3, so it's going to be January
> before I will get to it.

Good to know. Enjoy your vacation and the end-of-the-year holiday
season.

Regards,
Mattijs

>
> Regards,
>
> 	Hans
>
>> 
>> Best regards,
>> Michael
>> 
>>>
>>> Regards,
>>>
>>> 	Hans
>>>
>>>>
>>>>>
>>>>> I wonder if it has to be even more granular, i.e. select it for a specific instance
>>>>> of a bridge driver device. That might be overkill.
>>>>>
>>>>> Regards,
>>>>>
>>>>> 	Hans
>>>>>
>>>>>>
>>>>>> Thanks,
>>>>>> Mattijs
>>>>>> [...]
>>>>
>>>> Best regards,
>>>> Michael
>>>>
>>>>
>>>
>> 
>> 
