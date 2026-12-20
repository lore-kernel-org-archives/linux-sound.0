Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758603;
	b=WHrPpYP3ls6+TQW8Z8GOMu9GpZlXawyMQW9sdyK7Fyj3eE3ckuwA6EaU7qbdlsEa7PFb
	 deEfM/VjddL9I/FcAHn7dLXfklCS4GlBrGITtVqbo33k2NmwV7U9Qqv+BUFCqFIiMxgXo
	 RO8Iv2sCffGzUMcg21NAstSa0krBn/rPqBdivMEjSNBT/AdzHmc7ac3z3GddIUAVRwPOq
	 3UTVeiSK7jmYFmLXKrQ64mlar2N7XNdQBbuRPJW4DharNPs3rvVkAHCCws2/OWspxJ/7g
	 BiSC+5gY8Vol49lv7IfY2zn8FJ77vEidFc4MrzhT1oNItbZ8dZXB/jV1G6NAg+OeRHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758603;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0InlZA/xApDHZ8Vp04+wmfej86xkmB9wRiqXiQwG+vM=;
	b=O0z16Fwt2/Ls+BQFBr5R/RITPDtuFsnC4fwhRwtXuk2MC/lJmPVSk1u/S3pMGfjiJzaQ
	 COQYIknC6UZkgc0zi6dtEAJm0X2ssDNUKNXd+JyZg8hkfChEbP+g4rI7mMD4ZYl1r5m3B
	 AiFWTFRga6ZhFaGs7yyy30yRS0yn2VAHm6JgIBeyxndQWb06dygQHDA/8SLLRRkQ7+fga
	 n/L3HDLHtWzih7zZ5MarVL0aAeb74ruidit0xTYQjD2BocM6q143yJmURr0cw22eKWSAp
	 igep/9Uj/nOxFOJPN0QBKWj5o3Pm0/9rGOXGk1JQt5S92Ly0YxoexN0VWC/GgMo3NCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ei9Gbco1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8B3606A31A;
	Sun, 20 Dec 2026 09:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ei9Gbco1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B13051F000D9;
	Sun, 20 Dec 2026 09:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758602;
	bh=0InlZA/xApDHZ8Vp04+wmfej86xkmB9wRiqXiQwG+vM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ei9Gbco1Nu7YbFUzLcDDbLJEkFkO1BgmbSor4lK3MK3jtKHTQ5UOYaIAyL16y15Uc
	 AOt206+kcHkUoFFDTpZpe2/yzAPZUWWlvi2oHoJsxXucOy1ZETtCEt2D46iCYMDHUs
	 ff/7xeozeXBaMJVaEKuAC7O+C4mD3BuPxVy6gxJSFCKXsDcoEqOlokL5ygnT/LFwx0
	 XdUtQUm9SamdmWzGXSEH/MkEOkL8ySKbBT+pYj69roex5CBEPni+SYK8ICcE1voUWy
	 xVjVi+hYyxv9HkyUH259IOtFY0g4IapOB4e01MLFL3jfsl+RR4dHCb0kT71xP4I5Ig
	 vMdnYnijIH5tg==
Message-ID: <sashiko-outbox-280220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ASoC: codecs: Add Maxim MAX98505 speaker amplifier
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-asoc-max98505-v1-2-8ca5333fc93a@gmail.com>
References: <20261220-asoc-max98505-v1-0-8ca5333fc93a@gmail.com>
 <20261220-asoc-max98505-v1-2-8ca5333fc93a@gmail.com>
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
Date: Sun, 20 Dec 2026 09:23:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] ASoC: max98505: positional initializer in max98505_i2c_id table
- [Low] ASoC: max98505: mixing guard(mutex) and goto rollback in
  max98505_amp_event()
- [Low] ASoC: max98505: max98505_dai_set_sysclk() rejects freq 0 with
  -EINVAL
- [Low] ASoC: max98505: 64-bit truncation before range check in
  max98505_spk_vol_put()
--

commit b7b46187daa89a8c9765519b910254235398b992
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

ASoC: codecs: Add Maxim MAX98505 speaker amplifier support

This commit adds an ASoC codec driver for the Maxim MAX98505 Class-D
speaker amplifier over I2C, supporting I2S playback as a clock consumer,
speaker volume control, and DAPM power management.

