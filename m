Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798386139;
	b=eN34SK2A4zjEtxlh+wcLMG8ymsXXXh1jiy0/B2H6MzlFUr5wAnvKDCPtY3gDRUpGUze5
	 uDNgxcF3KSpBFgo7doN4GE13wKTvD7NCOOkqfjuWEfPIBAN3HochrOHSMWPbYr8lBHIU9
	 bziX7FOpJMMs5TsLcskdDhbnUWBURzM+ONx/e4RL39MF3CgHBIQxYkqreCzmSd/3Huqw/
	 uDWt9jolMC5CbI8aVSAg1UGv15u9e4qMdLZaxk7nKM6cC8ZhxlzD2oQwTnlF8C6IyWYQ7
	 90aHkWsfgL/cYsDAGDW1y3Jsv88GDPZYE3xgGetgTux8xCVyE3rGxppKyMJLSm+9CNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798386139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q/6GxuffiJWj0IyROJjV0nkAgCIYFRLwcnX5t0bTUP0=;
	b=RaanrIodWWn0bRRnTKwGn3HKjfIvNl4IQuNJt+ciSKve631jSjta85wbNoySmH0ylzuw
	 4r9lp74wGqvHFYOMj/mkfHNcmggT0RCCK0vFa1h06zE/oV8MaoUs0W4y/wGZXezGDQcal
	 TY6GSnTDeMw9diWySf3jCY7LSdrlRv0XZgn9UmcgJUQlxY3FuI+08k6tRSH8qsZ8VulKj
	 D3FCqOe7Iu0YG98A4g5cUGZ0iQAoTNpeqViK/vxjfoMU7nrMiKJrMoUR9GnvlydQyuQ6g
	 rsU5OZI9+g2+bMooHW2HJ40sGx3hxwboPFac4DKJnYNsEyMLoao2OWGdCBPOVw4aVbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TM2B9b9V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56ED5606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 15:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TM2B9b9V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2E241F000D9;
	Sun, 27 Dec 2026 15:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798386138;
	bh=q/6GxuffiJWj0IyROJjV0nkAgCIYFRLwcnX5t0bTUP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TM2B9b9VjuEg+e98OcUlQko49KeKVA/vi/ZxbQ4iN4sLou67RCwmhPMNflndLL1UE
	 YR45qBSTtwcosw3njcvg/K/abvmCm0WPupFegVyTuUtkA09UHUBRxWwXMX5WAoHTUs
	 L5XFkQVd0Lf0FmgTG77vPRNNV3Dbz3gH1Wgphl3lRxPXUGB7B1RhgtLjf3/6iRXuIl
	 aFNezyE63pYEFM1cv48hDP/dejTMQCVSwbzF3qt+ekMIX5FZ+uccO12afhRSs95oc9
	 ywkzW45B3nffLeEkHKI1XSQKuBMwEh0iKOmMGXx5dS1ajBdWoD8lhsHzw4hchRNCn3
	 BHOwSXl2O8mCw==
Message-ID: <sashiko-outbox-289655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: SOF: pcm: set up the DSP widgets before the codec
 is powered up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227152524.3678075-1-stefan.ghetu@nxp.com>
References: <20261227152524.3678075-1-stefan.ghetu@nxp.com>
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
Date: Sun, 27 Dec 2026 15:42:18 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Critical] ASoC: SOF: UAF and NULL deref racing sof_pcm_be_prepare()
  with hw_params
- [High] ASoC: SOF: sof_pcm_be_prepare() prematurely prepares unrelated
  sibling FEs
- [High] ASoC: SOF: sof_pcm_be_prepare() sets up widgets before BE CPU
  DAI prepare
- [Medium] ASoC: SOF: sof_pcm_be_prepare() prepares stopped FEs during
  DAPM updates
- [Medium] ASoC: SOF: sof_pcm_be_prepare() breaks multi-BE prepare order
  and rollback
- [Medium] ASoC: SOF: prepare retry after setup failure skips
  sof_pcm_be_prepare()
