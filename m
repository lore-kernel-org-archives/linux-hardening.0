Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726823;
	b=MVoS8Tm1mBgS28Yhb1xznEcVoHr3E5xGCqXy3+RkGtc+LGrWddFBUaG0MN0f0xfGuHBe
	 5W/NdoZ2AVGmGC0SCih6NqgQba4wTCAaKa/F2HhqSRitXHHQYR/1t8fgMHi/REcj3cQkH
	 kDe6l31NBCJhEayHMq08XId5vrJZ4J0yCW5D6MYqIXQUZg8BpgVN14IcFwiXNtXdjPfgN
	 vMeqpiVj8iJ/bwBpS1U67nKxYR1VH2W0P7Gqc6yepal5GoeNxiHj568xq9OXqoYTEPLDS
	 NIJyEwrJuQXoqQZZQmdmmBuplpEdp5GyFJ5XBHJfFanoKCe7ef9ojbCe3yEktYvyurg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726823;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Slg/pSXVw3oKLQ3ZHf1SPLG572rbZ10qTyAPeDE0mq0=;
	b=ufqt2QQL8fIFrjEf9VA/fjZ4YLofO3Aui2Y/aLJo0P1KN9m4gO/W1MqmrLrWWySmz9cv
	 tJ6wqWSWWTSKZ7xLyKbL4ABZ4IJfDEE/UDE+HZmSPUT0YzUJhhtycdo6PSA+9J06LypJX
	 8FyGYEWC+p1EuL+Tje3loWtmy0xbMnbfLL+Sjd21JWV3q0RdkzYox/EkfXxixO7De5Af8
	 flDHt4V5H4xDXRl5i9fZljqByv/thihQJAzd4pMm/U750k4x0DOjfC+ibD0sJkpn8k7C8
	 htgQFfoibPW8Nk1tiuXYp48tdV6pT8rwdakZN8ZRINOUfUjbAyMwFdRZLEFTUMcRJ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7AfbNVq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAA5606A6A1;
	Tue,  8 Dec 2026 10:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7AfbNVq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27B31F00936;
	Tue,  8 Dec 2026 10:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726823;
	bh=Slg/pSXVw3oKLQ3ZHf1SPLG572rbZ10qTyAPeDE0mq0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=T7AfbNVq7v24OljyfCPG6xs5Cd9t72cOXNdyiTXYbyi3eDRZ1/4NdZNVGilhbnobv
	 4V+AI2usj9jCSNAeGAKkaZLmtZaBkdFC30MS6+ZLbc/E7+ccCo5FMPw2K99ThVl9Ly
	 xomBl0zkknlN0JG7Xi1TqL7ilUQ5RD9WdUgQcMOhgompvBez9Amul8sAnOh2hB3VkD
	 bKZEqZfiL/0cXdG9gLG0WMwyf3gAbiKTf8UKaihgrtZiVaBWJ/FegmJo2ubR3/XlRz
	 f/b7FbfmXegkrQ2m3MrTGyNU3JEsKG79SrHjFmXK2FGThV7rtu2MqX4QFozKR+8+jJ
	 oKByTpWSEPqpA==
Message-ID: <72bc2063-1f62-4efc-9d69-268252867e89@kernel.org>
Date: Tue, 8 Dec 2026 11:46:57 +0100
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
Subject: Re: [PATCH RFC v2 00/16] media: Fault-Tolerant V4L2
To: Michael Riesch <michael.riesch@collabora.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Kieran Bingham <kieran.bingham@ideasonboard.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Andy Walls <awalls@md.metrocast.net>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufres@collabora.com>,
 Hans de Goede <hansg@kernel.org>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Maxime Ripard <mripard@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
 Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
References: <20261118-v4l2-sensor-detect-v2-0-1bb1a445b556@kernel.org>
 <87ea11b5-54f1-4c61-9707-9ce0d0b2d0fa@kernel.org>
 <3c7168d4-db76-4b51-867a-3ffff99be5e0@collabora.com>
 <13f3e977-ebcf-4713-991d-a1eb09c8ce75@kernel.org>
 <65f59a49-ee59-4004-9547-ed295b548958@collabora.com>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <65f59a49-ee59-4004-9547-ed295b548958@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08/12/2026 10:37, Michael Riesch wrote:
