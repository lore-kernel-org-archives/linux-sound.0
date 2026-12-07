Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674446;
	b=fTGrBT7NM1QO5tB1RLLM7Y/rVLJFv4zd4KSpC7t9jGTOO+TlDIsib/tCJWoj0vB07RCg
	 y834l+hbZ1emYkrXP3vFkTZZBWGkRjEc1TSsdmybP6UoGsvu5DTL/CDet4nX4GBgAxBEf
	 ecNnXma/OzyF7kEKwO4kqsN1BxxOh8H67sWQ87uzr6Niq67hxXEC2oi1A780SMeEwE5ch
	 0n+keHpiSO7vG3uajGb8lyPVa44C1jCHLDWvDVqEGOKu0HkH4eB7uc3Gpa5PoOcCU2VG1
	 BNzhkxZfFuT0KgiLdC86Q41k6G0OZO3DYYLKZSyXMh1Ozin2vz4gXdYxGt5j78NM9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674446;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=sQloJ0a3EnMIZMu/6N4wd1FO3bEBU03j/Y9uvYC4EgA=;
	b=JSiGrJT18qv2cFFqtuLfQUkmOfgnefpj99rSI3UF9EErn2QK3ZZig6iIxsaFFIVaYBdg
	 7ceLFvCWRSUYjeIfoprUUztDjTNQrGjUT5ZWATc6kVY2FTiR3LSxfP5rLrTvwLPOW3TE5
	 XQCL9+Ta9hXfIUHS9QJBrvaB+vN/ofNkEReXj5mpEkGxdTVN7UK2o3IvbqR2Gk+di/bFc
	 aI8cWBhmUKZMS5vWzu3+pmqmYwu7CSDsnx5LipSYFc7BHs5Wq84saahxHm91B66qrbriY
	 VgVBF2Be8VrvFMUbY/vaGGVRpkTLmvAaXRBoM9AwYsc14yTcMbtA06LVe13GII3CXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNm0MeT9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AE8606A31C
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 20:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNm0MeT9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00A751F0093B
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 20:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674446;
	bh=sQloJ0a3EnMIZMu/6N4wd1FO3bEBU03j/Y9uvYC4EgA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=bNm0MeT9ZypYs2+AHbjNt9vtIx7U85IQHdSjKxLg4yfMiV3hse3TCQK7lcku4mD1O
	 xAwW/dfIHmll5nhlX7rY6qAu/0q4Sv7+ZcUhIicVB0G/raeKddjpV72A5cjVKURYDE
	 mB17CUUv2/K5BAoNKUFYaUoRHtkBvzGJ5jKKDFKvORQJzGkgFGnVfqoUdc7BBwpZS7
	 qj9c/i7qIAXU8eYyGCjio+xxemlTazn8XYwuiFD9UoYN86K0Z8EbklG7EpRxOrSZ+f
	 qMLHIfDQSzSUhiuQ50917YGng+ZiNNr1E+AAHcntSEUQtEjzAwCHlJxDSI8qJIK4gC
	 Z/wvkPQTOyt3w==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 13F08198003A;
	Mon,  7 Dec 2026 15:14:04 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Mon, 07 Dec 2026 15:14:04 -0500
X-ME-Sender: <xms:ixMXa7231nUWdENI_2zikv-Z0V_DFnkzVi2Qtp4j1Yjjz0KwgPJCrg>
    <xme:ixMXa07dSjlG1IX7FIU5JEUWgdThuEVrjz187MEVLDMKYGDU-nmQLoqjO84ZtrwyK
    ga7h1SxfJzufS6AJLKqF2Q9vNJ7mrqac-7AGkDddBHcaV68Ao8WN69c>
X-ME-Proxy-Cause: dmFkZTFXS9+3qD/UZXyl/mDhepmAiSA7HLsnKbzAIgouHiouxnpK+uE2ZTfHyMZQWBaiqA
    U5p4fIo9XpcQbz0Gro3FK3GwATWvow5BOhI6Poqt3nOZpRm3LyvpUeEZB70Cwjc2/K37oa
    2ntFjG6kJPSMtw9II9DcD3IdYdzyK7Ee4kXSFtflZSZmR8xtWxZll2xTgxvmd03roLb4v3
    t7aE8u9edkC5kEkpKtMvbxZymtMC2ZuPevqcnS4GHS1RCu5+7DPny1EvTfcTl6A/DoXraG
    5VwdTLEgRWrChkpzy+4jxgBk2C7zOtGn9MS4tWpc8Au6G8ecD0UnNKfpV2vqHcuEbJEdT+
    h+/h6WU48c1imScqooRsbO1ragYQWzEiUsO4lkA3rnFtCJJoYr04tGl36qUbqs80z3IaN0
    bT2JTsDW8BAEgxDS4yWWcNMjNrZWp98X7QPAMxuaWfTJrtyVwktc1GNtcbBGqOS+anJ9kn
    4owqmXTHh2c3FZe70jVHhPbh6NcLPpUGz0b7mLMmMhNVdNXYHriCRMSBLVs2OpcNss2vue
    E6fmKevw2GTBuUL4vhvRdybzrrK0eH4GiHExgCBbdV38gwihKlbFcdJgqhM5EFZLm/ynUn
    lXsD0JRLQQCt4b+Fz1/H4FBQ4ltNG9SiiGt0i+Zy3gBIfhoqiM9XfadsU0rw
