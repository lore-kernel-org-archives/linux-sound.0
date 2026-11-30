Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026591;
	b=egm03plzaOKRA9j3QbM09x/R/Dq3Mt6uTWkB4/3hBqpvBdIrXoD1k6S4CG81Q2pCPDFN
	 3fZ5uifrOygq/u8D18x31Kg7kGIdbkoWDwKvJNhyM6N+iYUFP9rQEQC8QtyCtB3EqpKlz
	 FPsYhWZQkOelvFe+Gi+bNlMc175PVS+X3sZ31fezscmAfTqbpHdjygCN3gbrwAhSOmqsx
	 bRL/dvj/UmIH6OuNsOoNLC0qXT7YdTYl/FWZKTLZm4dWQ+WJdN06Uo+wTM8nzyqkIWqy0
	 lK2uCyEEAsi/ii0Ef2hjze/iV+DaWgCaikUjpU9jPzvlsP+ml9+KHYXJRvV8ZQOVJVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026591;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Dj5bSDzvNin9qI2379TVVIkuohPiroFKrnXdXvjOY34=;
	b=PRU4QqNmUCIUGNPkKNDaXsNfUa58izLNeTB9FNN5gjIkL/7MH5a/fpeExP2w+LoJLed7
	 Du5WnHkmD5ZXJH1JywjlXcqdwNiWCkgYA6S5zm0sX/N0IhTliE+suNnTKhmCUEW3WqQks
	 w/Uy4ilcyQb1VTdoWvGTnj0OOKUNbd8zVE3+bx3x0FDm6gnHRz/dh14tJu4KgBHaimNgL
	 LRWpunYJe/ZKXozV/8kMdP9m0lzfj9vElfQpm2WyEbT71ZQ3aWplUwDC2eeHUOOvC0ahQ
	 b9C7iOfaVgF0+pe7NVvAuzRxPtQOWIoCTEFfL1asSL1/2VhaM4bQNyb5IUNj1hSdBbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gscsZT7x;
	arc=none smtp.remote-ip=91.218.175.103
Received: from mta0.migadu.com (out-103.mta0.migadu.com [91.218.175.103])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A56D606A333
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A56D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gscsZT7x
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nuLEaWj5TLoFqQxee+vHAcm4jA1aYA8JgvZU1+0EbyE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796026589; v=1; x=1796631389;
 b=gscsZT7xAbnY6IZZmb7I8qf+TT4a1x9iH3ZR9qcJl0V8ocNfqIEBtEE1arOfqeeyZay2bnVY
 bfoTHfuPX/QvIlR3tdnBw/LDjMS68k11/1jIfxXd06SnLggvh6mGzKmkzPsXR57Da1aIuYkvFKd
 74Z7vGLq9+tak+yGEvqKmz4o=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a584202fdbd4e8f1;
	Mon, 30 Nov 2026 08:16:29 +0000
X-Mizu-Trace-ID: a584202fdbd4e8f1
X-Migadu-Flow: FLOW_OUT
Message-ID: <213256a2-fc43-454d-9f8d-aad65fbe4235@linux.dev>
Date: Mon, 30 Nov 2026 16:16:21 +0800
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ALSA: pcm: derive the audio timestamp for the DEFAULT
 type
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, sashiko-reviews@lists.linux.dev
References: <20261130074144.120573-1-hao.ge@linux.dev>
 <sashiko-outbox-240629@kernel.org>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <sashiko-outbox-240629@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 2026/11/30 15:56, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ALSA: pcm: Fixes trailer cites 4eeaaeaea1ce instead of
>   3179f6200188
> --
> 
> commit 22b28b123f8965cc05b0606befd025969a4f6aef
> Author: Hao Ge <hao.ge@linux.dev>
> 
>> ALSA: pcm: derive the audio timestamp for the DEFAULT type
>>
>> snd_pcm_update_hw_ptr0() calls ->get_time_info() only when
>> audio_tstamp_config.type_requested is not DEFAULT, while
>> update_audio_tstamp() derives the timestamp from the buffer position
>> only when audio_tstamp_report.actual_type is DEFAULT. The two
>> conditions do not line up for a stream that requests the DEFAULT
>> type. The callback is never called for such a stream, so actual_type
>> stays at SNDRV_PCM_AUDIO_TSTAMP_TYPE_COMPAT, the zero value a
>> kzalloc'ed runtime starts with, and update_audio_tstamp() reads the
>> local audio_tstamp that was never written. This path never reaches a
>> driver, so it cannot be fixed driver-side.
>>
>>   BUG: KMSAN: uninit-value in update_audio_tstamp+0x728/0x880 [snd_pcm]
>>    update_audio_tstamp+0x728/0x880 [snd_pcm]
>>    snd_pcm_update_hw_ptr0+0x189c/0x1c50 [snd_pcm]
>>    snd_pcm_delay+0x258/0x890 [snd_pcm]
>>    snd_pcm_common_ioctl+0x2ef/0xbc0 [snd_pcm]
>>    snd_pcm_ioctl+0x72/0xd0 [snd_pcm]
>>    __se_sys_ioctl+0x1be/0x340
>>    do_syscall_64+0x138/0x4b0
>>    entry_SYSCALL_64_after_hwframe+0x76/0x7e
>>   Local variable audio_tstamp created at:
>>    snd_pcm_update_hw_ptr0+0x9f/0x1c50 [snd_pcm]
>>
>> The reports come from a PipeWire stream querying
>> SNDRV_PCM_IOCTL_DELAY and SNDRV_PCM_IOCTL_STATUS64, and from the
>> period elapsed interrupt.
>>
>> Also take the requested type into account in
>> update_audio_tstamp(), and derive the timestamp from the buffer
>> position when the caller asked for DEFAULT, which is what the type
>> means.
>>
>> Fixes: 4eeaaeaea1ce ("ALSA: core: add hooks for audio timestamps")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> 
> [Severity: Low]
> Should the Fixes tag reference 3179f6200188 ("ALSA: core: add
> .get_time_info") instead of 4eeaaeaea1ce ("ALSA: core: add hooks for
> audio timestamps")?
> 
> Commit 4eeaaeaea1ce ("ALSA: core: add hooks for audio timestamps") only
> added the legacy .wall_clock hook.  Commit 3179f6200188 ("ALSA: core: add
> .get_time_info") introduced update_audio_tstamp(), the type_requested !=
> SNDRV_PCM_AUDIO_TSTAMP_TYPE_DEFAULT guard around ->get_time_info(), and
> the mismatched actual_type == SNDRV_PCM_AUDIO_TSTAMP_TYPE_DEFAULT check.
> 

Thanks. I'll wait for the review comments from Takashi and Jaroslav,
and fold them together with the Fixes tag correction into v2.

Thanks
Best Regards
Hao
