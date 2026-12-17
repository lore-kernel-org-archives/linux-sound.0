Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491094;
	b=i5WYsjwOhDJIbVWhVPu6++OasFfFIonkFofsPPqjvLAwxB7wR6rR3XVCngQsIB+e3yDT
	 Zpt7uulkpq7g0CzbrQoL3U+6jG0D8gOtHEIxwxNBJwZy7MoKiC5IHl1qDK+CCTuM4DJjf
	 zR1+B0nafbKvoQu0rImks7nD06MgVs2IADpQLTCrHAwNvQ14FsNNJ3ODSGfzwx8IYoSXL
	 NdgHrdLGuXxnxs8kknTFyjlm3ePztc7bBv78DGiDvhhsJn24rufpEe1JyHPM7YSOVPPF+
	 unCi0q0Oq2jTYDM7cYAR/iPVDL0yesNH3SRsMExw8VefbcnX95VykuBjaSefk+mpOvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491094;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ene1jK3lQAdH49MNrx1ThPVe+Qu9A7YWM7FH/QnFNkI=;
	b=eQHdngb3Q+F62b/VBaKOx0Hw6ug8aJk/Rx8JrhCNDrmbmB3OClWPNH5QOJG0jrf3/Ia8
	 Hd8RhjeCUi6YBrcWgef3m0RZISKGvMcXAXuSugut7UMz1ijk8ZERPq3z4m+eFNQK5SAGO
	 zQdVWJhrnt0V3boOodhbdlDnFhTXXY1Y3lx8/NzZDNeYpnzxeqeELKcs6PAonym8cz+nb
	 /3E9NQJuMvWaJY5xZo9xwKLyCZvMfFHVh7paHlPupSX5VVZ/1Tt84LbV3LAv1tATLJuhU
	 2O4BdXaNr4VX2uXfH3SPUVRNkwvw5KWKoEtvpKPq1dmJCG2etVe8JgtKq15NRiWKbxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmNJenwX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7D7606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 07:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmNJenwX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1D7E1F00936;
	Thu, 17 Dec 2026 07:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491094;
	bh=ene1jK3lQAdH49MNrx1ThPVe+Qu9A7YWM7FH/QnFNkI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nmNJenwXnNJm1ZPBuUznq8zfwiXeuyTYGJT62UVNBKRLwaTUv5zDGWyQWI0PJ2Fm1
	 mYvDolbqhCZSkn7DBHKkUktXRwKvptTILMNJkqv7RoEnVKxOzGOJIET8wQze5XYQci
	 /H48op3m+cwuB0Ew43ffjmi6nAsO7LrRGrbGkgV6seNcRVnxTL1ffIKLk2+ZKvXiI0
	 msOMBHywksSQ+XB4asfzQdAWKP17Tem3JYwYMFYdxRoUvo8iNhq0vGaB3SOLja0XEM
	 qevk1T1F/HWZVGoOj9skvwVcuiSrM3o256tJQShRt1xI3EatAfe+GEKyixcO/l6FDW
	 h+7C6DVb1ZdgQ==
Message-ID: <sashiko-outbox-274654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ASoC: qcom: q6afe-dai: start the DisplayPort AFE
 port on trigger
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217064538.73952-3-vladislav.poplavskiy2004@gmail.com>
References: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
 <20261217064538.73952-3-vladislav.poplavskiy2004@gmail.com>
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
Date: Thu, 17 Dec 2026 07:04:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: qcom: q6hdmi_hw_free() skips stopping DP port when
  dp_state_unknown
- [Medium] ASoC: qcom: q6afe_dai_prepare() misses dp_state_unknown
  handling on DP stop
- [Medium] ASoC: q6afe-dai: missing lock between q6hdmi_trigger() and
  prepare/hw_free
--

commit b812c6539d9265419016c6be04f2dd10f4a8e43b
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

ASoC: qcom: q6afe-dai: start the DisplayPort AFE port on trigger

This commit defers starting the DISPLAY_PORT_RX AFE port from prepare to
trigger so the DP codec can enable its audio clock first, and stops the
port in hw_free before codec shutdown.  It also tracks timed-out commands
with dp_state_unknown so a subsequent start retries a stop first.

Link: https://lore.kernel.org/r/42emyzl5p3kpvq7e3b7npaaghl62r4skrpdflszk7v3=
jagexal@6jdg6h27eofw

> diff --git a/sound/soc/qcom/qdsp6/q6afe-dai.c b/sound/soc/qcom/qdsp6/q6af=
e-dai.c
> index ddcae0c382fe3..432b97c959144 100644
> --- a/sound/soc/qcom/qdsp6/q6afe-dai.c
> +++ b/sound/soc/qcom/qdsp6/q6afe-dai.c

[ ... ]

