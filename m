Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994674;
	b=YhdRxk1d46SVxta3MmTfSfb/hsuGzk2r7q72F5bq1YM6Ivxba341Ka0PKBawBF0hVrqS
	 n+b4VyAdd7wu6tZNRuDuZHHUlZYEFVuS1NmNvF0T64MnFECIF7IqzHLppc0xeBNTSmJT5
	 NZluDtilvA02ygkL9hXtYL1wRjqLKqNEq4HbDXoy3wiog7nzGOnIf9HkYBcu6CRDmyt/9
	 Jh68TEW/6McieBMZc/Sl/9ZzfYo2vlYrxafszuWZRl4k/bDF/zQjL8wfBFR+Epq8NKJRh
	 +73qASDDyC2ua+eC3KMAfmIuDeWZ+LubnIPGTSCqea9y1n5HwQcHydchrNgQm2CHt5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BZQ4TgY6u+cJM8DwUF7kvsvsSYzIj2ZbDBid2b3oZag=;
	b=LX6O8vfTxGYIL99zW3l0RLApl6TT+kkpsCHAU30rI9HlyafrqB6egnbtSEa4hAWQl9td
	 oE3m6Jpw9iziOmwCL3D8lqJ7Dq8Z8KBhBlvr65CVb/ad643zpHd0J/swPQkC7yt0ABx6D
	 /iIjqXp2oZE2GrzKX10uQjN7N1J70tpVP5PM6RnkCezCUAxjoBPwJh/jHx/swbf+iCDZH
	 lP/Zc/EU5QAmtfxd1QvxxJn7pqrWjaoT/nOj7iBpd9qEw8FNJilYmDHr5mukwyD3OalYc
	 BkC6xgTh3aDCeLvHpWK27PLVMkrCRM8h5l9GDtcxyJq3uBwxzyK+LZJxgMOCxGKL+aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isnB4g3j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868D2606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 02:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isnB4g3j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F11461F000D9;
	Wed, 23 Dec 2026 02:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797994674;
	bh=BZQ4TgY6u+cJM8DwUF7kvsvsSYzIj2ZbDBid2b3oZag=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=isnB4g3jz5dH92ZiksD9O6Y3T3oJZ6oSekBwP4nLvSQ9grfk4owCPTXQ0MIBFrXRp
	 wMtRA5Qf7s13tgOUK+LaCQmvpDx4RbI3ZOOjocKCyynoQZcgc6WI0cmtDhnz3YowJs
	 Qgn5A7nL/RG9yabAq6DKam2vCxbYs52qR+sevq9RlbO4fDpFYquV3NJl0Bq0zjNC+N
	 xRRbFb48fpSTzUjEdpw2Iw+vZrJUc6Wrhc9vYTJs0IGRrooeKBiDxiWxryzfb+psBe
	 0vEJ0Ib5gEOjybJEwpIbK76hiYOBo2kv71g59jStvkghmSikRp7BIJfLFOEMlb9gj8
	 zD8sYabKfp0yw==
Message-ID: <sashiko-outbox-285311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] ASoC: ts3a227e: Allow a codec to supply bias for
 headset buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223023842.1652671-4-mauriziocasciano7@gmail.com>
References: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
 <20261223023842.1652671-4-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 02:57:53 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] ASoC: ts3a227e: ts3a227e_suspend() reports jack after card
  and codec suspend
- [Medium] ASoC: ts3a227e: DAPM UAF during card teardown before
  ts3a227e_remove()
- [Medium] ASoC: ts3a227e: ts3a227e_resume() enables IRQ before deferred
  codec resume
- [Medium] ASoC: ts3a227e: ts3a227e_keys_event() races
  ts3a227e_interrupt() on KP_ENABLE
- [Medium] ASoC: ts3a227e: stuck buttons in ts3a227e_suspend() and
  PRE_PMD
- [Low] ASoC: ts3a227e: unlocked read of internal jack->pins in
  ts3a227e_update_keys()
- [Low] ASoC: ts3a227e: headset swap skips DAPM cycle before
  card->instantiated
- [Low] ASoC: ts3a227e: msleep() in ts3a227e_keys_event() stalls DAPM
  and resume
--

