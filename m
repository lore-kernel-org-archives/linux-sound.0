Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860617;
	b=OX5EbBCi+v6mO5bCkEqk2h29O80SFKzyKm/PK8jI7q38narY57YUtMyDC5KPbTrrKicc
	 a9KQNu5IN9fVx8sCu7Q3M8b38azxAk9NufOQc6o7qWzBJH47q6yylWoDto3W2BNbkcpRC
	 /qOatsQoAcyVf+gAkkVKWBMw/gBcT39La+SY8YrHaL9NHazhRV2+/VyJ0G/Jsf8D5k7oG
	 koWvfIfTPuwmB0pyZpopVPFGCAw8z0ochDdxGnG2lYXuB/S7+mcpUUDGKKDo8dlQJenUK
	 vAK2g1YX4tcfHuO9j2ne3BWV/D2B7grPhAqRFcg8txsztT/TwSwHtvt0N0B1Ys3MeBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HJOr2kYUDPr2YkctycVN4M/si0D8nJfLPmFTyqAN7GM=;
	b=Fq8B0AXXZNkNt8rtj06k778Ym5xUjCX8XFYGbPKTmlsTO/5BaJIWlhvVrr/yIeLMVfBl
	 1TN/3nF5F2z4IJ1siOAsAs78oeBHXkN7AFDaPmY2YZeF09HcbRxn7xrU2RZqkSiV8/LrK
	 vyU+2DERSw5bMgbUuL4F0OqHONWEQYjAwP2VqRwc21QoVNXuhQG4BJ4Kgkjf+1I8XEqg+
	 jjsVOhUcNk9eA5CDfJrM9Zk6Aivk9CkQFgX658Xe6AuHPwv+zZxqu3TXmanTXAA85x0NS
	 jb3L0KpDdGmzlaIpaLHmeLCN+vlAoSrV0nLUru8m5LGsUub4xpznsshZiRw78PbQGQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvaRezw2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E6E606A333;
	Mon, 21 Dec 2026 13:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvaRezw2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26D371F000D9;
	Mon, 21 Dec 2026 13:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860617;
	bh=HJOr2kYUDPr2YkctycVN4M/si0D8nJfLPmFTyqAN7GM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SvaRezw26i9tKOUqkrZPsBHVBTGzvAA5UGpeBI9GHbyxk64EY8Ps9/hfhDDOurwq2
	 3fmT2UR5NJD4NrfSvrJXqalW2G4/E1o4Rt5oyjjK2fKpib7VjpgFJfY9eDGaNabkIZ
	 N7c3FQDfMli6+FvTrlKlId3xMPzWhuFDru0t5D0U3qEVenVYdU862hcXuapxONa2Lp
	 vCJnp7OA2Ae3HaqH7f4DyukHWs/41+fsSVoINAFl/uDqAzBPMED+QzFe40EMmdVAMC
	 bRSv1Z572CvPIDhdyAezr1PxfSnjQm+zFitfaDYYX5Jba7gyXLTI4Wx71V53d3wa77
	 8mqRCiL3Wdphg==
Message-ID: <sashiko-outbox-281733@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] ASoC: codecs: Add Maxim MAX98505 speaker
 amplifier support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-asoc-max98505-v4-2-3acdd3927c97@gmail.com>
References: <20261221-asoc-max98505-v4-0-3acdd3927c97@gmail.com>
 <20261221-asoc-max98505-v4-2-3acdd3927c97@gmail.com>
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
Date: Mon, 21 Dec 2026 13:43:36 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ASoC: max98505: non-forced regmap_update_bits() skips retries
  after I2C error
- [Medium] ASoC: max98505: failed amp disable clears active and breaks
  suspend quiescing
- [Medium] ASoC: max98505: unlatched shutdown and premature .remove
  allow amp re-enable
- [Medium] ASoC: max98505: switching BCLK to MCLK while active leaves
  MCLK disabled
- [Medium] ASoC: max98505: missing lock in DAI configuration callbacks
--

commit 9d73b3b7a573c0ef71ea1df1e9ee8bd56d06195e
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

ASoC: codecs: Add Maxim MAX98505 speaker amplifier support

This commit adds an ASoC codec driver for the Maxim MAX98505 Class-D
speaker amplifier over I2C, including volume control, DAPM power
management, DAI clock and format setup, and system suspend/resume.

