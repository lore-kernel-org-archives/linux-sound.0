Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814127;
	b=dbrcilqUqKu5QiAPM7R43XMQ6b0/ZcsGwp3w7UVW6aTa9w5UTXdpI8zeyS7/doQBUTTe
	 e4+WcnfZd4+EL++lF949sYLl+SBbremKgzN7vpK+Fmm09mxRf6eyVwdV0JO1/DwSxL5m/
	 +geDoZ7QXCMQFX5V4XXLdRw6FYtMpwDyFl0jRMT82vBgX4XXIf3rNrBxx6KXT/N9LWE1R
	 IMP7Grzd88H6PmxzA1wL5M9SuBIOOYzwfikc9XczUW/TjnkBxMprCKvUh/weZXubEtqeK
	 8uDqy/ZX9OEAyONa0NzxiVEOMdP09/wiJAif1RtEwa25zpXqAUku1ovSmAVR6bGUQ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c5AOfpMzAGDEjFw4DiIjDaO1w/SblxEr4LKZRL/is6M=;
	b=F6utiYAoDYoqwXQQpeS+O7hw/YPqE6LLOrQ2dQegUDhhz++AUWaPbGJoBQanFCzE6Rh4
	 B9RBG1Lq3rSK/2uT37QftmOrubi9hQbKchZ6LIXBK7NguyecYu+KXBtVtUA8kSZlKZ1SW
	 WTT+Pc+xJtSXp186i5BEXUC0EMzqRJB3pn4sxEEteUxs8ouk1JS1QCPTsx/sZMpb5NGpi
	 HTEHp8YkmSxfVXAo3CWKhNr/P08oUfWOv9x8J34HxyqIGXR/8smwjxUDHfTInLBbFucZj
	 L+QrUz6siIB0bOFj+i6b7+d/IUvo3bdmB9qcPTMb8BHOWYb2WSxmmfMo6TxwhrucnPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJYO57Zx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F870606A31A;
	Mon, 21 Dec 2026 00:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJYO57Zx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D621F000D9;
	Mon, 21 Dec 2026 00:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814126;
	bh=c5AOfpMzAGDEjFw4DiIjDaO1w/SblxEr4LKZRL/is6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BJYO57ZxIzR5iLqKpcuapZ28U9k+CaILLGIeEpXMUPf3yyZ9t5WuN0cM538mq6ghV
	 hqfkf5e6LDwRYd+IpLySJwClhH/Thp+JYm2uyfNnJf0zgqpC7pNOYG4RwLDNiuzIbT
	 8iB0YKdeAnxcewqC6cEQ4v6Z8YZgcsT9l7Uhgd17BrvHRAF2hdF/VIjrO/68ZXkMq/
	 cV7fvQ7wf7KbzDmDeMTFodtpHZE32SfcAPmvxFxIkiFopvArMsYJyNjcXRISB9JT8v
	 wiyFgV5VI6ZmYwMWWWsvrCT5azV8JELOHkv2sVGuYG/CFmoDedjnW/3k4aeQ/ZRPXA
	 r1+FauoFuCPvg==
Message-ID: <sashiko-outbox-280786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] ASoC: codecs: Add Maxim MAX98505 speaker
 amplifier support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-asoc-max98505-v3-2-a27a0e27bdfd@gmail.com>
References: <20261221-asoc-max98505-v3-0-a27a0e27bdfd@gmail.com>
 <20261221-asoc-max98505-v3-2-a27a0e27bdfd@gmail.com>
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
Date: Mon, 21 Dec 2026 00:48:46 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: max98505: external MCLK lifecycle in DAI ops mismatches
  DAPM and suspend
- [Medium] ASoC: max98505: max98505_suspend() leaves active amplifier
  enabled
- [Medium] ASoC: max98505: max98505_resume() error path corrupts cache
  and active state
- [Low] ASoC: max98505: max98505_resume() mixes guard(mutex) with goto
  error handling
--

commit bc14758e9c32a27a428edebde5773c98c4f8f050
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

ASoC: codecs: Add Maxim MAX98505 speaker amplifier support

This commit adds an ASoC codec driver for the Maxim MAX98505 I2C Class-D
mono speaker amplifier with I2S playback, optional external MCLK or BCLK
clocking, speaker volume control, and system suspend/resume support.

> diff --git a/sound/soc/codecs/max98505.c b/sound/soc/codecs/max98505.c
> new file mode 100644
> index 0000000000000..6889f04dc0aea
> --- /dev/null
> +++ b/sound/soc/codecs/max98505.c

[ ... ]