commit bbe75368d67f9b2ec0b041e0f56a23730c1759e7
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Allow a codec to supply bias for headset buttons

This commit adds ts3a227e_enable_jack_detect_with_bias() to model the
headset button resistor ladder as a DAPM path in the bias-supplying codec,
waiting for bias settling before enabling KP_ENABLE and disabling key
detection when DAPM powers the path down.

Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index 38776506fae93..18e7fdf39ceb2 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -169,6 +172,36 @@ static void ts3a227e_jack_report(struct ts3a227e *ts=
3a227e)

[ ... ]

> +static void ts3a227e_update_keys(struct ts3a227e *ts)
> +{
> +	struct snd_soc_dapm_context *dapm =3D ts->bias_dapm;
> +	int ret =3D 0;
> +
> +	if (!ts->jack)
> +		return;
> +
> +	if (dapm) {
> +		if (ts->mic_present)
> +			ret =3D snd_soc_dapm_enable_pin(dapm, "Headset Buttons");
> +		else
> +			ret =3D snd_soc_dapm_disable_pin(dapm, "Headset Buttons");
> +		/* The subsequent jack report syncs cards with jack pins. */
> +		if (!ret && list_empty(&ts->jack->pins))
> +			ret =3D snd_soc_dapm_sync(dapm);
> +	} else if (ts->mic_present) {
> +		/* Removal clears KP_ENABLE in hardware. */
> +		ret =3D ts3a227e_set_keys(ts, true);
> +	}
> +	if (ret)
> +		dev_err(ts->dev, "failed to update headset buttons: %d\n", ret);
> +}

[Severity: Low]
Should ts3a227e_update_keys() avoid inspecting ts->jack->pins directly
without jack->mutex?

struct snd_soc_jack->pins is an ASoC core internal list protected by
jack->mutex in sound/soc/soc-jack.c.  Skipping snd_soc_dapm_sync() when it
is non-empty also forces the DAPM sync (including msleep(ts->settle_ms)) to
run inside snd_soc_jack_report() under jack->mutex before snd_jack_report()
delivers the event to userspace.  Calling snd_soc_dapm_sync(dapm) directly,
or registering the pin via snd_soc_jack_add_pins(), would avoid reaching in=
to
jack->pins.

[Severity: Medium]
Can ts3a227e_resume() re-enable the IRQ before the bias-supplying codec has
finished resuming, allowing ts3a227e_update_keys() to power up MICBIAS on a
still-suspended codec?

Because snd_soc_bind_card() links the card device as a consumer of each
component device, DPM runs ts3a227e_resume() (which calls enable_irq())
before snd_soc_resume() queues snd_soc_card_resume_deferred().  The deferred
worker moves the card out of D3hot to SNDRV_CTL_POWER_D2 before calling
snd_soc_component_resume() on each codec, without holding card->dapm_mutex:

CPU0 (resume worker)                CPU1 (ts3a227e IRQ)
snd_soc_card_resume_deferred()
  snd_power_change_state(..., D2)
  snd_soc_component_resume(codec)
    /* e.g. rt5677_resume() sleeps
     * with cache_only still true */
                                    ts3a227e_interrupt()
                                      ts3a227e_update_keys()
                                        snd_soc_dapm_sync(dapm) <-- races

Once the card is in D2, dapm_suspend_check() allows DAPM power-up to procee=
d.
A pending or incoming interrupt can then run snd_soc_dapm_sync() against a
codec still in regcache_cache_only or reset, enabling KP_ENABLE before the
hardware bias is live.

[ ... ]

> @@ -204,16 +238,18 @@ static int ts3a227e_new_jack_state(struct ts3a227e =
*ts, unsigned int acc)
>  			return ret;
>  		if (setting & KP_ENABLE)
>  			return 0;
> +		if (dapm) {
> +			ret =3D snd_soc_dapm_disable_pin(dapm, "Headset Buttons");
> +			if (!ret)
> +				ret =3D snd_soc_dapm_sync(dapm);
> +			if (ret)
> +				dev_err(ts->dev, "failed to reset buttons: %d\n", ret);
> +		}
>  	}
> =20
>  	ts->mic_present =3D mic;
>  	ts->buttons_held =3D 0;
> -	if (mic) {
> -		ret =3D regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
> -					 KP_ENABLE, KP_ENABLE);
> -		if (ret)
> -			dev_err(ts->dev, "failed to enable keys: %d\n", ret);
> -	}
> +	ts3a227e_update_keys(ts);

