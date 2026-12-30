Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647319;
	b=YPbW0q/aUcLfgVcvORekAAHL9SqMVRTU3bRQJgKBENtE0dhuRtzI+UcOwsPwXmGEHrxr
	 9WbWNAjpclleYayyn14CRs04iUkNJ9qLcfbxP2B8TcfBhVbQ1uJx6wQyuScZLeaMLFUeX
	 bMrQGgsPKqV4JCLgIr/3uXKDwVr5BsBZ+b3ZstlGyOq4ph2AtiZb7HAZ+dC6ZEhFIbOVO
	 /CZvADUyL9a5AoUCoHcUEP7lbgG0PQB3mdYznFfEBX0y7gZe2a9EYgT6LcOU18P8nwzzO
	 NCXWTyZPs2xLP27ukld8WTAjaOGnk1FwGgR8ZaYiQtV+uwnVug2ry6A83AJ36iYT4XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=riRqEBA6+AW1YJ+qdx9sHSRCEfuqOzMnWQO6kzZ1yCE=;
	b=HKP2NfJ/oqvAmBVaAscKfto6cio5WcaGd3CopBfyxjfwPyTltBIXWzfmGlQL3xM2Ec9i
	 AgB/xuRJcvJKp5zPQ3IO9c3UgGwmka0bU0E1OjMeW8BC8YozDEykQwYNEm29FP5YxMSRd
	 wPbhsW5xFp0+S45ipKiKeMMweEgx9noHfYK3rLwTFU9uSM5VjjCnVPBNfyapWU2mNouMy
	 JUSk84iiM1xtpuz3Kyn6P8hVLVtpgnhJ3ADQ1Ppo5G9bHa16IFiHioVW04q0UfNpyegWm
	 nOaagwE7qelZBimFogc4eFQ+hr5t31aittZtIzlFKwkdgY1Tv4Cc08uWmWTOkGU9FBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ufo3SKOE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE39E606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 16:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ufo3SKOE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687C91F000D9;
	Wed, 30 Dec 2026 16:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647319;
	bh=riRqEBA6+AW1YJ+qdx9sHSRCEfuqOzMnWQO6kzZ1yCE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ufo3SKOENihO6Fk111tiH6UGs0APN3Aie40c0M4OU5Z4EWEwaDQtQZA7MbFQL33Pz
	 zXuI/Mp3W7xaWBf5TYqEScuMfAn4u+UcrO5VoKCiJKFOLS7+tiwuY0x4t+pMk8pVeU
	 FGw7T4fPYNgTRjjX2qwVgIgBNgEE5DkZKCboJJmHFdg/2phoZbXO/zrA7VoUk4KkxQ
	 WT2uFeCVZA3LF4mL6OZtdmjArXqEPHzzD6UnjWbh0uQzW005teIEjfbVIVpguzQNLa
	 /x93cMfA2AlSo7EicmdcfNWviu2lh4e6JD8i+WHvm/dafrF8eU69Cwo0aRh8GTnDzU
	 PCsORx4b97nAA==
Message-ID: <sashiko-outbox-293050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: fsl_sai: start linked streams on the same frame
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michele Dionisio" <michele.dionisio@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261230160122.2992183-1-michele.dionisio@gmail.com>
References: <20261230160122.2992183-1-michele.dionisio@gmail.com>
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
Date: Wed, 30 Dec 2026 16:15:19 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: fsl_sai: linked RESUME stalls in fsl_sai_trigger() on
  mixed states
- [Medium] ASoC: fsl_sai: snd_pcm_drain() stalls on linked prepared
  streams
- [Medium] ASoC: fsl_sai: unlocked opposite->group read races in
  fsl_sai_trigger()
- [Medium] ASoC: fsl_sai: pre-enabled TCSR.TE on i.MX8MP breaks linked
  same-frame start
--

commit ca83c68981a9f99479e8ac982dad2a81dbe8fb2a
Author: Michele Dionisio <michele.dionisio@gmail.com>

ASoC: fsl_sai: start linked streams on the same frame

This commit tracks open playback and capture substreams in struct fsl_sai
so that when synchronous linked streams are triggered together, the first
trigger only enables FIFO DMA requests and the second trigger enables both
directions in reference-manual order.

> diff --git a/sound/soc/fsl/fsl_sai.c b/sound/soc/fsl/fsl_sai.c
> index ae4e860a06543..f4a9f0f0c38d7 100644
> --- a/sound/soc/fsl/fsl_sai.c
> +++ b/sound/soc/fsl/fsl_sai.c
> @@ -900,6 +900,43 @@ static void fsl_sai_config_disable(struct fsl_sai *s=
ai, int dir)

[ ... ]

> +/**
> + * fsl_sai_is_started_together - Check if both streams are going to start
> + * @sai: SAI context
> + * @substream: substream being triggered
> + *
> + * When playback and capture are linked (snd_pcm_link()), ALSA checks th=
at
> + * all the streams of the group can do the action and then triggers them=
 one
> + * after the other, so the first one can wait for the second one. The st=
ate
> + * check leaves out the actions that trigger only one stream of the grou=
p,
> + * such as the drain of a playback that never started.
> + *
> + * Return: true if the opposite stream of this SAI is triggered as well.
> + */
> +static bool fsl_sai_is_started_together(struct fsl_sai *sai,
> +					struct snd_pcm_substream *substream)
> +{
> +	bool tx =3D substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK;
> +	struct snd_pcm_substream *opposite =3D READ_ONCE(sai->substream[!tx]);
> +
> +	/* nobody provides the clocks to the other one in asynchronous mode */
> +	if (sai->synchronous[TX] =3D=3D sai->synchronous[RX])
> +		return false;
> +
> +	return opposite && opposite->group =3D=3D substream->group &&
> +	       opposite->runtime &&
> +	       opposite->runtime->state =3D=3D substream->runtime->state;
> +}

