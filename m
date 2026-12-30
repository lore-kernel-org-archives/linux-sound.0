Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611832;
	b=J2ZstOpODmvHnXtOUnx0RAAdqbBIeVvBB5luYMX+b+o8S6HAhhmMDjL8rm6uFiAKIPRh
	 3n9S7Jy4yoeiPQ5PmluI8u2PcPcl0GRZ3pCBXFgJ7NI2DZHkkSPSEZgEXj/pePzrgYwET
	 41nKAMDx3j05KKLHnUle0uvJSfhzxTZiEEMQTr//4vOo8R7Ok55jfXTlvxACsDD8kIu5I
	 dpvdi/1wJT8eXYQiY46xL+z4gW/5zIfT8PAUBwE/+N1X3U+82731R2S4VrQNNoRY3V/FV
	 WBjyvz1gTAQ+1U2TlJ/Up42BlXJpiCog7/cfBaItQKqtaTOaO+UhW/1GGzhlmFvJbxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S81sk1Nqa35OKWrK3RVj+MNF8Vhm0OSUpW4yKIhKKfk=;
	b=QHt78PnyAxrvMEBMryZeTcGuR5rcisxUspM1bsAXdXciNwJuil1qo/vWjWs4QrJABxZ3
	 Q2dGUycCv1lBJTktENZcVh4qdbAZIk2GE8lhD4z8uxylfOJSvO7JdDrwAUYcL/+KkozYz
	 kXcwjOcPqnfBO2/N35qpDDs1Wt2O658XYT+95qWjB/Mix0HDWFFj6Oyq7rg0fZ+tBIqg2
	 oiVcmu6rQqUyHwg5pam6EXlB/IBOfPekRWuWyqtKCSt8yeubHQ6uiHTfOzUYpiPetANrB
	 deUOztsgr4eGquI6sAU7OHdWejwg3ACvTjjtD7k5kfqAvQ9as+wyxBGQQNGFLex5T1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyR3j6bf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12DB606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 06:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyR3j6bf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43FFF1F000D9;
	Wed, 30 Dec 2026 06:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798611831;
	bh=S81sk1Nqa35OKWrK3RVj+MNF8Vhm0OSUpW4yKIhKKfk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SyR3j6bf/b/KP/8lMCzYBqfAqADbPyQ21+oup8U2+k+wK3Lc0+r39pMX5i5zl3PDC
	 XOQxQcYjGXvHVoejFiSBQRDWVP1FhoeNRn6eSGQCvqiAP1Q7qxiIEeGuojPnX1Xaie
	 RxPWdzTpnVjJ8sMFQkvXfIaDNgCiPKIG7Kb1ActnGCQxF6ai0HlzsVEYMWkx8o56Ru
	 sctwD9PZiysa1bp7G9/zr7AWYxdYZf2KxYipXr1jr0ELi65PPyvT3FgEyxP63LPua/
	 Rpt5eZjl1/DTMylyBGLXDSGeYfuEZuVtTwK9HTjxCYKc7KvoiuDtXY3Yj6fmZ85k7e
	 /cVDjTkMCbPhw==
Message-ID: <sashiko-outbox-292341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] ASoC: rt721-sdca: clear jack on card teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gris Ge" <cnfourt@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261230055803.9701-5-cnfourt@gmail.com>
References: <20261230055803.9701-1-cnfourt@gmail.com>
 <20261230055803.9701-2-cnfourt@gmail.com>
 <20261230055803.9701-3-cnfourt@gmail.com>
 <20261230055803.9701-4-cnfourt@gmail.com>
 <20261230055803.9701-5-cnfourt@gmail.com>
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
Date: Wed, 30 Dec 2026 06:23:50 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ASoC: rt721-sdca: deadlock holding disable_irq_lock in jack
  work handlers
- [Medium] ASoC: rt721-sdca: first-attach race leaves SDCA interrupt
  masks enabled
- [Medium] ASoC: rt721-sdca: unlocked scp_sdca_stat2 read in interrupt
  callback
