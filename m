Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033052;
	b=hhPSZpqlkNDejM8R4jdvNHhDa4KBzYPAB5RqGpD4NdSKzKdnql8t1Enjyi2GfmqJ4Mg0
	 ORS4p/BLxW/V+WVoPLkFEYIZPRtbhuxlhpObYTakJ+5KJTRrJe7srow/KcLzUYZoG9b0k
	 Obw61R4wsxOVzh+6pFJLXSa5v4xPxZwo0Ou9Yc/0At84I9omFvFpO/vtKrx9KUg5zYlgs
	 7i6DtI16fA7DJelAbqY9Y1CuOpDQ+7s/GUcqNUnzcLTi4shQYOFX9dCj1AdiYcIDW2QEA
	 1HbS/98QNSw350QgZJhe8tZKqMSmUJpEbwXbo0pHXG6xsZLbLcuduhPk4pf26wL0kEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b0J8NCxoTavOwjIoWejsmN1xIRvOpzy4neo521LgtjE=;
	b=AdJr0fBr4a6MQZVw3wkpgFQ4+bQuYnnQcYDVelwgj5I9onFjVM9qGojTdwmzfacl89ok
	 hvjlOpultRJJmYwcgKHSn/U1PeMykNUWMHNY4RsSQDutvEJ3GK0wispx6EOLd9tWQZV+8
	 0rbrqfzX462OlAgetyc53QlBg7NoeUJA4wGaSOvcYhgKuTaoUf2+mrajbWG9nbdU8WlRf
	 EPYQnizKTWMeY/fqTfz+4GOMK0EBvK3IqYfPe7FcOld9mFnJK6FkQ2V+Xa6jFdZ4Xc99t
	 wY0W5efwJv92yUiI5No4EsnPPJjZOefsi9qJK49FF1P2R4whLaC9x/fqMqDuIf/I17w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiFK96bc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CEC606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiFK96bc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EE0D1F000E7;
	Wed, 23 Dec 2026 13:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033052;
	bh=b0J8NCxoTavOwjIoWejsmN1xIRvOpzy4neo521LgtjE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fiFK96bcCWBDjJMj+y6tvLbj/z85Zj4LD2Ss4cmlJ/kxmBVKAzYaZbmpm0TNGne0m
	 Q8/6auTO6l9aEhMblRF0jZDOvgqQEteYwNptVEF8DpWYeGJaPUC693NGOvVBbjUcIT
	 aSvc9dEgu5q12Q+BbNzmy/llBAAf/nLCqIS4FP5HFvfnC0DxOrGXlHUyWwbzMAkAUI
	 x3VMIQ/yUOpU8GcoAHF7GpRtTm1atA+TGs8BG9RAjPlOOSJclDo3/VCo8xoRBv8STL
	 +0HJjSLXNEzNVyX/40/BF/DIKYZh8dJa4Tp9fnI35uCAv6mKsv54dn12r2FYXZI2oy
	 eDM6jgYfmhGXg==
Message-ID: <sashiko-outbox-286232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] ASoC: ts3a227e: Defer key detection for
 jack-powered bias
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223131413.3654591-4-mauriziocasciano7@gmail.com>
References: <20261223131413.3654591-1-mauriziocasciano7@gmail.com>
 <20261223131413.3654591-4-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 13:37:31 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ASoC: ts3a227e: I2C errors stall key arming and hide
  set_bias_jack() failures
- [Medium] ASoC: ts3a227e: link exit disconnect re-enables DAPM pins
  after shutdown
- [Medium] ASoC: ts3a227e: ts3a227e_set_bias_jack() leaves state armed
  on error return
- [Medium] ASoC: ts3a227e: ts3a227e_suspend() does not cancel pending
  key_work
- [Medium] ASoC: ts3a227e: disable_irq() fails to serialize non-IRQ jack
  callers
- [Medium] ASoC: ts3a227e: TOCTOU race on delayed_work_pending() during
  key settling
- [Medium] ASoC: ts3a227e: KP_ENABLE can remain stuck enabled after jack
  removal
--

commit 20d16fd774ae87608c8a2b9f120e5a8bcf7d4e68
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Defer key detection for jack-powered bias

