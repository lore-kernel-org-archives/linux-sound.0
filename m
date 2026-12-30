Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611251;
	b=bGbvhnOQrswHSjnZsSWPSkYOY3Xlqic7+xwD09mPsD+dbzRPx+QVFIfnk5nKsLSkMXao
	 5pRuRKJK57Vez99cERJ1KPZXhLH3izIhYU8N5x4yDBPZ22j9wD0De6441RbaFeknWkuKq
	 +oCYX8I5Fu3V41QoYUHWoXqUWqvX4Vbe+uDiEwSAdnV6ldVc/zxniWmjmMoLFUWAl3n/S
	 9xvSeZ2u6d5nCzTnpDdyTwkrcLgU799nlhFDtE/V2g4EoR5An/mmKDieuaSUrD1knsETo
	 zqZVxv5J4DBFOLT40ZeOgIrOd66WUPJ+ciN+rUr7ztr1OMv2eEWNgCdkQ0hrXNhlPkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611251;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cHOSqr60TWme/UlNpqM1TetIvhlns7EgMj59uqESbBE=;
	b=POv0RvNCIJT/SQxcSqL1xdj99/cdgLawZfjmKV4ckJ6uAkgkb6kpoyICkcos+83wMBzE
	 /P/Zs3hfEJR8H26mw92M0vKJgAdMIFRJgwk61HhG5ab4+PpAzBZZzqs5JwRep9ZymNKhu
	 8aI7q2rCRcrNa3YuVPmTdky6QpptdzoKMH7/LXIHmAr/enxaRKLGPDChHRlLKnC6Z53Iz
	 rWJR0igM2iq0nDBLEk7KB/xOGr6YHCLCKAlugtDIWReCk3zJRwramt+YPoKGtn9S29XEl
	 HzwnB0daQLpmxXvXwhgyi8+4L1zcSLLh7p/EjVZMPlpqO27LQwt23YHIfKfsYt893IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSvcujqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107AE606A684
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 06:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSvcujqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C3021F000DA;
	Wed, 30 Dec 2026 06:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798611250;
	bh=cHOSqr60TWme/UlNpqM1TetIvhlns7EgMj59uqESbBE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SSvcujqIROKyJ7DyZC9MtKeF5ib0Xga0ZIP1SQP0VqMb/bGdkvdRAGMDhUgItWqzK
	 69G3wQK33qQVoFIARqnl3inGS0bXusZd5/zaxVAPH3vX2FHhdhPTR4bOWdx7OOZZIW
	 s130twRCh3SLn8RdbO0Y2vw6Y25SQy71I3OCTqqpnKOdIijs7yNDwePsm6u2QRKPMc
	 ChlTbVYTd1vdoPLFaDfy46XyQDhko/Umunc9/AiKQ+j20aR/vcKBl+sgdprsWObPnM
	 zIMxrUyKBG59+GtsAH6dMsnBFZwuvw3ZnvXllMOczkjwyvASm5hPSAUUHFBDylI7FC
	 RHT2DSLP6crYw==
Message-ID: <sashiko-outbox-292338@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] ASoC: rt712-sdca: clear jack on card teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gris Ge" <cnfourt@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261230055803.9701-4-cnfourt@gmail.com>
References: <20261230055803.9701-1-cnfourt@gmail.com>
 <20261230055803.9701-2-cnfourt@gmail.com>
 <20261230055803.9701-3-cnfourt@gmail.com>
 <20261230055803.9701-4-cnfourt@gmail.com>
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
Date: Wed, 30 Dec 2026 06:14:09 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ASoC: rt712-sdca: disable_irq_lock held across
  snd_soc_jack_report()
- [Medium] ASoC: rt712-sdca: missing !first_hw_init guard in
  rt712_sdca_io_init()
- [Medium] ASoC: rt712-sdca: jack pointer desync on resume error in
  set_jack_detect()
- [Medium] ASoC: rt712-sdca: runtime PM resume during devm teardown
  after slave unprobe
- [Low] ASoC: rt712-sdca: stale component->jack in
  rt712_sdca_component_remove()
- [Low] ASoC: rt712-sdca: unlocked scp_sdca_stat2 read in
  interrupt_callback()
- [Low] ASoC: rt712-sdca: redundant teardown I/O when hs_jack is already
  NULL
--

commit 51087ef019887db5ebde7779d14c3598a9560d35
Author: Gris Ge <cnfourt@gmail.com>

ASoC: rt712-sdca: clear jack on card teardown

This commit clears the card-owned jack pointer, cancels delayed jack work,
and disables jack interrupts on card teardown via set_jack(NULL) and a
component .remove fallback.  It also serializes hs_jack updates with
disable_irq_lock and switches the codec mutexes and runtime PM enablement
to devm helpers so they outlive component removal.

> diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-s=
dca-sdw.c
> index c0385644cd221..65326fc836fee 100644
> --- a/sound/soc/codecs/rt712-sdca-sdw.c
> +++ b/sound/soc/codecs/rt712-sdca-sdw.c

[ ... ]

> @@ -345,15 +348,21 @@ static int rt712_sdca_interrupt_callback(struct sdw=
_slave *slave,
>  			"%s scp_sdca_stat1=3D0x%x, scp_sdca_stat2=3D0x%x\n", __func__,
>  			rt712->scp_sdca_stat1, rt712->scp_sdca_stat2);
> =20
> -	if (status->sdca_cascade && !rt712->disable_irq)
> +	if (status->sdca_cascade && READ_ONCE(rt712->hs_jack) &&
> +	    !rt712->disable_irq)
>  		mod_delayed_work(system_power_efficient_wq,
>  			&rt712->jack_detect_work, msecs_to_jiffies(30));
> =20
> +	if (!READ_ONCE(rt712->hs_jack))
> +		rt712_sdca_clear_jack_state(rt712);
> +
>  	mutex_unlock(&rt712->disable_irq_lock);

[Severity: Low]
Does rt712_sdca_interrupt_callback() still read rt712->scp_sdca_stat2
outside disable_irq_lock?

Earlier in rt712_sdca_interrupt_callback(), before locking
disable_irq_lock:

sound/soc/codecs/rt712-sdca-sdw.c:rt712_sdca_interrupt_callback() {
	if (cancel_delayed_work_sync(&rt712->jack_detect_work)) {
		dev_warn(&slave->dev, "%s the pending delayed_work was cancelled", __func=
__);
		/* avoid the HID owner doesn't change to device */
		if (rt712->scp_sdca_stat2)
			scp_sdca_stat2 =3D rt712->scp_sdca_stat2;
	}
}

Because rt712_sdca_set_jack_detect() now zeroes rt712->scp_sdca_stat2
under disable_irq_lock without holding slave->sdw_dev_lock, this creates
a data race and can OR stale button status from a torn-down card into a
newly bound one if unbind and rebind happen before disable_irq_lock is
acquired.  Saving the return value of cancel_delayed_work_sync() and
reading rt712->scp_sdca_stat2 after locking disable_irq_lock avoids both.

[ ... ]

> diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
> index d2ca67390b040..5f980eba2e523 100644
> --- a/sound/soc/codecs/rt712-sdca.c
> +++ b/sound/soc/codecs/rt712-sdca.c

[ ... ]