- [Medium] ASoC: SOF: unlocked data race between sof_pcm_be_prepare()
  and STOP trigger
- [Medium] ASoC: SOF: divide-by-zero via TOCTOU after failed
  sof_pcm_hw_params()
--

commit 08ffd111f8ab7a3c8fea6b6c30bee8c094ae0b61
Author: Stefan Ghetu <stefan.ghetu@nxp.com>

ASoC: SOF: pcm: set up the DSP widgets before the codec is powered up

This commit adds sof_pcm_be_prepare() and calls it from sof_pcm_prepare() f=
or
no_pcm back ends so that connected front-end DSP widgets are set up before
DAPM powers up the codec during BE prepare.

> diff --git a/sound/soc/sof/pcm.c b/sound/soc/sof/pcm.c
> index b4305dc43d61e..e7b6ced56a873 100644
> --- a/sound/soc/sof/pcm.c
> +++ b/sound/soc/sof/pcm.c
> @@ -313,6 +313,35 @@ static int sof_pcm_hw_free(struct snd_soc_component =
*component,

[ ... ]

> +static int sof_pcm_be_prepare(struct snd_soc_component *component,
> +			      struct snd_soc_pcm_runtime *be, int dir)
> +{
> +	struct snd_soc_dpcm *dpcm;
> +	struct snd_sof_pcm *spcm;
> +	int ret;
> +
> +	for_each_dpcm_fe(be, dir, dpcm) {
> +		/* skip the FEs without hw_params, they are not being prepared */
> +		spcm =3D snd_sof_find_spcm_dai(component, dpcm->fe);
> +		if (!spcm || dpcm->fe->compr || !spcm->stream[dir].list)
> +			continue;

[Severity: Medium]
Can a prepare retry after a failed widget setup skip sof_pcm_be_prepare()?

If sof_widget_list_setup() fails during the first prepare, sof_pcm_prepare()
clears spcm->stream[dir].list to NULL while the substream remains in
SNDRV_PCM_STATE_SETUP.  When userspace retries snd_pcm_prepare() without
re-running hw_params, sof_pcm_be_prepare() skips the FE and DAPM powers up
the codec before the FE's sof_pcm_prepare() rebuilds the widget list and
configures the DSP DAI.

[Severity: Medium]
Can a failed sof_pcm_hw_params() on a sibling FE leave
spcm->stream[dir].list non-NULL with zeroed spcm->params[dir]?

If FE2's first sof_pcm_hw_params() fails after
sof_pcm_setup_connected_widgets() (for example in
snd_sof_create_page_table()), it returns without clearing
spcm->stream[dir].list and before copying spcm->params[dir].  Because
sof_pcm_hw_params() failed before soc_component_mark_push(), rollback in
__soc_pcm_hw_params() skips sof_pcm_hw_free() and dpcm_fe_dai_hw_params()
drops card->pcm_mutex before snd_pcm_hw_params() runs its error hw_free().

CPU0 (FE2 hw_params)                CPU1 (FE1 prepare)
snd_pcm_hw_params()
  dpcm_fe_dai_hw_params()
    lock(card->pcm_mutex)
    sof_pcm_hw_params()
      sof_pcm_setup_connected_widgets()  /* sets stream[dir].list */
      ... returns error before copying spcm->params[dir]
    /* rollback skips sof_pcm_hw_free() */
    unlock(card->pcm_mutex)
                                    dpcm_fe_dai_prepare()
                                      lock(card->pcm_mutex)
                                      sof_pcm_be_prepare()
                                        sof_pcm_prepare(FE2)
                                          hda_dsp_stream_setup_bdl()
                                            <-- divide-by-zero (0 / 0)
  substream->ops->hw_free()

On Intel HDA, hda_dsp_pcm_hw_params() passes zero bufsize and period_bytes
to hda_dsp_stream_setup_bdl(), triggering a kernel divide-by-zero oops.

> +
> +		ret =3D sof_pcm_prepare(component, snd_soc_dpcm_get_substream(dpcm->fe=
, dir));
> +		if (ret < 0)
> +			return ret;
> +	}

[Severity: Critical]
Can calling sof_pcm_prepare() on a sibling FE race with a concurrent
hw_params() freeing that FE's DMA buffer?

snd_pcm_hw_params() reallocates managed DMA buffers in
snd_pcm_lib_malloc_pages() under the FE's runtime->buffer_mutex before
acquiring card->pcm_mutex in dpcm_fe_dai_hw_params().  When a second
SNDRV_PCM_IOCTL_HW_PARAMS on FE2 requests a larger buffer,
snd_pcm_lib_free_pages() frees runtime->dma_buffer_p without card->pcm_mutex
while FE1's sof_pcm_be_prepare() runs sof_pcm_hw_params(FE2) without FE2's
runtime->buffer_mutex.

CPU0 (FE2 hw_params, S2 > S1)       CPU1 (FE1 prepare)
snd_pcm_hw_params()
  lock(fe2->runtime->buffer_mutex)
  snd_pcm_lib_malloc_pages()
    snd_pcm_lib_free_pages()
      do_free_pages(..., dmab)
      kfree(dmab)
                                    dpcm_fe_dai_prepare()
                                      lock(card->pcm_mutex)
                                      sof_pcm_be_prepare()
                                        sof_pcm_prepare(FE2)
                                          sof_pcm_hw_params(FE2)
                                            snd_sof_create_page_table()
                                              <-- use-after-free / NULL
      snd_pcm_set_runtime_buffer(NULL)
  dpcm_fe_dai_hw_params()
    lock(card->pcm_mutex)

Both snd_sof_pcm_platform_hw_params() (such as hda_dsp_pcm_hw_params() and
acp_pcm_hw_params()) and snd_sof_create_page_table() dereference
runtime->dma_buffer_p without a NULL check, causing a slab use-after-free,
a NULL pointer dereference, or programming freed pages into hardware DMA
descriptors.

[Severity: High]
Should this loop only prepare the FE currently being prepared rather than
every sibling FE sharing the BE?

snd_soc_dpcm_can_be_prepared() allows BE prepare while a sibling FE1 is in
SND_SOC_DPCM_STATE_HW_PARAMS, STOP, or SUSPEND, where
spcm->stream[dir].list is still non-NULL.  Preparing FE2 (or a compressed FE
via soc_compr_set_params_fe()) then prematurely runs full sof_pcm_prepare()
on FE1, allocating DSP widgets, pipelines, core refcounts, and host DMA
outside FE1's lifecycle.

If a later FE in the loop fails, earlier sibling FEs are not rolled back.
Also, if a prematurely prepared FE1 still in SETUP state later issues
another hw_params(), sof_pcm_hw_params() clears spcm->prepared[dir] without
calling sof_widget_list_free(), leaving setup_done[dir] true and its DSP
widgets stuck with stale parameters until hw_free().

[Severity: Medium]
Will dynamic DAPM routing updates cause sof_pcm_be_prepare() to prepare
stopped or suspended FEs?

When a mixer or mux kcontrol connects a new BE at runtime,
dpcm_run_update_startup() calls dpcm_be_dai_prepare() before checking for
SND_SOC_DPCM_STATE_STOP and returning early.  Because a stopped, XRUN, or
suspended FE keeps spcm->stream[dir].list non-NULL, sof_pcm_be_prepare()
re-prepares it during the kcontrol write.

On IPC4 this consumes spcm->pending_stop[dir] and re-programs DSP widgets
and DMA while ALSA still treats the stream as stopped.  If a later step in
__soc_pcm_prepare() fails, dpcm_run_update_startup() only unwinds the BE
(where sof_pcm_hw_free() is a no-op), leaving the FE prepared with
pending_stop[dir] cleared so a later snd_pcm_prepare() returns 0 early
without resetting PCM/DMA.

[Severity: Medium]
Is there a data race between sof_pcm_be_prepare() and a concurrent STOP
trigger on a sibling FE?

For SND_SOC_DPCM_TRIGGER_PRE streams, dpcm_fe_dai_do_trigger(FE2, STOP) runs
under FE2's stream lock without card->pcm_mutex, updating
spcm->pending_stop[dir] (IPC4) or spcm->prepared[dir] (IPC3) and then
storing fe2->dpcm[dir].state =3D SND_SOC_DPCM_STATE_STOP with a plain store.
FE1's dpcm_fe_dai_prepare() holds card->pcm_mutex without taking FE2's
stream lock and reads fe2->dpcm[dir].state in snd_soc_dpcm_check_state()
with an unlocked plain load.

CPU0 (FE2 STOP trigger)             CPU1 (FE1 prepare)
lock(fe2 stream lock)
sof_pcm_trigger(FE2, STOP)
  spcm->pending_stop[dir] =3D true
fe2->dpcm[dir].state =3D STOP
unlock(fe2 stream lock)
                                    lock(card->pcm_mutex)
                                    snd_soc_dpcm_check_state()
                                      reads fe2->dpcm[dir].state =3D=3D STOP
                                    sof_pcm_be_prepare()
                                      sof_pcm_prepare(FE2)
                                        reads spcm->pending_stop[dir]
                                          <-- stale false, returns 0

On weakly-ordered CPUs such as ARM64, CPU1 can observe
SND_SOC_DPCM_STATE_STOP while reading stale spcm->pending_stop[dir] (or
spcm->prepared[dir] on IPC3), returning 0 early without resetting and
re-preparing FE2.

[Severity: Medium]
Does calling full sof_pcm_prepare() from the first BE break prepare ordering
and rollback on multi-BE topologies?

When one FE fans out to multiple BEs (BE1 and BE2), dpcm_be_dai_prepare()
prepares them sequentially.  Preparing BE1 runs sof_widget_list_setup() for
the entire FE widget list and sets spcm->prepared[dir] =3D true before BE2
runs snd_soc_link_prepare() (such as asoc_sdw_prepare()) and
snd_soc_pcm_dai_prepare().

Additionally, if BE1's DAI prepare or BE2's prepare fails,
dpcm_be_dai_prepare() returns without rolling back the FE's host DMA, DSP
widgets, and spcm->prepared[dir] =3D true already set up during BE1's prepa=
re.

> @@ -326,9 +355,8 @@ static int sof_pcm_prepare(struct snd_soc_component *=
component,
>  	int dir =3D substream->stream;
>  	int ret;
> =20
> -	/* nothing to do for BE */
>  	if (rtd->dai_link->no_pcm)
> -		return 0;
> +		return sof_pcm_be_prepare(component, rtd, dir);

[Severity: High]
Does running sof_pcm_be_prepare() in the BE component prepare callback
invert the ordering with BE CPU DAI prepare?

In __soc_pcm_prepare(), snd_soc_pcm_component_prepare() runs before
snd_soc_pcm_dai_prepare().  Calling sof_pcm_be_prepare() here runs
sof_widget_list_setup() and pcm_ops->hw_params() before BE CPU DAI .prepare
callbacks such as hda_dai_prepare(), non_hda_dai_prepare(), and SoundWire
intel_prepare().

On Intel SOF IPC4 suspend/resume or XRUN recovery, sof_ipc4_widget_setup()
sends module init IPCs with stale pre-suspend node_id and dma_config_tlv
before the BE CPU DAI re-allocates link DMA, re-introducing the DMA channel
conflict and firmware crash fixed in commit 0c0e418dbcf0 ("ASoC: SOF:
ipc4-topology: Refresh copier IPC payload before widget setup").  On Intel
SOF IPC3 HDA resume, sof_ipc3_dai_config() sends SOF_IPC_DAI_CONFIG with
DMA_CHAN_INVALID and without SOF_DAI_CONFIG_FLAGS_2_STEP_STOP, followed by
SOF_IPC_STREAM_PCM_PARAMS before hda_dai_prepare() assigns link DMA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227152524.3678=
075-1-stefan.ghetu@nxp.com?part=3D1