> +static int max98505_startup(struct snd_pcm_substream *substream,
> +			    struct snd_soc_dai *dai)
> +{
> +	struct max98505_priv *max98505 =3D snd_soc_component_get_drvdata(dai->c=
omponent);
> +
> +	return clk_prepare_enable(max98505->mclk);
> +}
> +
> +static void max98505_shutdown(struct snd_pcm_substream *substream,
> +			      struct snd_soc_dai *dai)
> +{
> +	struct max98505_priv *max98505 =3D snd_soc_component_get_drvdata(dai->c=
omponent);
> +
> +	clk_disable_unprepare(max98505->mclk);
> +}

[Severity: Medium]
Can managing max98505->mclk in DAI startup/shutdown cut MCLK before the
amplifier powers down, and leave MCLK enabled during system suspend?

On DPCM links, dpcm_fe_dai_shutdown() runs dpcm_be_dai_shutdown() before
dpcm_dapm_stream_event() stops the stream (and links using pmdown_time
similarly defer DAPM power-down), so max98505_shutdown() gates off MCLK
before max98505_amp_disable() ramps the gain to mute and clears
MAX98505_R038_GLOBAL_ENABLE.

During system suspend with an open PCM stream, snd_soc_suspend() powers
down DAPM without calling dai->ops->shutdown(), and max98505_suspend()
does not disable max98505->mclk, leaving the clock enabled across suspend.
Coupling MCLK to DAPM (for example via a DAPM clock supply or inside
max98505_amp_enable()/max98505_amp_disable()) would keep the clock aligned
with the amplifier power state.

[ ... ]

> +static int max98505_suspend(struct device *dev)
> +{
> +	struct max98505_priv *max98505 =3D dev_get_drvdata(dev);
> +
> +	guard(mutex)(&max98505->lock);
> +	regcache_cache_only(max98505->regmap, true);
> +	regcache_mark_dirty(max98505->regmap);
> +
> +	return 0;
> +}

[Severity: Medium]
Does max98505_suspend() leave MAX98505_R038_GLOBAL_ENABLE asserted in
hardware when the amplifier is active?

If max98505_suspend() runs while max98505->active is true (such as on an
ignore_suspend path or when the I2C device suspends before
snd_soc_suspend()), switching regmap to cache_only without muting and
clearing MAX98505_R038_GLOBAL_ENABLE causes any subsequent write to that
volatile register to be dropped by _regmap_write().  When supplies stay
powered across suspend, max98505_resume() then reprograms cached clock,
format, filter, and gain registers via regcache_sync() while the amplifier
is still globally enabled.

> +static int max98505_resume(struct device *dev)
> +{
> +	struct max98505_priv *max98505 =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	guard(mutex)(&max98505->lock);
> +	regcache_cache_only(max98505->regmap, false);
> +	ret =3D regcache_sync(max98505->regmap);
> +	if (ret)
> +		goto err;
> +
> +	/* Restore the volatile global enable last for a live audio path. */
> +	if (max98505->active) {
> +		ret =3D regmap_write(max98505->regmap, MAX98505_R038_GLOBAL_ENABLE,
> +				   MAX98505_EN_MASK);
> +		if (ret)
> +			goto err;
> +	}
> +
> +	return 0;
> +
> +err:
> +	max98505_amp_disable(max98505);
> +	regcache_mark_dirty(max98505->regmap);
> +	return ret;
> +}

[Severity: Medium]
Can the error path in max98505_resume() overwrite cached gain and
block-enable registers with zero and desynchronize max98505->active?

When regcache_sync() or the MAX98505_R038_GLOBAL_ENABLE write fails while
max98505->active is true, max98505_amp_disable() writes zero to
MAX98505_R02D_GAIN and MAX98505_R036_BLOCK_ENABLE.  Because
_regmap_write() updates the cache before performing I2C I/O, even failed
transfers clobber those cached register values.

If the MAX98505_R038_GLOBAL_ENABLE clear in max98505_amp_disable() also
fails, max98505->active stays true while the cache stores muted gain and
disabled blocks, so a later resume leaves the speaker silent.  If it
succeeds, max98505->active is cleared while DAPM still treats Speaker Amp
as powered on, so max98505_spk_vol_put() skips hardware updates until DAPM
cycles.

[Severity: Low]
This isn't a bug, but max98505_resume() mixes guard(mutex) with goto error
handling.  Per the Cleanup API conventions, newly added functions should
avoid mixing scope-based cleanup helpers with goto labels (for instance by
handling error recovery inline or using explicit
mutex_lock()/mutex_unlock()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-asoc-max98=
505-v3-0-a27a0e27bdfd@gmail.com?part=3D2
