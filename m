Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621900;
	b=eilM827CcH0gs0wvMSf0tN/VNVJJKyESk/SMLFkQPlOvqP2rDgV8PqXb1O1OamPunmdF
	 RAcyJKE30CcPizgrfpyffkxbwWzeZBr5+o28gTrPcBQSrB08Qm2dy+fSOzfha3n6DQOLe
	 dwmwwNh0Q3NGvncuK/BFoLjwhXdRIz7WGnXtCSkARwb3rfHvLn6pk0XLgkAwxrZDQHYjp
	 bzDWXJb8nmiW6DtISRzB+8Hw22+KCT5+LAlWAYi3GXpqJQsFpDfrZQlRuRHC3yPP/De5J
	 oY4vgk8qHSUqKVuI4GQnN2gNtnq/LKYRyEXARhKuVXQz7bjDKugJf8IqvdruYH5G5wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iIfQEyP5YPaT3ppGbN3jiFbg18b/qB+FrvZh6Yrsy0U=;
	b=EZSIkMfAzmEiLr749BOkjLDEHxNowSSOo3poV2UbeqQepHV14OivY+UX3Ekxbhx5+IlS
	 fzyIWuY4kHLsEMkyVc9rf7a1m5zv1mfsyf8X6es3gHyeJUqbQkYPjfDvhJ7nfosXKm/+z
	 jrpglX247IUES+DazXRdm9JM4ihVhbVvbX58lLcZd3bQU9sN+ilgfKNC94MJYbaprz1cw
	 LULC8rcSkz3/4K7qAhtki9w0pFuUm3+2HyQ+PlbtyuninjU1/crDlUZWp17tHEzn/HxAq
	 AFEr8bEpDU23eMKAv0wtmXg87WNOUarTTk9uzIvRTIkclu/bPKf3iypQVQNbT4xiQcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDahVHeN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313D1606A683;
	Wed, 30 Dec 2026 09:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDahVHeN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 994501F000DA;
	Wed, 30 Dec 2026 09:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621899;
	bh=iIfQEyP5YPaT3ppGbN3jiFbg18b/qB+FrvZh6Yrsy0U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oDahVHeNROPVD1RiIvZQ4Zu9v5kJRjF6nwJXV3yBFinu7gPtQ5WU/GVuiABtVDTeC
	 qjpTOPvs220ZxRXZQ2pdKj3tQFwqFSLR431WvArNm+AYKbmFPAzQRDYmrs/iT3AyLn
	 k2gJ9L5AIQfHc9pTnYJOv3WpeJ+RvBvsMbPWQSCDEAL/+A7tVJGBBnS6A9NYtDTN/h
	 TXy7Ty4CUy0i21/S7Ja9e6V5lwFpv1pwCnhfDubNZJ/VMG1luJb/50RdSvSweGYU3J
	 M4cOlA67q5CQL6Vihb9iAb9W+apaQ38XxU9B1f7nBjx6gv/pAJHg07nQeV/WTZW7+3
	 ESJ6I5Tior6pw==
Message-ID: <sashiko-outbox-292557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/1] ASoC: qcom: q6asm: allow 96 kHz capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <179862096610.3992.11918646143100123953@163.com>
References: <179862096512.3992.3158524164715507640@163.com>
 <179862096610.3992.11918646143100123953@163.com>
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
Date: Wed, 30 Dec 2026 09:11:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: qcom: q6asm-dai: capture rates expose 12, 24, 88.2 kHz
  undisclosed
--

commit adda9682edbd05234f41eb633a879d423b6e09db
Author: River Zhou <riverzhou2000@163.com>

ASoC: qcom: q6asm: allow 96 kHz capture

This commit raises the Q6ASM capture PCM hardware and frontend DAI rate
limits from 48 kHz to 96 kHz and updates their capture rate masks.

> diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6as=
m-dai.c
> index 57cbce2bb0cb7..ff98047791924 100644
> --- a/sound/soc/qcom/qdsp6/q6asm-dai.c
> +++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
> @@ -92,9 +92,13 @@ static const struct snd_pcm_hardware q6asm_dai_hardwar=
e_capture =3D {
>  				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
>  	.formats =3D              (SNDRV_PCM_FMTBIT_S16_LE |
>  				SNDRV_PCM_FMTBIT_S24_3LE),
> -	.rates =3D                SNDRV_PCM_RATE_8000_48000,
> +	.rates =3D                (SNDRV_PCM_RATE_8000_48000 |
> +				 SNDRV_PCM_RATE_12000 |
> +				 SNDRV_PCM_RATE_24000 |
> +				 SNDRV_PCM_RATE_88200 |
> +				 SNDRV_PCM_RATE_96000),
>  	.rate_min =3D             8000,
> -	.rate_max =3D             48000,
> +	.rate_max =3D             96000,
>  	.channels_min =3D         1,
>  	.channels_max =3D         4,
>  	.buffer_bytes_max =3D     CAPTURE_MAX_NUM_PERIODS *
> @@ -152,13 +156,15 @@ static const struct snd_pcm_hardware q6asm_dai_hard=
ware_playback =3D {
>  			.stream_name =3D "MultiMedia"#num" Capture",	\
>  			.rates =3D (SNDRV_PCM_RATE_8000_48000 |		\
>  				  SNDRV_PCM_RATE_12000 |		\
> -				  SNDRV_PCM_RATE_24000),		\
> +				  SNDRV_PCM_RATE_24000 |		\
> +				  SNDRV_PCM_RATE_88200 |		\
> +				  SNDRV_PCM_RATE_96000),		\
>  			.formats =3D (SNDRV_PCM_FMTBIT_S16_LE |		\
>  				    SNDRV_PCM_FMTBIT_S24_3LE),		\
>  			.channels_min =3D 1,				\
>  			.channels_max =3D 4,				\
>  			.rate_min =3D     8000,				\
> -			.rate_max =3D	48000,				\
> +			.rate_max =3D	96000,				\
>  		},							\
>  		.name =3D "MultiMedia"#num,				\
>  		.id =3D MSM_FRONTEND_DAI_MULTIMEDIA##num,			\

[Severity: Low]
Does the commit message accurately describe the capture rates being exposed?

Previously, q6asm_dai_hardware_capture.rates was SNDRV_PCM_RATE_8000_48000,
which excludes 12 kHz and 24 kHz.  Because dpcm_runtime_setup_fe() ->
soc_pcm_hw_update_rate() intersects the hardware and DAI rate masks via
snd_pcm_rate_mask_intersect(), those rates were masked out before.

This change newly exposes 12 kHz, 24 kHz, and 88.2 kHz capture to userspace
alongside 96 kHz, while the commit message describes 12 kHz and 24 kHz as
existing rates and omits 88.2 kHz.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179862096610.3992.1=
1918646143100123953@163.com?part=3D1