[Severity: Low]
What happens if a headset swap interrupt arrives during snd_soc_bind_card()
between snd_soc_dapm_new_widgets() and setting card->instantiated =3D 1?

snd_soc_dapm_new_widgets() calls dapm_power_widgets() directly, setting
w->power =3D 1 on Headset Buttons while card->instantiated is still 0.  If a
swap IRQ runs before card->instantiated becomes 1, snd_soc_dapm_sync() here
is a no-op because snd_soc_dapm_sync_unlocked() returns early when
!snd_soc_card_is_instantiated(), leaving w->power =3D 1.  ts3a227e_update_k=
eys()
then re-enables the pin, so POST_PMU never runs and KP_ENABLE stays disabled
until the headset is unplugged and reinserted.

[ ... ]

> +static int ts3a227e_keys_event(struct snd_soc_dapm_widget *w,
> +			       struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct ts3a227e *ts =3D w->priv;
> +	unsigned int acc;
> +	int ret;
> +
> +	if (!SND_SOC_DAPM_EVENT_ON(event))
> +		return ts3a227e_set_keys(ts, false);
> +
> +	/* Section 10.2.2.4.4: MICP must be stable before KP_ENABLE. */
> +	msleep(ts->settle_ms);
> +	ret =3D ts3a227e_read_state(ts, TS3A227E_REG_ACCESSORY_STATUS, &acc);
> +	if (ret)
> +		return ret;
> +	if (!(acc & JACK_INSERTED) || !(acc & EITHER_MIC_MASK))
> +		return 0;
> +
> +	return ts3a227e_set_keys(ts, true);
> +}

[Severity: Low]
Should the settle_ms wait avoid sleeping synchronously inside a DAPM
POST_PMU callback?

Sleeping in ts3a227e_keys_event() holds card->dapm_mutex for the entire
settling interval, which stalls unrelated audio paths, delays
snd_soc_card_resume_deferred() from returning the card to
SNDRV_CTL_POWER_D0, and on cards with jack pins holds jack->mutex before
snd_jack_report() notifies userspace of headset insertion.  Deferring the
post-settle status check and KP_ENABLE write to a delayed_work (cancelled on
PRE_PMD, remove, and suspend) would avoid blocking DAPM and resume.

[Severity: Medium]
Can ts3a227e_keys_event() race with ts3a227e_interrupt() on
TS3A227E_REG_ACCESSORY_STATUS and KP_ENABLE?

ts3a227e_keys_event() runs from DAPM contexts (such as deferred resume or
suspend) under card->dapm_mutex without serializing against the IRQ thread,
while ts3a227e_interrupt() reads ACCESSORY_STATUS and SETTING_2 without
holding card->dapm_mutex:

CPU0 (DAPM thread)                  CPU1 (ts3a227e IRQ)
ts3a227e_keys_event(POST_PMU)
  msleep(ts->settle_ms)
  read ACCESSORY_STATUS (headset 1)
  /* headset 1 unplugged (HW clears
   * KP_ENABLE), headset 2 plugged */
  ts3a227e_set_keys(ts, true)  <-- sets KP_ENABLE without settling
                                    ts3a227e_interrupt()
                                      ts3a227e_new_jack_state()
                                        read SETTING_2 (sees KP_ENABLE)
                                        return 0  <-- skips swap reset

Because CPU0 sets KP_ENABLE on the unsettled replacement headset right befo=
re
CPU1 checks SETTING_2, swap detection is defeated and stale buttons_held is
not cleared.  A similar race occurs if PRE_PMD clears KP_ENABLE during
snd_soc_suspend() while the IRQ thread checks SETTING_2, or if an unplug
occurs between the status read and ts3a227e_set_keys(ts, true) while the IRQ
hits a transient I2C read error.

[ ... ]

