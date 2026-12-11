Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994000;
	b=H4q/sw45S1l3bf+tBJypBT9QaNmVsAKUKdlDYi/T2u3/GGp5rTmhLX4xrUmp63c4Tb2+
	 SYVHa0+rUcRNB6W5N/MxP2S3Xv3H9aSa7P6LUTHrHmt5xnnPZbrfdLNdNxs+8rckRZN3H
	 FBrv/jWRa0Tqtdev4ZK70s4qmBZWtOh2se6hJMAXAFtVNDfJVJ8ItrdHPYMl0MvDgkG7L
	 nvL0IXqKQM5kug7cchms3UcmiJJkOXc43fSsK2wGgq1niDFL/gXyxlUXkg9vzsJTlLk44
	 ehfb00y4HZI1B6WirG/xWx6P+qQXSDkWshzeFkYZvd6wVDQve4gqkSmoGaDb+XN+5aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E0Jycne5ZgEoZ+MPSftIjFpB5/bSjuyDq7GxeWPBA7g=;
	b=FPBPXY9gZeOaGO2mwO3xLabGOV2EEuZW12ulqCGKnAQWFMdYaEgIaMucKFSG5DanrEb6
	 7m6IYiIlKSb2RHLznOJCL2tdxKrtNYjmxPtCuQWQfwe0AcInC18Urk1zFDgI3aU7RLy9a
	 SVJZP01IZnN8Ukijen+2+g0wjUQrkiqQg0T4NSquhsIEQQ98t4Cvjv+8dh7qqiXBYbknC
	 eGGLC0rCCuPLmN0wMr7lBkYcDFf/6I5+uOgAWRtXqaPJrSzhF39n0MCiGzfk3aCdIoMMS
	 6YLSJqy8fByF+0mPBowmdlq7zvFy5X7PWQ+qwD13x28xsyQkecQXAsAdIB2cI9p/X1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axMSc6fs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C662606A32E
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 12:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axMSc6fs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B82B1F00A04;
	Fri, 11 Dec 2026 12:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796993999;
	bh=E0Jycne5ZgEoZ+MPSftIjFpB5/bSjuyDq7GxeWPBA7g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=axMSc6fsoFGd8Clm02UVUNQmgzf47aT3PGskbm73BH787Nqr/vRkngsoPCMcejqnz
	 jbNw45VlktNkonEGu/jEXKuWKsRzDgOOpd2dRxhsnTo6OWxVflKkaaPTiuVcWVUOeO
	 Ujtv05q5X1kHptSjCOPLIq3dZQxSxVDV5QvF1hl6ISPn99RR9a4phESpaJw/pzrKqU
	 DeeK+4CeAzuh5vF99VqzYQzMjdwTxT1FFY9ZzipluG9t1UC1jg6jTlWJoPmbCqvxyw
	 CuKQ3OUnzjxEZC5qkSACeB+MMJP4h8joEQZq5nSL5IKwofY81YLW3DG/midlRsQfwe
	 ihIipUStZM3kQ==
Message-ID: <sashiko-outbox-263449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/15] ASoC: mediatek: mt8901: add SoundWire legacy
 machine driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211100320.55882-14-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
 <20261211100320.55882-14-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 12:59:59 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ASoC: mt8901: slab out-of-bounds read on soc_dais in
  create_sdw_dailinks()
- [Medium] ASoC: mt8901: soc_aux never assigned to card->aux_dev in
  dailink setup
- [Medium] ASoC: mt8901: dmic_settle_ms override delays non-DMIC capture
  streams
- [Medium] ASoC: mt8901: double-read TOCTOU of dmic_settle_ms can sleep
  UINT_MAX ms
- [Medium] ASoC: mt8901: create_sdw_dailink() ignores dai_info->init()
  errors
- [Medium] ASoC: mt8901: mt8901_card_remove() runs exit loop before card
  unregister
- [Low] ASoC: mt8901: mt8901_sdw_dmic_settle_ms() misidentifies codecs
  by DAI name
- [Low] ASoC: mt8901: initialize __free(kfree) pointers at allocation
  sites
--

commit 0b61e7c6959d68249e8dd521e53b4ef51fed8dc5
Author: Trevor Wu <trevor.wu@mediatek.com>

ASoC: mediatek: mt8901: add SoundWire legacy machine driver

This commit adds an ASoC machine driver for MediaTek MT8901 boards with
SoundWire codecs operating without a DSP, building front-end AFE and
back-end SoundWire DAI links from ACPI endpoints using the common SoundWire
utilities.

> diff --git a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c b/sound/s=
oc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
> new file mode 100644
> index 0000000000000..8b27474e795dd
> --- /dev/null
> +++ b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
> @@ -0,0 +1,609 @@

[ ... ]

> +static unsigned int mt8901_sdw_dmic_settle_ms(struct snd_soc_pcm_runtime=
 *rtd)