- [Medium] ASoC: rt721-sdca: rt721_sdca_io_init() drops !first_hw_init
  jack init guard
- [Medium] ASoC: rt721-sdca: disable_irq_lock sleeps stall SoundWire bus
  status updates
- [Low] ASoC: rt721-sdca: unreachable imp_sensing_ongoing check in
  interrupt callback
- [Low] ASoC: rt721-sdca: cache_bypass race leaves stale
  RT721_GE_REL_CTRL1
--

commit 4ca293cac1439a1b54f0c7dbb6ac5f93c5678d5b
Author: Gris Ge <cnfourt@gmail.com>

ASoC: rt721-sdca: clear jack on card teardown

This commit clears the card-owned jack pointer, cancels the delayed jack
work items, and disables jack and button interrupts on card teardown and
component removal.  It also serializes jack state updates with
disable_irq_lock and switches the codec mutexes and runtime PM disable to
devm-managed lifetimes.

> diff --git a/sound/soc/codecs/rt721-sdca-sdw.c b/sound/soc/codecs/rt721-s=
dca-sdw.c
> index ee29f57272e3c..a7f125a7f227a 100644
> --- a/sound/soc/codecs/rt721-sdca-sdw.c
> +++ b/sound/soc/codecs/rt721-sdca-sdw.c
> @@ -245,17 +245,20 @@ static int rt721_sdca_update_status(struct sdw_slav=
e *slave,
>  		rt721->hw_init =3D false;
> =20
>  	if (status =3D=3D SDW_SLAVE_ATTACHED) {
> -		if (rt721->hs_jack) {
> -		/*
> -		 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
> -		 * if the device attached again, we will need to set the setting back.
> -		 * It could avoid losing the jack detection interrupt.
> -		 * This also could sync with the cache value as the rt721_sdca_jack_in=
it set.
> -		 */
> -			sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK1,
> -				SDW_SCP_SDCA_INTMASK_SDCA_0);
> -			sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK2,
> -				SDW_SCP_SDCA_INTMASK_SDCA_8);
> +		scoped_guard(mutex, &rt721->disable_irq_lock) {
> +			if (READ_ONCE(rt721->hs_jack)) {
> +				/*
> +				 * Due to the SCP_SDCA_INTMASK will be cleared by any
> +				 * reset, and then if the device attached again, we will
> +				 * need to set the setting back. It could avoid losing the
> +				 * jack detection interrupt. This also could sync with the
> +				 * cache value as the rt721_sdca_jack_init set.
> +				 */
> +				sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK1,
> +					SDW_SCP_SDCA_INTMASK_SDCA_0);
> +				sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK2,
> +					SDW_SCP_SDCA_INTMASK_SDCA_8);
> +			}
>  		}
>  	}

[Severity: Medium]
Can this leave SDW_SCP_SDCA_INTMASK1 and SDW_SCP_SDCA_INTMASK2 enabled if
card teardown races with the first SoundWire attach?

When the card binds before the slave first attaches, rt721->hs_jack is set
while rt721->first_hw_init is still false.  On first attach,
rt721_sdca_update_status() unmasks both interrupts before entering
rt721_sdca_io_init(), which keeps first_hw_init false across the presets
and the msleep(500) in rt721_sdca_jack_preset():

CPU0                                    CPU1
rt721_sdca_update_status(ATTACHED)
  sdw_write_no_pm(..., INTMASK1/2)
  rt721_sdca_io_init()
    rt721_sdca_jack_preset()
      msleep(500)
                                        rt721_sdca_set_jack_detect(NULL)
                                          WRITE_ONCE(hs_jack, NULL)
                                          if (!first_hw_init) return 0
    first_hw_init =3D true
    init_jack =3D READ_ONCE(hs_jack) // NULL
    // skips rt721_sdca_jack_init()     <-- INTMASK1/2 left enabled

Neither path masks the interrupts, leaving spurious SDCA alerts enabled
until a card rebinds.  Gating these writes on rt721->first_hw_init (or
masking them in rt721_sdca_io_init() when !init_jack) avoids the leak.

[ ... ]

