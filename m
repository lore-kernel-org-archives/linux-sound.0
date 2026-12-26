Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286845;
	b=rjpQRCnvN5mXnx2fiAxsT/l54jJOpjYYApZHDNw2WYsjhwb+TXomzb+wltLnaEu2CoDT
	 rrl27UkwYHq1NUfXAomlAFzUcpriUlCNpp/HCez0gNft9FFsV/A9ufctpG912MgQHgxlG
	 ieOSPP+tvaYDzG5lha2tnHeMM9ZVgz1kzTrTIppHteUFero2iw/yZJDYjskOjlSE6tOwb
	 o4SsnpB1K9zSzyoyu4lAZqN1rsIum7xCYHJoNu9Zmq8ajUBpy0PwP7MxZ/G5iKQZehdfN
	 vzK2kiv9QcQUndXZH4rispHPJ1LfjIdRsOILgmP6iQPTFn/aW4W7lTPLDj2KSSUa+Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WRq0HFW4FqlTh5SfVDr/LFPD+8BOxWGO4QFT2Am2tSg=;
	b=zFsodUW9FWHlrgKnqKesXtyYUjeb00l4h6seYW5GI/m2d7ArbkuIn+LJBqZ4udhc8u3S
	 gX1DV22nx4gRcW5PBguqws/JaV8A5HExhqa2WOacUuHazS3Rw3mV4h+cg5ovkpBnDhAZl
	 p92T2JWKAd5fBslvmGkLNcw7Tx1tBZp+I+KwrBp6whZ8hUzZJ7OJsekLoLmf2l8OBG4SB
	 Cz7ExHlzhg5etc7/9JSq/NeufMFSQ/eCvlh2Lrn2P3Fst+UU/s6fP5t1t7/FZWE74iFf9
	 SlW/+tqvQpZA54HWVex0RAmWEOVgeZgdHIJaLJ45eJso/3fyvfMfMEAlR3vhJrMR2Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GQQ/e0/I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F34606A31A;
	Sat, 26 Dec 2026 12:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQQ/e0/I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0241F000D9;
	Sat, 26 Dec 2026 12:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286845;
	bh=WRq0HFW4FqlTh5SfVDr/LFPD+8BOxWGO4QFT2Am2tSg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GQQ/e0/IQ/mFwe+xqMeXH2x0Xyj+hyPPzNKKGLeFeUBgT0h3whCviIhBKwIwT7uAd
	 MdxQm0rOaSBD+UcFnxM7fieVc/SO5uiRgR6wa00esMIgCSj1XqTaLCxzNLrK5KQtn+
	 TMG7kIHeRYG2+854OnmEjLMJXmOzlUlw6M+MXTZr2H42rZ40zBT/o7CdwBkitm7t85
	 5BskaDgqWlHKT0LQ+/Agxv89Mqs+8EfoKcg96brid2GY8Zaq+oaBQdEwOdyHTCUdvv
	 mcPu6h34RtEeEoN4lmP4A467FIFPC0vJj0oV3JSnNh3oROObjvARvMMUhV34tHxIfE
	 iWSBhO9UWCnbw==
Message-ID: <sashiko-outbox-288909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] ASoC: codecs: Add Maxim MAX98505 speaker
 amplifier support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-asoc-max98505-v5-2-d1981aeb8303@gmail.com>
References: <20261226-asoc-max98505-v5-0-d1981aeb8303@gmail.com>
 <20261226-asoc-max98505-v5-2-d1981aeb8303@gmail.com>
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
Date: Sat, 26 Dec 2026 12:07:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: max98505: stuck hw_dirty skips volume writes after
  active DAI error
--

commit 5fe5e01739522fd7a8aef55e1447e9daef529810
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

ASoC: codecs: Add Maxim MAX98505 speaker amplifier support

This commit adds an ASoC codec driver for the Maxim MAX98505 Class-D mono
speaker amplifier over I2C, supporting I2S playback with MCLK or BCLK
clocking, speaker volume control, and DAPM/PM power management.

> diff --git a/sound/soc/codecs/max98505.c b/sound/soc/codecs/max98505.c
> new file mode 100644
> index 0000000000000..40e6d310dd26e
> --- /dev/null
> +++ b/sound/soc/codecs/max98505.c
> @@ -0,0 +1,884 @@

[ ... ]

> +static int max98505_spk_vol_put(struct snd_kcontrol *kcontrol,
> +				struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_soc_component *comp =3D snd_kcontrol_chip(kcontrol);
> +	struct max98505_priv *max98505 =3D snd_soc_component_get_drvdata(comp);
> +	long sel =3D ucontrol->value.integer.value[0];
> +	int ret;
> +
> +	if (sel < 0 || sel > 31)
> +		return -EINVAL;
> +
> +	guard(mutex)(&max98505->lock);
> +	if (max98505->volume =3D=3D sel)
> +		return 0;
> +
> +	if (max98505->dapm_on && max98505->active && !max98505->hw_dirty &&
> +	    !max98505->shutdown && !max98505->suspended) {
> +		ret =3D regmap_write_bits(max98505->regmap, MAX98505_R02D_GAIN,
> +					MAX98505_SPK_GAIN_MASK, sel);
> +		if (ret) {
> +			regcache_mark_dirty(max98505->regmap);
> +			return ret;
> +		}
> +	}
> +
> +	max98505->volume =3D sel;
> +	return 1;
> +}

[Severity: Medium]
Can a stuck max98505->hw_dirty cause max98505_spk_vol_put() to silently
skip writing MAX98505_R02D_GAIN while the amplifier stays active?

max98505_set_clock(), max98505_dai_set_fmt(), and max98505_dai_hw_params()
set max98505->hw_dirty =3D true on any regmap write error, but none of them
clear it or sync the dirty regcache on a later successful retry.  Only
max98505_quiesce() and max98505_amp_enable() clear hw_dirty.

On a DAI link with use_pmdown_time, snd_soc_dapm_stream_stop() defers
power-down to rtd->delayed_work.  If hw_params() fails transiently and is
retried with prepare() within pmdown_time, __soc_pcm_prepare() cancels the
delayed work, so max98505_amp_enable() never runs.

hw_dirty then stays true for the rest of the session: Speaker Volume
updates (including mute) return 1 without writing MAX98505_R02D_GAIN, and
dirty DAI registers stay unsynced.  Flushing regcache and clearing
hw_dirty on a successful active retry would avoid waiting for power-down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-asoc-max98=
505-v5-0-d1981aeb8303@gmail.com?part=3D2
