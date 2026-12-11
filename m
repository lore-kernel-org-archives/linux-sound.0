Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992884;
	b=wxKkEtwGUs8vI8h0Tm5bBwWcpPNW6XQfDB7FLBmX5f7MsPASFOKDQKXh10YkZrzjPaIY
	 G2oJ+cmBg0kDlT9VJ7VErE5w00CRMbzJ8OqbqwysGlPp9RwG9LphBp0BhfD//qosJRd+L
	 nfdnRO2zo4gbHQVYuLl7JAkh5swJ8V1JXXCJK2DGkrCxRP+EGEbPqFahlKcQMb33sBJ0+
	 WcuyLSRwi9omJPkbHlqgqH8pECV/Gpu+pY30wpy5Z1ofUG0MTc9+4GtwuR9vOyv+ywaTW
	 O9iZWV7lhAxNhGecHzcfcdk7EgyijCeZCkaA75FlIEBDVaxhmWcNYrN+XDypfeeJskg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992884;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BSIL7MQhiC3ew335UhiWKnvWVy0T7AkywZOaQRca3Dc=;
	b=QVMMfqvveYEKcqKjJ+NZI2nAX00uHK8LnkD0gFlIvnqzNdSGinAPTIrdd68xMiihxuog
	 WK6tFjIP8N3WiIRj6LOk7SFevWArQSvtPPhzc00J+Z/U7n0AhJFhnCRCMlb9SqakBCoGT
	 ntkO5TF3rycEetuFzOs5b2GinzqMlztM5FrmsfvHeFE+FJz+N4FCafZyi3cG8VQ+76Dus
	 QbqC7dwzOyxekoxoOPTgJNljOIUn9nClDft6pS/d9gadeq6NevY+7aSavikNkj7rhwU+U
	 rjCPZwZ4QQbolbagJmU5KjB7I/2pexAY2Bdn1UigrOInV+F6EktNyOAihDWE0xI9z9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ucama+cN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31517606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 12:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ucama+cN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2CF61F0092B;
	Fri, 11 Dec 2026 12:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992883;
	bh=BSIL7MQhiC3ew335UhiWKnvWVy0T7AkywZOaQRca3Dc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ucama+cNo6LpXMlL3BlAlWCpMOfWM7JRoZ5E29qhtlY3/DD7qW57KCHarbj30AEq5
	 c7kmXmfB8tGKB+t1RXyJW7UGILJw+k1uut5pmLFDTKv1Z+6S7goSiaLIIng8YNQdWr
	 ZahRv7QBWMOUThSuusMJ9aKfk9uKmOc/0Iz9n2k4CTMeZZUwVVC3Ft/NQ/8/yT5fvw
	 SdyeVIKBo7jWxoaPGNDjRy95FBC0i78T7dDf71olfO/WaLbppALJ/AasLLiCC2gVaq
	 f0QottlggY1C3FZ7H9GMNqqrjJsXsf3Ly2Mzlis81t9cHIkSXMFxAehhMIKgPNiGVk
	 ub9bprlrP334A==
Message-ID: <sashiko-outbox-263417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/12] soundwire: mediatek: add ASoC component
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211092750.47819-11-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
 <20261211092750.47819-11-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 12:41:23 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] soundwire: mediatek: data race on dp_pdi_mask in
  mtk_sdw_pdi_route_put()
- [Medium] soundwire: mediatek: unchecked ACPI DP counts in
  mtk_sdw_register_dais()
- [Medium] soundwire: mediatek: DAI rate mask mismatch in
  mtk_sdw_init_dai()
- [Medium] soundwire: mediatek: stale dp_pdi_mask on rebind in
  mtk_sdw_component_probe()
- [Medium] soundwire: mediatek: active PDI clobbered via
  mtk_sdw_pdi_route_put()
--

commit 01ae3f1e329ac4d461b5faebb3ed825357fb39c6
Author: Trevor Wu <trevor.wu@mediatek.com>

soundwire: mediatek: add ASoC component

This commit adds the ASoC component driver for the MediaTek SoundWire
master, including PDI-to-DP DAPM routing controls, widgets, routes, and
per-link DAI registration.