> Hi Hans,
> 
> On 12/4/26 15:02, Hans Verkuil wrote:
>> On 04/12/2026 14:12, Michael Riesch wrote:
>>> Hi Mattijs and Hans,
>>>
>>> Thanks for this interesting work.
>>>
>>> If I may chime in here:
>>>
>>> On 12/3/26 11:36, Hans Verkuil wrote:
>>>> [...]
>>>>> This has been tested on a SK-AM69 board on top of the following series:
>>>>> * https://lore.kernel.org/all/20260824121451.3348583-1-sakari.ailus@linux.intel.com/
>>>>> * https://lore.kernel.org/all/20261104-j721e-csi2rx-crash-sd-enable-streams-v1-1-b77ee38c8dcf@kernel.org/
>>>>
>>>> Sorry for the late reply, I was ill for a bit, then very busy.
>>>>
>>>> So what I really want to see is an RFC post explaining the outlines of how this
>>>> feature is designed.
>>>>
>>>> So not a patch series, that comes next. Just a high-level design document. And not
>>>> just explaining the design, but also the reasons for making the choices that went
>>>> into that design. I.e.: 'I decided to choose this method, because...'.
>>>>
>>>> The cover letter goes some way into that direction, but it is lacking the reasoning
>>>> behind the choices. It also seems geared towards failing sensors. But what if a CSI
>>>> bridge fails? A camera flash chip? A lens driver?
>>>>
>>>> A practical real-life example is also with FPGA devices where part of the video pipeline
>>>> is implemented inside the FPGA. What happens if the FPGA is unloaded, for example to
>>>> save power when the device goes into standby? Can this uAPI be used to signal that it is
>>>> gone, and when the FPGA is reloaded later, that it is back?
>>>>
>>>> In other words, think big. And it is fine if we decide not to support certain use-cases,
>>>> either 'at all' or 'not yet'. But what I want to see is that someone thought about it.
>>>>
>>>> I have loads of questions: what about critical devices that must be present for the
>>>> device to work? Who decides what is critical and what failures can be tolerated? If a
>>>> device does not come up, how long do you wait before deciding it is broken? Can that
>>>> be implemented in the media core or is that userspace that decides?
>>>
>>> With any recent camera/video capture hardware there are several
>>> different use cases with different hardware requirements. To make this
>>> future proof, we need to accept that only the user space knows which
>>> devices are relevant and what (if any) the plan B is when plan A does
>>> not have all the hardware it requires.
>>>
>>> If we accept the above, we don't have to try to be super smart about
>>> which device is relevant in the kernel. All the kernel can do (and
>>> should do) is offer the available hardware (where the availability
>>> status may be distinguished, e.g., "present in DT + module loaded",
>>> "hardware actually present", ...) and notify the user space about any
>>> changes. Anything hardware related is still the kernel's job.
>>>
>>> With this in mind, the answers to your questions are
>>>  - The kernel does not distinguish between critical and uncritical
>>>    devices.
>>>  - User space.
>>>  - This likely depends on the hardware and thus is up to the device
>>>    driver.
>>>  - User space.
>>>
>>>> What happens when a device breaks after bring up: who decides when it is broken? And
>>>> what can be tolerated and what failure is critical?
>>>
>>>  - The device driver.
>>>  - This likely depends on the use case and thus is up to the user space.
>>>
>>>> And of course how to enable this mechanism. You chose a module parameter for the
>>>> mc module, but that will enable it for all drivers that use the mc. I don't think
>>>> that's right. It should be specific to the top-level bridge driver. A module parameter
>>>> for that driver makes sense, and it can pass that on to the media device when it is
>>>> created.
>>>
>>> Looking at the current situation, I would agree that this should be
>>> something specific to the media device. Which AFAIK corresponds to the
>>> "top-level bridge driver".
>>>
>>> However, please let us stop thinking about such a top-level bridge. The
>>> assumption that there is always a thing like that in any recent hardware
>>> does not hold. What entity would be the top-level bridge driver in e.g.
>>> the RK3588 VICAP/ISP hardware? See the shared media controller
>>> discussion that we had in Nice earlier this year. Let's expect e.g. the
>>> rkcif driver and the rkisp2 driver to share a media device in the
>>> future. Which module param would win in this case?
>>>
>>> Let us hide this behind a module parameter for MC, or a kernel config
>>> option, or both. Default to non-tolerant behavior, naturally. And if
>>> someone enables the fault tolerant magic, trust them to handle it
>>> properly in user space.
>>
>> So will you write the RFC? Or Mattijs? Or someone else? I want to see an RFC for
>> this feature, I've been asking for that for years. It's very frustrating that this
>> RFC is still not written.
> 
> Mattijs and I will write a text-only (no patches) RFC and send it out.
> Let's continue the discussion in the new thread then.

Excellent! Looking forward to reading it.

But take your time, I'm on vacation from Dec 12 - Jan 3, so it's going to be January
before I will get to it.

Regards,

	Hans

> 
> Best regards,
> Michael
> 
>>
>> Regards,
>>
>> 	Hans
>>
>>>
>>>>
>>>> I wonder if it has to be even more granular, i.e. select it for a specific instance
>>>> of a bridge driver device. That might be overkill.
>>>>
>>>> Regards,
>>>>
>>>> 	Hans
>>>>
>>>>>
>>>>> Thanks,
>>>>> Mattijs
>>>>> [...]
>>>
>>> Best regards,
>>> Michael
>>>
>>>
>>
> 
> 

