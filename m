Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798069050;
	b=pdLetFUxPNcG8bLDfmmgSoIhXUr/wIGuD3Td19gVh21g+xFTAYF5bTtRwE4J9byXKXHH
	 douoqaddAPRICWH6uQE1VulnJR5Zou6+afUlhbZPYQL8+XqrdewpAZDr5Av1REqg/Muzq
	 ORON2gYsreFzHgSjfj73VOVGSlvaGib0wDSQaDtZDS4X0fDnVuAiaJpr6ZKavzl8Rlvvo
	 Zwo55/kH8q/EmuuaUtUOfWHUQnUYr2NjDqBvPdpfdVYqK5S7M/lSTwX+fTbx5dBfd7qA7
	 5YSRb8b6TntkwKDuYv7z+vpjRVmmBe2U4koPdSHA6depYYXLZ9WHJuW3EcPZMwg5mdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798069050;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i2OFxU7ee1cnaQLblYViNPrTgLBe6z995fGAp5+pbow=;
	b=L9pfGmQAPsIYhKLjGxchUzGteNudNAqMWV+AQOx4wYHNLpaoJHPsEb6bnZ8v3OL9P/aa
	 q2ktND5r33iLTgGoRJaEkSB1GBFac39aauB/tAdSdwFIKF8N+SMl0kG1gii6vJdz914ZZ
	 K3VIg+Kze6C2qxgmLmFLmqZb6H6bGmzuNOaLDdp1NbQj9K36qOyhd6I47T0rLZRaxQorz
	 AwT5B/qpyLumwusvFB7JmHjrPkkXymaUD1WICCAHFzNZogFgZBGjbU5y7LRPnmyEvVHun
	 Hakkx5VbtApU+3Q7J8c0tOkakoFP43LmsCtG5qHwFjzbFbMNrU+E2Pnt1hVIxBAv0qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X4U/Mhpb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107B7606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4U/Mhpb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 875C41F000D9;
	Wed, 23 Dec 2026 23:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798069049;
	bh=i2OFxU7ee1cnaQLblYViNPrTgLBe6z995fGAp5+pbow=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=X4U/Mhpb32B8fT9jxU580CMhK06Ek1T0VqlSKQGMvsOeqHdk1+Ras3JdPsl4IUcKK
	 rUt7coGvkbLhVSElmpBYb17TRl3QCOXH6AM+cDptllREgQ5NEpCJRmcNrbUYmniUsj
	 xOIqwA5bRSgfI4dxQ/KNJfUnG2+tfhcXN8Xt0wHsLuGu6rMWzwEXrM3E6myIkt56ev
	 CilMoGl+AgJfYzgVgV24ctt+u57/sv43bx9fT+OKvLqba2Tca3lS7wDaZ9eGtbjUHq
	 kpz176aYCXH+RN0ILgMTOvkd/bFWF5F/1sCuzw0SKGGkpLh5VV7rpHk9i4wnsZybsC
	 8jYjdWE42UyNQ==
Message-ID: <sashiko-outbox-286657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223232038.1335323-5-mauriziocasciano7@gmail.com>
References: <20261223232038.1335323-1-mauriziocasciano7@gmail.com>
 <20261223232038.1335323-5-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 23:37:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: rt5677: DSP mode enabled outside dsp_mode_lock in
  rt5677_set_vad_source()
- [Medium] ASoC: rt5677: regmap_update_bits() poisons cache on error in
  rt5677_vref_event()
- [Medium] ASoC: rt5677: rt5677_probe() re-inits dsp_mode_lock after
  scheduling dsp_work
--

