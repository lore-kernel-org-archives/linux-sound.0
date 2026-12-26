Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291353;
	b=KnkrTFNEyGkZVM83aYNn6Z2xTnfdS18xerHCLnJGh5ApOSFYHkpu+RLYcsoQw+AFpUZg
	 KW4CZ3XgHfYFRwyRmexaZONsy8RUoz3jwztMWtpG7yMrCBH7pfq7l+li+NORcb1NoF5B3
	 dx7F+LgHVLj99HauQKXCQ2ASTdAbiImclxSAJ+TdMaSVEUsIRtJIasGW91hNmWilIoF6g
	 44EYEcraGIaBtm57Rb1khU4GOyEOlvEViDhVXFW7p/Y17i+VmC+lpJrsFf8wcvR6asR6G
	 kC2jYQqY+wMkEJRtWPJB/Rqs+jukqyn96wOj4jHgCRpa862wMtsHqezwuKJwUV8FnWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gRJU8dRO/K7xvHuI7tKDDb4p91hNPI77vT83H7gvfX0=;
	b=xxwVvBB/uYQ92VlZKuYWssOAT4//tDqPzgo9CboJk/KOrwHSgJa1Toxtl3pw4AZvOyip
	 dpETEc3Fbq9oDQoQ3WGFvkzwInD8kAQqEWfyqobwOA3qV79eKYJvcMpE7OYV+OYSU1dXB
	 FrWYzHgHP+0EYplt6QvDevbn/oV+FJ+BQ8uIBRaFso5eiklnJNP8Ik6Kgbxp0cKPHmWGz
	 wY7srx1W3bJIBQZ8jLM+FA9UhQX4Wea2TGju8xaAbedxZuQRNDvykn9A93jceE5HW1nUR
	 28aMcml9ZVB/Gdodn5WFdMxswnTskvYQXx+a6AUov8lb8GgHcU5sSU+kIp2n92E9Aaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+5nbl4x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8578A606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+5nbl4x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BA4A1F000DA;
	Sat, 26 Dec 2026 13:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798291353;
	bh=gRJU8dRO/K7xvHuI7tKDDb4p91hNPI77vT83H7gvfX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a+5nbl4xd+Q0b+JOGcqEFfjc3ETAnvGCZqFMJyVYH6eDFhfpaNvGHmI9auY1NXrJ/
	 ZNJw9jqFr7VIVeUVnt4loACtu3i9fJmybXSA4PG8C4kHMCL0poEgjrpztE8qtnM2Of
	 B7sD/sxHIyWj42bKQWh255btBttA0NabgowkSyC1MG6Xx6VNswTj2Jnh+DQHyGBBaZ
	 y36EO8BPfYJj0fhyA8VOayUNLso/M+VoevJXRQdarmosr9MWA1PI4eXtd74XHuBXyS
	 ijmf6uy1XVLO3irbznyQEeEaP9vJXHdI02n7RWqxHZOiMKRruhtRtqiFY3XjQSwbkP
	 +ZtcqePg0jU/A==
Message-ID: <sashiko-outbox-288963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ASoC: amd: acp: add DMIC capture switch for Renoir
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFoYWTEsXIgSGFtemEgw5Z6dMO8cms=?= <bahadirhamza2@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261226130734.22061-1-bahadirhamza2@gmail.com>
References: <20261226130734.22061-1-bahadirhamza2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 13:22:32 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ASoC: amd: acp: missing trigger mute sync and broken pause
  reset check
- [Medium] ASoC: amd: acp: deferred PDM gate in acp_dmic_switch_put()
  leaks mmap audio
- [Medium] ASoC: amd: acp: acp_dmic_clear_old_lap() wipes buffer at wrap
  boundary
- [Medium] ASoC: amd: acp: acp_dmic_reset_mute() delays post-unmute
  settling
- [Medium] ASoC: amd: acp: undocumented ACP_WOV_MISC_CTRL bit 5 used on
  all Renoir
- [Medium] ASoC: amd: acp: acp_dmic_reset_mute() clears dmic_last_pos on
  resume
--

commit 247821e867181b80dc287a95a79e3f614e9c2ee2
Author: Bahad=C4=B1r Hamza =C3=96zt=C3=BCrk <bahadirhamza2@gmail.com>

ASoC: amd: acp: add DMIC capture switch for Renoir

