Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991947;
	b=Eog73+GN/57Mn49xI0MYqGX68wFiwu50wm8qkOmBHTyReSEThXX0c++8AroDCorIb6GK
	 c9VNko0nAcQi9/paML92eCRkvubwVptOoB2GUxkinpCCScDt3cZ6lSlgHg4Gfa8/OJgze
	 PxHuJonzNcpWybBuwf7minrA/3nfOtC4U7vG/Hzo864nHSu6FQ/OYF8kRTXYkhqcUnF3E
	 DmwZ2QjTK47DO86HERGEM2vCdxS61LCKoKQBi82aZlVYpOHxCy44vOHOUdJTRDlag0NRP
	 C3DGm0lJRD2DZP3T2UkewnZsRcBIDR39t9eKO+2osr17P5namDQLqusRfPHoZ4fnGkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991947;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R/AmR91SvGE+CyZIhTe4OZb6B+bv632sPU+DySbIqo0=;
	b=XpjgAipi7OzGhEl6qX9joTzZ4Ua8DySFJogUvEpZMQ7GfYH9j/8TynFxy6GfwVf2luAk
	 X18clhfi/qBKdtrSH8aUedkiwNpJBSEEVZTkhDYN6fWv3xd0VqHcbMYMuAMnpSMBMOqcm
	 PJ+UKAiLOa/9tBnYWAJ4tSrAKZ9F1R3OMVhIyeIv5a7OUTAOIPKGYsHMFVzGkkrsdz4v2
	 wPZ+B6XR2nl18KtNS5T+GgE/WHJf1tFF2maAw7frP4FspASxl7FbhEbOK3tqos5+nyEa5
	 TUDJmrb4ZGVFq4EEY1bM04LOXBhT6qHkN5k51ZszDVUZ/WA/Qb61bk9CVrRoEqVaFWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WafJM1RA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15726606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 12:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WafJM1RA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897C41F00A10;
	Fri, 11 Dec 2026 12:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991946;
	bh=R/AmR91SvGE+CyZIhTe4OZb6B+bv632sPU+DySbIqo0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WafJM1RAjQzvKpLjxJd9UYsevdQ0W5vYkteSgEnmTw/bDp0iwz7/CkehUNqGaMXkQ
	 xCQv5TOIUCGabAIqHA9jHNsUzQDyT9G+uxWpw2Molc53DkFVXm+pQxuvV3qmNE1dUs
	 tYCe3rDpSAa/xxl0Kr/CqjJGY2lO2QL6wop9sCeQWulMnRRNUx0JRCVa1J0SyWBvT7
	 WmfhRxHX1Jsu+SGfdwKNjLztwRZrfx0wI6eDrES4Ez/gJMN9oN2XlUX5+1+dBc99tG
	 Zk7I0XxWkQ15ONY1CGauM/vGqQGJQpwbp98Ss63oJjhnqTQmKC9Fd6Ras66mcRaDFy
	 j8+MNs8eX84+Q==
Message-ID: <sashiko-outbox-263380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/12] soundwire: mediatek: add ASoC DAI operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211092750.47819-10-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
 <20261211092750.47819-10-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 12:25:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] soundwire: mtk_sdw_get_sdw_stream() returns NULL instead of
  ERR_PTR(-EINVAL)
- [Medium] soundwire: mtk_sdw_dai_trigger() assumes wrong trigger order
  vs dai_link ops
- [Medium] soundwire: mediatek: incomplete suspend/resume port and PDI
  restore
- [Medium] soundwire: mediatek: mtk_sdw_dai_hw_params() fails to cap
  channels at 8
- [Medium] soundwire: mediatek: IS_48K_RATE_DOMAIN misclassifies 12 kHz
  rate
--

commit 67107c07bdc78331fde487078083142568226f34
Author: Trevor Wu <trevor.wu@mediatek.com>

soundwire: mediatek: add ASoC DAI operations

This commit adds the ASoC DAI operations for the MediaTek SoundWire
manager, wiring PCM stream binding, hw_params, hw_free, prepare, and
trigger to the SoundWire core and top-level PDI hardware.

> diff --git a/drivers/soundwire/mediatek/mtk-sdw.c b/drivers/soundwire/med=
iatek/mtk-sdw.c
> index c233fa149bd84..a0facee681e25 100644
> --- a/drivers/soundwire/mediatek/mtk-sdw.c
> +++ b/drivers/soundwire/mediatek/mtk-sdw.c

[ ... ]

> @@ -87,6 +91,296 @@ static int mtk_sdw_parse_link_subprops(struct mtk_sdw=
 *mst, int idx)
