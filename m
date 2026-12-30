Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611710;
	b=GboRuQJDmaxaS2bjyvuXp5u/KxGGOsps6O+ki+6m1EXUMDM2T1D5J4l2tS9l7IhuEMZH
	 0FvCcARoWt6wsKkv87K2ev5HpgGayOmdwMYlj+RuHdglsYnkETnbYgJ7rs1IuqNWvM+SE
	 19awbCDg3aiKkS1bCe3iJSvE6ZfTVwYZY9DPa2ZIy7WXbcNVlYMLzZdKdDTS6ikeh7Wvz
	 E5DTOfKq0SxzUnaGRv51fHJdgMQ/5muVl32kGWDyj0XylfZ9u+UThEqb2WJH2g+JmRn+Z
	 ayv4aQtvWg5pbpebmsagND45S9lIQW6guwYxguLPvRmunP3cpf1DV4ysZg6lJlDgmFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bXqxs1E087ZotFEav60wt6rgkML/z7iYVUtWMfRopKw=;
	b=pcwP5LeTBSPQYD2vFHWe0qOK0coUu1WPCLI+tRd3Ucu1B6k19TEFGaZKR9Sk0LkNZzNF
	 BH648baOFtsuKcl7gBHVKb7T6SZHBq3lUuDiT203VY+vcTYcoKlQpIIpFi7y7QBMTPT/l
	 HO9usk7ppKyQu59boZwAyKTjRe117T+wjngiIqTzUKEx9zI+St3nZBzZuFUuq/bv796it
	 8Ji93NQSD2lmPUx9A/FDAYG4cklHxT+N6nPCn6snc00UpU8QAT+Nb2QpPs9YxWMuszou5
	 ghKMhu3xYvhkQCeUXwRS8MXaaPvMQXhsWbEoKIKEOZWQkfuV4nkWNzid4rovPE8bDZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg8VCkX7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7104E606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 06:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg8VCkX7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9E51F000D9;
	Wed, 30 Dec 2026 06:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798611710;
	bh=bXqxs1E087ZotFEav60wt6rgkML/z7iYVUtWMfRopKw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xg8VCkX7q01P3qfJEv3rLoCgTaZt2NtefngJ73I40Q+vcXfPsTTJlM5a5N6eqZTLw
	 JewEohVNZgAfEeUBdMBo2bGe68i5HgwW6rDpYvZr75+B8Ot3GP0BASPXryzV/J/Ofo
	 RKTDYjKJ3dmmU3877lFmrax82ifegCk2sNHEEPqdPM/msiXYs53pevvkqdA7A2Fi3M
	 QCzxmoIiLhFwZbWH5rP6uJcH4rhqepDXR02fl0gxe/p27PRzkWLoJyETrTDkAIlw2R
	 BzaC1atlVPToMwtt1oMKrxy7ZvSjP/rJBPCw1nXtFnunn8MHQ8va23dsbL8IEtkCUi
	 FEdXjglPgtH/A==
Message-ID: <sashiko-outbox-292339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] ASoC: rt722-sdca: clear jack on card teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gris Ge" <cnfourt@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261230055803.9701-6-cnfourt@gmail.com>
References: <20261230055803.9701-1-cnfourt@gmail.com>
 <20261230055803.9701-2-cnfourt@gmail.com>
 <20261230055803.9701-3-cnfourt@gmail.com>
 <20261230055803.9701-4-cnfourt@gmail.com>
 <20261230055803.9701-5-cnfourt@gmail.com>
 <20261230055803.9701-6-cnfourt@gmail.com>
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
Date: Wed, 30 Dec 2026 06:21:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ASoC: rt722-sdca: disable_irq_lock deadlock across
  snd_soc_jack_report()
- [Medium] ASoC: rt722-sdca: rt722_sdca_io_init() drops !first_hw_init
  jack init guard
- [Medium] ASoC: rt722-sdca: INTMASK enabled before first_hw_init races
  with jack clear