This commit adds ts3a227e_set_bias_jack() and delayed work to defer
enabling keypad detection until jack-powered mic bias has settled, and
serializes jack attachment against the threaded IRQ.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index 108cf95c6b6e7..f235e94ba0d14 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -220,9 +223,35 @@ static int ts3a227e_new_jack_state(struct ts3a227e *=
ts, unsigned int acc)
>  	return 1;
>  }
> =20
> -static irqreturn_t ts3a227e_interrupt(int irq, void *data)
> +static int ts3a227e_arm_keys(struct ts3a227e *ts)
> +{
> +	unsigned int acc;
> +	int ret;
> +
> +	ret =3D ts3a227e_read_state(ts, TS3A227E_REG_ACCESSORY_STATUS, &acc);
> +	if (ret)
> +		return ret;
> +	if (!(acc & JACK_INSERTED) || !(acc & EITHER_MIC_MASK))
> +		return 0;
> +
> +	return regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
> +				  KP_ENABLE, KP_ENABLE);
> +}

[Severity: Medium]
Can KP_ENABLE stay stuck enabled after the headset is unplugged?

If the headset is removed between reading TS3A227E_REG_ACCESSORY_STATUS
and writing KP_ENABLE here, the chip auto-clears KP_ENABLE on removal and
this write sets it back to 1 on the unplugged jack.  When the pending
INS_REM_EVENT then runs ts3a227e_new_jack_state() with mic false,
KP_ENABLE is never cleared, so it remains enabled while unplugged and
throughout the next headset's settling window.

ts3a227e_enable_jack_detect() has a similar gap because it enables
KP_ENABLE from cached mic_present without re-reading accessory status or
draining KP_INTERRUPT, even if the card binds synchronously from
devm_snd_soc_register_component() before interrupts are unmasked in
ts3a227e_i2c_probe().  Clearing KP_ENABLE in ts3a227e_new_jack_state()
when !mic (or when deferring key arming) would prevent it from staying
stuck.

[ ... ]

> @@ -236,6 +265,19 @@ static irqreturn_t ts3a227e_interrupt(int irq, void =
*data)
>  		return IRQ_NONE;
>  	}
> =20
> +	if (arm && !(int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT)) &&
> +	    !discard) {
> +		/* Do not carry a latched key across an unpowered interval. */
> +		ret =3D regmap_read(regmap, TS3A227E_REG_KP_INTERRUPT, &kp_int_reg);
> +		if (!ret)
> +			ret =3D ts3a227e_arm_keys(ts3a227e);
> +		if (ret) {
> +			dev_err(dev, "failed to arm keys: %d\n", ret);
> +			ts3a227e->recheck =3D true;
> +		}
> +		return IRQ_HANDLED;
> +	}

[Severity: Medium]
Will a transient I2C error here leave keypad detection permanently
disabled until the headset is replugged or the system suspends?

While KP_ENABLE is 0, button presses do not assert INTB, so setting
recheck =3D true without rescheduling key_work leaves recovery stranded
with nothing to trigger another check.

The same stall happens in three other error paths:
ts3a227e_key_work() ignores an IRQ_NONE return from
ts3a227e_process_events(ts, true) on a TS3A227E_REG_INTERRUPT read error;
a failed accessory or KP_INTERRUPT read sets recheck =3D true, which causes
the !ts3a227e->recheck check at the end of ts3a227e_process_events() to
skip scheduling key_work; and ts3a227e_set_bias_jack() only converts
IRQ_NONE to -EIO, silently returning 0 when those later reads fail.

[ ... ]

> @@ -264,7 +306,8 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *=
data)
>  	}
> =20
>  	/* Drain old events before accepting keys on a recovered jack. */
> -	if (discard || !ts3a227e->mic_present)
> +	if (discard || !ts3a227e->mic_present || !ts3a227e->jack ||
> +	    delayed_work_pending(&ts3a227e->key_work))
>  		kp_int_reg =3D 0;

[ ... ]