>  	return ret;
>  }
> =20
> +/* =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> + * ASoC DAI layer  (ALSA <-> SoundWire stream binding)
> + * =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> + */
> +
> +static int mtk_sdw_set_sdw_stream(struct snd_soc_dai *dai, void *stream,
> +				  int direction)
> +{
> +	struct mtk_sdw *mst =3D snd_soc_dai_get_drvdata(dai);
> +
> +	mst->dais[dai->id].sruntime =3D stream;
> +	return 0;
> +}
> +
> +static void *mtk_sdw_get_sdw_stream(struct snd_soc_dai *dai, int directi=
on)
> +{
> +	struct mtk_sdw *mst =3D snd_soc_dai_get_drvdata(dai);
> +
> +	return mst->dais[dai->id].sruntime;
> +}

[Severity: High]
Can mtk_sdw_get_sdw_stream() trigger a NULL pointer dereference when no
stream is bound to the DAI?

snd_soc_dai_get_stream() is expected to return an ERR_PTR() on error, and
callers such as sdw_shutdown_stream() and asoc_sdw_trigger() only check
IS_ERR().  Returning raw NULL before set_stream() or after teardown lets
sdw_shutdown_stream() dereference sdw_stream->name; returning
ERR_PTR(-EINVAL) when sruntime is NULL matches intel_get_sdw_stream() and
amd_get_sdw_stream().

mtk_sdw_set_sdw_stream() also overwrites sruntime without rejecting
duplicate non-NULL or duplicate NULL assignments.  In addition,
mtk_sdw_dai_hw_params() and mtk_sdw_dai_hw_free() pass mdai->sruntime to
sdw_stream_add_master() and sdw_stream_remove_master() and log
mdai->sruntime->name without checking for NULL.

[ ... ]

> +	pdi_count =3D (channels + ch_per_pdi - 1) / ch_per_pdi;
> +	if (pdi_count > SDW_PDI_CONFIG_NUM) {
> +		dev_err(dai->dev, "too many PDIs %u for %u channels\n",
> +			pdi_count, channels);
> +		return -EINVAL;
> +	}

[ ... ]

