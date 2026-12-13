Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156867;
	b=gZdHAyzYHZPWpTL/IQKXFKwkDqwvgrf8QYP8HJf+7X27SYoKfq6pCKASXyDhbxGcApuP
	 HqkS+2eGyxWde+2npYzmgtgwNaEZAK3jN/xd12zWIasUvzCFae2nNMY09dIsJqIQmVhig
	 uIQ+KYvzAR41JsfDoB+Wtup4301w7ymM2hyZkMI8WkiQQ2GFBatTLvfn7l4uPV66juT0A
	 A+d/QrvDvvXAc/mhewC8JiWL85vaa54mXk4NsTAz781WjKl1KOZGmHSXETXdBf7QlBTte
	 aov2wmR4cx/SJ0gXp2T/tTQAAm4CV+bg3Kef4l36nIO1tLvVsMwQEI4Z63LBmXRoChg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=blOkLcwmn9ypfPnGfQ6K7ilIeqEBUGSbuxPofzJ3E7I=;
	b=CrE/LDs6jVfjPdqEpIPc3N/dOjlVw5BsB0JSel5pR4iNA6GgybpYuUPHGGxwZ5rtXbin
	 S9PhYKCZKrKXEVOYFJrmwMLw2qX0jKdUgN47RtKyMlHZUYKoottfrBrZwy5km7xkq1f9k
	 7oPNyGkPJCIcfRMz1moO5m8/i1i+soXMMzixcdsyjf2hquEPry7NfN0OL+M7XfalC0DKy
	 xe+0zH/juh0nm+bu/QRQPTrADOlofaINhcLZvi8dU/VDmPVSJnrqYZ1geg8FtsQGZHxNA
	 LYUQgwWv9312VX27JndcjOFdaSi6w6nXKj2WMBC53JluDRGTx1ZsedMkE/XNoPnuhAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaKJF7uZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FD4606A68E;
	Sun, 13 Dec 2026 10:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaKJF7uZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415971F00936;
	Sun, 13 Dec 2026 10:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156867;
	bh=blOkLcwmn9ypfPnGfQ6K7ilIeqEBUGSbuxPofzJ3E7I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oaKJF7uZkmbAmYUyZlQS9k19xf5U8XOcQAPmoDlIoO9751HBpbHyKLZ/e7qqgVYPF
	 hn8/+gRBD5jPBTtpRy8onDJOSZNvuefU9oSLVhz/cxjuk55xrnbEZeu+JYtmcLMJmt
	 xNA2g3IGuulSFgWdNrEGfwDxn/Dc+R6JyPk9rdpCCfP6eaX/wmcA/1ctZgr7GBe6q9
	 mFxi3jA/cCwVnQCe78ILqXRbZ/pf3Oa/zVmDrpYYEIRSuPo3O4JBJ3reaaMmasmaIm
	 kD3ldx5j5D5AhAfF36MMQFqILiR8nCw8rLAyG7v6lnj3hnDDRn+tN6E8Vzeo9UwEn8
	 EH39eQDodijJA==
Message-ID: <sashiko-outbox-266617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/11] ASoC: codecs: Add MediaTek MT6338
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-audio-v1-9-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-9-686258d9d0d8@yahoo.com>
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
Date: Sun, 13 Dec 2026 10:14:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: mt6338: reverse restore re-enables PGA precharge on
  power-down
- [Medium] ASoC: mt6338: hardcoded board-specific MICBIAS0 voltage and
  fixed PGA gain
- [Low] ASoC: mt6338: missing endianness flag in mt6338_component
- [Low] ASoC: mt6338: omitted from SND_SOC_ALL_CODECS and unsorted in
  Kconfig/Makefile
--

commit ffbd4db76dcb6f2e8f9bed2d49b6a2a1e0f9d8d9
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: codecs: Add MediaTek MT6338

This commit adds an I2C ASoC codec driver for the MediaTek MT6338,
supporting analog microphone capture on AIN0 over MTKAIF.

> diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
> index f4f21560e5a3b..e09d8c5d03f76 100644
> --- a/sound/soc/codecs/Kconfig
> +++ b/sound/soc/codecs/Kconfig
> @@ -2959,6 +2959,16 @@ config SND_SOC_MT6358
>  	  Enable support for the platform which uses MT6358 as
>  	  external codec device.
> =20
> +config SND_SOC_MT6338
> +	tristate "MediaTek MT6338 analog microphone codec"
> +	depends on I2C
> +	select REGMAP_I2C
> +	help
> +	  Enable support for the MediaTek MT6338 audio codec, found on
> +	  boards with the MediaTek Dimensity 9000 (MT6983). Only analog
> +	  microphone capture is supported: the codec returns it to the AFE
> +	  of the SoC over the MTKAIF interface.