X-ME-Proxy: <xmx:jBMXa2yOBogZMn63Y_9KEyetbKpeo86QDwCg8RFOub3hSQfi4yrxGg>
    <xmx:jBMXa6AvGqvBqC-vuVnZzKFLfjJwO5RfJ27b6D2btqAX-5IMEyvqDQ>
    <xmx:jBMXa7aC0XLL-dyHjdb_OG6heuuAiRB6FTTr5XNZwSWCpDrAsELo3A>
    <xmx:jBMXa6is_XysWTMRCTp8M5oV3K2wS8td6qXCgwTxdi0YUluvgdqjQw>
    <xmx:jBMXa1591GnHRBbLoS5idOKbIhrhdXwTpmVukUxaKe_iGvfzlyPgOSDd>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id F12742F8005A; Mon,  7 Dec 2026 15:14:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: As3XXBsMaui7
Date: Mon, 07 Dec 2026 21:13:42 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Takashi Iwai" <tiwai@suse.de>
Cc: "Jaroslav Kysela" <perex@perex.cz>, linux-sound@vger.kernel.org
Message-Id: <1145d89e-7378-4640-a002-42241e19d796@app.fastmail.com>
In-Reply-To: <875wx5qf4s.wl-tiwai@suse.de>
References: <99dc8fc1-8912-4d6e-9e74-0b9276055da9@app.fastmail.com>
 <875wx5qf4s.wl-tiwai@suse.de>
Subject: Re: ALSA: pcm: should post_reset call .ack?
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Takashi,

On Mon, Dec 7, 2026, at 16:33, Takashi Iwai wrote:
> On Mon, 07 Dec 2026 15:14:43 +0100,
> Imre Kaloz wrote:
>> 
>> Hi Takashi and Jaroslav,
>> 
>> While working on an indirect-PCM driver (the RAD1 v3 patch,
>> https://lore.kernel.org/r/20261207120642.13104-1-kaloz@kernel.org)
>> I noticed that snd_pcm_post_reset() sets appl_ptr = hw_ptr directly,
>> whereas every other writer of appl_ptr goes through
>> pcm_lib_apply_appl_ptr() and so calls ops->ack.
>> 
>> For a driver that keeps its own copy of appl_ptr this leaves a hole.
>> The driver resyncs from its RESET ioctl, the core drops the stream
>> lock, and then post_reset moves appl_ptr. A SYNC_PTR or a period
>> interrupt in between runs .ack against the old appl_ptr, so frames the
>> reset was meant to drop can play once, or frames written afterwards are
>> skipped. SNDRV_PCM_INFO_SYNC_APPLPTR drivers get there easily,
>> since alsa-lib then uses SYNC_PTR for every update.
>> 
>> The change I have in mind is one call: invoke ops->ack at the end of
>> snd_pcm_post_reset(), under the stream lock it already takes. I looked
>> through the in-tree .ack users and found none that mind being called
>> with appl_ptr == hw_ptr. The indirect helpers do return -EPIPE for a
>> backwards appl_ptr, so the return value would have to be ignored there.
>> snd_pcm_post_prepare() has the same shape.
>> 
>> I also saw Joonho Lee's virtio series adding an ops->reset hook that
>> runs under the stream lock, which closes the same window from the
>> driver side. If that is the direction you prefer, I will drop this.
>> Otherwise I can send the patch.
>
> Through a quick glance, calling ack should work.
>
> OTOH, I wonder whether you can handle the special case in ops->ioctl()
> with SNDRV_PCM_IOCTL1_RESET, instead?  Then the driver can follow the
> reset procedure.

Thanks for taking a look.

That's roughly what RAD1 v3 does at the moment: snd_rad1_pcm_ioctl()
calls snd_pcm_lib_ioctl() and then resyncs its indirect state to
hw_ptr on SNDRV_PCM_IOCTL1_RESET. If I read the core right, there is
still a small window, though. The ioctl runs from do_reset, and the
stream lock is dropped before post_reset moves appl_ptr. A .pointer
call in between, from RAD1's poll timer or a period interrupt in other
drivers, goes through snd_pcm_indirect_playback_pointer(), which calls
.ack against the old appl_ptr, so frames the reset meant to drop could
be queued again.

Calling .ack from snd_pcm_post_reset() would close that for every
driver with an .ack. If that sounds OK to you, I'm happy to send it as
a patch, but please tell me if I'm missing something.


Thanks,
Imre