> diff --git a/sound/soc/codecs/max98505.c b/sound/soc/codecs/max98505.c
> new file mode 100644
> index 0000000000000..08947baec4e0b
> --- /dev/null
> +++ b/sound/soc/codecs/max98505.c

[ ... ]

> +static int max98505_spk_vol_put(struct snd_kcontrol *kcontrol,
> +				struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_soc_component *comp =3D snd_kcontrol_chip(kcontrol);
> +	struct max98505_priv *max98505 =3D snd_soc_component_get_drvdata(comp);
> +	unsigned int sel =3D ucontrol->value.integer.value[0];
> +	int ret;
> +
> +	if (sel > 31)
> +		return -EINVAL;

[Severity: Low]
Can truncating ucontrol->value.integer.value[0] to unsigned int let
out-of-range 64-bit values bypass the bounds check?

With the default CONFIG_SND_CTL_INPUT_VALIDATION=3Dn, snd_ctl_elem_write()
passes the raw signed long straight to kctl->put().  On 64-bit kernels,
values whose lower 32 bits fall in 0..31 wrap into range and update
max98505->volume instead of returning -EINVAL.

Validating the value as a signed long against 0..31 before narrowing
avoids this.

[ ... ]

> +static int max98505_amp_event(struct snd_soc_dapm_widget *w,
> +			      struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct snd_soc_component *comp =3D snd_soc_dapm_to_component(w->dapm);
> +	struct max98505_priv *max98505 =3D snd_soc_component_get_drvdata(comp);
> +	unsigned int mask =3D MAX98505_BST_EN_MASK | MAX98505_SPK_EN_MASK;
> +	int ret;
> +
> +	guard(mutex)(&max98505->lock);
> +	if (event =3D=3D SND_SOC_DAPM_PRE_PMD)
> +		return max98505_amp_disable(max98505);
> +
> +	ret =3D regmap_update_bits(max98505->regmap, MAX98505_R02D_GAIN,
> +				 MAX98505_SPK_GAIN_MASK, max98505->volume);
> +	if (ret)
> +		goto rollback;
> +
> +	ret =3D regmap_update_bits(max98505->regmap, MAX98505_R036_BLOCK_ENABLE,
> +				 mask, mask);
> +	if (ret)
> +		goto rollback;
> +
> +	ret =3D regmap_write(max98505->regmap, MAX98505_R038_GLOBAL_ENABLE,
> +			   MAX98505_EN_MASK);
> +	if (ret)
> +		goto rollback;
> +
> +	max98505->active =3D true;
> +	return 0;
> +
> +rollback:
> +	if (max98505_amp_disable(max98505))
> +		dev_err(max98505->dev, "Failed to shut down amplifier\n");
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but max98505_amp_event() mixes guard(mutex) with
goto-based error unwinding in the same function.  Factoring the power-up
sequence into a helper or using explicit mutex_lock() and mutex_unlock()
avoids mixing cleanup styles.

[ ... ]

> +static int max98505_dai_set_sysclk(struct snd_soc_dai *dai, int clk_id,
> +				   unsigned int freq, int dir)
> +{
> +	struct max98505_priv *max98505 =3D
> +		snd_soc_component_get_drvdata(dai->component);
> +
> +	if (dir !=3D SND_SOC_CLOCK_IN || clk_id)
> +		return -EINVAL;
> +
> +	switch (freq) {
> +	case 6000000:
> +	case 11289600:
> +	case 12000000:
> +	case 12288000:
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	max98505->sysclk =3D freq;
> +	return 0;
> +}

[Severity: Low]
Should max98505_dai_set_sysclk() accept freq =3D=3D 0 as a no-op instead of
returning -EINVAL?

Machine drivers such as simple_util_shutdown() call
snd_soc_dai_set_sysclk(codec_dai, 0, 0, ...) on stream shutdown to reset
the clock.  Returning -EINVAL causes snd_soc_dai_set_sysclk() ->
snd_soc_ret() to log a spurious dev_err() on every stream close.

[ ... ]

> +static const struct i2c_device_id max98505_i2c_id[] =3D {
> +	{ "max98505" },
> +	{ }
> +};

[Severity: Low]
This isn't a bug, but new struct i2c_device_id entries should use named
initializers ({ .name =3D "max98505" }).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-asoc-max98=
505-v1-0-8ca5333fc93a@gmail.com?part=3D2
