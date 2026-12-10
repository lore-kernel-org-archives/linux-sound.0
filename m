Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916775;
	b=5gP2vRHI5sJA3Jgzpv6juMfCa1BTtowDqxF0Uy43Jl4T/3NyY8jnJ7YhqhneRsc7zxoF
	 HPX+Cl2ve8tpL+eoKJCh6t9fY6klI4qMIU9UTWuq8w5Qy0ahez4Q+MjK26chKhcwe+KDE
	 b4SLP9Vxqi7OjIxoicfVITk5QN77UVq1U4CG5W19SNgChh53hS6E5OqoAXQNCiLgTexwO
	 o3KQR7PsWupr8p3UgcgOx7ZH87I0j2JFOfjzJdNcELny4JWjIE55SfEMSm8CcR7LPBOil
	 6/5SYTJcXyVBGx/kF9Vm3n69yIs8kXyA5nskTMG+n8+wud/4U/iXf2ZUZRpJx9NIsVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916775;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8sLYXoDwUI7US/PCtNaLbXAX5kKooo9/j4eAltGvDhQ=;
	b=uNpvEoeeFSSZdFEDZGltGWiHI3vxMTGc3LApt8EFr6qMMmvMUoMnk/9PyT1cbzc/ZEjN
	 ZTjg/lifdNQiJlZLg7xzI3Q6sFwhjSczumxrsN1vUx72p/4d+s4jEBR5vVcHREbvDfGsZ
	 /2gplhPiq5Oz4O6EF6JYHq1eEMneh0dSbIwdv1aAMLz/XLHOLYGNC9bPXRN1jwy46sMTK
	 XF3zM5oCFBw8YM3wt+FewMyDbLjCVIpagvhKlcGN5uRkFeH3zgKJVTV8fofvp9xYHBcYU
	 OwNqXGOeWgI0hFxlYjWHT4tS9zwDEB8KjpJvGItgzCbZ6zy+XvF94Z9tZN66jAX32+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgpwAdXR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C339A606A325;
	Thu, 10 Dec 2026 15:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgpwAdXR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 608E61F0092B;
	Thu, 10 Dec 2026 15:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916775;
	bh=8sLYXoDwUI7US/PCtNaLbXAX5kKooo9/j4eAltGvDhQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SgpwAdXRbOnxmnXB+d99qUiF6WUpl3fR0krabIodp0HPFD84ujME475qNM+dA57lZ
	 OEkER+wmAtNLxU5J1pkKMRwAbnc8Hgmt4V7ExfIOfCJuUuCWtz3k1OGR6HjTWCPcvS
	 JFz8Y0MD7wYnXy074HXOWo3Aq+ruXiAcKfud/HyYNi+PGz9pltoEXzHmV6vewKSLSN
	 9dqfD02svrIbZrMeqwRXhQlwROeN28bRtMGJUg3UP/4flgsjv5UDV9pXbIuSLczsm9
	 1dN7S9YGabNcBZP7zVUGBgHGTAon+97q/E+EuCtBLI9ebqhNraC+mVxN1n8ZruBBtJ
	 xyjU47YRAhEeQ==
Message-ID: <sashiko-outbox-261468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/14] ASoC: qcom: sc8280xp: fix the lpass-cpu links
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-4-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
 <20261210-topic-sm8650-lpass-cpu-fixes-v1-4-b90ed214e5f3@linaro.org>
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
Date: Thu, 10 Dec 2026 15:32:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: qcom: undefined qcom_snd_is_wcd_jack_link() breaks
  common.c build
- [High] ASoC: qcom: sc8280xp: missing DP jack cleanup in
  sc8280xp_lpass_snd_exit()
- [Medium] ASoC: qcom: TOCTOU race in qcom_snd_is_lpass_cpu_dai_link()
  during probe
--

commit 7b2aeea1bfeb9bd85214782042c89a6009956e0f
Author: Neil Armstrong <neil.armstrong@linaro.org>

ASoC: qcom: sc8280xp: fix the lpass-cpu links handling

This commit adds qcom_snd_is_lpass_cpu_dai_link() to identify lpass-cpu
DAI links by looking up the "lpass-cpu" component on the CPU DAI device,
and uses it in sc8280xp_add_be_ops() to attach the lpass-cpu init, exit
and ops callbacks before the DSP branch.

> diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
> index 5a4c4dd1cb1cc..243660c17e975 100644
> --- a/sound/soc/qcom/common.c
> +++ b/sound/soc/qcom/common.c
[ ... ]
> @@ -366,6 +367,22 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
>  }
>  EXPORT_SYMBOL_GPL(qcom_snd_parse_of);
> =20
> +bool qcom_snd_is_lpass_cpu_dai_link(struct snd_soc_dai_link *link)
> +{
> +	struct platform_device *pdev;
> +	bool ret;
> +
> +	pdev =3D of_find_device_by_node(link->cpus->of_node);
> +	if (!pdev)
> +		return false;
> +
> +	ret =3D !!snd_soc_component_lookup(&pdev->dev, "lpass-cpu");
> +	put_device(&pdev->dev);
> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(qcom_snd_is_lpass_cpu_dai_link);

[Severity: Medium]
Can a concurrent lpass-cpu unbind during sc8280xp_platform_probe() leave
DSP callbacks permanently attached to lpass-cpu links?

No lock or device link spans qcom_snd_parse_of(), sc8280xp_add_be_ops(),
and devm_snd_soc_register_card():

CPU0                                    CPU1
sc8280xp_platform_probe()
  qcom_snd_parse_of()
                                        lpass-cpu unbind
                                          snd_soc_component_unregister()
  sc8280xp_add_be_ops()
    qcom_snd_is_lpass_cpu_dai_link()
      snd_soc_component_lookup() -> NULL  <-- falls through to DSP ops
  devm_snd_soc_register_card()
    snd_soc_card_bind() -> -EPROBE_DEFER
    list_add(&card->unbound_list, ...)
                                        lpass-cpu rebind
                                          snd_soc_card_rebind()

snd_soc_card_bind() turns -EPROBE_DEFER into 0 and queues the card on
unbound_list_head, so sc8280xp_platform_probe() does not retry and
sc8280xp_add_be_ops() never runs again when lpass-cpu rebinds.  The
overlapping qcom,lpass.h DAI IDs are then handled as DSP DAI IDs.

Dispatching on the existing qcom_snd_is_lpass_cpu_link(rtd) helper inside
the runtime callbacks (and setting be_hw_params_fixup only for
link->no_pcm) avoids the probe-time lookup race.

[ ... ]

> diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
> index ac3a807562c7b..ac211f01caec2 100644
> --- a/sound/soc/qcom/sc8280xp.c
> +++ b/sound/soc/qcom/sc8280xp.c
> @@ -660,6 +660,18 @@ static void sc8280xp_add_be_ops(struct snd_soc_card =
*card)
>  	int i;
> =20
>  	for_each_card_prelinks(card, i, link) {
> +		/*
> +		 * lpass-cpu links are plain CPU <-> codec links like the
> +		 * Shikra QAIF ones, but their cpu dai ids overlap with the
> +		 * DSP ones.
> +		 */
> +		if (qcom_snd_is_lpass_cpu_dai_link(link)) {
> +			link->init =3D sc8280xp_lpass_snd_init;
> +			link->exit =3D sc8280xp_lpass_snd_exit;
> +			link->ops =3D &sc8280xp_lpass_ops;
> +			continue;
> +		}

[Severity: High]
Does sound/soc/qcom/common.c still fail to build because
qcom_snd_wcd_jack_cleanup() calls an undefined qcom_snd_is_wcd_jack_link()?

Commit "ASoC: qcom: sc8280xp: cleanup the WCD headset jack on exit"
introduced qcom_snd_wcd_jack_cleanup() calling qcom_snd_is_wcd_jack_link()
(invoked here via sc8280xp_lpass_snd_exit()), which is neither declared nor
defined anywhere in the tree.  This breaks compilation whenever
CONFIG_SND_SOC_QCOM_COMMON is enabled.

[Severity: High]
Does sc8280xp_lpass_snd_exit() leave hdmi-codec's hcp->jack dangling on
LPASS_DP_RX links, causing a use-after-free on card rebind?

sc8280xp_lpass_snd_init() attaches &data->dp_jack[0] via
qcom_snd_dp_jack_setup(), while sc8280xp_lpass_snd_exit() only cleans up
the WCD jack.  On card unbind, hdmi_remove() does not clear hcp->jack and
snd_card_free() frees data->dp_jack[0].jack (and platform device unbind
also frees data).

When the card rebinds, snd_soc_card_bind() calls
snd_soc_card_link_components_probe() before link->init runs.  hdmi_probe()
hooks plugged_cb via drm_connector_hdmi_audio_hook_plugged_cb(), which
synchronously calls hdmi_codec_jack_report(); if the DisplayPort plug state
changed while unbound, snd_soc_jack_report() dereferences the freed jack.

Detaching the DP jack with snd_soc_component_set_jack(..., NULL, NULL) in
sc8280xp_lpass_snd_exit() (and similarly in sc8280xp_snd_exit() for DSP DP
links) avoids the dangling pointer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-sm86=
50-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org?part=3D4
