Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158337;
	b=ETvgKYWi7abTh95V/v6DbEKzg9kNV+Am5mjg8nRFePhVTBzlhyGboQKwMu4GNbDjpwkX
	 Jj3PCRWThWC5rSS0i27vdD5QQ+Tr5fINV6h2klauOFfeDjpVzUNu1y32X7iBE+OTfOB39
	 XWhDikaxFlx5COV/86WLx5ua4ymBHWENNxVNskr1HO2jXD2389U+OOn9xr8w3hLsqPFTa
	 oxnHD4mKM1x9S1Jgt5u4JTVGpDvaRjl2ldatI9ziyRj0uFFhGQv/ZZzvVlY43bytgJn4u
	 CDA9e1QjbJCaiwQQuBDYrp54DCCLXzU4Hd6lh7kaarEhwJsX7SwK1QSHkhGNg1h/4xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vFgyrwigBORpuJ4FYBO/mKJKJ68zsMtS0WcFHj5Bp+s=;
	b=kHPKLhK/qtnE407KDzZluRaYULHZNaAYQvLB8hSea3V1dBVtfmlJ4foAIHE/7lQVcvt0
	 YpuhIJUd4WXh8v5J4+1zNrtdw1UH8GHtEdDIqMjdELStis/1kMqEIy7CnqdSvb43CkdVt
	 L3yRAWF1rD0NKMu37Ut1hE/sR2VQK/sD0dk79/B93s2QWPj7Lw4CZ1UZDPnAjaVIrKdP+
	 fjN2PgU7rGCFpvWFkssKrjUod70Lc8gfkH7JDUktiuykX1/sMwFfV/53T7X0bdnteb+iD
	 ualWUSpTdiSDeXyd1kfMkF2p2tSOeLMsAlc8G3Krf7kU524F8jvZ4/oJKhp9EGr1ZkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BANp/7lu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E543A606A31D;
	Sun, 13 Dec 2026 10:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BANp/7lu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 383F31F01562;
	Sun, 13 Dec 2026 10:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158336;
	bh=vFgyrwigBORpuJ4FYBO/mKJKJ68zsMtS0WcFHj5Bp+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BANp/7lusJ3bna7Vze/4uII+GsDxnRWtrxbMVJXg8ZkJWVV4F1qCAVYcd6SET66go
	 VyC0EpRxvyhmJ7nZGNmnB6EROhtYUBrx00tKg7sYleJjghYcN7O9TrjTy8U0k04HPU
	 zhY7GwHtf6qXN90DwKFxAMSWN5EPh/9xSPjU10s+1YIJ6Np/HS+tRdndqgZkGNqBHi
	 h/VU+CG25kjA9ji4FsAb6hSinJlGP9nkI9Yg/zkZ0GDYTBRShFPOU4O3GlG7L0XQYa
	 tJ9sKjsoj2ouFqpsU5csU5gil8AhMAwWLlya58TBe+kGvKQDArj5NSmElgFDU8xZxj
	 kStpWYF9kV9tA==
Message-ID: <sashiko-outbox-266641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/11] ASoC: mediatek: Add MT6983 sound card
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-audio-v1-11-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-11-686258d9d0d8@yahoo.com>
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
Date: Sun, 13 Dec 2026 10:38:55 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: mediatek: unconstrained FE playback rate mismatches 48
  kHz ETDM BE
- [Medium] ASoC: mediatek: missing default CBC_CFC clock-provider on
  ETDM_OUT_BE
- [Medium] ASoC: mediatek: mt6983_capture_startup() aborts on positive
  constraint return
- [Low] ASoC: mediatek: mt6983_has_link() matches disabled DT child
  nodes
--

commit eddd9f60f8b22647092b84d3920e8b81324f7532
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: Add MT6983 sound card

This commit adds the ASoC machine driver for MediaTek MT6983 boards with
ETDM speaker amplifiers and optional MTKAIF microphone capture.

> diff --git a/sound/soc/mediatek/mt8192/mt6983-sound.c b/sound/soc/mediate=
k/mt8192/mt6983-sound.c
> new file mode 100644
> index 0000000000000..acd01b209c337
> --- /dev/null
> +++ b/sound/soc/mediatek/mt8192/mt6983-sound.c
> @@ -0,0 +1,199 @@

[ ... ]

