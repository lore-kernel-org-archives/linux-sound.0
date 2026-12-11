Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994699;
	b=MumvQdY9+GS0myLMLeoAyG2QTvQePu7lu3tBlFOVrz/qie/58X804JsMS66eLFm1cGMF
	 1sktbWgDHZQACpUZv2QCZ4vkOz1fRn1vgnsFZPIeRZG6KSUaZ+orRx8V+MKxY9RiTNnQ9
	 /PAIEkHYtQo7T4/KTWYksWP3n4ryhmdeD3t+cueLxqKCNg0KFvaJ5M9cX2m32zq4EU5+K
	 OaJAFX0bBUrND8+dYv+0K3V+5Q5ps2O0vlPYbGRdVXO/KwdUkJ1zEgy2Ft7wLjronRwUL
	 J0/2VLaAl5vbKqAC23sx8sht6OFaR2ysIRH16MI6m/k2M0MienARViHXEguKHq+wSkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=36LtHI6kgwxoa/13/beMdzJow5SZUnuuJGnotMEC2u4=;
	b=qjbFfJ31VjBQnNPzuZfwXO7A2HHAAIFYBrhDwTkNZEudxYpXzy4ohIr5xwwwIf28w1od
	 mMAupbhh4/wwmUZlA4AUNbB060KubZvJ1focOPrDiGlRFuKVjSlSRPtZIplaaDpgcFyFN
	 e5ksgl2mQFYALrOaa7nTNjn1TI9XDjsMxE6IUeEsgrcUSAecZ6L0gz36NVMoSuRyKpa4W
	 6wOSIpt/U36ICE5NL0GXMObfZk8FAJGSB8Ur4w6FG9DjU3B0J4adGrweJyU0R4wxWICwc
	 99R8OUXthQNsziAw4x3fH9COIz8Y1v7A+bYoYU8Cl63KzD4CBn92NQqbjruuE8XVsIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2Da7T1F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FE5606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 13:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2Da7T1F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E5021F0092B;
	Fri, 11 Dec 2026 13:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994698;
	bh=36LtHI6kgwxoa/13/beMdzJow5SZUnuuJGnotMEC2u4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f2Da7T1F7oJO6A8jXdllJZA3wDEP5XN3qYjoVRWtWwabwdqOiAMyEc0rs0mO/xPXc
	 6Rw7uOqlEN2THsUalK4xznGQiHpooXIloGsSAuaRNx2O314pWKotv/q/Nc9AaVlPFZ
	 ojEPK981BcFxz49fwHm+WYLXsOh1il1OQzE9uQTXNoMa07CBAmr3fxSMfZPJHm6uU8
	 AMXWuQ9FQoNn/U5YLXPFX2QlTikr4fgvnu6KDQqsFlObcxZokQxuNLzhajKWzHGBpv
	 6PCA/eXm3UPUjOqBFV7CIahdwoof83wJAt544f++sotb2Dtx8ROEXbH58Ed5eoLvdX
	 hzTVeWVOSl1qQ==
Message-ID: <sashiko-outbox-263476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/15] ASoC: mediatek: mt8901: set the card SSID from
 the machine parameters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211100320.55882-15-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
 <20261211100320.55882-15-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 13:11:38 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ASoC: mediatek: mt8901: out-of-bounds read on soc_dais in
  create_sdw_dailinks()
- [Medium] ASoC: mediatek: mt8901: card SSID setter is a no-op when
  CONFIG_PCI is disabled
- [Medium] ASoC: mediatek: mt8901: soc_aux allocated and populated but
  never assigned
- [Medium] ASoC: mediatek: mt8901: create_sdw_dailink() ignores
  dai_info->init() errors
- [Medium] ASoC: mt8901: snd_soc_card_set_pci_ssid() is a no-op under
  !CONFIG_PCI
--

commit 1d97c00778c005fd1225b01bb4da18842bd0e8d4
Author: Trevor Wu <trevor.wu@mediatek.com>

ASoC: mediatek: mt8901: set the card SSID from the machine parameters

This commit passes the OEM subsystem vendor and device IDs from
mach->mach_params to the ASoC card via snd_soc_card_set_pci_ssid() when
subsystem_id_set is true.