This commit adds a "DMIC Capture Switch" mixer control for AMD Renoir
ACP PDM microphones that gates PDM data input via bit 5 of
ACP_WOV_MISC_CTRL and zeroes captured ring-buffer data while muted and
during a 10 ms unmute settling window.

> diff --git a/sound/soc/amd/acp/acp-platform.c b/sound/soc/amd/acp/acp-pla=
tform.c
> index f2c8853775ad3..7928b3701889c 100644
> --- a/sound/soc/amd/acp/acp-platform.c
> +++ b/sound/soc/amd/acp/acp-platform.c

[ ... ]

> +static void acp_dmic_mute_update(struct acp_chip_info *pdata,
> +				 struct snd_pcm_runtime *runtime,
> +				 struct acp_stream *stream, u64 total,
> +				 u32 buffersize)
> +{
> +	bool mute =3D READ_ONCE(pdata->dmic_mute);
> +	u64 from =3D stream->dmic_last_pos;
> +	u64 to =3D total;
> +	u64 settled;
> +
> +	stream->dmic_last_pos =3D total;
> +	acp_dmic_update_gate(pdata, mute);
> +
> +	/* The byte count started again from zero, e.g. after a pause */
> +	if (total < from) {
> +		if (mute || stream->dmic_clearing)
> +			acp_dmic_clear_old_lap(runtime, from);
> +		from =3D 0;
> +		stream->dmic_open_pos =3D U64_MAX;
> +	}

[Severity: Medium]
Can pausing and resuming a capture stream miss the byte-count restart
here when the first post-pause pointer read has total >=3D from?

If a stream is paused after one period completes (from =3D=3D period_bytes),
re-enabling PDM DMA in acp_dmic_dai_trigger() restarts the hardware byte
counter from 0 and the first post-pause period interrupt fires at
total >=3D from.  total < from is then false, so acp_dmic_clear_old_lap()
is skipped, [0, from) is left uncleared, and dmic_open_pos stays stale.
Because snd_pcm_do_pause() sets hw_ptr_jiffies far in the past,
snd_pcm_update_hw_ptr0() advances hw_base by buffer_size and delivers
the uncleared old-lap tail and [0, from) to userspace.

Relatedly, acp_dmic_dai_trigger() does not call acp_dmic_reset_mute() or
sync PDM_MISC_DATA_GATE on START, RESUME, or PAUSE_RELEASE, so toggling
the switch while paused or between prepare and trigger starts DMA with a
stale gate for up to a full period.

[ ... ]

> +static int acp_dmic_switch_put(struct snd_kcontrol *kcontrol,
> +			       struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_soc_component *component =3D snd_kcontrol_chip(kcontrol);
> +	struct acp_chip_info *pdata =3D dev_get_platdata(component->dev);
> +	bool mute =3D !ucontrol->value.integer.value[0];
> +
> +	if (mute =3D=3D READ_ONCE(pdata->dmic_mute))
> +		return 0;
> +
> +	/* Applied by the next prepare or position read */
> +	WRITE_ONCE(pdata->dmic_mute, mute);
> +	return 1;
> +}

[Severity: Medium]
Can deferring the PDM_MISC_DATA_GATE update here leak live post-mute
audio to mmap capture clients?

When a stream is already running, hardware DMA keeps writing live
microphone samples into runtime->dma_area for up to a full watermark
period (up to 8192 bytes, or 128 ms at 8 kHz) until the next
acp_dma_pointer() call closes the gate and clears the buffer.  Because
acp_pcm_hardware_capture advertises SNDRV_PCM_INFO_MMAP and
SNDRV_PCM_INFO_MMAP_VALID, an mmap client can read those samples ahead
of hw_ptr before they are zeroed.  If the switch is toggled off and back
on before the next pointer read, dmic_clearing never becomes true and
normal read() clients receive the muted interval as well.

> diff --git a/sound/soc/amd/acp/amd.h b/sound/soc/amd/acp/amd.h
> index 73a028e672462..5dc8b85a175ae 100644
> --- a/sound/soc/amd/acp/amd.h
> +++ b/sound/soc/amd/acp/amd.h
> @@ -131,6 +131,11 @@
>  #define PDM_DEC_64              0x2
>  #define PDM_CLK_FREQ_MASK       0x07
>  #define PDM_MISC_CTRL_MASK      0x18
> +/*
> + * Not documented: with this bit set the PDM data input is gated and the
> + * decimator outputs a constant value instead of microphone data.
> + */
> +#define PDM_MISC_DATA_GATE      BIT(5)

[Severity: Medium]
Is it safe to write undocumented bit 5 of ACP_WOV_MISC_CTRL across all
Renoir platforms before AMD confirms what it does?

No other AMD ACP driver uses this bit, and its behavior was only
observed on a single 2-channel laptop.  In 1-bit PDM, an all-zero
bitstream decodes to full-scale negative output, which could also be a
lane mux, polarity/clock control, or test mode.  Because acp_pcm_probe()
exposes the control on every Renoir device with is_pdm_dev set, other
Renoir boards could see broken PDM capture or fail to mute microphones
on other lanes.

[ ... ]

> +static inline void acp_dmic_clear_old_lap(struct snd_pcm_runtime *runtim=
e,
> +					  u64 last_pos)
> +{
> +	u32 buffersize =3D frames_to_bytes(runtime, runtime->buffer_size);
> +	u32 pos;
> +
> +	/* On resume the stream may be open without a buffer */
> +	if (!runtime->dma_area || !buffersize)
> +		return;
> +
> +	pos =3D do_div(last_pos, buffersize);
> +	memset(runtime->dma_area + pos, 0, buffersize - pos);
> +}

[Severity: Medium]
Should acp_dmic_clear_old_lap() return early when pos is 0?

When last_pos is an exact multiple of buffersize (which happens on every
wrap boundary since acp_dma_open() constrains periods to an integer),
pos is 0 and memset() zeroes the entire ring buffer instead of 0 bytes.
At a wrap boundary snd_pcm_update_hw_ptr0() has already advanced
hw_ptr_base to offset 0, so restarting DMA at 0 produces no old-lap tail
and the full-buffer memset() wipes already-reported unread audio.  Even
when pos > 0, clearing through buffersize ignores
runtime->control->appl_ptr and can clobber unread audio in that tail.

[ ... ]

> +static inline void acp_dmic_reset_mute(struct acp_chip_info *pdata,
> +				       struct snd_pcm_runtime *runtime)
> +{
> +	struct acp_stream *stream =3D runtime->private_data;
> +	bool mute =3D READ_ONCE(pdata->dmic_mute);
> +
> +	if (mute || pdata->dmic_gated)
> +		stream->dmic_clearing =3D true;
> +
> +	if (stream->dmic_clearing)
> +		acp_dmic_clear_old_lap(runtime, stream->dmic_last_pos);
> +
> +	stream->dmic_open_pos =3D U64_MAX;
> +	stream->dmic_last_pos =3D 0;

[Severity: Medium]
Does zeroing stream->dmic_last_pos here on an unmuted system resume lose
the pre-suspend ring-buffer offset if the user mutes before the stream
resumes?

During PM resume, rn_pcm_resume() -> set_acp_pdm_clk() calls
acp_dmic_reset_mute() while the stream is unmuted, so
acp_dmic_clear_old_lap() is skipped but dmic_last_pos is still reset to
0.  If the user then mutes before the first post-resume
acp_dma_pointer() call, acp_dmic_mute_update() sees from =3D=3D 0, so
total < from is false and the old-lap tail is never cleared.  Because
ALSA keeps hw_ptr at the pre-suspend offset, restarting DMA at 0 wraps
hw_base and delivers that uncleared tail to userspace while muted.

> +	/* The bit may have been lost over suspend, set it in any case */
> +	if (mute)
> +		pdata->dmic_gated =3D false;
> +	acp_dmic_update_gate(pdata, mute);
> +}

[Severity: Medium]
When unmuting while a stream is stopped or suspended, does leaving
dmic_open_pos at U64_MAX delay the 10 ms settle window by a full period?

When mute is false and pdata->dmic_gated was true, acp_dmic_reset_mute()
sets dmic_clearing =3D true and clears PDM_MISC_DATA_GATE immediately, so
the gate is already open at byte 0.  Because dmic_open_pos is U64_MAX,
the first acp_dma_pointer() call records dmic_open_pos =3D total instead
of 0, clearing the entire first period (up to 8192 bytes, or 128 ms at
8 kHz) plus another 10 ms after it.  Setting dmic_open_pos to
mute ? U64_MAX : 0 would align the settle window with byte 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226130734.2206=
1-1-bahadirhamza2@gmail.com?part=3D1