> diff --git a/sound/soc/codecs/max98505.c b/sound/soc/codecs/max98505.c
> new file mode 100644
> index 0000000000000..d1578caa4c0dc
> --- /dev/null
> +++ b/sound/soc/codecs/max98505.c

[ ... ]

> +static int max98505_amp_disable(struct max98505_priv *max98505)
> +{
> +	int ret, err;
> +
> +	ret =3D regmap_write_bits(max98505->regmap, MAX98505_R02D_GAIN,
> +				MAX98505_SPK_GAIN_MASK, 0);
> +	usleep_range(5000, 6000);
> +
> +	err =3D regmap_write(max98505->regmap, MAX98505_R038_GLOBAL_ENABLE, 0);
> +	ret =3D ret ?: err;
> +
> +	err =3D regmap_write_bits(max98505->regmap, MAX98505_R036_BLOCK_ENABLE,
> +				MAX98505_BST_EN_MASK | MAX98505_SPK_EN_MASK, 0);
> +	/* Keep the reference clock running until mute and power-down. */
> +	if (max98505->mclk_on) {
> +		clk_disable_unprepare(max98505->mclk);
> +		max98505->mclk_on =3D false;
> +	}
> +	max98505->active =3D false;
> +
> +	return ret ?: err;
> +}

[Severity: Medium]
Should max98505_amp_disable() keep active set and mark the cache dirty when
the I2C shutdown writes fail?

If an I2C transfer fails during DAPM PRE_PMD, dapm_seq_check_event() only
logs the error and moves on.  Unconditionally disabling max98505->mclk and
clearing max98505->active cuts the clock while the boost converter and
speaker output may still be enabled, and causes max98505_suspend() to skip
quiescing the amplifier before entering cache-only mode.

On a later max98505_resume() with dapm_on false, regcache_sync() also skips
MAX98505_R038_GLOBAL_ENABLE because it is volatile, leaving the hardware
enable bit set.

[ ... ]