> +static int mt6983_capture_startup(struct snd_pcm_substream *substream)
> +{
> +	int ret;
> +
> +	ret =3D snd_pcm_hw_constraint_single(substream->runtime, SNDRV_PCM_HW_P=
ARAM_RATE, 48000);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D snd_pcm_hw_constraint_single(substream->runtime, SNDRV_PCM_HW_P=
ARAM_CHANNELS, 1);
> +	if (ret)
> +		return ret;
> +
> +	return snd_pcm_hw_constraint_minmax(substream->runtime, SNDRV_PCM_HW_PA=
RAM_BUFFER_BYTES,
> +					    0, SZ_64K);
> +}

[Severity: Medium]
Should these checks test ret < 0 instead of ret, and should this function
return 0 on success?

snd_pcm_hw_constraint_single() and snd_pcm_hw_constraint_minmax() call
snd_interval_refine(), which returns 1 whenever the interval is narrowed.
Since the rate interval starts unconstrained on open, the first call
always returns 1 and skips the channel and buffer-size constraints.

As a result, Capture_1 exposes 1 to 4 channels from UL1 instead of mono,
and returning 1 instead of 0 also skips soc_link_mark_push() in
snd_soc_link_startup().

[ ... ]

> +static struct snd_soc_dai_link mt6983_dai_links[] =3D {
> +	[MT6983_PLAYBACK1] =3D {
> +		.name =3D "Playback_1",
> +		.stream_name =3D "Playback_1",
> +		.trigger =3D {SND_SOC_DPCM_TRIGGER_PRE,
> +			    SND_SOC_DPCM_TRIGGER_PRE},
> +		.dynamic =3D 1,
> +		.playback_only =3D 1,
> +		SND_SOC_DAILINK_REG(playback1),
> +	},
> +	[MT6983_PLAYBACK12] =3D {
> +		.name =3D "Playback_12",
> +		.stream_name =3D "Playback_12",
> +		.trigger =3D {SND_SOC_DPCM_TRIGGER_PRE,
> +			    SND_SOC_DPCM_TRIGGER_PRE},
> +		.dynamic =3D 1,
> +		.playback_only =3D 1,
> +		SND_SOC_DAILINK_REG(playback12),
> +	},

[Severity: Medium]
Can Playback_1 and Playback_12 end up running at a different sample rate
than ETDM_OUT_BE?

DL1 and DL12 advertise MTK_PCM_RATES (8 to 192 kHz) and connect directly
to ETDM_OUT1 without an ASRC, while mt6983_etdm_hw_params_fixup() forces
ETDM_OUT_BE to 48 kHz and only enables APLL2.

Without dpcm_merged_rate =3D 1 or a 48 kHz startup constraint, opening
playback at 44.1 kHz programs a mismatched memif rate and distorts audio
instead of letting userspace resample cleanly.

> +	[MT6983_ETDM_OUT] =3D {
> +		.name =3D "ETDM_OUT_BE",
> +		.no_pcm =3D 1,
> +		.playback_only =3D 1,
> +		.ignore_suspend =3D 1,
> +		.be_hw_params_fixup =3D mt6983_etdm_hw_params_fixup,
> +		SND_SOC_DAILINK_REG(etdm_out),
> +	},

[Severity: Medium]
Does ETDM_OUT_BE need a default dai_fmt with SND_SOC_DAIFMT_CBC_CFC?

In mtk-soundcard-driver.c, set_dailink_daifmt() preserves the existing
clock-provider bits when the optional mediatek,clk-provider DT property
is omitted.  If a board DT sets dai-format alone, those bits stay 0 and
tfa9873_set_fmt() fails card binding with -EINVAL.

Initializing .dai_fmt =3D SND_SOC_DAIFMT_DSP_A | SND_SOC_DAIFMT_CBC_CFC
would keep the optional binding property working.

[ ... ]

> +static bool mt6983_has_link(struct device_node *np, const char *name)
> +{
> +	const char *link;
> +
> +	for_each_child_of_node_scoped(np, child)
> +		if (!of_property_read_string(child, "link-name", &link) &&
> +		    !strcmp(link, name))
> +			return true;
> +
> +	return false;
> +}

[Severity: Low]
Should this use for_each_available_child_of_node_scoped() instead?

parse_dai_link_info() in mtk-soundcard-driver.c skips disabled child
nodes, so a board DT that marks an inherited ADDA_IN_BE node disabled
would still expose Capture_1, an unconfigured ADDA_IN_BE bound to
COMP_DUMMY(), and the Internal Mic Switch control.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-audi=
o-v1-0-686258d9d0d8@yahoo.com?part=3D11