> @@ -404,6 +420,11 @@ static int q6afe_dai_prepare(struct snd_pcm_substrea=
m *substream,
>  	case DISPLAY_PORT_RX:
>  		q6afe_hdmi_port_prepare(dai_data->port[dai->id],
>  					&dai_data->port_config[dai->id].hdmi);
> +		/* The DP codec enables its audio clock later in .prepare(). */
> +		if (dai->id =3D=3D DISPLAY_PORT_RX) {
> +			dai_data->is_port_started[dai->id] =3D false;
> +			return 0;
> +		}
>  		break;

[Severity: Medium]
Does q6afe_dai_prepare() miss updating dp_state_unknown when stopping
DISPLAY_PORT_RX fails?

Because q6hdmi_trigger() ignores SNDRV_PCM_TRIGGER_STOP, is_port_started
stays true after an XRUN or stop without hw_free.  When snd_pcm_prepare()
runs to recover, q6afe_dai_prepare() calls q6afe_port_stop() and returns
on failure without clearing is_port_started or setting dp_state_unknown.

If that stop timed out while completing on the DSP, later prepare retries
keep resending AFE_PORT_CMD_DEVICE_STOP to an already-stopped port and
failing with -EINVAL from afe_apr_send_pkt().

Also, if dp_state_unknown is already true while is_port_started is false,
q6afe_dai_prepare() does not stop the potentially running port before the
codec's prepare callback reconfigures the DP audio engine.

[ ... ]

> +static int q6hdmi_trigger(struct snd_pcm_substream *substream, int cmd,
> +			  struct snd_soc_dai *dai)
> +{
> +	struct q6afe_dai_data *dai_data =3D dev_get_drvdata(dai->dev);
> +	int rc;
> +
> +	if (dai->id !=3D DISPLAY_PORT_RX || dai_data->is_port_started[dai->id])
> +		return 0;
> +
> +	switch (cmd) {
> +	case SNDRV_PCM_TRIGGER_START:
> +	case SNDRV_PCM_TRIGGER_RESUME:
> +	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
> +		/*
> +		 * A timed-out command may have completed on the DSP.
> +		 * Try STOP first, but let START determine the result.
> +		 */
> +		if (dai_data->dp_state_unknown)
> +			q6afe_port_stop(dai_data->port[dai->id]);
> +
> +		rc =3D q6afe_dai_port_start(dai);
> +		dai_data->dp_state_unknown =3D rc < 0;
>  		return rc;
>  	}
> -	dai_data->is_port_started[dai->id] =3D true;
> +
> +	return 0;
> +}

[Severity: Medium]
Can q6hdmi_trigger() race with q6afe_dai_prepare() and q6hdmi_hw_free() on
is_port_started, dp_state_unknown, and port->port_cfg?

dpcm_be_dai_trigger() holds only be_substream->self_group.mutex, while
dpcm_fe_dai_prepare() holds only card->pcm_mutex.  When a compressed FE
and a PCM FE share DISPLAY_PORT_RX, they can race after the compressed FE
stops and writes again:

CPU0                              CPU1
dpcm_fe_dai_prepare()
  lock(&card->pcm_mutex)
  q6afe_dai_prepare()
    q6afe_port_stop()  [sleeps]
                                  soc_compr_trigger_fe(START)
                                    lock(&card->mutex)
                                    dpcm_be_dai_trigger(START)
                                      lock(&be->self_group.mutex)
                                      q6hdmi_trigger(START)
                                        is_port_started =3D=3D true -> retu=
rn 0
    is_port_started =3D false       <-- port stopped while FE1 is running

This leaves the DisplayPort AFE port stopped while the FE is running, or
races q6afe_port_start() against q6afe_hdmi_port_prepare().  Since
Qualcomm DPCM links are nonatomic and q6hdmi_trigger() already sleeps on
APR commands, a mutex in struct q6afe_dai_data can serialize them.

> +/* Stop the port before codec shutdown turns off the DP audio clock. */
> +static int q6hdmi_hw_free(struct snd_pcm_substream *substream,
> +			  struct snd_soc_dai *dai)
> +{
> +	struct q6afe_dai_data *dai_data =3D dev_get_drvdata(dai->dev);
> +
> +	if (dai->id !=3D DISPLAY_PORT_RX || !dai_data->is_port_started[dai->id])
> +		return 0;
> +
> +	dai_data->dp_state_unknown =3D q6afe_port_stop(dai_data->port[dai->id])=
 < 0;
> +	dai_data->is_port_started[dai->id] =3D false;
> =20
>  	return 0;
>  }

[Severity: Medium]
Should q6hdmi_hw_free() also stop the port when dp_state_unknown is true?

If q6afe_dai_port_start() times out in q6hdmi_trigger() while completing
late on the DSP, is_port_started stays false and dp_state_unknown becomes
true.  On teardown via dpcm_run_update_startup() -> dpcm_be_dai_hw_free(),
both q6hdmi_hw_free() and q6afe_dai_shutdown() return early.

msm_dp_audio_shutdown() then disables DP audio and allows the DP display
clocks to shut down while the DSP AFE port may still be running.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217064538.7395=
2-1-vladislav.poplavskiy2004@gmail.com?part=3D2