> +static void ts3a227e_remove(struct snd_soc_component *component)
> +{
> +	struct ts3a227e *ts =3D snd_soc_component_get_drvdata(component);
> +
> +	disable_irq(ts->irq);
> +	ts->jack =3D NULL;
> +	ts->bias_dapm =3D NULL;
> +	ts->buttons_held =3D 0;
> +	ts3a227e_set_keys(ts, false);
> +	enable_irq(ts->irq);
> +}

[Severity: Medium]
Is there a use-after-free on ts->bias_dapm and its DAPM widgets during card
teardown before ts3a227e_remove() disables the IRQ?

ts3a227e is bound as an auxiliary component, so during card unbind or
bind-failure unwind, snd_soc_card_cleanup_resources() removes link
components before auxiliary components.  The bias-supplying codec's
snd_soc_component_remove() calls snd_soc_dapm_free(codec_dapm), which frees
widgets and unlinks dapm->dapm_list without holding card->dapm_mutex:

CPU0 (card teardown)                CPU1 (ts3a227e IRQ)
snd_soc_card_cleanup_resources()
  snd_soc_dapm_shutdown(card)
                                    ts3a227e_interrupt()
                                      ts3a227e_update_keys()
                                        snd_soc_dapm_sync(bias_dapm)
                                          ts3a227e_keys_event(POST_PMU)
                                            msleep(ts->settle_ms)
  snd_soc_card_link_components_remove()
    snd_soc_dapm_free(codec_dapm)  /* no card->dapm_mutex */
      kfree(w)
                                            return <-- use-after-free on w
  snd_soc_card_aux_remove()
    ts3a227e_remove()
      disable_irq(ts->irq)

Because ts3a227e->irq stays enabled across link-component removal, an
interrupt arriving after snd_soc_dapm_shutdown() can traverse or mutate
widgets concurrently with lockless freeing, or wake from msleep() after w
and w->name have already been freed.

[ ... ]

> @@ -450,6 +585,12 @@ static int ts3a227e_suspend(struct device *dev)
>  	dev_dbg(ts3a227e->dev, "suspend disable irq\n");
>  	disable_irq(ts3a227e->irq);
> =20
> +	/* Key detection stops when DAPM removes the microphone bias. */
> +	if (ts3a227e->bias_dapm && ts3a227e->buttons_held) {
> +		ts3a227e->buttons_held =3D 0;
> +		ts3a227e_jack_report(ts3a227e);
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Does ts3a227e_suspend() run after snd_soc_suspend() has already suspended
the card and bias-supplying codec?

Because snd_soc_bind_card() links the card device as a consumer of each
component device, Linux DPM runs snd_soc_suspend() before ts3a227e_suspend(=
).
By the time ts3a227e_suspend() executes, the card is in SNDRV_CTL_POWER_D3h=
ot
and link codecs have already suspended.  Calling ts3a227e_jack_report() ->
snd_soc_jack_report() here runs blocking jack notifiers and, when jack->pins
is non-empty, snd_soc_dapm_sync() against an already-suspended card and
codecs.  In addition, leaving ts3a227e->irq enabled until ts3a227e_suspend()
allows an interrupt in the gap after snd_soc_suspend() to drive DAPM on the
already-suspended bias codec.

[Severity: Medium]
Can a headset button become permanently stuck pressed across an aborted
suspend or due to an undrained TS3A227E_REG_KP_INTERRUPT?

During snd_soc_suspend(), snd_soc_dapm_sync() invokes
ts3a227e_keys_event(PRE_PMD), which clears KP_ENABLE and stops hardware
release detection.  If another device aborts suspend before ts3a227e_suspen=
d()
runs, buttons_held is never cleared, so a button released while KP_ENABLE
was 0 remains stuck pressed after resume.

Separately, neither PRE_PMD nor ts3a227e_suspend() reads
TS3A227E_REG_KP_INTERRUPT to clear latched key-press bits before resume.
disable_irq() does not service a hardware-pending interrupt masked before
entry, so if a press latched just before KP_ENABLE was cleared and the butt=
on
was released during suspend, ts3a227e_resume() -> enable_irq() immediately
triggers ts3a227e_interrupt(), which reads the stale PRESS_MASK bit and
reports a stuck phantom button press.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223023842.1652=
671-1-mauriziocasciano7@gmail.com?part=3D3
