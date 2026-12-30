Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620808;
	b=pjUSk/CcmA3D9j/e79NLYXJQEpv+yfCUR3cf2aYYI5hCDJfrTo9ijm1cRS+BKDQhcZV4
	 8OjKJsoIdhbcDRKChwsUdCta63Z0+fLdEMKcXnSkSofYoEppWrqB6iHk66YcFaJuC9Z2N
	 esDyjyk/BVIhy1DHipsU7b2RW/TaoG/pGyj8IBvS+sol4eZwY7fJc+hE8yHaphK2wowU3
	 +UeIjDzAW/GVFAHWH4IU0THC0VMFNwNKuwwL7lZIHKnZfonQequdlQMAFN9FDFvI1NCbt
	 iG9SgSbrO5CoqYhtUQa3V9ENxqYaZROcAXH8pjdm1m/PihAwtZAUz3gQyZd4xIAtMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620808;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XHy+O8AZ/evEN2mNFSYpkGDGmKkBQR/67x690gpr96o=;
	b=lb5esEOa1jTH63haPREVP+OnbUbZ/a5dJLNUoxVN9h+W9fPdXLlaS9IDkVmiNsPlTk85
	 BBtfZQ2MTZNaCRDRhgopcEhHIQKEPU1snlq8RW82JuRVihGYN9dMCQi8Y6Zp7t3uwlBT9
	 +zkusj+6up1LcySQ5XdDXk2fimcVcprFQ2nHS1RD+Q6vhgO20IlF3OLVrlPglgLPOck7g
	 7jBMJRtO3xlJaYw1+hykepS4jXpZUF5DD++me6Ah548I67bgiajBEj8GmXMemcxmVx7yA
	 j9Ukhpv5MaYTV5dlSK9bN07fAQ0YZGuFIRE17s0fuWTwc8HciAfrBDcoLR8KsmQ3qvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJ7RmFuP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F9A606A31F;
	Wed, 30 Dec 2026 08:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJ7RmFuP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 460421F000D9;
	Wed, 30 Dec 2026 08:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620808;
	bh=XHy+O8AZ/evEN2mNFSYpkGDGmKkBQR/67x690gpr96o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CJ7RmFuPTNwKxOrmkyD6nilAGb93rcvvuwGweebtwv/9p17wq2K+jB1jv6hrJl7ws
	 vtP+0pOB6a1FBB/lpKipwB4f7gB5axr61YldfHECAJBhjv8nFYNUDnuzpo6Zommpcp
	 n0bxzpEdHFIG8bVv4622Fk3afjFWkzcHe87Hfe+owl6TK7BUsfU2FI1KdOORUMDopN
	 SZSKSu7Th+t2IhYXYLf7RnxLeTNWtPIrBm/jOofaaXjCHKs1vQOEti1DH2/sbp03Zz
	 mrZbjzG3PrEatenpLvmBEtj85cFr5n34oa0Bmwq0rPsxTDfX+Q6rEwXaQj6hgSxxew
	 WQYy9nKsll6Yw==
Message-ID: <sashiko-outbox-292530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/1] ASoC: qcom: q6asm: allow 96 kHz capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <179862004143.11796.9209166762188058381@163.com>
References: <179862004045.11796.8543406607782416682@163.com>
 <179862004143.11796.9209166762188058381@163.com>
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
Date: Wed, 30 Dec 2026 08:53:27 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: qcom: q6asm-dai: capture rate mask exposes 64 kHz and
  drops 12/24 kHz
- [Medium] ASoC: qcom: q6asm-dai: 96 kHz capture pinned to 5 ms periods
  by 4096 B cap
- [Low] ASoC: qcom: q6asm-dai: commit message S32_LE capture test
  contradicts driver
--

commit 68f3842b8313fddd2f30cf3b6d0e98eabd9bd66e
Author: River Zhou <riverzhou2000@163.com>

ASoC: qcom: q6asm: allow 96 kHz capture

This commit raises the q6asm capture PCM hardware and frontend DAI rate
limits from 48 kHz to 96 kHz using SNDRV_PCM_RATE_8000_96000.

> Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
> 7.3.11 and the corresponding board support: 96 kHz S32_LE capture was
> recorded to a 768044-byte WAV file. The capture rate mask change was
> compile-tested in the Y700 7.3.11 tree; runtime validation of this exact
> mask is pending a reboot.