> +{
> +	struct snd_soc_dai_link *link =3D rtd->dai_link;
> +	struct asoc_sdw_codec_info *info;
> +	unsigned int settle =3D 0;
> +	unsigned int ms;
> +	int dai_index =3D 0;
> +	int i, j;
> +
> +	for (i =3D 0; i < link->num_codecs; i++) {
> +		info =3D asoc_sdw_find_codec_info_dai(link->codecs[i].dai_name,
> +						    &dai_index);
> +		if (!info ||
> +		    info->dais[dai_index].dai_type !=3D SOC_SDW_DAI_TYPE_MIC)
> +			continue;
> +		for (j =3D 0; j < ARRAY_SIZE(mt8901_sdw_dmic_settle); j++) {
> +			if (info->part_id =3D=3D
> +			    mt8901_sdw_dmic_settle[j].part_id) {
> +				ms =3D mt8901_sdw_dmic_settle[j].settle_ms;
> +				settle =3D max(settle, ms);
> +				break;
> +			}
> +		}
> +	}
> +	return settle;
> +}

[Severity: Low]
Can asoc_sdw_find_codec_info_dai() misidentify the codec when two codecs
share a DAI name?

asoc_sdw_find_codec_info_dai() linearly scans codec_info_list[] by dai_name
and returns the first match.  Because RT713 (part_id 0x713) shares
"rt712-sdca-aif3" with the earlier RT712 (0x712) entry, an RT713 board is
matched as RT712 and sleeps 100 ms on every capture start, and any future
entry for a codec sharing a DAI name with an earlier entry can never match.

Resolving part_id from the bound SoundWire device (or recording the settle
time from soc_end->codec_info->part_id during create_sdw_dailink()) avoids
the ambiguity.

