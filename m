Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263875;
	b=WWNFoXRDL3m3hJR+qmT6SYCxfW4+3/TDC1IJBe1RSfJRAI5cOxQint2NKPOJOpjwjxrJ
	 PTO1TPZbcpV/CnzFjL4Vb1YtmKgmYbuwOP5F3TFRvG1z6OCjMRZRMhAuo060hYsLKBqA0
	 vCtupDrLFcIlRrTQVidV89T6a4z7GUuWguCNsaiL1pmjTYkaiF/3pJGpapnuONoMMpT+y
	 ki9YQqP82Ghzmld1ExabLCkIGUu2eKvekjjB72eCbEFVX8HAx56kbgdVB1jjDr0fTRAcR
	 qiXrGH3qBcJEncrMwCLtUgBnreeAOd98sFNIe4zC7Yna0NbWbVJfdkaV3gjkgmZU/rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sdYeOFyzWoRaTVw8XYydRaJvhrC9+kBpwPYgaS5WPfg=;
	b=c7J1HK7t/e1Rp6bSdSEfMtnuNQFNuOg0nA6CtZdEjWky9TZckNnmZJtxJDM09qPPel1R
	 +xvr3xScjDds07glJcgU2jid9nWfNMUeoEkc51WqjwWMZut5WJyFZu5JmvFbQlkqSRju9
	 e/zsn4tCrRlYtTj7wv/6j/OBD/DCuEyqz/4nLuudmBsCutcGZ4KHy2oKVbHjZk9gqTPPX
	 SqAm3ufxeMge7Ov7boCo9Yj93buYEY27Xa3EtfeJCzbWzbNEXBXg5rGO1U7vQO1E0TD8I
	 kZybKM4Os8HGW8JQPejo9veg7B57lgUXHvMwc0rfupf587FqMhdLKvcq+VLmXV3DPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XdhDzzE/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3A8606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 05:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdhDzzE/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4EFD1F000D9;
	Sat, 26 Dec 2026 05:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798263874;
	bh=sdYeOFyzWoRaTVw8XYydRaJvhrC9+kBpwPYgaS5WPfg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XdhDzzE/6QvZNt89aZh+dY9vKXJPVRddbECRDfY5HOUA6z/t/kYmmP+J5R9CAPW+j
	 EWXOHD5kBWIeC4LGmbdK5/t6gMjX0yBrXAr5OsQqiIgmGKabPhGLwnNDzmw4gVzKXF
	 KKNuoCALTpUfdhZTLo94AOV3Fkf69fHBEoqvYWfBvjEJC2fCXx6OpBwp1xzkpMkPUt
	 LbWotJWHjkBzMZ2fMMrqvx9vCPQnuinrZLVQoJUCTc9+qHATaBacGdRlP7mdnvUccZ
	 t9prmJiQo33UdoDvW/9cKT29Nbjifsclf+DI8P9BPvVUsqisTMRtm7X4afxR3lRV8c
	 lyL3Hk7lJen2g==
Message-ID: <sashiko-outbox-288681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: dwc-i2s: restore stream config on prepare and
 trigger resume
Reply-To: sashiko-reviews@lists.linux.dev
To: jasonfastner@protonmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <179826298169.7097.14256682018475045622@homeserver>
References: <179826298169.7097.14256682018475045622@homeserver>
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
Date: Sat, 26 Dec 2026 05:44:34 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ASoC: dwc-i2s: prepare/resume re-applies shared params across
  streams
- [High] ASoC: dwc-i2s: trigger resume clobbers AMD ACP CAP_CHANNEL1
  RER1
- [Medium] ASoC: dwc-i2s: S3 resume skips restore for PREPARED and
  PAUSED streams
- [Medium] ASoC: dwc-i2s: unlocked dev->active and CCR race in
  prepare/trigger
- [Medium] ASoC: dwc-i2s: unlocked data race between hw_params() and
  trigger()
- [Low] ASoC: dwc-i2s: commit message misstates dai->stream active
  suspend behavior
- [Low] ASoC: dwc-i2s: missing Fixes trailer for commit 0032e9dbc5d8
--

commit 38c93e3d16f01343be4ff355c7016c5cc197cbab
Author: jasonfastner@protonmail.com <jasonfastner@protonmail.com>

