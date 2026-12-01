Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094517;
	b=UTEC9y5BXU4ZFcECaKWXCvnS3hF4Ry6ion/Wh5+P9q4QIu7y3fDNZQFmdWYoKa97btEN
	 3UJ1z9UMVEPWbSecA4xqakbLRwx6AxrXbnb9sNAoVoXhfwTGtD4PWCqIHWLrl+aVbmFa6
	 D1j7kzr8DMUG0PaltTF/QFfJRLoOSoxNLdWNjAwMeDivoqMXFVKENQDmh+DoJiERZGxVM
	 TscswHelJ91DyXkfHe194WVjRu/wD+9hQJIav5Rcfc1CMU6qdvdrcQcZuGNHV7P9YhXvF
	 XjCGqbvx4dYjq8/JhOOeXEmts4++TGkbnlmxVuPEXT3EL7v76uaAZMP0eAiiFsXOMRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xVA/zPCEpPXUQlr56KmJQeSwb4yfIKv4GYSYz6Hux0I=;
	b=vGs5lBjjYj43eeWk5NKQjH6jMIl+Q9+MyvHj1kJXBDP78We/uTy6Wd1TjWvgJGqCiWfc
	 XkoR3+ndHu9+1vIfy4TWkUcGTyxNxNxlx9j5AZ6e8dJJoGmXR8KYEdjl3z+mvs1GNiPQp
	 PsAMAMhAH0nPqe+OcqFfbpFvA+59OvsuWEn+j1PC0qhF5T3Pod/L1z8Rfqa+dlVS5GwQy
	 0IhdxBa/dcduq2jhlgSftzBHOcR7JRVMxAczV1bUuYPkr0s7e6Lexw1vkaUCf5WxxdKwM
	 /ZqAjvte/aAtXOx3b5qf60NubkWBE/D5wgRA99zukL1bAbJvvlFuPlCMSiJkk41Pz7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoXHqBQp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BE9606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 03:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoXHqBQp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BF911F00893;
	Tue,  1 Dec 2026 03:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094517;
	bh=xVA/zPCEpPXUQlr56KmJQeSwb4yfIKv4GYSYz6Hux0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KoXHqBQphIjrYbRcBBwaF/nb/dTKz1uUqCD8X63HULGZ+eBPpwcnxOwV9AFRrP9o0
	 h3OsmSQJ8tm0lFLLPMZHIR4FNfdFkxGs4LkwmHv+OBVhv0ov2QM/8yKORDeOpG7rGv
	 +SnMj4IyiS2pe7Gw8xlRfDVTXU56P4uJiK6P0fRZDx7IOFYXYwMb2koaKrpm8KEXWx
	 6nqxYFjo98J/TcL1OEk9IcmAPrqNZalPOsBWGOZMbiFrHadkQzGYVyWduCovWuFOhe
	 EENj/OkfccT6xLrGwb+ak7DK+9iUJnvyuV7e9KD4xZnsrxnHCW9vbRI7rG/Q0jtSsZ
	 LM9J/ABBD5pMQ==
Message-ID: <sashiko-outbox-242403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] ASoC: sdw_utils: add SN622x codec_info and DAPM
 hooks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianghua Wang" <qianghua.wang@senarytech.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261201025636.60506-3-qianghua.wang@senarytech.com>
References: <20261201025636.60506-1-qianghua.wang@senarytech.com>
 <20261201025636.60506-3-qianghua.wang@senarytech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 03:08:36 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: sdw_utils: amp_exit refcount underflow and skipped
  rtd_init_done reset
- [Medium] ASoC: sdw_utils: hardcoded sn624x fallback in
  asoc_sdw_senary_dmic_rtd_init()
--

commit d30e9f295b29e6f872bab08cdf9991bdd8b978e4
Author: Qianghua Wang <qianghua.wang@senarytech.com>

ASoC: sdw_utils: add SN622x codec_info and DAPM hooks

This commit registers SoundWire codec_info_list entries and speaker DAPM
routes for Senary SN6220 and SN6224, and shares the Senary DMIC widgets,
controls, and routing helper across SN622x and SN624x.