> +/*
> + * SoundWire DMIC output needs time to settle after channels are enabled.
> + * Apply the delay between DMIC enable and memif trigger.
> + */
> +static int mt8901_sdw_trigger(struct snd_pcm_substream *substream, int c=
md)
> +{
> +	struct snd_soc_pcm_runtime *rtd =3D snd_soc_substream_to_rtd(substream);
> +	unsigned int settle;
> +	int ret;
> +
> +	ret =3D asoc_sdw_trigger(substream, cmd);
> +	if (ret)
> +		return ret;
> +
> +	if (cmd =3D=3D SNDRV_PCM_TRIGGER_START &&
> +	    substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE) {
> +		settle =3D mt8901_sdw_dmic_settle_ms(rtd);
> +
> +		if (dmic_settle_ms >=3D 0)
> +			settle =3D dmic_settle_ms;
> +		if (settle)
> +			msleep(settle);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
When dmic_settle_ms is set to a positive value, does this also delay
non-DMIC capture streams?

sdw_ops is used on every SoundWire backend link, and
mt8901_sdw_dmic_settle_ms() returns 0 for both non-DMIC links and unlisted
DMIC codecs.  Unconditionally overriding settle with dmic_settle_ms sleeps
on headset mic (SOC_SDW_DAI_TYPE_JACK) and smart amp feedback
(SOC_SDW_DAI_TYPE_AMP) capture starts as well, while holding the PCM stream
mutexes.

[Severity: Medium]
Can a concurrent sysfs write to dmic_settle_ms cause msleep() to sleep for
UINT_MAX milliseconds?

dmic_settle_ms is exposed as a writable 0644 signed int module parameter
and read twice without READ_ONCE() before converting to unsigned int:

CPU0 (capture trigger)            CPU1 (sysfs write)
mt8901_sdw_trigger()
  if (dmic_settle_ms >=3D 0)        /* reads e.g. 50 */
                                  param_set_int()
                                    dmic_settle_ms =3D -1
  settle =3D dmic_settle_ms;        /* reads -1 -> UINT_MAX */
  msleep(settle);                 <-- sleeps ~49.7 days

Sleeping uninterruptibly in msleep() while holding the FE and BE PCM stream
mutexes hangs the audio stream and blocks system suspend; param_set_int()
also imposes no upper bound on the delay.  Reading dmic_settle_ms once with
READ_ONCE() into a signed local (and bounding it or making the parameter
0444) avoids the wraparound and data race.

[ ... ]

> +		list_for_each_entry(soc_end, &soc_dai->endpoints, list) {
> +			if (soc_end->dai_info->init)
> +				soc_end->dai_info->init(card, *dai_links,
> +							soc_end->codec_info,
> +							playback);
> +		}

[Severity: Medium]
Should this check the return value of soc_end->dai_info->init()?

Callbacks such as asoc_sdw_rt_sdca_jack_init() and asoc_sdw_rt_amp_init()
return -EPROBE_DEFER when the SoundWire device is not yet registered on
sdw_bus_type, or a negative errno if device property attachment fails.
Ignoring -EPROBE_DEFER lets mt8901_card_probe() reach
devm_snd_soc_register_card(), where snd_soc_card_bind() queues the card on
unbound_list_head and converts -EPROBE_DEFER to 0, so probe succeeds and
dai_info->init() is never retried when the card later rebinds.

[ ... ]

> +static int soc_card_dai_links_create(struct snd_soc_card *card)
> +{
> +	struct device *dev =3D card->dev;
> +	int sdw_be_num =3D 0;
> +	struct asoc_sdw_mc_private *ctx =3D snd_soc_card_get_drvdata(card);
> +	struct asoc_sdw_endpoint *soc_ends __free(kfree) =3D NULL;
> +	struct asoc_sdw_dailink *soc_dais __free(kfree) =3D NULL;

[Severity: Low]
This isn't a bug, but per the Cleanup API conventions, soc_ends and
soc_dais should be defined and initialized at their kcalloc() call sites
rather than declared =3D NULL at the top of soc_card_dai_links_create().

[ ... ]

> +	/* One per DAI link, worst case is a DAI link for every endpoint */
> +	soc_dais =3D kcalloc(num_ends, sizeof(*soc_dais), GFP_KERNEL);
> +	if (!soc_dais)
> +		return -ENOMEM;

[Severity: High]
Can create_sdw_dailinks() read past the end of soc_dais?

asoc_sdw_parse_sdw_endpoints() calls asoc_sdw_find_dailink() for every
endpoint and sets initialised =3D true on a new slot for each non-aggregated
endpoint.  When no endpoints are aggregated (for example on a board with a
single multi-endpoint RT712VB codec), all num_ends entries are marked
initialised, leaving no zeroed terminator.

create_sdw_dailinks() then iterates with while (soc_dais->initialised) and
reads soc_dais[num_ends].initialised out of bounds; if the adjacent slab
byte is non-zero, it passes unowned heap memory to create_sdw_dailink().
Allocating num_ends + 1 elements avoids the out-of-bounds read.

[ ... ]

> +	soc_aux =3D devm_kcalloc(dev, num_aux, sizeof(*soc_aux), GFP_KERNEL);
> +	if (!soc_aux)
> +		return -ENOMEM;
> +
> +	ret =3D asoc_sdw_parse_sdw_endpoints(dev, ctx, soc_aux, soc_dais,
> +					   soc_ends, &num_confs);

[ ... ]

> +	card->codec_conf =3D codec_conf;
> +	card->num_configs =3D num_confs;
> +	card->dai_link =3D dai_links;
> +	card->num_links =3D num_links;

[Severity: Medium]
Are card->aux_dev and card->num_aux_devs missing here?

soc_aux is allocated and populated by asoc_sdw_parse_sdw_endpoints(), but
never assigned to the card.  On boards using an SDCA codec with auxiliary
devices (such as CS42L45), those auxiliary components are silently
discarded and never bound to the card.

[ ... ]

> +	/* Register the card */
> +	ret =3D devm_snd_soc_register_card(card->dev, card);
> +	if (ret) {
> +		dev_err_probe(card->dev, ret,
> +			      "snd_soc_register_card failed %d\n", ret);
> +		goto err_ret;
> +	}
> +
> +	platform_set_drvdata(pdev, card);
> +
> +	return 0;
> +
> +err_ret:
> +	asoc_sdw_mc_dailink_exit_loop(card);
> +	return ret;
> +}
> +
> +static void mt8901_card_remove(struct platform_device *pdev)
> +{
> +	struct snd_soc_card *card =3D platform_get_drvdata(pdev);
> +
> +	asoc_sdw_mc_dailink_exit_loop(card);
> +}

[Severity: Medium]
Does mt8901_card_remove() tear down codec state before the card is
unregistered?

devm_snd_soc_register_card() defers snd_soc_unregister_card() to devres
release, which runs after mt8901_card_remove().  Calling
asoc_sdw_mc_dailink_exit_loop() first drops SoundWire codec device
references, removes codec software nodes, and clears global rtd_init_done
while the card is still registered:

CPU0 (unbind)                     CPU1 (component register)
__device_release_driver()
  mt8901_card_remove()
    asoc_sdw_mc_dailink_exit_loop()
      /* clears rtd_init_done, removes swnodes */
                                  snd_soc_card_rebind()
                                    asoc_sdw_rtd_init()  <-- races teardown
  device_unbind_cleanup()
    snd_soc_unregister_card()

If snd_soc_card_rebind() runs in that window, asoc_sdw_rtd_init() races
with software-node teardown and can leave global rtd_init_done stuck set
after removal, breaking later probes.  Registering
asoc_sdw_mc_dailink_exit_loop() with devm_add_action_or_reset() before
devm_snd_soc_register_card() (or unregistering a non-devm card first in
mt8901_card_remove()) preserves LIFO teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100320.5588=
2-1-trevor.wu@mediatek.com?part=3D13
