Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931956;
	b=Z0eecVSVOWZrvaWq4dQn/Ea/kJaRqvny0Q7H68l8eFbs6zrMPsXW1IW6TnsL1WdPGdTh
	 dRc3RBdw7HEcpDIwXx30+xrl3NB5wsh+OYLAg5lp0buLrB8KRZyWFlb9W1CZ1yFLH202V
	 QBC2E12hcp1UqNCZ4ZWVga6+dOEFM6zridbm2rDJxihylKnDZ8KuMDiXzHl9Da1VMiYOq
	 mnCGFsIZ/LMQmuIjkpgKvtlxErooaK0VPZjpvItxzNUKlXh+joW6WScgH80wJcpMNZnG0
	 Yix8rrr+D34W2KE5hR1tW7nOIQydMD2KOw1SYLZSVfnYaFNLkZh4CHqkZ9S0HYV3COQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ech5XeW6siClaCwfmrrfkhTDuOlOWm0Lc4nBkscerFU=;
	b=IC1DtREGDp05HE5Sdxb964B0OtIKLmMsa2schrpfq5PuXSHZ4orgv++hgAKF4wxbrs2s
	 YYAjArmAXMRtuwYMybJFd+MxNFUTmQuw+c2zQ/ml34BQTxCuxVn+QcxgfWqLqMMBOOzVH
	 BxDA8ybyotG3u8N7EB3rawaRVC0FUhl4AXgDY1wKLN/F96slFJMCWSyZ/vxKiNAwvDNSn
	 et8Qgo8+LC1NJ/+PyGczG4vFXMY0Z+7LPVf8+r8mE/PuM4yo5COfqhK1wrHx5v9ROps1i
	 I4Z07IO6luVT2TfgXRRces/R77dnNy+8dKjNrVAjSf6WWOFniiiPdqcrkMLFToDiXBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGGUwSLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474C5606A31A
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 09:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGGUwSLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23591F000D9;
	Tue, 22 Dec 2026 09:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931955;
	bh=ech5XeW6siClaCwfmrrfkhTDuOlOWm0Lc4nBkscerFU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aGGUwSLX3XJOMBaWaPDScKkh601AFtZb7sdZnU71O0VUg6hkDZNMswaFMDOZ/vra2
	 JzY4i1EdS5HaLPobxBIU8fLuBUNPw/RPJCgz41eIEhHd/kOWFwfyT8HtLO/ffkRLHb
	 Q07lDBFGXnawCv80LTwdHULeh4UGvpArBAGrl+YkwnaHi9yr8ZLXMWofKP2LCkHkHd
	 VopwoYwHciq6arND/7tgOzUhoi/HwM497xjKd2abT3SRlZu/xDsZZwSbmt/2nBv5sq
	 AGmoZuqYGamzK3upHEKalHentS/W/ufHvxPfAn0ceXSuU7H7SeyQy9XAuMcG4hSEnv
	 ibRFPFhzgO6Dw==
Message-ID: <sashiko-outbox-284074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: fsl_asrc_dma: Unwind partial cyclic DMA setup
Reply-To: sashiko-reviews@lists.linux.dev
To: shengjiu.wang@oss.nxp.com, linux-sound@vger.kernel.org
In-Reply-To: <20261222091136.3683034-1-shengjiu.wang@oss.nxp.com>
References: <20261222091136.3683034-1-shengjiu.wang@oss.nxp.com>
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
Date: Tue, 22 Dec 2026 09:32:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: fsl_asrc_dma: race between sync_stop() and
  release_chans() on dma_chan
- [Medium] ASoC: fsl_asrc_dma: sync_stop() can clobber newer
  dma_cleanup_pending flag
- [Medium] ASoC: fsl_asrc_dma: -EBUSY in trigger() breaks PAUSE_RELEASE
  recovery
--

commit 9d4c436e60f96f2b5cdaff814cf0c96ab713feb3
Author: Shengjiu Wang <shengjiu.wang@nxp.com>

ASoC: fsl_asrc_dma: Unwind partial cyclic DMA setup

This commit checks both cyclic DMA submission results, terminates any
partially queued channels on trigger failure, and adds a sync_stop/prepare
callback with a dma_cleanup_pending guard so retries wait until channel
synchronization completes.

> diff --git a/sound/soc/fsl/fsl_asrc_dma.c b/sound/soc/fsl/fsl_asrc_dma.c
> index 6e53f4c5af28a..d01a6d1956252 100644
> --- a/sound/soc/fsl/fsl_asrc_dma.c
> +++ b/sound/soc/fsl/fsl_asrc_dma.c

[ ... ]