> @@ -349,11 +352,6 @@ static int rt721_sdca_interrupt_callback(struct sdw_=
slave *slave,
>  	int count =3D 0, retry =3D 3;
>  	unsigned int sdca_cascade, scp_sdca_stat1, scp_sdca_stat2 =3D 0;
> =20
> -	if (rt721->imp_sensing_ongoing && rt721->wf_id =3D=3D RT721_S)
> -		dev_info(&slave->dev,
> -			"%s: IRQ arrived DURING impedance sensing\n",
> -			__func__);
> -
>  	if (cancel_delayed_work_sync(&rt721->jack_detect_work)) {
>  		dev_warn(&slave->dev, "%s the pending delayed_work was cancelled", __f=
unc__);
>  		/* avoid the HID owner doesn't change to device */
> @@ -370,6 +368,11 @@ static int rt721_sdca_interrupt_callback(struct sdw_=
slave *slave,
>  	 */
>  	mutex_lock(&rt721->disable_irq_lock);
> =20
> +	if (rt721->imp_sensing_ongoing && rt721->wf_id =3D=3D RT721_S)
> +		dev_info(&slave->dev,
> +			"%s: IRQ arrived DURING impedance sensing\n",
> +			__func__);
> +
>  	ret =3D sdw_read_no_pm(rt721->slave, SDW_SCP_SDCA_INT1);
>  	if (ret < 0)
>  		goto io_error;

[Severity: Low]
Can rt721->imp_sensing_ongoing ever be true at this point?

It is only set in rt721_impedance_sensing(), which runs inside
rt721_sdca_jack_detect_handler() under disable_irq_lock and is always
cleared before that work item returns, so moving this check after
cancel_delayed_work_sync(&rt721->jack_detect_work) and
mutex_lock(&rt721->disable_irq_lock) makes it dead code.

[ ... ]

> diff --git a/sound/soc/codecs/rt721-sdca.c b/sound/soc/codecs/rt721-sdca.c
> index 8bca6b5539770..b1465180636d1 100644
> --- a/sound/soc/codecs/rt721-sdca.c
> +++ b/sound/soc/codecs/rt721-sdca.c

[ ... ]

> @@ -106,12 +107,16 @@ static void rt721_sdca_jack_detect_handler(struct w=
ork_struct *work)
>  {
>  	struct rt721_sdca_priv *rt721 =3D
>  		container_of(work, struct rt721_sdca_priv, jack_detect_work.work);
> +	struct snd_soc_jack *hs_jack;
>  	unsigned int sta_mode =3D 0;
>  	int btn_type =3D 0;
>  	int retry, retry_loop =3D 40;
>  	int real_JD;
> =20
> -	if (!rt721->hs_jack)
> +	guard(mutex)(&rt721->disable_irq_lock);
> +
> +	hs_jack =3D READ_ONCE(rt721->hs_jack);
> +	if (!hs_jack)
>  		return;
> =20
>  	if (!rt721->component->card || !rt721->component->card->instantiated)

[Severity: Medium]
Won't holding disable_irq_lock across the entire handler stall SoundWire
bus status updates for other slaves on the link?

rt721_sdca_jack_detect_handler() sleeps for up to ~840 ms in the
RT721_SDCA_CTL_DETECTED_MODE polling loops and ~250+ ms in
rt721_impedance_sensing().  Meanwhile, sdw_handle_slave_status() calls
rt721_sdca_update_status(SDW_SLAVE_ATTACHED) for every attached slave on
any bus status event while cdns_update_slave_status() holds
cdns->status_update_lock with CDNS_MCP_INT_SLAVE_MASK masked.

Because rt721_sdca_update_status() now takes disable_irq_lock before
checking rt721->hw_init, alerts from other peripherals on the same link
block until the jack polling sleep completes.

[ ... ]

> @@ -170,10 +175,10 @@ static void rt721_sdca_jack_detect_handler(struct w=
ork_struct *work)
>  					__func__, rt721->jack_type);
>  				rt721->imp_sensing_done =3D true;
>  				rt721->last_real_JD =3D real_JD;
> -				snd_soc_jack_report(rt721->hs_jack, rt721->jack_type,
> -					SND_JACK_HEADSET |
> -					SND_JACK_BTN_0 | SND_JACK_BTN_1 |
> -					SND_JACK_BTN_2 | SND_JACK_BTN_3);
> +				snd_soc_jack_report(hs_jack, rt721->jack_type,
> +						    SND_JACK_HEADSET |
> +						    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
> +						    SND_JACK_BTN_2 | SND_JACK_BTN_3);
>  				return;
>  			}

[Severity: High]
Does holding disable_irq_lock across snd_soc_jack_report() (here and in
rt721_sdca_btn_check_handler()) create an ABBA deadlock with
card->dapm_mutex?

CPU0                                    CPU1
----                                    ----
lock(&rt721->disable_irq_lock)
                                        lock(&card->dapm_mutex)
lock(&card->dapm_mutex)
                                        lock(&rt721->disable_irq_lock)

 *** DEADLOCK ***

CPU0: rt721_sdca_jack_detect_handler() -> snd_soc_jack_report()
      -> snd_soc_dapm_sync()
CPU1: dapm_power_widgets() -> dapm_pre_sequence_async()
      -> pm_runtime_get_sync() -> rt721_sdca_dev_resume()

When slave->unattach_request is set, rt721_sdca_dev_resume() instead waits
in sdw_slave_wait_for_init() for rt721_sdca_update_status(), which also
blocks on disable_irq_lock and fails with -ETIMEDOUT after
RT721_PROBE_TIMEOUT.  Since rt721_sdca_set_jack_detect(NULL) already drains
both delayed works synchronously with cancel_delayed_work_sync(),
disable_irq_lock does not need to be held across snd_soc_jack_report().

[ ... ]

> @@ -768,6 +793,23 @@ static void rt721_sdca_jack_init(struct rt721_sdca_p=
riv *rt721)
>  			RT721_XU_REL_CTRL, 0x0000);
>  		rt_sdca_index_update_bits(rt721->mbq_regmap, RT721_HDA_SDCA_FLOAT,
>  			RT721_GE_REL_CTRL1, 0x4000, 0x4000);
> +	} else {
> +		/* disable SDCA jack and button interrupts */
> +		sdw_update_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK1,
> +			SDW_SCP_SDCA_INTMASK_SDCA_0, 0);
> +		sdw_update_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK2,
> +			SDW_SCP_SDCA_INTMASK_SDCA_8, 0);
> +
> +		rt_sdca_index_update_bits(rt721->mbq_regmap, RT721_HDA_SDCA_FLOAT,
> +			RT721_GE_REL_CTRL1, 0x4000, 0x0000);
> +
> +		rt721_sdca_clear_jack_state(rt721);
> +
> +		/* Return any pending HIDTX ownership to the device. */
> +		rt_sdca_button_detect(rt721->regmap, RT721_SDCA_ENT_HID01,
> +			RT721_BUF_ADDR_HID1, RT721_SDCA_HID_ID);
> +
> +		dev_dbg(&rt721->slave->dev, "in %s disable\n", __func__);
>  	}
>  }

