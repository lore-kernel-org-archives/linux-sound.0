Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322987;
	b=REwGto6wmaczc71sLrXcML06wTUwYW0MocmsXzVh6j3IdWkn+noavQCdlby0vuEzC2q4
	 f8O7x11g1ynAVA11ll+XCfNZm4F5WZn5g+YTILp9XxiH7St9ITdjPR3JD09C7C6t3ebt8
	 ddh9UFLV+22WmwpnB2xXlikMnM/51EJOk/17mea2JrNBBip40FCPbBQBVVLKSNSLTDMcL
	 6EuJhhyM0hGFACVW3R7tslL5i3A/nGGgWcNpVYFtKgEOyHFmnQyXnjRgBLp4rbZgqUOFa
	 vBD3Q8tLCSuyQMdpezPzdwYIlAxbRHcfpvB85u3XUU6vqqO8EHgzZvcM3CIyYrA5Unw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4r3EDBGK9yJ4Uge5TpdvYPn8KWUKbRCYbt1quUZS2r4=;
	b=S7Akl8ZnUov1tuAOS9z6dktRS5TAtNTg9ZzWq09WAsRdIV1yoe5uVyFKuAeBEzIboYNr
	 7gBmoDsdT+/KZUs9LipM/WLeegPrYxH9asLsrrj4PKsLfI9vp/xEwJn+GzIm4ZpwH60iv
	 IFOgIpU+Eec9JMbj0JXpUwOto7GNMx13X30WjOPXHQApna2cTg+hj7+wYo/RQe5Q3YirN
	 61uFhiCEmImPcSVK4kOx2pqE063zGKBxCtGf59COfsVxuEzf+0Xg0cQgMejSG9RyarnF1
	 4qaYsDWYrK1NWsylsmzsAWoYpj1qv5AUKTYC/g146TXyGJC3cVE+98IGq9PLj+Ce+FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOXJ1O7T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9676606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 08:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOXJ1O7T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5962F1F00936;
	Tue, 15 Dec 2026 08:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797322987;
	bh=4r3EDBGK9yJ4Uge5TpdvYPn8KWUKbRCYbt1quUZS2r4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LOXJ1O7TtU6waoM5+c8Mz7l59fn/kqRXiobbA7WtnU0SuqJwpWscYpiWjhvvpZbg1
	 uZ+2CUtzi+oYGmYJtFiwZDv9NwbKK8xV5KUVR89ORd8sJrv3bFb+piAWiDGClaUf+l
	 FIsHB0/8Z9Sz9GNpiv9gM/yPz3XF9gQNP0hiUbCQBWsN1UPznj7Jo5v69BcI5wToNl
	 GTjdry9OjOANlkEW/4/Qil9F572HXUPfjBwuq88jqHnRZNHBotriVs31aiwA1m++NP
	 LMeXysvfoXGSklR4kdT4lO4yOQ2+T5UZ84nTQrzZaulzZ4IRTQXBr1YM+lg6jdp5oQ
	 366sX8xmMl/Dg==
Message-ID: <sashiko-outbox-270193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: hdmi-codec: use the parameters of the backend in
 prepare()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261215-hdmi-codec-rate-v1-1-ab698bee5701@oss.qualcomm.com>
References: <20261215-hdmi-codec-rate-v1-1-ab698bee5701@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 08:23:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: hdmi-codec: stale hw_params in hdmi_codec_prepare()
  after DPCM STOP
--

commit eaf16eebde2972f04a5a607816f3b0b69dc52958
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ASoC: hdmi-codec: use the parameters of the backend in prepare()

This commit saves a copy of the hw_params passed to hdmi_codec_hw_params()
in struct hdmi_codec_priv and uses it in hdmi_codec_prepare() instead of
reading from substream->runtime.

> diff --git a/sound/soc/codecs/hdmi-codec.c b/sound/soc/codecs/hdmi-codec.c
> index d3bbca2317296..d130aab720701 100644
> --- a/sound/soc/codecs/hdmi-codec.c
> +++ b/sound/soc/codecs/hdmi-codec.c

[ ... ]

> @@ -582,6 +583,8 @@ static int hdmi_codec_hw_params(struct snd_pcm_substr=
eam *substream,
>  	};
>  	int ret;
> =20
> +	hcp->hw_params =3D *params;
> +
>  	if (!hcp->hcd.ops->hw_params)
>  		return 0;
> =20
> @@ -616,10 +619,10 @@ static int hdmi_codec_prepare(struct snd_pcm_substr=
eam *substream,
>  {
>  	struct hdmi_codec_priv *hcp =3D snd_soc_dai_get_drvdata(dai);
>  	struct hdmi_codec_daifmt *cf =3D snd_soc_dai_dma_data_get_playback(dai);
> -	struct snd_pcm_runtime *runtime =3D substream->runtime;
> -	unsigned int channels =3D runtime->channels;
> -	unsigned int width =3D snd_pcm_format_width(runtime->format);
> -	unsigned int rate =3D runtime->rate;
> +	struct snd_pcm_hw_params *params =3D &hcp->hw_params;
> +	unsigned int channels =3D params_channels(params);
> +	unsigned int width =3D params_width(params);
> +	unsigned int rate =3D params_rate(params);
>  	struct hdmi_codec_params hp;
>  	int ret;

[Severity: Medium]
Can hcp->hw_params be stale in hdmi_codec_prepare() when DPCM skips
hw_params() on a stopped backend?

After SNDRV_PCM_IOCTL_DROP, snd_pcm_drop() leaves the frontend in
SNDRV_PCM_STATE_SETUP while moving the backend to SND_SOC_DPCM_STATE_STOP.
A subsequent SNDRV_PCM_IOCTL_HW_PARAMS updates be->dpcm[stream].hw_params
in dpcm_be_dai_hw_params(), then skips __soc_pcm_hw_params():

sound/soc/soc-pcm.c:dpcm_be_dai_hw_params() {
    ...
		/* copy the fixed-up hw params for BE dai */
		memcpy(&be->dpcm[stream].hw_params, &hw_params,
		       sizeof(struct snd_pcm_hw_params));

		/* only allow hw_params() if no connected FEs are running */
		if (!snd_soc_dpcm_can_be_params(fe, be, stream))
			continue;

		if ((be->dpcm[stream].state !=3D SND_SOC_DPCM_STATE_OPEN) &&
		    (be->dpcm[stream].state !=3D SND_SOC_DPCM_STATE_HW_PARAMS) &&
		    (be->dpcm[stream].state !=3D SND_SOC_DPCM_STATE_HW_FREE))
			continue;
    ...
}

Because hdmi_codec_hw_params() is skipped, hcp->hw_params retains the old
parameters.  On the next SNDRV_PCM_IOCTL_PREPARE, dpcm_be_dai_prepare()
allows SND_SOC_DPCM_STATE_STOP and calls hdmi_codec_prepare(), configuring
the HDMI transmitter with stale parameters and causing distorted audio.

Using rtd->dpcm[substream->stream].hw_params when available in
hdmi_codec_prepare() would avoid relying on the cached copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hdmi-codec=
-rate-v1-1-ab698bee5701@oss.qualcomm.com?part=3D1