> ASoC: dwc-i2s: restore stream config on prepare and trigger resume
>
> On platforms such as AMD Stoney Ridge (acp_audio_dma + designware_i2s +
> cz-da7219-max98357a), S3 suspend/resume triggers acp_pcm_resume() ->
> acp_init(), which soft-resets the ACP block and reverts DesignWare I2S
> registers (such as TCR0 from 16-bit WLEN=3D2 back to its 32-bit reset
> default WLEN=3D5, and CCR).
>
> In dw_i2s_resume(), dw_i2s_config() is gated on
> snd_soc_dai_stream_active(dai, stream). Because snd_soc_suspend() already
> issued SNDRV_PCM_TRIGGER_SUSPEND prior to suspending components,
> dai->stream[stream].active has been decremented to 0, so dw_i2s_resume()
> skips restoring TCR/TFCR/TER and never restores CCR.

[Severity: Low]
Is this explanation of dai->stream[stream].active accurate?

snd_soc_dai_active_update() updates dai->stream[stream].active only on PCM
open and close via snd_soc_runtime_action(), not on SNDRV_PCM_TRIGGER_SUSPE=
ND
(which decrements the driver-private dev->active).

For an open stream across S3, snd_soc_dai_stream_active() remains non-zero;
the hardware stays unconfigured because dw_i2s_resume() never writes CCR and
runs on deferred_resume_work without ordering against acp_pcm_resume().

> When userspace (e.g. PipeWire) recovers an open PCM stream after resume
> via SNDRV_PCM_TRIGGER_RESUME or snd_pcm_prepare() without re-invoking
> hw_params(), the hardware keeps 32-bit word length on an S16_LE stream
> (with BCLK locked to 64 * LRCLK), consuming two 16-bit samples per channel
> per frame (2x playback speed / +1 octave pitch and continuous XRUNs).
>
> Measured on a Lenovo 14e Chromebook (Google Liara rev6, AMD Stoney Ridge,
> Coreboot UEFI) with an S16_LE/2ch/48000 Hz PipeWire stream held open over
> S3: after resume hw_ptr advanced at ~96,077 frames/s with XRUNs every
> ~21.3 ms, while hw_params still reported 48000 Hz. Restarting PipeWire
> (re-running hw_params) restored 48,001.4 frames/s with 0 XRUNs without a
> reboot.
>
> Re-apply CCR (when idle) and dw_i2s_config() in both dw_i2s_prepare()
> and SNDRV_PCM_TRIGGER_RESUME so the configured stream parameters are
> always programmed back into hardware before starting transfers.
>
> Tested on the Lenovo 14e Chromebook above: with this patch, playback
> resumes at normal speed after S3 with no XRUNs.
>
> Signed-off-by: Jason-Marshall Fastner <jasonfastner@protonmail.com>