- [Low] ASoC: rt722-sdca: unlocked scp_sdca_stat2 read in interrupt
  callback
--

commit 682b04381becdcfca789d4d860012ac3d5eb21e4
Author: Gris Ge <cnfourt@gmail.com>

ASoC: rt722-sdca: clear jack on card teardown

This commit clears the card-owned jack pointer, drains the delayed jack
work items, disables jack interrupts, and serializes jack teardown with
disable_irq_lock when a card or component is unbound.  It also converts the
codec mutexes and runtime PM teardown to devm-managed lifetimes.

> diff --git a/sound/soc/codecs/rt722-sdca-sdw.c b/sound/soc/codecs/rt722-s=
dca-sdw.c
> index 5218025fb6eab..52683896cafc0 100644
> --- a/sound/soc/codecs/rt722-sdca-sdw.c
> +++ b/sound/soc/codecs/rt722-sdca-sdw.c
> @@ -259,17 +259,20 @@ static int rt722_sdca_update_status(struct sdw_slav=
e *slave,
>  		rt722->hw_init =3D false;
> =20
>  	if (status =3D=3D SDW_SLAVE_ATTACHED) {
> -		if (rt722->hs_jack) {
> -		/*
> -		 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
> -		 * if the device attached again, we will need to set the setting back.
> -		 * It could avoid losing the jack detection interrupt.
> -		 * This also could sync with the cache value as the rt722_sdca_jack_in=
it set.
> -		 */
> -			sdw_write_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK1,
> -				SDW_SCP_SDCA_INTMASK_SDCA_0);
> -			sdw_write_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK2,
> -				SDW_SCP_SDCA_INTMASK_SDCA_8);
> +		scoped_guard(mutex, &rt722->disable_irq_lock) {
> +			if (READ_ONCE(rt722->hs_jack)) {
> +				/*
> +				 * Due to the SCP_SDCA_INTMASK will be cleared by any
> +				 * reset, and then if the device attached again, we will
> +				 * need to set the setting back. It could avoid losing the
> +				 * jack detection interrupt. This also could sync with the
> +				 * cache value as the rt722_sdca_jack_init set.
> +				 */
> +				sdw_write_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK1,
> +					SDW_SCP_SDCA_INTMASK_SDCA_0);
> +				sdw_write_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK2,
> +					SDW_SCP_SDCA_INTMASK_SDCA_8);
> +			}
>  		}
>  	}

[Severity: Medium]
Can this leave SDW_SCP_SDCA_INTMASK1/2 unmasked after jack teardown if card
unbind races with initial attach?

When the card binds before initial attach, hs_jack is already set when
rt722_sdca_update_status() runs.  It enables SDW_SCP_SDCA_INTMASK1/2 before
calling rt722_sdca_io_init(), which then spends up to ~1 second in
rt722_sdca_jack_preset() while first_hw_init is still false:

CPU0                              CPU1
rt722_sdca_update_status()
  lock(&disable_irq_lock)
  hs_jack !=3D NULL
  write SDW_SCP_SDCA_INTMASK1/2
  unlock(&disable_irq_lock)
  rt722_sdca_io_init()
    rt722_sdca_jack_preset()
                                  rt722_sdca_set_jack_detect(NULL)
                                    hs_jack =3D NULL
                                    !first_hw_init -> return 0
    lock(&disable_irq_lock)
    first_hw_init =3D true
    init_jack =3D hs_jack (NULL)
    unlock(&disable_irq_lock)
    /* jack_init() skipped; INTMASK1/2 stay enabled */

With INTMASK1/2 left enabled, later jack or button events still raise
SoundWire alerts and wake the slave via sdw_handle_slave_alerts() even with
no card bound.  Gating the INTMASK1/2 writes here on rt722->first_hw_init
(or clearing them in rt722_sdca_io_init() when !init_jack) would close this
window.

[ ... ]