> +static int max98505_set_clock(struct max98505_priv *max98505,
> +			      unsigned int rate, unsigned int ratio)
> +{
> +	unsigned long freq =3D max98505->sysclk;
> +	unsigned int clock, mdll, i;
> +	u16 n =3D 0, m =3D 0;
> +	u8 dai_sr =3D 8;
> +	bool found =3D false;
> +	int ret;
> +
> +	if (max98505->use_bclk) {
> +		if (freq && freq !=3D rate * ratio)
> +			return -EINVAL;

[Severity: Medium]
Can max98505_set_clock() race with max98505_dai_set_sysclk() on use_bclk
and sysclk?

max98505_dai_set_sysclk() updates both fields under max98505->lock, but
max98505_dai_hw_params() -> max98505_set_clock() never takes that lock.
Because soc_pcm_hw_params() holds only card->pcm_mutex while machine
drivers can call snd_soc_dai_set_sysclk() from DAPM callbacks under
card->dapm_mutex, the two can interleave across the sleeping I2C writes:

CPU0                                CPU1
soc_pcm_hw_params()                 DAPM callback
  max98505_dai_hw_params()
    max98505_set_clock()
      reads sysclk, use_bclk (true)
      writes R01B..R01F (I2C)
                                    max98505_dai_set_sysclk(..., 0, ...)
                                      lock(&max98505->lock)
                                      use_bclk =3D false
                                      unlock(&max98505->lock)
      reads use_bclk (false)
      writes R01A (MCLK)            <-- disagrees with R01B..R01F dividers

A torn read between sysclk and use_bclk can also fail hw_params() with
-EINVAL.  max98505_dai_set_bclk_ratio() likewise writes bclk_ratio
unlocked, and leaving max98505_dai_hw_params() and max98505_dai_set_fmt()
unlocked lets R01A..R020 updates interleave with max98505_amp_enable() or
suspend/resume.

Taking max98505->lock in max98505_dai_hw_params(), max98505_dai_set_fmt(),
and max98505_dai_set_bclk_ratio() avoids these races.

[ ... ]

> +	ret =3D regmap_update_bits(max98505->regmap, MAX98505_R01B_DAI_CLK_MODE=
2,
> +				 MAX98505_DAI_SR_MASK,
> +				 dai_sr << MAX98505_DAI_SR_SHIFT);
> +	if (ret)
> +		return ret;

[ ... ]

> +	return regmap_update_bits(max98505->regmap, MAX98505_R01A_DAI_CLK_MODE1,
> +				  MAX98505_DAI_CLK_SOURCE_MASK | MAX98505_MDLL_MULT_MASK,
> +				  mdll);
> +}

[Severity: Medium]
Will these regmap_update_bits() calls silently skip the hardware write when
retried after a transient I2C error?

_regmap_write() updates the regcache before issuing the I2C transfer, and
only sets cache_dirty in cache-only mode.  If the transfer fails, the
attempted value stays cached while the hardware keeps the old value and
cache_dirty stays false.

On retry with the same parameters, regmap_update_bits() sees the cached
value already matches and returns 0 without writing the bus.  A later
regcache_sync() in max98505_amp_enable() also returns immediately because
cache_dirty is false, leaving stale clock or format settings in hardware.

The same applies to the regmap_update_bits() calls in
max98505_dai_set_fmt(), max98505_dai_hw_params(), and
max98505_component_probe().  Using regmap_write_bits() or marking the cache
dirty on error avoids skipping retries.

[ ... ]

> +static int max98505_dai_set_sysclk(struct snd_soc_dai *dai, int clk_id,
> +				   unsigned int freq, int dir)
> +{
> +	struct max98505_priv *max98505 =3D
> +		snd_soc_component_get_drvdata(dai->component);
> +
> +	if (dir !=3D SND_SOC_CLOCK_IN || (clk_id !=3D 0 && clk_id !=3D 1))
> +		return -EINVAL;
> +
> +	guard(mutex)(&max98505->lock);
> +	/* A zero rate releases the machine driver's clock selection. */
> +	if (!freq) {
> +		max98505->use_bclk =3D !max98505->mclk;
> +		max98505->sysclk =3D 0;
> +		return 0;
> +	}
> +
> +	/* ID 0 selects MCLK and ID 1 selects the serial bit clock. */
> +	if (!clk_id && freq !=3D 6000000 && freq !=3D 11289600 &&
> +	    freq !=3D 12000000 && freq !=3D 12288000)
> +		return -EINVAL;
> +
> +	max98505->use_bclk =3D clk_id =3D=3D 1;
> +	max98505->sysclk =3D freq;
> +	return 0;
> +}

[Severity: Medium]
Can switching from BCLK to MCLK while the amplifier is active leave
max98505->mclk disabled?

max98505_amp_enable() only calls clk_prepare_enable(max98505->mclk) when
transitioning from inactive to active with use_bclk false.  On a board with
an optional DT MCLK, if a stream starts on BCLK (clk_id =3D=3D 1), active
becomes true with mclk_on still false.

If max98505_dai_set_sysclk() then selects MCLK (clk_id =3D=3D 0 or freq =3D=
=3D 0)
while active is true, e.g. when hw_params() re-runs from PREPARED state,
max98505_set_clock() switches MAX98505_R01A_DAI_CLK_MODE1 to MCLK while
max98505->mclk stays off, breaking playback until DAPM cycles power.

[ ... ]

> +static void max98505_i2c_shutdown(struct i2c_client *client)
> +{
> +	struct max98505_priv *max98505 =3D i2c_get_clientdata(client);
> +
> +	guard(mutex)(&max98505->lock);
> +	if (max98505_set_power(max98505, false))
> +		dev_err(&client->dev, "Failed to shut down amplifier\n");
> +}

[Severity: Medium]
Can DAPM re-enable the amplifier after max98505_i2c_shutdown() returns?

max98505_i2c_shutdown() releases max98505->lock without latching any
shutdown state, and max98505_set_power() only checks max98505->suspended.
Because max98505_i2c_driver wires this to both .shutdown and .remove, a
concurrent DAPM POST_PMU event can power the amplifier and MCLK back on
while the ASoC component is still registered:

CPU0                                CPU1
i2c_device_remove()                 DAPM POST_PMU
  max98505_i2c_shutdown()
    lock(&max98505->lock)
    max98505_set_power(..., false)
    unlock(&max98505->lock)
                                    max98505_amp_event()
                                      lock(&max98505->lock)
                                      max98505_amp_enable()  <-- re-enabled
                                      unlock(&max98505->lock)
  devres_release_group()
    devm_component_release()

The same race happens on .shutdown, where i2c_device_shutdown() leaves the
card live.  Latching a shutdown flag under max98505->lock for .shutdown and
doing remove-time teardown in a component .remove callback or a devm action
registered before devm_snd_soc_register_component() avoids both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-asoc-max98=
505-v4-0-3acdd3927c97@gmail.com?part=3D2