> diff --git a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c b/sound/s=
oc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
> index 8b27474e795dd..5b57c6bae878f 100644
> --- a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
> +++ b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c

[ ... ]

> @@ -534,6 +535,10 @@ static int mt8901_card_probe(struct platform_device =
*pdev)
>  	card->num_dapm_routes =3D ARRAY_SIZE(mt8901_card_routes);
> =20
>  	snd_soc_card_set_drvdata(card, ctx);
> +	if (mach->mach_params.subsystem_id_set)
> +		snd_soc_card_set_pci_ssid(card,
> +					  mach->mach_params.subsystem_vendor,
> +					  mach->mach_params.subsystem_device);
> =20
>  	/* reset amp_num to ensure amp_num++ starts from 0 in each probe */
>  	for (i =3D 0; i < ctx->codec_info_list_count; i++)

[Severity: Medium]
Does snd_soc_card_set_pci_ssid() silently become a no-op when CONFIG_PCI
is disabled?

In include/sound/soc.h and include/sound/soc-card.h, the card's
pci_subsystem_vendor, pci_subsystem_device, and pci_subsystem_set fields
along with snd_soc_card_set_pci_ssid() and snd_soc_card_get_pci_ssid() are
guarded by CONFIG_PCI.  On an arm64 ACPI build with CONFIG_PCI=3Dn, the
setter does nothing and snd_soc_card_get_pci_ssid() returns -ENOENT, so
cs35l56_set_fw_name() falls back to untuned ROM firmware.

Should the CONFIG_PCI guard in include/sound/soc.h and
include/sound/soc-card.h be removed or broadened to
CONFIG_PCI || CONFIG_ACPI?

[Severity: High]
In commit "ASoC: mediatek: mt8901: add SoundWire legacy machine driver"
earlier in this series, can create_sdw_dailinks() read past the end of
soc_dais?

soc_card_dai_links_create() allocates exactly num_ends entries without a
trailing zeroed sentinel, while create_sdw_dailinks() terminates only on
!soc_dais->initialised:

sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c:soc_card_dai_links_creat=
e() {
    ...
	soc_dais =3D kcalloc(num_ends, sizeof(*soc_dais), GFP_KERNEL);
    ...
}

sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c:create_sdw_dailinks() {
    ...
	while (soc_dais->initialised) {
    ...
		soc_dais++;
	}
}

When no endpoints are aggregated, asoc_sdw_find_dailink() marks all
num_ends entries initialised, so the final iteration reads
soc_dais[num_ends].initialised out of bounds.  Allocating num_ends + 1
entries (or bounding the loop with num_ends) would avoid this.

[Severity: Medium]
Also from commit "ASoC: mediatek: mt8901: add SoundWire legacy machine
driver", does soc_card_dai_links_create() discard soc_aux without
assigning it to the card?

soc_card_dai_links_create() allocates soc_aux with devm_kcalloc() and
populates it via asoc_sdw_parse_sdw_endpoints(), but never sets
card->aux_dev =3D soc_aux or card->num_aux_devs =3D num_aux.  On boards usi=
ng
an SDCA codec with aux_num > 0, those auxiliary components will never be
bound to the card.

[Severity: Medium]
Also from commit "ASoC: mediatek: mt8901: add SoundWire legacy machine
driver", does create_sdw_dailink() ignore errors returned by
soc_end->dai_info->init()?

sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c:create_sdw_dailink() {
    ...
		list_for_each_entry(soc_end, &soc_dai->endpoints, list) {
			if (soc_end->dai_info->init)
				soc_end->dai_info->init(card, *dai_links,
							soc_end->codec_info,
							playback);
		}
    ...
}

Callbacks such as asoc_sdw_rt_sdca_jack_init() and asoc_sdw_rt_amp_init()
return -EPROBE_DEFER when the SoundWire device is not found yet, or
negative errnos when adding device properties fails.  Ignoring the return
value allows devm_snd_soc_register_card() to proceed with missing codec
device properties instead of deferring or failing probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100320.5588=
2-1-trevor.wu@mediatek.com?part=3D14