> @@ -470,9 +469,13 @@ static void rt712_sdca_jack_detect_handler(struct wo=
rk_struct *work)
>  {
>  	struct rt712_sdca_priv *rt712 =3D
>  		container_of(work, struct rt712_sdca_priv, jack_detect_work.work);
> +	struct snd_soc_jack *hs_jack;
>  	int btn_type =3D 0, ret;
> =20
> -	if (!rt712->hs_jack)
> +	guard(mutex)(&rt712->disable_irq_lock);
> +
> +	hs_jack =3D READ_ONCE(rt712->hs_jack);
> +	if (!hs_jack)
>  		return;

[ ... ]

> -	snd_soc_jack_report(rt712->hs_jack, rt712->jack_type | btn_type,
> -			SND_JACK_HEADSET |
> -			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
> -			SND_JACK_BTN_2 | SND_JACK_BTN_3);
> +	snd_soc_jack_report(hs_jack, rt712->jack_type | btn_type,
> +			    SND_JACK_HEADSET |
> +			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
> +			    SND_JACK_BTN_2 | SND_JACK_BTN_3);

[Severity: High]
Can holding rt712->disable_irq_lock across snd_soc_jack_report() in
rt712_sdca_jack_detect_handler() and rt712_sdca_btn_check_handler()
cause an ABBA deadlock with card->dapm_mutex?

snd_soc_jack_report() calls snd_soc_dapm_sync(), which acquires
card->dapm_mutex and waits on dapm_pre_sequence_async().  Because
soc_sdca_dev_rt712 rests at SND_SOC_BIAS_OFF, bias power-up calls
pm_runtime_get_sync(&slave->dev) -> rt712_sdca_dev_resume(), which
acquires rt712->disable_irq_lock (or waits in sdw_slave_wait_for_init()
for rt712_sdca_update_status() and rt712_sdca_io_init(), both of which
also acquire disable_irq_lock):

CPU0                              CPU1
----                              ----
lock(&card->dapm_mutex)
                                  lock(&rt712->disable_irq_lock)
lock(&rt712->disable_irq_lock)
                                  lock(&card->dapm_mutex)

 *** DEADLOCK ***

CPU0: dapm_power_widgets() -> dapm_pre_sequence_async() ->
      pm_runtime_get_sync() -> rt712_sdca_dev_resume()
CPU1: rt712_sdca_jack_detect_handler() -> snd_soc_jack_report() ->
      snd_soc_dapm_sync()

If &slave->dev is already runtime-suspended when the work item calls
snd_soc_jack_report(), the same path self-deadlocks inside the async
DAPM domain.  Holding disable_irq_lock across card-wide DAPM sync also
stalls rt712_sdca_interrupt_callback() and sibling peripherals in the
sequential sdw_handle_slave_status() loop.

Since rt712_sdca_set_jack_detect(NULL) drains both work items with
cancel_delayed_work_sync() before the jack is freed, could the handlers
snapshot hs_jack, jack_type and btn_type under disable_irq_lock and
release it before calling snd_soc_jack_report()?

[ ... ]

> @@ -677,10 +709,21 @@ static int rt712_sdca_set_jack_detect(struct snd_so=
c_component *component,
>  	struct rt712_sdca_priv *rt712 =3D snd_soc_component_get_drvdata(compone=
nt);
>  	int ret;
> =20
> -	rt712->hs_jack =3D hs_jack;
> +	scoped_guard(mutex, &rt712->disable_irq_lock) {
> +		WRITE_ONCE(rt712->hs_jack, hs_jack);
> +		if (!hs_jack)
> +			rt712_sdca_clear_jack_state(rt712);
> +	}
> +	if (!hs_jack) {
> +		cancel_delayed_work_sync(&rt712->jack_detect_work);
> +		cancel_delayed_work_sync(&rt712->jack_btn_check_work);
> +		scoped_guard(mutex, &rt712->disable_irq_lock)
> +			rt712_sdca_clear_jack_state(rt712);
> +	}
> =20
> -	if (!rt712->first_hw_init)
> -		return 0;
> +	scoped_guard(mutex, &rt712->disable_irq_lock)
> +		if (!rt712->first_hw_init)
> +			return 0;
> =20
>  	ret =3D pm_runtime_resume_and_get(component->dev);

[Severity: Medium]
Can a pm_runtime_resume_and_get() failure here leave rt712->hs_jack out
of sync with component->jack?

snd_soc_component_set_jack() only updates component->jack when
driver->set_jack() returns 0.  On attach (hs_jack !=3D NULL), returning a
negative error without rolling back rt712->hs_jack leaves the codec
pointing at the jack while component->jack stays NULL, so
snd_soc_card_unbind() skips set_jack(NULL) for callers that ignore the
return value (such as simple_util_init_aux_jacks()).

On detach (hs_jack =3D=3D NULL), software detachment has already completed,
yet returning a negative resume error prevents
snd_soc_component_set_jack() from clearing component->jack, leaving a
dangling pointer to the freed jack.

[ ... ]

> @@ -701,6 +744,17 @@ static int rt712_sdca_set_jack_detect(struct snd_soc=
_component *component,
>  	return 0;
>  }
> =20
> +/*
> + * The jack belongs to the card but this component can outlive it: the c=
ard is
> + * torn down when any of its component drivers is unbound. Drop the card=
-owned
> + * jack pointer and drain the delayed jack work before the card, its DAPM
> + * context and the snd_jack it owns are freed.
> + */
> +static void rt712_sdca_component_remove(struct snd_soc_component *compon=
ent)
> +{
> +	rt712_sdca_set_jack_detect(component, NULL, NULL);
> +}

[Severity: Low]
Should rt712_sdca_component_remove() call
snd_soc_component_set_jack(component, NULL, NULL) instead of calling
rt712_sdca_set_jack_detect() directly?

When snd_soc_card_bind() fails after jack setup (for example on a later
DAI link returning -EPROBE_DEFER), snd_soc_card_cleanup_resources()
invokes component->driver->remove() without running
snd_soc_card_unbind(), and snd_soc_component_remove() does not clear
component->jack.  Bypassing snd_soc_component_set_jack() leaves
component->jack pointing at the freed card's snd_soc_jack.

[ ... ]

> @@ -1623,6 +1677,7 @@ static int rt712_sdca_dmic_probe(struct snd_soc_com=
ponent *component)
> =20
>  static const struct snd_soc_component_driver soc_sdca_dev_rt712 =3D {
>  	.probe =3D rt712_sdca_probe,
> +	.remove =3D rt712_sdca_component_remove,
>  	.controls =3D rt712_sdca_controls,
>  	.num_controls =3D ARRAY_SIZE(rt712_sdca_controls),
>  	.dapm_widgets =3D rt712_sdca_dapm_widgets,
> @@ -1631,6 +1686,7 @@ static const struct snd_soc_component_driver soc_sd=
ca_dev_rt712 =3D {
>  	.num_dapm_routes =3D ARRAY_SIZE(rt712_sdca_audio_map),
>  	.set_jack =3D rt712_sdca_set_jack_detect,
>  	.endianness =3D 1,
> +	.jack_cleanup_on_unbind =3D 1,
>  };

[Severity: Low]
Does setting both .jack_cleanup_on_unbind and .remove without an early
return in rt712_sdca_set_jack_detect() cause redundant teardown I/O?

During snd_soc_card_unbind(), the core calls set_jack(NULL) and then
immediately runs rt712_sdca_component_remove() ->
rt712_sdca_set_jack_detect(component, NULL, NULL) a second time.
Because rt712_sdca_set_jack_detect() does not return early when
rt712->hs_jack is already NULL, every card unbind runs the teardown
register writes twice, and speaker-only configurations without a jack
unnecessarily runtime-resume the codec and sync regcache on unbind.

[ ... ]

> @@ -1892,6 +1955,17 @@ int rt712_sdca_init(struct device *dev, struct reg=
map *regmap,
>  	/* JD source uses JD1 in default */
>  	rt712->jd_src =3D RT712_JD1;
> =20
> +	/* set autosuspend parameters */
> +	pm_runtime_set_autosuspend_delay(dev, 3000);
> +	pm_runtime_use_autosuspend(dev);
> +
> +	/* make sure the device does not suspend immediately */
> +	pm_runtime_mark_last_busy(dev);
> +
> +	ret =3D devm_pm_runtime_enable(dev);
> +	if (ret)
> +		return ret;
> +
>  	if (slave->id.part_id !=3D RT712_PART_ID_713)
>  		ret =3D  devm_snd_soc_register_component(dev,
>  				&soc_sdca_dev_rt712, rt712_sdca_dai, ARRAY_SIZE(rt712_sdca_dai));

[Severity: Medium]
Can keeping runtime PM enabled until after devm_component_release()
resume the codec after sdw_bus_remove() has cleared slave->probed?

On SoundWire driver unbind, __device_release_driver() can synchronously
runtime-suspend an idle codec via pm_runtime_put_sync(), then
sdw_bus_remove() sets slave->probed =3D false before
device_unbind_cleanup() runs devm_component_release() ->
snd_soc_card_unbind() -> pm_runtime_resume_and_get().

When the SoundWire manager resumes and the peripheral re-attaches,
sdw_update_slave_status() checks slave->probed and skips
rt712_sdca_io_init(), yet sdw_handle_slave_status() still completes
slave->initialization_complete.  rt712_sdca_dev_resume() then syncs both
regcaches and writes jack registers onto an uninitialized codec.  If the
peripheral cannot re-attach during teardown, sdw_slave_wait_for_init()
stalls for 5 seconds per call (10 seconds across card unbind and
component remove).

[ ... ]

> @@ -2129,22 +2196,26 @@ int rt712_sdca_io_init(struct device *dev, struct=
 sdw_slave *slave)
>  		rt712_sdca_vb_io_init(rt712);
>  	}
> =20
> +	scoped_guard(mutex, &rt712->disable_irq_lock) {
> +		rt712->first_hw_init =3D true;
> +		init_jack =3D READ_ONCE(rt712->hs_jack);
> +	}
> +
>  	/*
>  	 * if set_jack callback occurred early than io_init,
>  	 * we set up the jack detection function now
>  	 */
> -	if (rt712->hs_jack && (!rt712->first_hw_init))
> +	if (init_jack)
>  		rt712_sdca_jack_init(rt712);

[Severity: Medium]
Was the !first_hw_init guard intentionally dropped from init_jack?

Commit 923ff8155ef6 ("ASoC: rt712: avoid duplicate reset in io_init")
restricted rt712_sdca_jack_init() here to initial bring-up.  Without
!first_hw_init, rt712_sdca_jack_init() runs on every subsequent
re-attach or resume while regcache_cache_bypass is enabled.

That causes rt712_sdca_button_detect() to discard any pending wake-up
button event and hand HIDTX ownership back to the device, pulses the GE
interrupt trigger for a spurious SoundWire alert and 30 ms
jack_detect_work wakeup, and adds redundant uncached register I/O inside
sdw_handle_slave_status().  On card rebind while suspended, the
following regcache_sync() in rt712_sdca_dev_resume() also overwrites
RT712_GE_RELATED_CTL1 back to the cached disabled value before
set_jack() runs jack_init() again.

Setting init_jack =3D !first_hw_init && READ_ONCE(rt712->hs_jack) keeps
the race fix for initial bring-up without re-running jack_init() on
subsequent resumes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230055803.9701=
-1-cnfourt@gmail.com?part=3D3
