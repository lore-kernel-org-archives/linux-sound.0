Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437773;
	b=HmxDlZDvYsdTcqlScpdaQGLxdaqh0tKvzkBNZi8KMBckFhaZwGlRHa8fBlR2gesy3QeJ
	 BUcEz1lL52GbTI///0ty1RlIPYG5Q8404nZvcOed/RtNm1+PSGyvEFPb/pj9GueLh/nZy
	 CIap+jaDBuHlK8eC4cfbzWRWXoTrQpfTC/DnHaZUral90EfDJyhkH3761eA+o9KuoABVl
	 T8ljYrVTZCDurgsCEVwoV9eZtlTSzglzRDM92AGlpAbzbNGPqO2IFO3FVHV8qvRNpAYZp
	 xmIM9VUkgkFQsZ9lYXFbAYyWfBBeYMwfDJrKTOUoOLu8DBT005c9KghLL19LsUbAcOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437773;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8Ol79Au7LJdpQYnAHTzm0RNqf3uBWAQbPlC8Y3kLxBY=;
	b=s21q111kn2UkRpVAWnUgPlYhrKqF7crpwzSQVIyqCc4eMV7tBMjJPITh9+UEzVzuG46S
	 5XkYnGPWaMUoFPQVNW9OIbSdL2czEEzcKd/r8IX1hI/nuaGfEoM+pY9fkFXcsw7sGSDBl
	 zPb5x/euf+4EuZwuHgK3laA7GHWrZqW+rlLq8Wv/ivAIIVZhmWax3Hx2v0xvFD/MCGiRE
	 kU+PRlFa24IGe6ciHD1qxqlkmU+0tH2D8rtxmUAVlDQYTJViiHSDsrrHKpnJWrylYTw1X
	 y2+oUgGqRgwWrMCtQukfcYSBEDyfmuCB8CB+QLvjhZoMClDoCNpz9IvURzueabyR0mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiF0WoOf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF35606A321;
	Wed, 16 Dec 2026 16:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiF0WoOf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFD1F1F00936;
	Wed, 16 Dec 2026 16:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437773;
	bh=8Ol79Au7LJdpQYnAHTzm0RNqf3uBWAQbPlC8Y3kLxBY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oiF0WoOf0i0NbNXpdUMz18gSld1fSbrzOgtZVZjXOYFpFx2Lb6AjKxfb7HPu1dbbE
	 QaPX0BcUfS5qYqcJ68gX3MrBuRdP4feHMHciYvZxIRBORidFmC9fZ5faJDBYGRdUB5
	 2PityY9AvNZ8ZszSu8OXciXMxvkHMaZKutbW1mMPBbWz+jP9SKN7JnqCDkr6x0On1B
	 SszizOGbzb/VhPhs9tocx0BOcfL+1TqOZYY1eLR71dty0rbv9m7woXZadcUQtrXEue
	 tGT9q5sLsiHYpemGrl+88oNkuXE+j231Jirla6J+PxGl+ODLjhYIWAXrCwVQvGpFYG
	 SAvLXQbanZN/w==
Message-ID: <sashiko-outbox-273440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/14] ASoC: codecs: Add MediaTek MT6338
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-aries-audio-v2-11-1bfa21fab238@yahoo.com>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
 <20261216-aries-audio-v2-11-1bfa21fab238@yahoo.com>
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
Date: Wed, 16 Dec 2026 16:16:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: mt6338: I2C restore error latches on-state in
  mt6338_capture_power()
--

commit faca980c94b6f5797c9e22aeb49532b1575e945c
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: codecs: Add MediaTek MT6338

This commit adds an I2C ASoC codec driver for MediaTek MT6338 analog
microphone capture over MTKAIF, along with Kconfig, Makefile, and
MAINTAINERS entries.

> diff --git a/sound/soc/codecs/mt6338.c b/sound/soc/codecs/mt6338.c
> new file mode 100644
> index 0000000000000..38f8d5f6e704f
> --- /dev/null
> +++ b/sound/soc/codecs/mt6338.c

[ ... ]

> +static int mt6338_capture_power(struct snd_soc_dapm_widget *widget,
> +				struct snd_kcontrol *control, int event)
> +{
> +	struct snd_soc_component *component =3D snd_soc_dapm_to_component(widge=
t->dapm);
> +	struct mt6338 *codec =3D snd_soc_component_get_drvdata(component);
> +	int ret =3D 0;
> +
> +	if (event =3D=3D SND_SOC_DAPM_PRE_PMU) {
> +		if (codec->applied)
> +			return 0;
> +
> +		ret =3D clk_prepare_enable(codec->clock);
> +		if (ret)
> +			return ret;
> +
> +		while (codec->applied < ARRAY_SIZE(mt6338_ain0_settings)) {
> +			unsigned int index =3D codec->applied;
> +			const struct mt6338_setting *setting =3D &mt6338_ain0_settings[index];
> +			unsigned int value =3D setting->value;
> +
> +			if (setting->reg =3D=3D MT6338_MICBIAS0)
> +				value |=3D FIELD_PREP(MT6338_MICBIAS0_VREF, codec->micbias0_vref);
> +
> +			ret =3D regmap_read(codec->regmap, setting->reg, &codec->saved[index]=
);
> +			if (ret)
> +				break;
> +			++codec->applied;
> +			ret =3D regmap_update_bits(codec->regmap, setting->reg,
> +						 setting->mask, value);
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
> +		if (setting->no_restore)
> +			continue;
> +		restore =3D regmap_update_bits(codec->regmap, setting->reg,
> +					     setting->mask, codec->saved[index]);
> +		if (!ret)
> +			ret =3D restore;
> +	}
> +
> +	clk_disable_unprepare(codec->clock);
> +	return ret;
> +}

[Severity: Medium]
Can a transient I2C error during power-down permanently latch the on-state
into codec->saved[]?

In the restore loop, codec->applied is decremented to 0 even when
regmap_update_bits() fails.  DAPM only logs the error from the widget event
and leaves the widget powered off while the failed register stays powered o=
n.

On the next SND_SOC_DAPM_PRE_PMU, codec->applied is 0, so regmap_read()
overwrites codec->saved[index] with those powered-on bits.  Every later
SND_SOC_DAPM_POST_PMD then writes the on-state back, leaving the block
powered on until a chip reset or reboot.

Saving the off-state baseline once at probe or writing explicit power-down
values would avoid latching a failed restore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-aries-audi=
o-v2-0-1bfa21fab238@yahoo.com?part=3D11
