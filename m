Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623133;
	b=BeOz/p4xDP4DID5jUFzofN8+no2EsMRbcq9YerLZS1ZnCBNdhOEdV35DqwnkczE3IuRt
	 SMs2/zDDCohQfBk289eFRJNQetTIs+jsnLVuT+Asouq88R0HcC+3SUUfAnw04if6Id4uK
	 gC24IU7xIwXdQeUhNg0nrkc657FegZzr6swRHBvxVxex64phBRdnWDVpkUu5RD0QGkBnT
	 MJm+/34cNwSSp0rE5aFDFIKbgjjVmcCFYsZiXP6USZTCFSWYYlw8eJkkLm5vpMvc5ID8f
	 6hSEn/v7FcuALOoWBU3W20hzepex7+Mk16QdawXcHa6D0llz8vnsAAvrP/+ZL4S2AZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623133;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pkKUjrOXZcJndYKgAQQzZlxHdDqEf2TjPoi/caiBpJQ=;
	b=CtVewhhTviX+TTK2dMcVj447N+E0pAqEIMcaNy72B5lLZtQw4AMtMO+zYfN5TY6P/o8R
	 hFdtlb540ZUW2RUxgrcPGC3kBNcCPX6ZTBY1+meT+HRBtu8ahGU6ZCWC+RDno+R1ZJ7Ut
	 6knO3qUGn/X/RDq4pZvkIuXEIJF6gc8GxS+d2VYCwIbkdfK0m0xMGUr0r3SvW1SIrpg6G
	 Skqk5zmIhdNKkEzPo0DaRAd66qxEsX3LhpPZroQL0i5OtmnWfyrH6CewOopWk2qvEYTce
	 uCtJ7UlGR5Fuh4xwMxfiCGKuIwzgZb2wez7ulTkaln8x00vWASAr3rv2NU0QA0DH0/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SShL42ih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294E9606A31F;
	Wed, 30 Dec 2026 09:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SShL42ih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524B21F000D9;
	Wed, 30 Dec 2026 09:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798623132;
	bh=pkKUjrOXZcJndYKgAQQzZlxHdDqEf2TjPoi/caiBpJQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SShL42ihfo88BvBHOgRgAEKb5/pQltLatTuWsU+tyDH9Oo/OW0a+5HNSWAbOqiS/e
	 5rR3NXnB7vdMQS2QySUw4w0ymbyVelZYkr6tH2YJSPx/+9Ul1lIXEIpdYKMJnSPpCo
	 XYRbCTOICSvY4bwHJQ/GoXkd78x24/NsQ5Ld/MGAUXA+mSORb+freC4kXJoITmPqkZ
	 X14D507l7pI6GIbVenRjfoKDDqKnkPhcJnLd4PDx0u/H7qp/laOTzCtpMHfzWKZY37
	 fW0K8nqV7If0ExXtJT17FpCze7ClifJofrp9GDvJsJWqXTb6EtjLBtaEfz864D8xHN
	 jSn4hKFP5SY6w==
Message-ID: <sashiko-outbox-292609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/1] ASoC: qcom: q6asm: allow 96 kHz capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <179862194748.9920.9413415512010981184@163.com>
References: <179862194654.9920.5140754385607753267@163.com>
 <179862194748.9920.9413415512010981184@163.com>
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
Date: Wed, 30 Dec 2026 09:32:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: qcom: q6asm: 4096-byte cap prevents 10 ms periods at 96
  kHz capture
--

commit 9c941d3cdaf03a9fee98c1a426dc84fca2111b70
Author: River Zhou <riverzhou2000@163.com>

ASoC: qcom: q6asm: allow 96 kHz capture

This commit raises the Q6ASM capture PCM hardware and frontend DAI rate
limits from 48 kHz to 96 kHz, adding 12 kHz, 24 kHz, 88.2 kHz, and 96 kHz
support.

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

[Severity: Medium]
Can keeping CAPTURE_MAX_PERIOD_SIZE at 4096 bytes violate the 10 ms DSP
latency requirement for 96 kHz capture?

q6asm_dai_open() constrains SNDRV_PCM_HW_PARAM_PERIOD_SIZE to multiples
of 480 frames, added in commit 81c53b52de21 ("ASoC: qcom: qdsp6:
q6asm-dai: set 10 ms period and buffer alignment.") for the DSP's 10 ms
latency requirement.

At 96 kHz, a 10 ms (960-frame) period needs 5760 bytes for stereo
S24_3LE and 7680 bytes for 4-channel S16_LE.  The 4096-byte cap forces
ALSA to use 480-frame (5 ms) periods in ASM_LEGACY_STREAM_SESSION mode,
which can cause DSP rejection, dropouts, or xruns.

Raising CAPTURE_MAX_PERIOD_SIZE (as q6apm-dai.c does with 65536 bytes)
would keep 10 ms periods available for all advertised capture formats.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179862194654.9920.5=
140754385607753267@163.com?part=3D1
