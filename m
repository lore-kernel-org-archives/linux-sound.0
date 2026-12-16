Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420498;
	b=baWpX0OUbMUt3bEh2xohP6oIJLJL79o2vqTjowe9fbbUjQEvSLPtua8eypYd6FFyN1jY
	 QNeNcCJpkpmggkruWlil0dBDztps2An2e6Vvs2OfV9j2s3fbXuh9TyfPAJktkKrS9epMn
	 k3Y5oTtESidMUI6fT1/ESXgVTXsdomQw666Zrj4YB+uPZD7bZxvbDMBR+U3WhE5qQMcNl
	 13ZV5qdUpPQX9/D9JL8ZFrzWWT1yNPfQ6cBCSTJyncon0N9zwkl3nMAkL2uqnzyC8MkgK
	 mxVv0dHt37L4yElAK8U9DdavWIOkrvTcA6l7zxvL9IEsch9pSY54ACUV2YnpDaBfBBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XUKksovxc1mi5DLtnx5eMvf0bSq8ko3Ejexz8DuQHaY=;
	b=jugEE0aIWsbpW9pIyrxPI2GmYRKiRbw8sRg5Xw1I0RMOLsF7zPXoutmdRgzhxaaBz4Rz
	 AbEwIzA/tv+JTSHMT6PqFL3gpFZYxQNeZLPW/MldhdJuVF68FxxTjSTzyvEQI9OVTI7y1
	 abXZjaSjXctwxmUJFKMirzdKu1cZQOdT2O89FLx4U4rPqiXGM3k18RBFXToNzW8K2yklh
	 4FrsJNRc6ssARmZZ8/swZnmDM12UyPbopdISxDTRJUKzfbG1hodWfjVPb/5+QCkaVSr0K
	 DxnBlfIKNNgj7wS0PbzTxzR6GUS9DLKXkiwekQEKdbpnw3qtqZvPaXGPc42B1m+5How==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J1Qdz/dr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0ED606A31D;
	Wed, 16 Dec 2026 11:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1Qdz/dr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28F081F00936;
	Wed, 16 Dec 2026 11:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420498;
	bh=XUKksovxc1mi5DLtnx5eMvf0bSq8ko3Ejexz8DuQHaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J1Qdz/drUeqp5OkhYAKz863ZCmW+Lf6AoAwUC0H3gFbUprhuh0l6Ww9JtQ3fWqC8l
	 TdLS2vXRLe7nFl9CYTEGGBMYKnVgPohgouNQMHOLSJXpNFXFQXDqzA0OJUFQWisOFi
	 orOimqGn+yzBPfmmzFk5Yd9zG8LOFtRvyarIsGv4t9Cna3RMX/YeOkjoRHAtaGQfA9
	 OQP4/KTbSSGid1zlHqPAQuApAIr2wZFxdnIPSu5L0eh0c8cTR03hKMAlk0YcgO6qHU
	 t3WQmIOivTrMhtuu0MGIc/ytbDL3/DPc+eyV/bd+csp1UO51VqZgM0UCWBK24vt6PJ
	 nI138xKY0Dr+Q==
Message-ID: <sashiko-outbox-272892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/7] ASoC: meson: aiu: add I2S Capture DAI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Valerio Setti" <vsetti@baylibre.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261216-audin-v6-5-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
 <20261216-audin-v6-5-8589dad916ff@baylibre.com>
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
Date: Wed, 16 Dec 2026 11:28:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: meson: unlocked data race in
  aiu_encoder_i2s_pcm_hw_rule()
--

commit 5c87f12f53f811921051fd7e7ea79c158123f1be
Author: Valerio Setti <vsetti@baylibre.com>

ASoC: meson: aiu: add I2S Capture DAI

This commit adds a 2-channel S16_LE capture stream to CPU_I2S_ENCODER in
aiu_cpu_dai_drv[] so the I2S encoder DAI supports both playback and capture.

> diff --git a/sound/soc/meson/aiu.c b/sound/soc/meson/aiu.c
> index cc890579487ac..7be288cbdec61 100644
> --- a/sound/soc/meson/aiu.c
> +++ b/sound/soc/meson/aiu.c
> @@ -153,6 +153,13 @@ static struct snd_soc_dai_driver aiu_cpu_dai_drv[] =
=3D {
>  			.rates =3D SNDRV_PCM_RATE_8000_192000,
>  			.formats =3D AIU_FORMATS,
>  		},
> +		.capture =3D {
> +			.stream_name =3D "I2S Encoder Capture",
> +			.channels_min =3D 2,
> +			.channels_max =3D 2,
> +			.rates =3D SNDRV_PCM_RATE_8000_192000,
> +			.formats =3D SNDRV_PCM_FMTBIT_S16_LE,
> +		},
>  		.ops =3D &aiu_encoder_i2s_dai_ops,
>  		.symmetric_rate =3D 1,
>  	},

[Severity: Medium]
Does enabling the capture stream activate an unlocked data race on
gx_stream->channels and gx_stream->width in aiu_encoder_i2s_pcm_hw_rule()?

With capture defined, aiu_encoder_i2s_probe_dai() allocates a capture
gx_stream, so other_stream becomes non-NULL in aiu_encoder_i2s_startup()
and installs aiu_encoder_i2s_pcm_hw_rule() on GX platforms.

snd_pcm_hw_refine() runs that rule under only the calling frontend's
runtime->buffer_mutex, without card->pcm_mutex or other->lock.  At the
same time, the opposite frontend writes ts->width and ts->channels in
aiu_encoder_i2s_hw_params() or aiu_encoder_i2s_hw_free() without ts->lock:

CPU0 (playback)                     CPU1 (capture)
aiu_encoder_i2s_hw_params()         snd_pcm_hw_refine()
  /* 8ch/24-bit -> 2ch/16-bit */
  ts->width =3D 16;
                                      aiu_encoder_i2s_pcm_hw_rule()
                                        other->channels =3D=3D 8
                                        other->width =3D=3D 16  <-- torn re=
ad
                                        aiu_encoder_is_bs_quirk(8, 16)
  ts->channels =3D 2;

In that window, the capture stream sees a false bs-quirk pair (8 channels,
16 bits), narrows channels to [8, 8], and fails SNDRV_PCM_IOCTL_HW_REFINE
or SNDRV_PCM_IOCTL_HW_PARAMS with -EINVAL even though neither stream uses
the quirk.

If aiu_encoder_i2s_hw_free() zeroes ts->channels between the early check
and the quirk check in aiu_encoder_i2s_pcm_hw_rule(), the rule can also
fall through into the active constraint branch.

Protecting the updates to ts->physical_width, ts->width, and ts->channels
in aiu_encoder_i2s_hw_params() and aiu_encoder_i2s_hw_free() with ts->lock,
and snapshotting other->channels and other->width under other->lock in
aiu_encoder_i2s_pcm_hw_rule(), would avoid both the race and torn reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-audin-v6-0=
-8589dad916ff@baylibre.com?part=3D5