[Severity: Low]
This fixes incomplete S3 register restoration in dw_i2s_resume().  Should
this include:

  Fixes: 0032e9dbc5d8 ("ASoC: dwc: reconfigure dwc in 'resume' from 'suspen=
d'")

> diff --git a/sound/soc/dwc/dwc-i2s.c b/sound/soc/dwc/dwc-i2s.c
> index 8e4f0ed92d098..7aad48a68510d 100644
> --- a/sound/soc/dwc/dwc-i2s.c
> +++ b/sound/soc/dwc/dwc-i2s.c
> @@ -352,6 +352,10 @@ static int dw_i2s_prepare(struct snd_pcm_substream *=
substream,
>  {
>  	struct dw_i2s_dev *dev =3D snd_soc_dai_get_drvdata(dai);
> =20
> +	if (!dev->active)
> +		i2s_write_reg(dev->i2s_base, CCR, dev->ccr);
> +	dw_i2s_config(dev, substream->stream);

[Severity: High]
Can re-applying dev->ccr and calling dw_i2s_config() here (and in
SNDRV_PCM_TRIGGER_RESUME below) clobber a stream's hardware settings when
playback and capture share one dw_i2s_dev?

struct dw_i2s_dev stores a single dev->ccr, dev->xfer_resolution, and
dev->config.chan_nr across both directions, and the DAI does not enforce
symmetric_channels or symmetric_sample_bits.

If playback configures S16_LE 2ch and capture then configures S32_LE 4ch, t=
he
next dw_i2s_prepare() or resume on playback reprograms TCR/TER with capture=
's
word length and channel count, causing pitch/speed distortion, XRUNs, or
out-of-range channel writes.

A failed dw_i2s_hw_params() on a sibling stream (such as an odd channel cou=
nt
or clock error) also mutates these shared fields before returning an error,
so the next prepare or resume programs the rejected parameters into hardwar=
e.

Storing stream configuration per direction in struct dw_i2s_dev and
validating into local variables in dw_i2s_hw_params() before committing them
would avoid this regression.

[Severity: Medium]
Can the unlocked check of dev->active allow CCR to be written while the clo=
ck
generator is already running on the opposite stream?

soc_pcm_prepare() holds card->pcm_mutex while soc_pcm_trigger() holds only
the triggered substream's self_group.lock spinlock, and struct dw_i2s_dev h=
as
no spinlock protecting dev->active:

CPU0                              CPU1
dw_i2s_prepare(capture)           dw_i2s_trigger(playback, START)
  if (!dev->active) /* 0 */
                                    dev->active++;
                                    i2s_start()
                                      i2s_write_reg(..., CER, 1)
  i2s_write_reg(..., CCR, ...)  <-- writes CCR while CER=3D1

Concurrent SNDRV_PCM_TRIGGER_RESUME calls on playback and capture have the
same race on dev->active and CCR.  Protecting dev->active, CCR, and
start/stop transitions with a per-device spinlock_t would close this.

[ ... ]

> @@ -367,8 +371,12 @@ static int dw_i2s_trigger(struct snd_pcm_substream *=
substream,
>  	int ret =3D 0;
> =20
>  	switch (cmd) {
> -	case SNDRV_PCM_TRIGGER_START:
>  	case SNDRV_PCM_TRIGGER_RESUME:
> +		if (!dev->active)
> +			i2s_write_reg(dev->i2s_base, CCR, dev->ccr);
> +		dw_i2s_config(dev, substream->stream);
> +		fallthrough;
> +	case SNDRV_PCM_TRIGGER_START:
>  	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
>  		dev->active++;
>  		i2s_start(dev, substream);

[Severity: High]
Does calling dw_i2s_config() on SNDRV_PCM_TRIGGER_RESUME break headset
microphone capture on AMD Carrizo and Stoney Ridge platforms?

Under SND_SOC_TRIGGER_ORDER_DEFAULT, acp_dma_trigger() runs before
dw_i2s_trigger().  For headset capture links using CAP_CHANNEL1 (such as
amd-da7219-cap and amd-rt5682-cap on designware-i2s.2), acp_dma_trigger()
disables RER0 and enables RER1.

dw_i2s_config() then calls i2s_disable_channels(), which clears RER(0..3)
including RER1, and for 2-channel capture re-enables only RER(0).  This
regression leaves CAP_CHANNEL1 disabled and switches capture onto RER0
instead.

[Severity: Medium]
Does restoring CCR and calling dw_i2s_config() only in dw_i2s_prepare() and
SNDRV_PCM_TRIGGER_RESUME miss streams suspended in PREPARED or PAUSED state?

In sound/core/pcm_native.c, snd_pcm_do_resume() skips
SNDRV_PCM_TRIGGER_RESUME when suspended_state is neither RUNNING nor playba=
ck
DRAINING, restoring the stream directly to PREPARED or PAUSED.

Userspace then invokes SNDRV_PCM_TRIGGER_START or
SNDRV_PCM_TRIGGER_PAUSE_RELEASE without calling snd_pcm_prepare(), starting
transfers with reset-default I2S registers.

[Severity: Medium]
Can reading dev->ccr, dev->xfer_resolution, and dev->config.chan_nr inside
dw_i2s_trigger(SNDRV_PCM_TRIGGER_RESUME) race with a concurrent
dw_i2s_hw_params() on the opposite stream?

dw_i2s_hw_params() runs under card->pcm_mutex while dw_i2s_trigger() runs in
atomic context holding only the triggered substream's spinlock:

CPU0                            CPU1
dw_i2s_hw_params(capture)       dw_i2s_trigger(playback, RESUME)
  dev->ccr =3D ...
  dev->xfer_resolution =3D ...
                                  i2s_write_reg(..., CCR, dev->ccr)
                                  dw_i2s_config(...)  <-- data race
  config->chan_nr =3D ...

Without a shared spinlock, trigger resume can read a torn combination of CC=
R,
xfer_resolution, and chan_nr (including unvalidated values before
dw_i2s_hw_params() rejects them) and program an inconsistent configuration
into hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179826298169.7097.1=
4256682018475045622@homeserver?part=3D1