> diff --git a/drivers/soundwire/mediatek/mtk-sdw.c b/drivers/soundwire/med=
iatek/mtk-sdw.c
> index a0facee681e25..fb564f89768fa 100644
> --- a/drivers/soundwire/mediatek/mtk-sdw.c
> +++ b/drivers/soundwire/mediatek/mtk-sdw.c
> @@ -381,6 +381,377 @@ static const struct snd_soc_dai_ops mtk_sdw_dai_ops=
 =3D {
>  	.get_stream =3D mtk_sdw_get_sdw_stream,
>  };
> =20

[ ... ]

> +static int mtk_sdw_pdi_route_put(struct snd_kcontrol *kc,
> +				 struct snd_ctl_elem_value *uc)
> +{
> +	struct snd_soc_dapm_context *dapm =3D snd_soc_dapm_kcontrol_to_dapm(kc);
> +	struct snd_soc_component *comp =3D snd_soc_dapm_to_component(dapm);
> +	struct mtk_sdw *mst =3D snd_soc_component_get_drvdata(comp);
> +	struct soc_enum *e =3D (struct soc_enum *)kc->private_value;
> +	unsigned int item =3D uc->value.enumerated.item[0];
> +	unsigned int pdi, dp, d;
> +
> +	if (sscanf(kc->id.name, "PDI%u", &pdi) !=3D 1)
> +		return -EINVAL;
> +	if (pdi >=3D BITS_PER_TYPE(mst->dp_pdi_mask[0]))
> +		return -EINVAL;
> +	if (item >=3D e->items)
> +		return -EINVAL;
> +
> +	for (d =3D 0; d < MTK_SDW_MAX_DP; d++)
> +		mst->dp_pdi_mask[d] &=3D ~BIT(pdi);
> +
> +	if (item && sscanf(e->texts[item], "DP%u", &dp) =3D=3D 1 &&
> +	    dp < MTK_SDW_MAX_DP)
> +		mst->dp_pdi_mask[dp] |=3D BIT(pdi);
> +
> +	return snd_soc_dapm_put_enum_double(kc, uc);
> +}

[Severity: Medium]
Can mtk_sdw_pdi_route_put() race with mtk_sdw_dai_hw_params() on
mst->dp_pdi_mask[]?

ALSA invokes .put callbacks under card->controls_rwsem, while
mtk_sdw_dai_hw_params() runs under card->pcm_mutex without holding
card->controls_rwsem or any shared driver lock.  Because the clear loop
strips BIT(pdi) from every entry before setting the target DP, even a
write re-selecting the same DP briefly clears that bit:

CPU0                               CPU1
snd_ctl_elem_write()
  down_write(&card->controls_rwsem)
  mtk_sdw_pdi_route_put()
    dp_pdi_mask[dp] &=3D ~BIT(pdi)
                                   soc_pcm_hw_params()
                                     snd_soc_dpcm_mutex_lock(rtd)
                                     mtk_sdw_dai_hw_params()
                                       pdis =3D dp_pdi_mask[port]  <-- race
    dp_pdi_mask[dp] |=3D BIT(pdi)

A concurrent hw_params() observing that window sees a missing bit or
non-contiguous mask and spuriously fails with -EINVAL.  Updating
mst->dp_pdi_mask[] before snd_soc_dapm_put_enum_double() also exposes a
moved PDI to hw_params() before DAPM disconnects the previous route.
Guarding mst->dp_pdi_mask[] with a driver lock (released before calling
snd_soc_dapm_put_enum_double() so snd_soc_dpcm_runtime_update() cannot
deadlock) would close the race.

[Severity: Medium]
What prevents mtk_sdw_pdi_route_put() from reassigning a PDI while
another DAI is actively streaming on it?

For example, if a 4-channel playback stream is running on DP2 using PDI2
and PDI3, switching PDI3 Demux to DP3 leaves PDI2 connected to DP2, so
DAPM keeps the DP2 DAI active with PDI3 still in mdai->pdi_params[].
Starting a second stream on DP3 then reprograms SDW_TOP_PDIN_CON0 and
MCP_PDIN_CONFIG and soft-resets the PDI3 FIFO in mtk_sdw_dai_hw_params(),
corrupting the active stream, and stopping either stream disables PDI3
out from under the other.

Checking whether the PDI is currently owned by any configured DAI before
allowing reassignment would prevent clobbering active hardware state.

[ ... ]

