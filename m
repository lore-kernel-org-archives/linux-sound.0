Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778937;
	b=suFz3apEexgScyrjj/gaWRZLmLWk+HOEIctJGp78hIDCsNsy6BsRqPA8RQJg2KCCSF75
	 8M95dlReYgoUG+zKgdO8kLg3WJxu+ITU02PhnKdow4FN9UsCyzBeDMTvUvKEpNTMkO35M
	 njQbYdWPTGCNz+byOr/voueBqE/kZ3LhXecdu0d1okYORMfj09GXV3YpBw6mPbb5EhOJi
	 IZrQTgi9dJrxg2xRqaa7mDSa8eWkyLrv4JKuuoqDbLvYctybVWRFQiohA5CdgNKkZ2EhY
	 UCs9vUHdjp4UuZonRpyvizGAKH+KsrVZl6vQx3p/Uk78BwEnvt94l6pbADzhn88WJpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778937;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iWB0b5GzeVC8l2R2IeD9eGAdQdY16LDXykYUDnlCtUg=;
	b=HM8FO08ABCg0hd4MbPCfeNcFI00J71AV/9q6lkZgYb1L6hO0ZQFI+UraSqZ4mfbu1bD3
	 Hy+0ioCqkiudglQvdnMaULvwwa6bk2mpXCryJ8fNl9R1MWJpMmpT1PkMxaD8LRJnKuZ+9
	 eqVtYGjUVAgy1uOjVUEdwBB/czMkzPDliaVGGGoRPisdGv/tl+GPFc4emFLTErwUO1RZL
	 A5m7VK0bkZQWlSeff2VAartcSjgaonDFdFk0RrEff7wKqAywoy4ZJODNGnwWE7wRc7Gq6
	 99/B0ZQyvcDNzThm5GuMN9rTHHKx24uMESChRhIRTQvzslyWoEcMQ1OR1Aw7+YGi1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=kI+H81y1;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B60606A31A;
	Sun, 20 Dec 2026 15:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=kI+H81y1
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id E426580B59;
	Sun, 20 Dec 2026 16:02:13 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ww0HUCcjB8FY; Sun, 20 Dec 2026 16:02:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1797778932; bh=NMqNN6NplNmsVTRhs//Rr1fNbmOKzor1t2SAYvkdk5I=;
	h=Date:To:Cc:References:Subject:From:In-Reply-To;
	b=kI+H81y1UEaO3GVt8tftz7Rzqaa156d5rQUoqlbSW0b1sokyb9BEAzmgqbexr6Nkp
	 HuvKoMZ0e2RBYzjxXSYCzmxXObfKNtJnuvslatpWF0Ff0uHY79Ub6bVW+y38AiN2qx
	 Myy/7IblaE3OGcVz4z+2uI7rdDsMcRMfxwx0vm7reYBR2k4ZnG26hQsPcRnU1gIUMh
	 X8FeYVAoPiy6yVmwgyHYLmQz615mpQBre1suBLWPOl2cMPYMBwujwkZjmNGJTT6OP4
	 eiHmNcXFfBz+o0bMIPZOnJzttL7lksDceYbe5AxWavBIuoGzqO+yg1kN8MY2qd1utz
	 raL46sqjsu1AA==
Message-ID: <f1d31946-e3ea-4099-8294-00135dbbe1c0@disroot.org>
Date: Sun, 20 Dec 2026 16:02:11 +0100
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
To: yaoyuan0329os@gmail.com
Cc: alexander.deucher@amd.com, arun@arunraghavan.net,
 arunr@valvesoftware.com, jagerkin@gmail.com, linux-kernel@vger.kernel.org,
 linux-sound@vger.kernel.org, perex@perex.cz, peter.ujfalusi@linux.intel.com,
 tiwai@suse.com, tiwai@suse.de
References: <awLx3tBrQODt9p3e@sapienza>
Subject: Re: [PATCH] ALSA: hda/core: Log stream DMA errors on interrupt
Content-Language: nl
From: Timo Vandevenne <timovandevenne@disroot.org>
In-Reply-To: <awLx3tBrQODt9p3e@sapienza>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello,

Another Intel data point, with audible crackling, and a
workaround that points at package C-state exit latency.

Hardware:
   Microsoft Surface Laptop Studio, BIOS 32.102.143 (11/07/2025)
   i7-11370H (Tiger Lake); NVIDIA dGPU present but not in use
   (nouveau blacklisted), so no dGPU HDMI audio involved
   HDA: 8086:a0c8 (500 Series / TGL-H), subsystem 8086:7270
   Codecs: Realtek ALC274 + Intel Tigerlake HDMI
   cpuidle: intel_idle, ACPI _CST states only:
     C1_ACPI (1us), C2_ACPI (253us exit), C3_ACPI (1048us exit)

Kernels: the errors are logged on 7.3.7-200.fc44 and 7.3.8-200.fc44
(stock Fedora) as well as 7.3.6 linux-surface; the tests below were
done on 7.3.6 linux-surface.

Symptom:
   snd_hda_intel 0000:00:1f.3: stream 7 dma error: 0x28
logged continuously while the analog output (pcm0p, the only open
PCM) is running, with 250-450 "callbacks suppressed" per 5s, so
roughly 50-90 FIFO errors per second. Unlike the X1 Yoga and X14
reports, the speaker output crackles audibly. Pausing playback (PCM
closed) stops both. PipeWire's pw-top shows no xruns and the ALSA
ring buffer never drops below ~850 frames queued (S32_LE, 48 kHz,
period 1024, buffer 8192), so userspace keeps up; it looks purely
like the controller FIFO starving.

PM QoS tests via /dev/cpu_dma_latency, during playback:
   no request    -> errors + audible crackle
   1000 us         -> still crackles (only C3 blocked)
   200 us           -> clean (C2 and C3 blocked, C1 allowed)
   0                    -> clean

Forcing SOF (snd_intel_dspcfg.dsp_driver=3, sof-audio-pci-intel-tgl,
sof-hda-generic.tplg, FW 2.2.0) does not help: the "dma error" lines
go away but the crackling remains, and it again goes away with a
200 us cpu_dma_latency request.

So on this machine the host DMA fetch evidently cannot tolerate the
250 us or longer exit latency of the deeper package C-states. As a 
workaround
I'm running a small daemon that holds a 200 us cpu_dma_latency
request whenever any PCM is RUNNING, which fixes it with no idle
power cost. I wonder whether the driver should hold a PM QoS
constraint of its own while a stream is running on affected
controllers, rather than each user discovering this. I'm happy to
test patches on this hardware.

Thanks and best regards,
Timo Vandevenne

--
Disclosure: I ran all the tests above myself, an AI assistant
(Claude) helped me analyse the logs and draft this message.