[Severity: Low]
Should SND_SOC_MT6338 also be added to the imply list under
SND_SOC_ALL_CODECS alongside the other MediaTek codecs?  Without it,
COMPILE_TEST builds that rely on SND_SOC_ALL_CODECS will not compile
mt6338.c.

Also, the new entries in Kconfig and Makefile are placed between MT6358
and MT6359 instead of before MT6351.

> diff --git a/sound/soc/codecs/mt6338.c b/sound/soc/codecs/mt6338.c
> new file mode 100644
> index 0000000000000..296920e397485
> --- /dev/null
> +++ b/sound/soc/codecs/mt6338.c

[ ... ]

> +	/* 50 kHz DCC clock and the board's 2.7 V microphone bias. */
> +	{ MT6338_DCCLK1_CFG1, 0xff, 0x20 },
> +	{ MT6338_DCCLK1_CFG0, 0xef, 0x61 },
> +	{ MT6338_DCCLK1_CFG2, BIT(4), BIT(4) },
> +	{ MT6338_MICBIAS_PULL, BIT(0), BIT(0) },
> +	{ MT6338_MICBIAS0_CFG, 0xff, 0x10 },
> +	{ MT6338_MICBIAS0, 0x7d, 0x71, 1000 },
> +
> +	/* AIN0 to left PGA, 12 dB gain, then left ADC. */
> +	{ MT6338_LEFT_PGA, 0xc7, MT6338_PGA_ENABLE | MT6338_PGA_DCC |
> +				 MT6338_PGA_PRECHARGE, 1000 },

[Severity: Medium]
Should the 2.7 V MICBIAS0 voltage be configured from Devicetree rather
than hardcoded in mt6338_ain0_settings[]?  Because the driver matches the
generic mediatek,mt6338 compatible string, applying a fixed 2.7 V bias can
overdrive or damage lower-voltage microphones on other MT6338 boards.
mt6357_parse_dt() handles this via mediatek,micbias0-microvolt.

Likewise, hardcoding the 12 dB left PGA gain in the power-up table
prevents userspace from adjusting capture gain through ALSA controls.

[ ... ]

> +	{ MT6338_LEFT_ADC, 0x7f, 0x46 | MT6338_ADC_ENABLE, 500 },
> +	{ MT6338_LEFT_PGA, MT6338_PGA_PRECHARGE, 0 },

[ ... ]

> +		while (codec->applied < ARRAY_SIZE(mt6338_ain0_settings)) {
> +			unsigned int index =3D codec->applied;
> +			const struct mt6338_setting *setting =3D &mt6338_ain0_settings[index];
> +
> +			ret =3D regmap_read(codec->regmap, setting->reg, &codec->saved[index]=
);
> +			if (ret)
> +				break;
> +			++codec->applied;
> +			ret =3D regmap_update_bits(codec->regmap, setting->reg,
> +						 setting->mask, setting->value);
> +			if (ret)
> +				break;
> +			if (setting->delay_us)
> +				fsleep(setting->delay_us);
> +		}
> +		if (!ret)
> +			return 0;
> +	} else if (!codec->applied) {
> +		return 0;
> +	}
> +
> +	while (codec->applied) {
> +		unsigned int index =3D --codec->applied;
> +		const struct mt6338_setting *setting =3D &mt6338_ain0_settings[index];
> +		int restore;
> +
> +		restore =3D regmap_update_bits(codec->regmap, setting->reg,
> +					     setting->mask, codec->saved[index]);
> +		if (!ret)
> +			ret =3D restore;
> +	}

[Severity: Medium]
Does the reverse restore loop re-enable MT6338_PGA_PRECHARGE on every
power-down?

Because MT6338_LEFT_PGA appears twice in mt6338_ain0_settings[], the
regmap_read() before the second entry saves the intermediate value written
by the first entry, with MT6338_PGA_PRECHARGE set.  On SND_SOC_DAPM_POST_PM=
D,
the reverse loop writes MT6338_PGA_PRECHARGE back to 1 while the PGA and
ADC are still active and keeps it asserted until the earlier entry is
restored.

Precharge is a power-up transient step that mt6358_amic_disable() keeps
cleared during shutdown; re-enabling it during teardown risks pop/click
noise and leaves it latched if the later restore of MT6338_LEFT_PGA fails.

[ ... ]

> +static const struct snd_soc_component_driver mt6338_component =3D {
> +	.dapm_widgets =3D mt6338_widgets,
> +	.num_dapm_widgets =3D ARRAY_SIZE(mt6338_widgets),
> +	.dapm_routes =3D mt6338_routes,
> +	.num_dapm_routes =3D ARRAY_SIZE(mt6338_routes),
> +};

[Severity: Low]
Should mt6338_component set .endianness =3D 1?  Without it,
snd_soc_component_register() does not populate big-endian PCM formats and
simple_component_is_codec() will not recognize MT6338 as a codec component
in simple-audio-card or audio-graph-card.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-audi=
o-v1-0-686258d9d0d8@yahoo.com?part=3D9