> +/* Never wait for the bias with the DAPM or jack mutex held. */
> +static void ts3a227e_key_work(struct work_struct *work)
> +{
> +	struct ts3a227e *ts =3D container_of(work, struct ts3a227e, key_work.wo=
rk);
> +
> +	/* The IRQ may have restarted the settling interval. */
> +	disable_irq(ts->irq);
> +	if (ts->jack && ts->mic_present && !delayed_work_pending(&ts->key_work)=
) {
> +		if (!ts3a227e_card_ready(ts)) {
> +			ts->recheck =3D true;
> +			mod_delayed_work(system_wq, &ts->key_work,
> +					 msecs_to_jiffies(ts->settle_ms) + 1);
> +		} else {
> +			ts3a227e_process_events(ts, true);
> +		}
> +	}
> +	enable_irq(ts->irq);
> +}

[Severity: Medium]
Can ts3a227e_interrupt() accept a spurious key press and leave it stuck
down right as key_work begins to run?

process_one_work() clears WORK_STRUCT_PENDING_BIT before invoking
ts3a227e_key_work(), so delayed_work_pending(&ts->key_work) becomes false
before disable_irq(ts->irq) runs:

kworker                           irq thread
process_one_work()
  clear WORK_STRUCT_PENDING_BIT
                                  ts3a227e_interrupt()
                                    delayed_work_pending() =3D=3D false
                                    buttons_held |=3D ... <-- spurious press
                                    ts3a227e_jack_report()
ts3a227e_key_work()
  disable_irq(ts->irq)
  ts3a227e_process_events(..., true)
    ts3a227e_arm_keys()           <-- returns without clearing buttons_held

Tracking an explicit settling or keys_armed flag instead of
delayed_work_pending() would close this window.

[ ... ]

> +/**
> + * ts3a227e_set_bias_jack - attach a jack that powers its microphone via=
 pins
> + * @component: headset switch
> + * @jack: jack, or NULL to disconnect before card suspend or link removal
> + * @settle_ms: settling interval after reporting the microphone
> + *
> + * Call from late probe and resume_post. Disconnect from suspend_pre and
> + * the DAI link exit callback, before the supplying codec goes away.
> + */
> +int ts3a227e_set_bias_jack(struct snd_soc_component *component,
> +			   struct snd_soc_jack *jack, unsigned int settle_ms)
> +{
> +	struct ts3a227e *ts =3D snd_soc_component_get_drvdata(component);
> +	int ret;
> +
> +	if (jack && !settle_ms)
> +		return -EINVAL;
> +
> +	disable_irq(ts->irq);
> +	cancel_delayed_work_sync(&ts->key_work);
> +	ret =3D regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2, KP_ENABL=
E, 0);
> +	if (ts->buttons_held) {
> +		ts->buttons_held =3D 0;
> +		ts3a227e_jack_report(ts);
> +	}

[Severity: Medium]
Can disconnecting from the DAI link exit callback power mic-bias DAPM
widgets back on after snd_soc_dapm_shutdown()?

In snd_soc_card_cleanup_resources(), snd_soc_dapm_shutdown() runs before
snd_soc_link_exit(), and is not called again before snd_soc_dapm_free():

sound/soc/soc-card.c:snd_soc_card_cleanup_resources() {
    ...
	snd_soc_dapm_shutdown(card);

	/* release machine specific resources */
	for_each_card_rtds(card, rtd)
		if (rtd->initialized)
			snd_soc_link_exit(rtd);
    ...
}

Because ts3a227e still has KP_ENABLE armed during shutdown, powering down
mic bias can itself trigger a spurious key-press IRQ.  When link exit
then calls ts3a227e_set_bias_jack(component, NULL, 0) with buttons_held
non-zero, ts3a227e_jack_report() runs snd_soc_jack_report() with plugged
and mic_present still true, re-enabling the jack pins and running
snd_soc_dapm_sync() to power widgets back up after shutdown.

> +	ts->jack =3D NULL;
> +	ts->settle_ms =3D settle_ms;
> +	if (jack) {
> +		if (!snd_soc_card_is_instantiated(jack->card))
> +			ts3a227e_map_keys(jack);
> +		ts->jack =3D jack;
> +		ts->recheck =3D true;
> +		if (ts3a227e_process_events(ts, false) =3D=3D IRQ_NONE && !ret)
> +			ret =3D -EIO;
> +	}
> +	enable_irq(ts->irq);
> +
> +	return ret;
> +}

[Severity: Medium]
Does ts3a227e_set_bias_jack() leave ts->jack, ts->settle_ms, and key_work
armed when returning an error?