commit d36dccde86b1fd123a11aafc49470fdf418aaacd
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an optional headset button bias DAPM path, exports a
helper to verify and repair MICBIAS1 and VREF state via the physical
regmap, and introduces dsp_mode_lock to serialize bias checks with DSP
mode transitions.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 847d2f4c23a82..e3785ce238561 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c
> @@ -689,6 +689,8 @@ static int rt5677_dsp_mode_i2c_read(
> =20
>  static void rt5677_set_dsp_mode(struct rt5677_priv *rt5677, bool on)
>  {
> +	guard(mutex)(&rt5677->dsp_mode_lock);
> +
>  	if (on) {
>  		regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
>  			RT5677_PWR_DSP, RT5677_PWR_DSP);

[Severity: Medium]
Does dsp_mode_lock actually serialize entering DSP mode with
rt5677_check_headset_bias()?

In rt5677_dsp_work(), rt5677_set_vad_source() runs before
rt5677_set_dsp_mode(rt5677, true) without holding dsp_mode_lock, and
already writes RT5677_PWR_DSP into RT5677_PWR_DSP1.  Because
RT5677_PWR_DSP1 is cached, the subsequent regmap_update_bits() inside
rt5677_set_dsp_mode() becomes a no-op, so hardware enters DSP mode
outside dsp_mode_lock:

CPU0 (kworker)                    CPU1
rt5677_dsp_work()
  rt5677_set_vad_source()
    regmap_write(...,
      RT5677_PWR_DSP1,
      ... | RT5677_PWR_DSP)
                                  rt5677_check_headset_bias()
                                    mutex_lock(&dsp_mode_lock)
                                    is_dsp_mode =3D=3D false
                                    regmap_read(regmap_physical, ...)
                                      <-- I2C access while in DSP mode
  rt5677_set_dsp_mode(true)
    guard(mutex)(&dsp_mode_lock)

While rt5677_check_headset_bias() holds dsp_mode_lock (including across
its 20 ms usleep_range()), rt5677_set_vad_source() can switch the I2C
interface to DSP mode and cause normal-mode regmap_physical transfers to
corrupt register state.  Deferring RT5677_PWR_DSP exclusively to
rt5677_set_dsp_mode() under dsp_mode_lock would close this window.

[ ... ]

> @@ -2730,15 +2728,18 @@ static int rt5677_vref_event(struct snd_soc_dapm_=
widget *w,
>  	struct snd_soc_component *component =3D snd_soc_dapm_to_component(w->da=
pm);
>  	struct snd_soc_dapm_context *dapm =3D snd_soc_component_to_dapm(compone=
nt);
>  	struct rt5677_priv *rt5677 =3D snd_soc_component_get_drvdata(component);
> +	int ret;
> =20
>  	switch (event) {
>  	case SND_SOC_DAPM_POST_PMU:
>  		if (snd_soc_dapm_get_bias_level(dapm) !=3D SND_SOC_BIAS_ON &&
>  			!rt5677->is_vref_slow) {
> -			mdelay(20);
> -			regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
> -				RT5677_PWR_FV1 | RT5677_PWR_FV2,
> -				RT5677_PWR_FV1 | RT5677_PWR_FV2);
> +			usleep_range(20000, 21000);
> +			ret =3D regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
> +						 RT5677_PWR_FV1 | RT5677_PWR_FV2,
> +						 RT5677_PWR_FV1 | RT5677_PWR_FV2);
> +			if (ret)
> +				return ret;
>  			rt5677->is_vref_slow =3D true;
>  		}
>  		break;

[Severity: Medium]
Should this use regmap_write_bits() instead of regmap_update_bits()?

RT5677_PWR_ANLG1 is cached, and _regmap_write() updates the cache before
issuing the I2C transfer.  If that transfer fails, RT5677_PWR_FV1 and
RT5677_PWR_FV2 remain set in the cache while is_vref_slow stays false.

On the next rt5677_vref_event() callback during the same power-up,
regmap_update_bits() sees those bits already set in the cache, skips the
hardware write, returns 0, and sets is_vref_slow =3D true while hardware
remains in fast-charge mode.  Using regmap_write_bits() here, as
rt5677_check_headset_bias() already does, forces the write to hardware.

[ ... ]

> @@ -4908,6 +5034,7 @@ static int rt5677_probe(struct snd_soc_component *c=
omponent)
>  		rt5677_gpio_config(rt5677, i, rt5677->pdata.gpio_config[i]);
> =20
>  	mutex_init(&rt5677->dsp_cmd_lock);
> +	mutex_init(&rt5677->dsp_mode_lock);
>  	mutex_init(&rt5677->dsp_pri_lock);
> =20
>  	return 0;

[Severity: Medium]
Can rt5677_probe() re-initialize dsp_mode_lock while rt5677_dsp_work()
is already using it?

rt5677_remove() cancels dsp_work without clearing dsp_vad_en, and
rt5677_probe() runs again on card rebind.  Earlier in rt5677_probe(),
snd_soc_dapm_force_bias_level(dapm, SND_SOC_BIAS_OFF) calls
rt5677_set_bias_level(), which schedules dsp_work immediately when
dsp_vad_en is still true:

CPU0 (rebind)                     CPU1 (kworker)
rt5677_probe()
  snd_soc_dapm_force_bias_level()
    rt5677_set_bias_level(OFF)
      rt5677_set_dsp_vad(true)
        schedule_delayed_work()
                                  rt5677_dsp_work()
                                    rt5677_set_dsp_mode(true)
                                      guard(mutex)(&dsp_mode_lock)
  mutex_init(&dsp_mode_lock)  <-- re-inits live mutex

Re-initializing a live mutex corrupts its state and can trigger
DEBUG_MUTEXES/lockdep warnings or a deadlock.  Initializing
dsp_mode_lock once in rt5677_i2c_probe() alongside INIT_DELAYED_WORK()
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223232038.1335=
323-1-mauriziocasciano7@gmail.com?part=3D4