> @@ -104,6 +120,9 @@ static int fsl_asrc_dma_trigger(struct snd_soc_compon=
ent *component,
>  	case SNDRV_PCM_TRIGGER_START:
>  	case SNDRV_PCM_TRIGGER_RESUME:
>  	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
> +		if (READ_ONCE(pair->dma_cleanup_pending))
> +			return -EBUSY;
> +
>  		ret =3D fsl_asrc_dma_prepare_and_submit(substream, component);
>  		if (ret)
>  			return ret;

[Severity: Medium]
Can rejecting SNDRV_PCM_TRIGGER_PAUSE_RELEASE with -EBUSY break ALSA
recovery from SNDRV_PCM_STATE_PAUSED?

If Back-End DMA preparation fails during PAUSE_RELEASE (on eDMA-backed
ASRC SoCs where pause is supported), fsl_asrc_dma_prepare_and_submit()
sets dma_cleanup_pending and ALSA's snd_pcm_undo_pause() leaves the
stream in SNDRV_PCM_STATE_PAUSED with stop_operating false.

From PAUSED, snd_pcm_drop() and snd_pcm_prepare() call
snd_pcm_pause(substream, false) before .prepare or .sync_stop can clear
dma_cleanup_pending.  Rejecting PAUSE_RELEASE leaves the stream PAUSED,
so snd_pcm_do_stop() skips SNDRV_PCM_TRIGGER_STOP and stop_operating.

Skipping STOP leaves fe_pause true and be_pause at 1 in
dpcm_be_dai_trigger(), so the next pause cycle bumps be_pause to 2 and
permanently prevents Back-End STOP triggers.  Skipping stop_operating
also makes snd_pcm_sync_stop() in snd_pcm_drop() a no-op.

[ ... ]

> @@ -123,6 +142,21 @@ static int fsl_asrc_dma_trigger(struct snd_soc_compo=
nent *component,
>  	return 0;
>  }
> =20
> +static int fsl_asrc_dma_sync_stop(struct snd_soc_component *component,
> +				  struct snd_pcm_substream *substream)
> +{
> +	struct fsl_asrc_pair *pair =3D substream->runtime->private_data;
> +
> +	if (pair->dma_chan[IN])
> +		dmaengine_synchronize(pair->dma_chan[IN]);
> +	if (pair->dma_chan[OUT])
> +		dmaengine_synchronize(pair->dma_chan[OUT]);

[Severity: High]
Can fsl_asrc_dma_sync_stop() race with fsl_asrc_dma_release_chans() on
pair->dma_chan[]?

Unlike pcm_dmaengine, fsl_asrc_dma acquires and releases pair->dma_chan[]
in hw_params()/hw_free() under runtime->buffer_mutex and dpcm_mutex.
snd_pcm_drop() calls snd_pcm_sync_stop() with no locks held after moving
the stream to SNDRV_PCM_STATE_SETUP, and snd_soc_pcm_component_sync_stop()
does not take dpcm_mutex.

CPU0 (SNDRV_PCM_IOCTL_DROP)       CPU1 (SNDRV_PCM_IOCTL_HW_FREE)
snd_pcm_drop()
  state =3D SETUP
  stop_operating =3D true
  snd_pcm_sync_stop()
    stop_operating =3D false
    fsl_asrc_dma_sync_stop()
      if (pair->dma_chan[IN])
                                  snd_pcm_hw_free()
                                    fsl_asrc_dma_release_chans()
                                      dma_release_channel(...)
                                      pair->dma_chan[IN] =3D NULL
      dmaengine_synchronize(
        pair->dma_chan[IN])       <-- NULL deref / use-after-free

Because pair->dma_chan[] is read without locking or READ_ONCE(), CPU0 can
reload NULL and oops in dmaengine_synchronize(), or synchronize a channel
whose resources are being freed.  Serializing sync_stop() against
fsl_asrc_dma_release_chans() with a mutex in pair would prevent this.

> +
> +	WRITE_ONCE(pair->dma_cleanup_pending, false);
> +
> +	return 0;
> +}

[Severity: Medium]
Can this unconditional clear of pair->dma_cleanup_pending overwrite a
newer pending flag from a concurrent failed START?

Because snd_pcm_sync_stop() clears stop_operating before calling
fsl_asrc_dma_sync_stop(), another thread on the same PCM fd can run
PREPARE and START while CPU0 is between dmaengine_synchronize() and this
store:

CPU0 (SNDRV_PCM_IOCTL_DROP)       CPU1 (PREPARE / START)
snd_pcm_drop()
  state =3D SETUP
  snd_pcm_sync_stop()
    stop_operating =3D false
    fsl_asrc_dma_sync_stop()
      dmaengine_synchronize(...)
                                  snd_pcm_prepare()
                                  snd_pcm_start()
                                    fsl_asrc_dma_prepare_and_submit()
                                      dmaengine_terminate_async(...)
                                      dma_cleanup_pending =3D true
      dma_cleanup_pending =3D false <-- clobbers newer pending flag

CPU0's dmaengine_synchronize() ran before CPU1's
dmaengine_terminate_async(), so clearing dma_cleanup_pending lets a direct
START retry bypass the -EBUSY guard without synchronization.  A generation
counter or serialized check-and-clear would avoid the lost update.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222091136.3683=
034-1-shengjiu.wang@oss.nxp.com?part=3D1