If regmap_update_bits() fails to clear KP_ENABLE, execution still enters
if (jack), stores ts->jack, and runs ts3a227e_process_events(), which can
schedule key_work before returning negative ret.  Similarly, when
ts3a227e_process_events() returns IRQ_NONE and ret becomes -EIO,
ts->jack, ts->settle_ms, and ts->recheck are not unwound.  A caller that
treats an error return as not attached (unlike ts3a227e_enable_jack_detect()
which clears ts->jack on error) can later free the jack while it is still
referenced here.

[ ... ]

> @@ -293,16 +419,20 @@ int ts3a227e_enable_jack_detect(struct snd_soc_comp=
onent *component,
>  				struct snd_soc_jack *jack)
>  {
>  	struct ts3a227e *ts3a227e =3D snd_soc_component_get_drvdata(component);
> +	int ret =3D 0;
> =20
> -	snd_jack_set_key(jack->jack, SND_JACK_BTN_0, KEY_PLAYPAUSE);
> -	snd_jack_set_key(jack->jack, SND_JACK_BTN_1, KEY_VOICECOMMAND);
> -	snd_jack_set_key(jack->jack, SND_JACK_BTN_2, KEY_VOLUMEUP);
> -	snd_jack_set_key(jack->jack, SND_JACK_BTN_3, KEY_VOLUMEDOWN);
> -
> -	ts3a227e->jack =3D jack;
> +	disable_irq(ts3a227e->irq);
> +	if (jack) {
> +		ts3a227e_map_keys(jack);
> +		if (ts3a227e->mic_present)
> +			ret =3D regmap_update_bits(ts3a227e->regmap, TS3A227E_REG_SETTING_2,
> +						 KP_ENABLE, KP_ENABLE);
> +	}
> +	ts3a227e->jack =3D ret ? NULL : jack;
>  	ts3a227e_jack_report(ts3a227e);
> +	enable_irq(ts3a227e->irq);
> =20
> -	return 0;
> +	return ret;
>  }

[Severity: Medium]
Can concurrent non-IRQ callers of ts3a227e_set_bias_jack() or
ts3a227e_enable_jack_detect() race because disable_irq() only synchronizes
against the IRQ handler, not against other threads?

disable_irq() nests, so two non-IRQ callers enter at the same time.
snd_soc_resume() runs card->resume_post asynchronously from
card->deferred_resume_work without holding client_mutex or card->mutex,
and snd_soc_card_cleanup_resources() runs snd_soc_link_exit() without
flushing card->deferred_resume_work:

CPU0 (deferred_resume_work)       CPU1 (card unbind)
resume_post()
  ts3a227e_set_bias_jack(jack)
    disable_irq()
                                  snd_soc_link_exit()
                                    ts3a227e_set_bias_jack(NULL)
                                      disable_irq()
                                      ts->jack =3D NULL
                                      enable_irq()
                                  free card / jack
    ts->jack =3D jack
    ts3a227e_process_events()
      ts3a227e_jack_report()      <-- use-after-free

The same race can also NULL-dereference ts->jack->card in
ts3a227e_card_ready() if another thread clears ts->jack concurrently, and
ts3a227e_enable_jack_detect() also lacks cancel_delayed_work_sync() and a
mutex against ts3a227e_key_work().  A mutex in struct ts3a227e would
serialize state transitions across non-IRQ callers, key_work, and the
threaded IRQ.

[ ... ]

> @@ -411,6 +541,7 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
>  	i2c_set_clientdata(i2c, ts3a227e);
>  	ts3a227e->dev =3D dev;
>  	ts3a227e->irq =3D i2c->irq;
> +	INIT_DELAYED_WORK(&ts3a227e->key_work, ts3a227e_key_work);

[Severity: Medium]
Should ts3a227e_suspend() also cancel key_work before returning?

snd_soc_poweroff() in snd_soc_pm_ops does not invoke card->suspend_pre,
so during hibernation poweroff key_work is not canceled before
ts3a227e_suspend() runs.  Because key_work is queued on non-freezable
system_wq, ts3a227e_key_work() can fire after ts3a227e and its parent
I2C controller suspend and issue regmap I2C accesses on a suspended bus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223131413.3654=
591-1-mauriziocasciano7@gmail.com?part=3D3