> diff --git a/sound/soc/sdw_utils/soc_sdw_senary_dmic.c b/sound/soc/sdw_ut=
ils/soc_sdw_senary_dmic.c
> index 725f4658ec9c7..ab351a5c1ec9e 100644
> --- a/sound/soc/sdw_utils/soc_sdw_senary_dmic.c
> +++ b/sound/soc/sdw_utils/soc_sdw_senary_dmic.c
> @@ -24,17 +19,23 @@ int asoc_sdw_senary_dmic_rtd_init(struct snd_soc_pcm_=
runtime *rtd, struct snd_so
>  	struct snd_soc_card *card =3D rtd->card;
>  	struct snd_soc_dapm_context *dapm =3D snd_soc_card_to_dapm(card);
>  	struct snd_soc_component *component;
> +	struct snd_soc_dapm_route route;
> +	char *codec_dmic;
>  	char *mic_name;
>  	int ret;
> =20
>  	component =3D dai->component;
> =20
>  	if (component->name_prefix) {
> -		ret =3D snd_soc_dapm_add_routes(dapm, senary_dmic_map,
> -					      ARRAY_SIZE(senary_dmic_map));
> +		codec_dmic =3D devm_kasprintf(card->dev, GFP_KERNEL, "%s DMIC",
> +					    component->name_prefix);
> +		if (!codec_dmic)
> +			return -ENOMEM;
> +		route =3D (struct snd_soc_dapm_route){ codec_dmic, NULL, "Dmic" };
> +		ret =3D snd_soc_dapm_add_routes(dapm, &route, 1);
>  		mic_name =3D devm_kstrdup(card->dev, component->name_prefix, GFP_KERNE=
L);
>  	} else {
> -		dev_warn(card->dev, "sn624x dmic: component %s has no name_prefix\n",
> +		dev_warn(card->dev, "senary dmic: component %s has no name_prefix\n",
>  			 component->name);
>  		ret =3D snd_soc_dapm_add_routes(dapm, senary_dmic_map_bare,
>  					      ARRAY_SIZE(senary_dmic_map_bare));

[Severity: Medium]
Should the fallback branch below this derive mic_name from dai->name
instead of hardcoding "sn624x"?  When component->name_prefix is NULL on an
SN6220 or SN6224 system, this still sets mic_name to "sn624x" and appends
"mic:sn624x-dmic" to card->components, breaking UCM microphone matching.

> diff --git a/sound/soc/sdw_utils/soc_sdw_utils.c b/sound/soc/sdw_utils/so=
c_sdw_utils.c
> index b6acf7616d147..b048e9e115abb 100644
> --- a/sound/soc/sdw_utils/soc_sdw_utils.c
> +++ b/sound/soc/sdw_utils/soc_sdw_utils.c
[ ... ]
> @@ -1690,16 +1690,183 @@ struct asoc_sdw_codec_info codec_info_list[] =3D=
 {
[ ... ]
> +	/* SN6220, part_id 0x184c */
> +	{
> +		.vendor_id =3D 0x0496,
> +		.part_id =3D 0x184c,
> +		.name_prefix =3D "sn622x",
> +		.ignore_internal_dmic =3D true,
> +		.dais =3D {
> +			{
> +				.direction =3D {true, false},
> +				.dai_name =3D "sn622x-sdca-aif",
> +				.component_name =3D "sn622x",
> +				.dai_type =3D SOC_SDW_DAI_TYPE_AMP,
> +				.dailink =3D {SOC_SDW_AMP_OUT_DAI_ID, SOC_SDW_UNUSED_DAI_ID},
> +				.init =3D asoc_sdw_senary_amp_init,
> +				.exit =3D asoc_sdw_senary_amp_exit,
> +				.rtd_init =3D asoc_sdw_senary_sdca_spk_rtd_init,
> +				.controls =3D generic_spk_controls,
> +				.num_controls =3D ARRAY_SIZE(generic_spk_controls),
> +				.widgets =3D generic_spk_widgets,
> +				.num_widgets =3D ARRAY_SIZE(generic_spk_widgets),
> +				.quirk =3D SOC_SDW_CODEC_SPKR,
> +				.quirk_exclude =3D true,
> +			},
> +			{
> +				.direction =3D {false, true},
> +				.dai_name =3D "sn622x-sdca-aif2",
> +				.dai_type =3D SOC_SDW_DAI_TYPE_MIC,
> +				.dailink =3D {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
> +				.rtd_init =3D asoc_sdw_senary_dmic_rtd_init,
> +				.widgets =3D senary_dmic_widgets,
> +				.num_widgets =3D ARRAY_SIZE(senary_dmic_widgets),
> +				.controls =3D senary_dmic_controls,
> +				.num_controls =3D ARRAY_SIZE(senary_dmic_controls),
> +				.quirk =3D SOC_SDW_CODEC_MIC,
> +				.quirk_exclude =3D true,
> +			},
> +		},
> +		.dai_num =3D 2,
> +	},

[Severity: High]
Does wiring .exit =3D asoc_sdw_senary_amp_exit on dais[0] across all four
SN622x codec_info_list entries underflow ctx->amp_dev1 and ctx->amp_dev2
and skip resetting dais[1].rtd_init_done on card teardown?

asoc_sdw_mc_dailink_exit_loop() matches used DAIs by dai_name:

sound/soc/sdw_utils/soc_sdw_utils.c:asoc_sdw_mc_dailink_exit_loop() {
    ...
	for (i =3D 0; i < ctx->codec_info_list_count; i++) {
		for (j =3D 0; j < codec_info_list[i].dai_num; j++) {
			codec_info_list[i].dais[j].rtd_init_done =3D false;
			/* Check each dai in codec_info_lis to see if it is used in the link */
			if (!codec_info_list[i].dais[j].exit)
				continue;

			dai_link =3D asoc_sdw_mc_find_codec_dai_used(card,
							  codec_info_list[i].dais[j].dai_name);
			if (dai_link) {
				/* Do the .exit function if the codec dai is used in the link */
				ret =3D codec_info_list[i].dais[j].exit(card, dai_link);
				if (ret)
					dev_warn(card->dev,
						 "codec exit failed %d\n",
						 ret);
				break;
			}
		}
	}
}

Because all four SN622x entries share dais[0].dai_name =3D "sn622x-sdca-aif=
",
teardown matches dais[0] on every entry and calls asoc_sdw_senary_amp_exit()
four times.  Unlike asoc_sdw_rt_amp_exit(), asoc_sdw_senary_amp_exit() does
not clear ctx->amp_dev1 or ctx->amp_dev2 to NULL after calling
device_remove_software_node() and put_device(), so on systems with two
aggregated amplifiers it drops each device reference four times, causing a
refcount underflow and use-after-free.

In addition, hitting break at j =3D 0 on every SN622x entry skips j =3D 1
("sn622x-sdca-aif2"), leaving dais[1].rtd_init_done set to true so a
subsequent card probe skips DMIC widget, control, and route initialization.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201025636.6050=
6-1-qianghua.wang@senarytech.com?part=3D2