[Severity: Low]
Does the S32_LE capture test match what this driver actually supports?

Both q6asm_dai_hardware_capture and Q6ASM_FEDAI_DRIVER capture formats
only advertise SNDRV_PCM_FMTBIT_S16_LE and SNDRV_PCM_FMTBIT_S24_3LE;
S32_LE is playback-only since f29b683543cc ("ASoC: qcom: q6asm: fix
24-bit PCM level via media format V4/V5").

The message also notes that this exact rate mask has not been
runtime-tested yet.

> diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6as=
m-dai.c
> index 57cbce2bb0cb7..22418cf80accc 100644
> --- a/sound/soc/qcom/qdsp6/q6asm-dai.c
> +++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
> @@ -92,9 +92,9 @@ static const struct snd_pcm_hardware q6asm_dai_hardware=
_capture =3D {
>  				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
>  	.formats =3D              (SNDRV_PCM_FMTBIT_S16_LE |
>  				SNDRV_PCM_FMTBIT_S24_3LE),
> -	.rates =3D                SNDRV_PCM_RATE_8000_48000,
> +	.rates =3D                SNDRV_PCM_RATE_8000_96000,
>  	.rate_min =3D             8000,
> -	.rate_max =3D             48000,
> +	.rate_max =3D             96000,
>  	.channels_min =3D         1,
>  	.channels_max =3D         4,
>  	.buffer_bytes_max =3D     CAPTURE_MAX_NUM_PERIODS *

[Severity: Medium]
Won't leaving CAPTURE_MAX_PERIOD_SIZE at 4096 bytes pin 96 kHz stereo
S24_3LE capture to 5 ms periods?

q6asm_dai_open() enforces a 480-frame period step.  At 96 kHz and 2
channels of S24_3LE (6 bytes/frame), 480 frames is 2880 bytes (5 ms),
while 960 frames (10 ms) is 5760 bytes and exceeds
CAPTURE_MAX_PERIOD_SIZE.

ALSA hw_params refinement therefore pins the period size to 480 frames
and caps the 8-period buffer at 40 ms, forcing 200 Hz
ASM_CLIENT_EVENT_DATA_READ_DONE completions and q6asm_read() atomic
allocations and APR sends.

Since q6asm_dai_pcm_new() already pre-allocates
q6asm_dai_hardware_playback.buffer_bytes_max (512 KiB) for capture too,
raising CAPTURE_MAX_PERIOD_SIZE would avoid this cap.

> @@ -150,15 +150,13 @@ static const struct snd_pcm_hardware q6asm_dai_hard=
ware_playback =3D {
>  		},							\
>  		.capture =3D {						\
>  			.stream_name =3D "MultiMedia"#num" Capture",	\
> -			.rates =3D (SNDRV_PCM_RATE_8000_48000 |		\
> -				  SNDRV_PCM_RATE_12000 |		\
> -				  SNDRV_PCM_RATE_24000),		\
> +			.rates =3D SNDRV_PCM_RATE_8000_96000,		\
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

[Severity: Medium]
Will switching both capture masks to SNDRV_PCM_RATE_8000_96000 advertise
unsupported 64 kHz capture and drop 12 kHz and 24 kHz?

SNDRV_PCM_RATE_8000_96000 includes SNDRV_PCM_RATE_64000 and omits
SNDRV_PCM_RATE_12000 and SNDRV_PCM_RATE_24000, which were added in
c061d1e4b2af ("ASoC: qcom: q6asm-dai: drop SNDRV_PCM_RATE_KNOT").

Because soc_pcm_hw_update_rate() intersects q6asm_dai_hardware_capture
and Q6ASM_FEDAI_DRIVER capture rates, userspace can now request 64 kHz
and pass sample_rate =3D 64000 into q6asm_enc_cfg_blk_pcm_format_support(),
even though Q6ASM playback and compress capabilities exclude 64 kHz.

snd_pcm_hw_limit_rates() computes rate_max from snd_pcm_known_rates
values rather than bit positions.  Using SNDRV_PCM_RATE_8000_48000 |
SNDRV_PCM_RATE_12000 | SNDRV_PCM_RATE_24000 | SNDRV_PCM_RATE_88200 |
SNDRV_PCM_RATE_96000 in both places keeps the 96 kHz ceiling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179862004045.11796.=
8543406607782416682@163.com?part=3D1