[Severity: Medium]
Can the read of opposite->group race with snd_pcm_link() or
snd_pcm_unlink()?

When opposite is not linked to substream, fsl_sai_trigger() holds only
substream's group locks, not opposite's locks or snd_pcm_link_rwsem.
Concurrently linking or unlinking opposite with a third PCM writes
opposite->group in snd_pcm_group_assign():

CPU0                              CPU1
fsl_sai_trigger(substream)
  /* holds substream's locks */
                                  snd_pcm_link(opposite, other)
                                    /* holds opposite's locks */
                                    snd_pcm_group_assign(opposite, ...)
                                      opposite->group =3D new_group
  fsl_sai_is_started_together()
    opposite->group               <-- data race

Walking substream->group->substreams with snd_pcm_group_for_each_entry()
checks group membership under the already-held lock without reading an
unowned opposite->group.

[ ... ]

> @@ -932,8 +969,33 @@ static int fsl_sai_trigger(struct snd_pcm_substream =
*substream, int cmd,
>  		regmap_update_bits(sai->regmap, FSL_SAI_xCSR(tx, ofs),
>  				   FSL_SAI_CSR_FRDE, FSL_SAI_CSR_FRDE);
> =20
> -		regmap_update_bits(sai->regmap, FSL_SAI_xCSR(tx, ofs),
> -				   FSL_SAI_CSR_TERE, FSL_SAI_CSR_TERE);
> +		if (fsl_sai_is_started_together(sai, substream)) {
> +			/* The direction that provides the clocks to both */
> +			int clk_dir =3D sai->synchronous[TX] ? RX : TX;
> +
> +			/*
> +			 * Enable both directions at the second trigger, so the
> +			 * order does not depend on how the streams are linked:
> +			 * the first stream only prepares its FIFO and DMA. The
> +			 * direction that provides the clocks is the last one,
> +			 * as RM recommends: the other one waits for it and both
> +			 * start on the same frame.
> +			 */
> +			regmap_read(sai->regmap, FSL_SAI_xCSR(!tx, ofs), &xcsr);
> +			if (!(xcsr & FSL_SAI_CSR_FRDE))
> +				break;

[Severity: Medium]
Does SNDRV_PCM_TRIGGER_RESUME stall when linked streams were suspended
from different states?

After system suspend, both linked streams have runtime->state set to
SNDRV_PCM_STATE_SUSPENDED, so fsl_sai_is_started_together() returns true
without checking cmd or runtime->suspended_state.  On eDMA platforms that
advertise SNDRV_PCM_INFO_RESUME, snd_pcm_do_resume() does not trigger a
linked stream whose suspended_state was PREPARED, PAUSED, XRUN, or
capture DRAINING:

sound/core/pcm_native.c:snd_pcm_do_resume() {
    ...
	if (runtime->suspended_state !=3D SNDRV_PCM_STATE_RUNNING &&
	    (runtime->suspended_state !=3D SNDRV_PCM_STATE_DRAINING ||
	     substream->stream !=3D SNDRV_PCM_STREAM_PLAYBACK))
		return 0;
	return substream->ops->trigger(substream, SNDRV_PCM_TRIGGER_RESUME);
}

In that case fsl_sai_trigger() sets FRDE for playback and breaks out
waiting for a capture trigger that never arrives, leaving playback
resumed with TERE and interrupts disabled.

[Severity: Medium]
Will snd_pcm_drain() stall when linked playback and capture are both in
SNDRV_PCM_STATE_PREPARED?

When playback has buffered frames, snd_pcm_do_drain_init() triggers
SNDRV_PCM_TRIGGER_START only on playback while leaving the prepared
capture stream alone.  Because both streams have the same state,
fsl_sai_is_started_together() returns true and fsl_sai_trigger() breaks
out without enabling TERE or interrupts, so drain fails with -EIO after a
timeout (or blocks indefinitely when no_period_wakeup is enabled).

Separately, the kernel-doc comment on fsl_sai_is_started_together() says
the state check leaves out draining a playback that never started, which
contradicts both this behavior and the commit message.

> +
> +			fsl_sai_config_enable(sai, clk_dir =3D=3D TX ? RX : TX);
> +			fsl_sai_config_enable(sai, clk_dir);

[Severity: Medium]
What happens on i.MX8MP when fsl_sai_runtime_resume() has already set
TCSR.TE?

On boards with mclk_with_tere and fsl,sai-mclk-direction-output (such as
imx8mp-evk), fsl_sai_runtime_resume() sets FSL_SAI_CSR_TERE in
FSL_SAI_TCSR before any trigger occurs:

sound/soc/fsl/fsl_sai.c:fsl_sai_runtime_resume() {
    ...
	if (sai->soc_data->mclk_with_tere && sai->mclk_direction_output)
		regmap_update_bits(sai->regmap, FSL_SAI_TCSR(ofs),
				   FSL_SAI_CSR_TERE, FSL_SAI_CSR_TERE);
    ...
}

On the first linked start after runtime resume in RX-sync-to-TX mode,
setting FSL_SAI_CSR_FRDE on TX starts TX while RCSR.RE is still clear,
and fsl_sai_config_enable() then enables RX after TX instead of before
it.  Because fsl_sai_config_disable() clears TCSR.TE on stop, the TX/RX
frame alignment differs between the first start after runtime resume and
subsequent starts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230160122.2992=
183-1-michele.dionisio@gmail.com?part=3D1
