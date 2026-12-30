Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619740;
	b=Tq7uP/DcOCy+BflA9gwsn9NUM0A10nE4h/IMvnSGIQQZqqr0kP8YWVatDXmsIYMmT3+s
	 ZuWzE97+NCNagpJsgspFYtonTdPClfxLAHRivCNorR+55xRStWKEo6lbVancE2tzjYw3y
	 eLeJCDe/sfWFF44Kl4mNndtXYWrbswRyekB9Rz03vOw0AQ4gicRFu4JEeatOoABBnYCJ0
	 EEDnqCiXVgJwU9NI72jUOEYhJrYBAseEwj/qA/F+Ew73kdcySRrpSUZVFBsNx+FQb16px
	 0nOMy6Z1M6GmKWYiz/LrvCyi12ClJiQGLff+iUifDZgHBEG5x7djh/KjiRn326W2Rfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PWB+sbdx2arZYRDWNAo2p3UUGWLys/Ariql4wTP+sfU=;
	b=EkJtpaRS4heNKJIqzqYEvz89MAx65LSZtex3J3YvD2X8RhMD6T7EWY4fA7dKMYmAHa3y
	 ye5wIjdNNKQxN662sblwVxm5g4wzw9VJLqq3PB0/nX55iwT50YNuQrwReyVPEmZiOW37j
	 bwFv384GNCTIdijU9Bgf0rMfCD9Wv4j7M/Nqo7UVy8985OtF5PM+e0SqKBE+rOWvaSRQy
	 ARYm+zj5gySXjJxRg3VueoF2wgtzgipPzMQBAXWDEz7XncwX8uYyC/wLYzl03Ti8jIazu
	 V+So60+/cYl1O5qZTKTYcNvLT9oeKnA4FvqMw82kavmcYzveDHtaee+ULejYdS9KahQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/XPVMft";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A112606A335;
	Wed, 30 Dec 2026 08:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/XPVMft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6EF01F000D9;
	Wed, 30 Dec 2026 08:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619739;
	bh=PWB+sbdx2arZYRDWNAo2p3UUGWLys/Ariql4wTP+sfU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f/XPVMft6JSQz8KN0x1SENQhd9qFLEctqisOgCIr8wp/iHcUmxVKWEvXXhcMhYEIa
	 SxKCXpGG6sY6uG1saCJJaJMIjJafi4EL2hAK4hRSU09veg9f76qp2XUZx3PjnuCOvk
	 Q82tI77hOt/xbb/dcnYybfCWINRDa3lDELTtAJnvzj34BpusSQJxtxztP5yqQdR3pS
	 fjzhARx7TtMWCw69v3LCq5XepNG/XIjejlcowIvBHc3qFSc0m5oKJ8URhD7gSDYQU2
	 I+4hXUgeMOCAMDEAbgslvD5zfFNoOx8GXeAsvbL5BSO+Z70LxQS0HIJ+DG6WI1g0fu
	 mqgkrq2UA7uRg==
Message-ID: <sashiko-outbox-292492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] ASoC: qcom: q6asm: allow 96 kHz capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <179861872721.9388.5149747350842272482@163.com>
References: <179861872626.9388.4041115127084787641@163.com>
 <179861872721.9388.5149747350842272482@163.com>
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
Date: Wed, 30 Dec 2026 08:35:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: qcom: q6asm: capture rate_max left at 48 kHz and 96 kHz
  cap overwritten
--

commit 2bf86c5b84ef7bddd7e1513878c29155ef8625e1
Author: River Zhou <riverzhou2000@163.com>

ASoC: qcom: q6asm: allow 96 kHz capture

This commit raises the advertised capture sample rates in
q6asm_dai_hardware_capture and Q6ASM_FEDAI_DRIVER so capture can run at
up to 96 kHz.

> diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6as=
m-dai.c
> index 57cbce2bb0cb7..fd87bf44e6f8d 100644
> --- a/sound/soc/qcom/qdsp6/q6asm-dai.c
> +++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
> @@ -92,9 +92,9 @@ static const struct snd_pcm_hardware q6asm_dai_hardware=
_capture =3D {
>  				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
>  	.formats =3D              (SNDRV_PCM_FMTBIT_S16_LE |
>  				SNDRV_PCM_FMTBIT_S24_3LE),
> -	.rates =3D                SNDRV_PCM_RATE_8000_48000,
> +	.rates =3D                SNDRV_PCM_RATE_8000_192000,
>  	.rate_min =3D             8000,
> -	.rate_max =3D             48000,
> +	.rate_max =3D             96000,
>  	.channels_min =3D         1,
>  	.channels_max =3D         4,
>  	.buffer_bytes_max =3D     CAPTURE_MAX_NUM_PERIODS *
> @@ -152,7 +152,11 @@ static const struct snd_pcm_hardware q6asm_dai_hardw=
are_playback =3D {
>  			.stream_name =3D "MultiMedia"#num" Capture",	\
>  			.rates =3D (SNDRV_PCM_RATE_8000_48000 |		\
>  				  SNDRV_PCM_RATE_12000 |		\
> -				  SNDRV_PCM_RATE_24000),		\
> +				  SNDRV_PCM_RATE_24000 |		\
> +				  SNDRV_PCM_RATE_88200 |		\
> +				  SNDRV_PCM_RATE_96000 |		\
> +				  SNDRV_PCM_RATE_176400 |		\
> +				  SNDRV_PCM_RATE_192000),		\
>  			.formats =3D (SNDRV_PCM_FMTBIT_S16_LE |		\
>  				    SNDRV_PCM_FMTBIT_S24_3LE),		\
>  			.channels_min =3D 1,				\

[Severity: High]
Does Q6ASM_FEDAI_DRIVER() still cap capture at 48 kHz because its
.capture.rate_max was left at 48000?

When a capture stream opens, dpcm_fe_dai_startup() ->
dpcm_runtime_setup_fe() calls soc_pcm_hw_update_rate():

sound/soc/soc-pcm.c:soc_pcm_hw_update_rate() {
	...
	hw->rates =3D snd_pcm_rate_mask_intersect(hw->rates, p->rates);

	/* setup hw->rate_min/max via hw->rates first */
	snd_pcm_hw_limit_rates(hw);

	/* update hw->rate_min/max by snd_soc_pcm_stream */
	hw->rate_min =3D max(hw->rate_min, p->rate_min);
	hw->rate_max =3D min_not_zero(hw->rate_max, p->rate_max);
	...
}

Because p->rate_max is still 48000, hw->rate_max is clamped back down to
48000 and snd_pcm_hw_constraints_complete() rejects 88.2 kHz and 96 kHz
capture on every Q6ASM capture stream.

In addition, snd_pcm_hw_limit_rates() overwrites hw->rate_max from the
highest bit set in hw->rates (192000), discarding the 96000 cap in
q6asm_dai_hardware_capture.

Raising .capture.rate_max to 96000, using SNDRV_PCM_RATE_8000_96000 in
q6asm_dai_hardware_capture, and omitting SNDRV_PCM_RATE_176400 and
SNDRV_PCM_RATE_192000 from .capture.rates would enable 96 kHz capture
while keeping the 96 kHz ceiling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179861872626.9388.4=
041115127084787641@163.com?part=3D1