> +static int mtk_sdw_component_probe(struct snd_soc_component *comp)
> +{
> +	return mtk_sdw_add_dai_routes(comp);
> +}
> +
> +static const struct snd_soc_component_driver mtk_sdw_component =3D {
> +	.name             =3D "mtk-soundwire",
> +	.probe            =3D mtk_sdw_component_probe,
> +	.dapm_widgets     =3D mtk_sdw_dapm_widgets,
> +	.num_dapm_widgets =3D ARRAY_SIZE(mtk_sdw_dapm_widgets),
> +	.dapm_routes      =3D mtk_sdw_dapm_routes,
> +	.num_dapm_routes  =3D ARRAY_SIZE(mtk_sdw_dapm_routes),
> +};

[Severity: Medium]
Should mtk_sdw_component_probe() (or a .remove callback) clear
mst->dp_pdi_mask[]?

mst->dp_pdi_mask[] has platform-device lifetime, whereas the virtual
SND_SOC_NOPM mux/demux controls are freed on card unbind without calling
mtk_sdw_pdi_route_put() and recreated at item 0 ("None") on rebind.
After a card unbind and rebind, stale bits remain in mst->dp_pdi_mask[]
out of sync with DAPM, causing mtk_sdw_dai_hw_params() to fail with
-EINVAL or program unrouted PDIs.

> +static int mtk_sdw_init_dai(struct mtk_sdw *mst, struct snd_soc_dai_driv=
er *drv,
> +			    int idx, struct mtk_sdw_link *link,
> +			    unsigned int port, int offset, bool playback)
> +{

[ ... ]

> +	stream->channels_min =3D 1;
> +	stream->channels_max =3D 8;
> +	stream->rates =3D SNDRV_PCM_RATE_8000_384000;

[Severity: Medium]
Does SNDRV_PCM_RATE_8000_384000 match the rates supported by
mt8901_sdw_derive_fs_mode()?

SNDRV_PCM_RATE_8000_384000 includes 11025 Hz and 64000 Hz, which
mt8901_sdw_derive_fs_mode() rejects with -EINVAL during hw_params(), and
omits 12000 Hz and 24000 Hz, which it explicitly handles.

[ ... ]

> +static int mtk_sdw_register_dais(struct mtk_sdw *mst)
> +{
> +	struct snd_soc_dai_driver *drvs;
> +	struct device *dev =3D mst->dev;
> +	int i, p, idx =3D 0, num =3D 0, ret;
> +
> +	for (i =3D 0; i < mst->num_links; i++) {
> +		if (!mtk_sdw_link_enabled(mst, i))
> +			continue;
> +		num +=3D mst->links[i].src_num + mst->links[i].sink_num;
> +	}
> +	if (!num)
> +		return dev_err_probe(dev, -EINVAL, "no data ports allocated\n");
> +
> +	mst->dais =3D devm_kcalloc(dev, num, sizeof(*mst->dais), GFP_KERNEL);
> +	if (!mst->dais)
> +		return -ENOMEM;
> +
> +	drvs      =3D devm_kcalloc(dev, num, sizeof(*drvs), GFP_KERNEL);
> +	if (!drvs)
> +		return -ENOMEM;
> +
> +	for (i =3D 0; i < mst->num_links; i++) {
> +		struct mtk_sdw_link *link =3D &mst->links[i];
> +		int offset;
> +
> +		if (!mtk_sdw_link_enabled(mst, i))
> +			continue;
> +
> +		offset =3D 0;
> +		/* Source ports -> playback DAIs */
> +		for (p =3D 0; p < link->src_num; p++, idx++, offset++) {
> +			ret =3D mtk_sdw_init_dai(mst, &drvs[idx], idx, link,
> +					       link->src_base + p, offset,
> +					       true);
> +			if (ret)
> +				return ret;
> +		}

[Severity: Medium]
Can malformed ACPI acpi-scd-dp-allocation counts overflow num and cause
heap out-of-bounds writes into mst->dais and drvs?

mtk_sdw_parse_dp_allocation() stores raw u32 values in src_num and
sink_num without bounds checking, so summing them into signed int num
can wrap to a small positive value and under-allocate mst->dais and
drvs, after which the registration loops write past both arrays.

Neither mtk_sdw_register_dais() nor mtk_sdw_add_dai_routes() checks that
playback ports fall in DP2..DP6, capture ports fall in DP7..DP15, or
that DP ranges are disjoint across enabled links.  Overlapping ranges
alias different links onto the same global DP widget and
mst->dp_pdi_mask[] entry, while out-of-range ports can truncate dp[8] or
pass invalid port numbers to MCP_DPN_CONFIG_B0().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092750.4781=
9-1-trevor.wu@mediatek.com?part=3D10