[Severity: Low]
Can clearing RT721_GE_REL_CTRL1 here race with regcache_cache_bypass() in
rt721_sdca_io_init() and leave bit 0x4000 stale in regcache?

CPU0                                    CPU1
rt721_sdca_io_init() [re-attach]
  regcache_cache_bypass(mbq_regmap, true)
  rt721_sdca_jack_preset()
    msleep(500)
                                        rt721_sdca_set_jack_detect(NULL)
                                          pm_runtime_resume_and_get()
                                          rt721_sdca_jack_init()
                                            clear RT721_GE_REL_CTRL1 0x4000
                                            // cache update skipped
  regcache_cache_bypass(mbq_regmap, false)
  regcache_mark_dirty(mbq_regmap)       <-- stale 0x4000 stays in cache

Because RT721_GE_REL_CTRL1 is cached (not volatile), if the codec is
already runtime-active during a link re-attach, the next regcache_sync()
in rt721_sdca_dev_resume() restores bit 0x4000 to hardware with no jack
bound.

> @@ -777,7 +819,21 @@ static int rt721_sdca_set_jack_detect(struct snd_soc=
_component *component,
>  	struct rt721_sdca_priv *rt721 =3D snd_soc_component_get_drvdata(compone=
nt);
>  	int ret;
> =20
> -	rt721->hs_jack =3D hs_jack;
> +	scoped_guard(mutex, &rt721->disable_irq_lock) {
> +		WRITE_ONCE(rt721->hs_jack, hs_jack);
> +		if (!hs_jack)
> +			rt721_sdca_clear_jack_state(rt721);
> +	}

[Severity: Medium]
Does calling rt721_sdca_clear_jack_state() under disable_irq_lock race
with the unlocked read of rt721->scp_sdca_stat2 in
rt721_sdca_interrupt_callback()?

rt721_sdca_interrupt_callback() reads rt721->scp_sdca_stat2 after
cancel_delayed_work_sync(&rt721->jack_detect_work) and before taking
disable_irq_lock, then ORs that saved value back in once locked:

CPU0                                    CPU1
rt721_sdca_interrupt_callback()
  cancel_delayed_work_sync(...)
  scp_sdca_stat2 =3D rt721->scp_sdca_stat2 <-- data race (unlocked read)
                                        rt721_sdca_set_jack_detect(NULL)
                                          lock(&disable_irq_lock)
                                          rt721_sdca_clear_jack_state()
                                          unlock(&disable_irq_lock)
                                        rt721_sdca_set_jack_detect(new_jack)
  lock(&disable_irq_lock)
  rt721->scp_sdca_stat2 |=3D scp_sdca_stat2 <-- re-injects pre-unbind state

Besides the data race (slave->sdw_dev_lock vs disable_irq_lock), a stale
pre-unbind button status can be re-injected into the newly bound jack
session.

[ ... ]

> @@ -2080,16 +2169,20 @@ int rt721_sdca_io_init(struct device *dev, struct=
 sdw_slave *slave)
>  	else
>  		rt721u_sdca_jack_preset(rt721);
> =20
> -	if (rt721->hs_jack && (!rt721->first_hw_init))
> +	scoped_guard(mutex, &rt721->disable_irq_lock) {
> +		rt721->first_hw_init =3D true;
> +		init_jack =3D READ_ONCE(rt721->hs_jack);
> +	}
> +
> +	if (init_jack)
>  		rt721_sdca_jack_init(rt721);
> =20
> -	if (rt721->first_hw_init) {
> +	if (first_hw_init) {
>  		regcache_cache_bypass(rt721->regmap, false);
>  		regcache_mark_dirty(rt721->regmap);
>  		regcache_cache_bypass(rt721->mbq_regmap, false);
>  		regcache_mark_dirty(rt721->mbq_regmap);
> -	} else
> -		rt721->first_hw_init =3D true;
> +	}

[Severity: Medium]
Was dropping the !first_hw_init guard around rt721_sdca_jack_init()
intentional?  It now runs on every SoundWire re-attach while
regcache_cache_bypass is enabled, causing a regression on headset button
wake-ups.

Because rt721_sdca_read_prop() sets prop->wake_capable =3D 1, a button press
during runtime suspend triggers sdw_update_slave_status(SDW_SLAVE_ATTACHED)
-> rt721_sdca_io_init() before SDW_SLAVE_ALERT delivers the interrupt.
The new rt_sdca_button_detect() call in rt721_sdca_jack_init() discards its
return value and resets RT_SDCA_CTL_HIDTX_CURRENT_OWNER to the device,
silently dropping the wake button press.

It also rewrites SDW_SCP_SDCA_INTMASK1/2 and the jack control registers
directly to hardware on every re-attach right before regcache_sync().
Setting init_jack =3D !first_hw_init && READ_ONCE(rt721->hs_jack) preserves
the first_hw_init serialization without running jack init on re-attach.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230055803.9701=
-1-cnfourt@gmail.com?part=3D4