> diff --git a/sound/soc/codecs/rt722-sdca.c b/sound/soc/codecs/rt722-sdca.c
> index 40942779aadcf..81931e9781e23 100644
> --- a/sound/soc/codecs/rt722-sdca.c
> +++ b/sound/soc/codecs/rt722-sdca.c

[ ... ]

> @@ -255,9 +256,13 @@ static void rt722_sdca_jack_detect_handler(struct wo=
rk_struct *work)
>  {
>  	struct rt722_sdca_priv *rt722 =3D
>  		container_of(work, struct rt722_sdca_priv, jack_detect_work.work);
> +	struct snd_soc_jack *hs_jack;
>  	int btn_type =3D 0, ret;
> =20
> -	if (!rt722->hs_jack)
> +	guard(mutex)(&rt722->disable_irq_lock);
> +
> +	hs_jack =3D READ_ONCE(rt722->hs_jack);
> +	if (!hs_jack)
>  		return;

[ ... ]

> -	snd_soc_jack_report(rt722->hs_jack, rt722->jack_type | btn_type,
> -			SND_JACK_HEADSET |
> -			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
> -			SND_JACK_BTN_2 | SND_JACK_BTN_3);
> +	snd_soc_jack_report(hs_jack, rt722->jack_type | btn_type,
> +			    SND_JACK_HEADSET |
> +			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
> +			    SND_JACK_BTN_2 | SND_JACK_BTN_3);

[ ... ]

> @@ -317,10 +324,20 @@ static void rt722_sdca_btn_check_handler(struct wor=
k_struct *work)
>  {
>  	struct rt722_sdca_priv *rt722 =3D
>  		container_of(work, struct rt722_sdca_priv, jack_btn_check_work.work);
> +	struct snd_soc_jack *hs_jack;
>  	int btn_type =3D 0, ret, idx;
>  	unsigned int det_mode, offset, val;
>  	unsigned char buf[3];
> =20
> +	guard(mutex)(&rt722->disable_irq_lock);
> +
> +	hs_jack =3D READ_ONCE(rt722->hs_jack);
> +	if (!hs_jack)
> +		return;

[Severity: High]
Does holding rt722->disable_irq_lock across snd_soc_jack_report() in
rt722_sdca_jack_detect_handler() and rt722_sdca_btn_check_handler()
introduce an ABBA deadlock with card->dapm_mutex?

Because the SoundWire machine driver attaches Headphone and Headset Mic
DAPM pins to the jack, snd_soc_jack_report() calls snd_soc_dapm_sync() and
acquires card->dapm_mutex.  In the reverse direction, rt722 does not set
idle_bias_on and autosuspends after 3 seconds; transitioning it out of
SND_SOC_BIAS_OFF in dapm_power_widgets() waits on dapm_pre_sequence_async()
while holding card->dapm_mutex, which resumes the slave and acquires
rt722->disable_irq_lock:

CPU0                              CPU1
----                              ----
lock(&rt722->disable_irq_lock)
                                  lock(&card->dapm_mutex)
lock(&card->dapm_mutex)
                                  lock(&rt722->disable_irq_lock)

 *** DEADLOCK ***

CPU0: rt722_sdca_jack_detect_handler() -> snd_soc_jack_report()
      -> snd_soc_dapm_sync()
CPU1: dapm_power_widgets() -> async_synchronize_full_domain()
      -> dapm_pre_sequence_async() -> pm_runtime_get_sync()
      -> rt722_sdca_dev_resume()

The same lock inversion can also self-deadlock on a single thread if the
codec is already runtime-suspended when snd_soc_jack_report() triggers a
BIAS_OFF transition on rt722, blocking the work item in
async_synchronize_full_domain() while it holds disable_irq_lock.  Releasing
disable_irq_lock before calling snd_soc_jack_report() avoids this, since
cancel_delayed_work_sync() in rt722_sdca_set_jack_detect() already keeps
hs_jack alive while the work runs.

[ ... ]

> @@ -405,7 +444,21 @@ static int rt722_sdca_set_jack_detect(struct snd_soc=
_component *component,
>  	struct rt722_sdca_priv *rt722 =3D snd_soc_component_get_drvdata(compone=
nt);
>  	int ret;
> =20
> -	rt722->hs_jack =3D hs_jack;
> +	scoped_guard(mutex, &rt722->disable_irq_lock) {
> +		WRITE_ONCE(rt722->hs_jack, hs_jack);
> +		if (!hs_jack)
> +			rt722_sdca_clear_jack_state(rt722);
> +	}

[Severity: Low]
Does clearing rt722->scp_sdca_stat2 under disable_irq_lock here (and in
rt722_sdca_jack_init()) introduce a data race with the unlocked read in
rt722_sdca_interrupt_callback()?

sound/soc/codecs/rt722-sdca-sdw.c:rt722_sdca_interrupt_callback() {
    ...
	if (cancel_delayed_work_sync(&rt722->jack_detect_work)) {
		dev_warn(&slave->dev, "%s the pending delayed_work was cancelled", __func=
__);
		/* avoid the HID owner doesn't change to device */
		if (rt722->scp_sdca_stat2)
			scp_sdca_stat2 =3D rt722->scp_sdca_stat2;
	}
    ...
	mutex_lock(&rt722->disable_irq_lock);
    ...
}

Previously scp_sdca_stat2 was only written inside
rt722_sdca_interrupt_callback().  Now rt722_sdca_set_jack_detect(NULL) can
zero it concurrently under disable_irq_lock, and if a card teardown and
rebind complete before the callback takes disable_irq_lock, the stale local
scp_sdca_stat2 is ORed back into rt722->scp_sdca_stat2 for the new jack.

[ ... ]

> @@ -2012,21 +2098,25 @@ int rt722_sdca_io_init(struct device *dev, struct=
 sdw_slave *slave)
>  	rt722->hw_vid =3D (val & 0x0f00) >> 8;
>  	dev_dbg(&slave->dev, "%s hw_vid=3D0x%x\n", __func__, rt722->hw_vid);
> =20
> -	if (!rt722->first_hw_init)
> +	if (!first_hw_init)
>  		rt722_sdca_reset(rt722);
> =20
>  	rt722_sdca_dmic_preset(rt722);
>  	rt722_sdca_amp_preset(rt722);
>  	rt722_sdca_jack_preset(rt722);
> =20
> -	if (rt722->hs_jack && (!rt722->first_hw_init))
> +	scoped_guard(mutex, &rt722->disable_irq_lock) {
> +		rt722->first_hw_init =3D true;
> +		init_jack =3D READ_ONCE(rt722->hs_jack);
> +	}
> +
> +	if (init_jack)
>  		rt722_sdca_jack_init(rt722);
> =20
> -	if (rt722->first_hw_init) {
> +	if (first_hw_init) {
>  		regcache_cache_bypass(rt722->regmap, false);
>  		regcache_mark_dirty(rt722->regmap);
> -	} else
> -		rt722->first_hw_init =3D true;
> +	}

[Severity: Medium]
Was dropping the !first_hw_init guard when computing init_jack intentional?

Because first_hw_init is no longer checked, rt722_sdca_jack_init() now runs
on every SoundWire re-attach while regcache_cache_bypass() is still active.
Calling rt722_sdca_button_detect() there and discarding its return value
silently drops headset button presses that woke the codec from suspend.

It also writes cached jack registers under cache bypass right before
regcache_mark_dirty() and regcache_sync() in rt722_sdca_dev_resume(), so a
racing teardown can have its cleared RT722_GE_RELATED_CTL2 bit 0x4000
overwritten by stale cache, and re-asserting bit 0x4000 triggers a spurious
GE interrupt and 280 ms delayed jack_detect_work wakeup on every re-attach.
Restoring init_jack =3D !first_hw_init && READ_ONCE(rt722->hs_jack) avoids
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230055803.9701=
-1-cnfourt@gmail.com?part=3D5