> +	for (i =3D 0; i < pdi_count; i++) {
> +		mdai->pdi_params[i].pdi_num =3D pdi_begin++;
> +		mdai->pdi_params[i].port_num =3D mdai->port_num;
> +		mdai->pdi_params[i].ch_mask =3D (1 << (i * ch_per_pdi)) |
> +			(1 << (i * ch_per_pdi + 1));

[ ... ]

> +	pconfig.num =3D mdai->port_num;
> +	/* the manager only supports an even number of channels: mono uses CHAN=
NELEN 0x3 */
> +	pconfig.ch_mask =3D GENMASK(round_up(channels, 2) - 1, 0);

[Severity: Medium]
Can mtk_sdw_dai_hw_params() silently truncate hardware channel masks when
more than 8 channels are requested?

Checking pdi_count against SDW_PDI_CONFIG_NUM (8) allows up to 16 channels,
and in DPCM dpcm_be_dai_hw_params() forwards FE hw_params without enforcing
the BE DAI's channels_max when dpcm_merged_chan is unset.

Because MCP_PDIN_CONFIG_CHANNELMASK and MCP_DPN_CHANNELEN_EN are only 8 bits
wide, FIELD_PREP() truncates ch_mask for i >=3D 4 to 0 in
mtk_sdw_configure_pdi_params() and drops bits 8..15 in
mtk_sdw_dpn_port_enable_ch(), leaving those PDIs disabled while SoundWire
core still reserves bandwidth for the extra channels.  Rejecting channels >=
 8
here would avoid the silent misconfiguration.

[ ... ]

> +static int mtk_sdw_dai_prepare(struct snd_pcm_substream *substream,
> +			       struct snd_soc_dai *dai)
> +{
> +	struct mtk_sdw *mst =3D snd_soc_dai_get_drvdata(dai);
> +	struct mtk_sdw_dai *mdai =3D &mst->dais[dai->id];
> +	struct mtk_sdw_port_params mtk_port_param =3D { 0 };
> +	int i, dir;
> +
> +	if (mdai->suspended) {
> +		mdai->suspended =3D false;
> +
> +		if (substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE)
> +			dir =3D SDW_DATA_DIR_RX;
> +		else
> +			dir =3D SDW_DATA_DIR_TX;
> +
> +		mtk_port_param.port_num =3D mdai->port_num;
> +		mtk_port_param.bpt_payload_type =3D 0;
> +		mtk_port_param.bpt_en =3D true;
> +		mtk_sdw_configure_port_params(&mdai->link->core,
> +					      &mtk_port_param, dir);
> +
> +		for (i =3D 0; i < mdai->pdi_count; i++) {
> +			mtk_sdw_configure_pdi_params(&mdai->link->core,
> +						     &mdai->pdi_params[i]);
> +		}
> +	}

[Severity: Medium]
Can system suspend/resume leave MCP_DPN_PORTCTRL and MCP_PDIN_CONFIG
unrestored on open streams?

mdai->suspended is only set on SNDRV_PCM_TRIGGER_SUSPEND, which
snd_pcm_do_suspend() and dpcm_be_dai_trigger() skip for non-running open
streams such as PREPARED or PAUSED.  When userspace recovers those streams
after resume, mtk_sdw_dai_prepare() sees mdai->suspended as false and skips
reprogramming the core port and PDI registers.

In addition, SNDRV_PCM_IOCTL_RESUME invokes SNDRV_PCM_TRIGGER_RESUME direct=
ly
without calling .prepare(), so mtk_sdw_dai_trigger() re-enables the top
stream without restoring the core port/PDI registers, clearing PDI FIFOs, or
clearing mdai->suspended.  In both cases audio silently fails until userspa=
ce
reconfigures hw_params.

[ ... ]

> +/* configure top stream here, it is called before dai_link ops */
> +static int mtk_sdw_dai_trigger(struct snd_pcm_substream *substream, int =
cmd,
> +			       struct snd_soc_dai *dai)
> +{
> +	struct mtk_sdw *mst =3D snd_soc_dai_get_drvdata(dai);
> +	struct mtk_sdw_dai *mdai =3D &mst->dais[dai->id];
> +
> +	switch (cmd) {
> +	case SNDRV_PCM_TRIGGER_START:
> +	case SNDRV_PCM_TRIGGER_RESUME:
> +	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
> +		return mtk_sdw_top_enable_stream(&mst->top, &mdai->top_stream,
> +						 mdai->top_pdi_params,
> +						 mdai->pdi_params,
> +						 mdai->pdi_count);

[Severity: Medium]
Does mtk_sdw_dai_trigger() actually run before dai_link->ops->trigger on
stream start?

In soc_pcm_trigger(), snd_soc_link_trigger() always runs before
snd_soc_pcm_dai_trigger() on START, RESUME, and PAUSE_RELEASE in all ASoC
trigger orders (DAI trigger only precedes link trigger on STOP, SUSPEND, and
PAUSE_PUSH).

As a result, dai_link->ops->trigger (such as asoc_sdw_trigger()) enables the
SoundWire DataPort before mtk_sdw_top_enable_stream() enables the top PDI
engine, sleeps 1000-1100 us, and activates multi-PDI group sync.

> diff --git a/drivers/soundwire/mediatek/mtk-sdw.h b/drivers/soundwire/med=
iatek/mtk-sdw.h
> index 447586abb78f4..7ccb3101d2342 100644
> --- a/drivers/soundwire/mediatek/mtk-sdw.h
> +++ b/drivers/soundwire/mediatek/mtk-sdw.h
> @@ -8,6 +8,28 @@
>  #ifndef __MTK_SDW_H
>  #define __MTK_SDW_H
> =20
> +#include "mtk-sdw-common.h"
> +
> +enum mtk_sdw_clk_domain {
> +	MTK_SDW_HOPPING_CLK_DOMAIN =3D 0,
> +	MTK_SDW_APLL_CLK_DOMAIN =3D 1,
> +};
> +
> +#define IS_48K_RATE_DOMAIN(x) (((x) % 8000) =3D=3D 0)

[Severity: Medium]
Does IS_48K_RATE_DOMAIN() misclassify 12 kHz as the 44.1 kHz clock domain?

12000 % 8000 is 4000, so IS_48K_RATE_DOMAIN(12000) evaluates to false even
though mt8901_sdw_derive_fs_mode() accepts RATE_12000.  On a 12 kHz stream,
mtk_sdw_dai_hw_params() programs top_params->clock to 0 alongside
MT8901_FS_12K, causing a sample-rate mismatch and FIFO underrun/overrun.

Checking (((x) % 4000) =3D=3D 0) classifies 12 kHz and all other 48 kHz-fam=
ily
rates as 1 while keeping 44.1 kHz-family rates as 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092750.4781=
9-1-trevor.wu@mediatek.com?part=3D9
