Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742398;
	b=DnwoppwzWdH4LtvYDXXdBIowE9jD/DeqeNmNk36I9iBVHEHJ/L+K7AbflVAxWID3uKe8
	 GODSw0Z28CVc2hUiDOJCBu4NoUdbsPasXfa9Fr2eFyWYaUftXNup2sgo+OapN1ZESxjih
	 ZO8Nx1Z4gEECA1xXJAzi0rjxS8ZAcS5r64d/pbyWjlVRqkj3LkcvJpYZrM9Tnlj6DGJ+0
	 Evze4DG9biN3AFe5zMfMY4R45+GyJzv7bjGFIExVAKy+N9zijAgHwzBaPWZfLOnPWIYE3
	 fPFpeAOHwI/0ce5/vKA3LXt+9aD04BlNnwIVPGiihE7Q3o+Dj0R8H5becbk+aytx1bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kQZxm7M3g3UiQlbrbxsO2DgTqEO4Ga23Iskke6yiodI=;
	b=bXjjpQvi+L3vJZolYEwUVQNNYC1N2/P4IntqtS54heggIqQ7n4PP+jUs6RSUPjMVQ41u
	 5i6GQGBNK60JtMJ27yo5k5cmcIPCG9rPoM5Kik2HWWTkkK8rF/LZqaEQEXWE6q5hwAxqM
	 c38c7GqFhSFpUfTa9bGReoUZtJpodH7W6GHrxhKTNvUFR35dnyTEWZVpdNUqQYkwSkFpl
	 9gMHR4tgB8tWTJwOyttpbrr1cQvP8RmFc8H4cLTnxdRUPVZOS50IwXd2gmWtF4Yl+JNu/
	 BlRjv0MGo3djSAZKtzoFWeYCc4J07B86sfvb6cqwiXMa8H4HOFR4Zd4QV2W8yn89vlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gU88pcO6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DA5606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 15:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gU88pcO6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A8011F0092B;
	Tue,  8 Dec 2026 15:06:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742397;
	bh=kQZxm7M3g3UiQlbrbxsO2DgTqEO4Ga23Iskke6yiodI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gU88pcO6Rrb4lWTSseef8VnCf9AKN8xHAeZrTnJqfHvqVwrkXYpbWsuNAHlVNUIpd
	 0Y/+WicDg/yF7IuI5JSM8vIeoW6lXenY4HFugXip8EhTpEHkGAoqnuS1Wif76g0ZNn
	 ljWzv1dVKIPkXHAg9izAT7FDI0kMcr23cNi734IRPNJFTmUDHi6BeZ58kyNWiZxhlk
	 ehzsjS/C791ZAaTtKNq8uuS0JO8wcTxkyrxuD5hFKPz1pOUfhQB6L+w8Vw6ftYIQ0Y
	 JKVx6Y4xbNrPBC6SFeBDAgm1/VW1q8TJizDuEzYF0/vuB46Quk3Zc1xkGUIDUHKNtt
	 PeTUrZ08mVBag==
Message-ID: <sashiko-outbox-256838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ALSA: hda/cs420x: Support headset mic type
 detection on MacBook8,1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shih-Yuan Lee" <fourdollars@debian.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208143548.7333-3-fourdollars@debian.org>
References: <20261208143548.7333-1-fourdollars@debian.org>
 <20261208143548.7333-3-fourdollars@debian.org>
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
Date: Tue, 08 Dec 2026 15:06:37 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] hda/cs420x: UAF in cs_remove() racing with runtime PM
  cs_suspend()
- [High] ALSA: hda/cs420x: UAF in cs4208_mb81_hs_detect_work() on jack
  teardown
- [Medium] hda/cs420x: cs_suspend() cancels hs_detect_work on runtime
  autosuspend
- [Medium] hda/cs420x: unchecked -1 codec read errors corrupt HS
  detection and pin state
- [Medium] hda/cs420x: cs_pm_ready() races jack registration and
  shortens S3 debounce
- [Medium] hda/cs420x: hs_detect_locked() abort clobbers hs_mic_present
  without sync
- [Medium] ALSA: hda/cs420x: hda_jackpoll_work() races with
  cs4208_mb81_sync_mic_jack()
- [Medium] sound/hda: lock-order inversion in
  cs4208_mb81_mic_autoswitch()
- [Medium] ALSA: hda/cs420x: cs_init() grounds mic and delays HS detect
  on every resume
- [Medium] ALSA: hda/cs420x: hs_detect_work() not stopped on CONFIG_PM=3Dn
  shutdown
- [Low] hda/cs420x: comment and commit log misstate stream_enabled vs
  pin_enabled
- [Low] hda/cs420x: hs_detect_work is not stopped at shutdown under
  CONFIG_PM=3Dn
--

commit aadc4fcbc77bef95c6bacccd3a5cb05408458686
Author: Shih-Yuan Lee <fourdollars@debian.org>

ALSA: hda/cs420x: Support headset mic type detection on MacBook8,1

This commit adds asynchronous CS4208 HS3/HS4 headset microphone type
detection for MacBook 8,1, configures GPIO4/GPIO5 and single_adc_amp, and
keeps pin 0x18 powered while serializing its jack state under a new
per-model structure.

> diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/c=
s420x.c
> index a5232782da3db..eda8778c32f00 100644
> --- a/sound/hda/codecs/cirrus/cs420x.c
> +++ b/sound/hda/codecs/cirrus/cs420x.c

[ ... ]

> @@ -277,6 +316,286 @@ static const struct hda_verb cs4208_mb81_coef_verbs=
[] =3D {

[ ... ]

> +static bool cs4208_mb81_hs_sleep(struct cs4208_mb81_data *mb81,
> +				 unsigned int seq, unsigned int msecs)
> +{
> +	unsigned long rem;
> +
> +	if (READ_ONCE(mb81->hs_stopping) || mb81->hs_seq !=3D seq)
> +		return true;
> +	mutex_unlock(&mb81->hs_mutex);
> +	rem =3D wait_for_completion_timeout(&mb81->hs_stop_comp,
> +					  msecs_to_jiffies(msecs));
> +	mutex_lock(&mb81->hs_mutex);
> +	return rem !=3D 0 || READ_ONCE(mb81->hs_stopping) || mb81->hs_seq !=3D =
seq;
> +}

[Severity: Medium]
Can an in-flight detection keep issuing HDA verbs after azx_shutdown() stops
the controller when CONFIG_PM is disabled?

Under CONFIG_PM=3Dn, pm_runtime_force_suspend() in snd_hda_codec_shutdown()=
 is
a no-op stub, so cs_suspend() never sets mb81->hs_stopping or completes
mb81->hs_stop_comp.  Because cs4208_mb81_hs_detect_work() only checks
cs_is_shutting_down() at entry and cs4208_mb81_hs_sleep() never checks it,
the worker wakes up after azx_shutdown() stops CORB/RIRB and hits repeated
RIRB timeouts and IRQ teardown/re-acquisition on the shutting-down PCI
device.

[ ... ]

> +	pwr =3D snd_hda_codec_read(codec, 0x18, 0, AC_VERB_GET_POWER_STATE, 0) &
> +	      AC_PWRST_SETTING;
> +	pinctl =3D snd_hda_codec_read(codec, 0x18, 0,
> +				    AC_VERB_GET_PIN_WIDGET_CONTROL, 0);

[ ... ]

> +	/* Re-verify plug presence after bias ramp */
> +	if (!(snd_hda_codec_read(codec, hp_pin, 0,
> +				 AC_VERB_GET_PIN_SENSE, 0) &
> +	      AC_PINSENSE_PRESENCE))
> +		goto out_abort;

[ ... ]

> +	for (i =3D 0; i < 20; i++) {
> +		if (cs4208_mb81_hs_sleep(mb81, seq, 20))
> +			goto out_abort;
> +		status =3D cs_vendor_coef_get(codec, CS4208_COEF_HS_DET_STATUS);
> +		if (status & CS4208_HSDET_AUTO_DONE)
> +			break;
> +	}

[Severity: Medium]
What happens if snd_hda_codec_read() or cs_vendor_coef_get() returns -1
(0xffffffff) on a verb read error?

Here, pwr becomes 0x0f and pinctl becomes 0xffffffff, which
cs4208_mb81_restore_mic_pin() writes back to pin 0x18.  The same unchecked
-1 return sets AC_PINSENSE_PRESENCE in the pin-sense checks (here and in
cs4208_mb81_hs_detect_work()), sets CS4208_HSDET_AUTO_DONE to break out of
polling early, and if one of c_ctia or c_omtp fails in the manual comparator
fallback, misclassifies a 3-pole headphone as CTIA or OMTP.

[ ... ]

> +out_abort:
> +	if (!READ_ONCE(mb81->hs_stopping)) {
> +		cs4208_mb81_restore_mic_pin(codec, pinctl, pwr);
> +		cs4208_mb81_reset_hs_state(codec, true);
> +	} else {
> +		cs4208_mb81_reset_hs_state(codec, false);
> +	}
> +	return !READ_ONCE(mb81->hs_stopping) && mb81->hs_seq =3D=3D seq;

[Severity: Medium]
Does out_abort clobber mb81->hs_mic_present without syncing jack state when
aborted by a superseding plug event?

If a jack bounce or HP unsol event arrives with hp_present =3D=3D true duri=
ng
cs4208_mb81_hs_sleep(), cs4208_mb81_hp_cb() increments hs_seq without
clearing hs_mic_present.  The waking detection jumps here, sets
hs_mic_present to false via cs4208_mb81_reset_hs_state(), and returns false
so the caller skips cs4208_mb81_sync_mic_jack().  Any intervening
cs4208_mb81_mic_autoswitch() or cs_init() before the rescheduled detection
completes then flaps the headset mic to unplugged while the headset is still
connected.

[ ... ]

> +static void cs4208_mb81_sync_mic_jack(struct hda_codec *codec, bool repo=
rt)
> +{
> +	struct cs_spec *spec =3D codec->spec;
> +	struct cs4208_mb81_data *mb81 =3D spec->mb81;
> +	struct hda_jack_tbl *jack =3D snd_hda_jack_tbl_get(codec, 0x18);
> +	bool present =3D READ_ONCE(mb81->hs_mic_present);
> +
> +	if (jack) {
> +		jack->pin_sense =3D present ? AC_PINSENSE_PRESENCE : 0;
> +		jack->jack_dirty =3D 0;
> +	}
> +	snd_hda_gen_mic_autoswitch(codec, NULL);

[Severity: Medium]
Can hda_jackpoll_work() race with cs4208_mb81_sync_mic_jack() and leave the
capture mux stuck on Internal Mic when jackpoll_ms is enabled?

Because jack->phantom_jack is 0 and snd_hda_jack_poll_all() ignores
jack->block_report, hda_jackpoll_work() runs without mb81->hs_mutex and
marks pin 0x18 dirty:

kworker (hs_detect_work)          kworker (jackpoll_work)
cs4208_mb81_sync_mic_jack()
  jack->pin_sense =3D PRESENCE
  jack->jack_dirty =3D 0
                                  snd_hda_jack_set_dirty_all()
                                    jack->jack_dirty =3D 1
  snd_hda_gen_mic_autoswitch()
    jack_detect_update()          <-- reads hw sense 0, clears jack_dirty
      mux_select(Internal Mic)
  snd_jack_report(Headset Mic)
                                  snd_hda_jack_poll_all()
                                    !jack->jack_dirty -> skipped

Userspace is told Headset Mic is present while the capture mux stays on
Internal Mic, and subsequent poll ticks see old_sense =3D=3D 0 =3D=3D new_s=
ense and
never invoke the callback to recover.

> +	if (report && jack && jack->jack)
> +		snd_jack_report(jack->jack, present ? jack->type : 0);
> +}

[Severity: High]
Can this snd_jack_report() call hit a use-after-free on jack->input_dev or
struct snd_jack during driver unbind or card removal?

mb81->hs_detect_work is only stopped in cs_remove(), which runs after
snd_hda_jack_tbl_disconnect() in hda_codec_driver_remove() and after
snd_device_free_all() frees SNDRV_DEV_JACK during snd_card_free():

CPU0 (rmmod / unbind)             CPU1 (hs_detect_work)
hda_codec_driver_remove()
  snd_hda_jack_tbl_disconnect()
    snd_jack_dev_disconnect()
      input_unregister_device(
        jack->input_dev)          cs4208_mb81_sync_mic_jack()
                                    snd_jack_report(jack->jack, ...)
                                      input_get_device(jack->input_dev)
                                        <-- use-after-free
      jack->input_dev =3D NULL
  driver->ops->remove(codec)
    cs_remove()
      disable_delayed_work_sync()

On card teardown (snd_card_free()), SNDRV_DEV_JACK is freed before
SNDRV_DEV_CODEC calls cs_remove(), exposing struct snd_jack itself to a
use-after-free here.

> +static bool cs_pm_ready(struct hda_codec *codec)
> +{
> +	return !IS_ENABLED(CONFIG_PM) ||
> +	       pm_runtime_enabled(hda_codec_dev(codec));
> +}

[Severity: Medium]
Is pm_runtime_enabled() a reliable check for probe completion and S3/S4
resume?

During probe under CONFIG_PM=3Dy, snd_device_register_all() registers
SNDRV_DEV_CODEC (calling pm_runtime_enable()) before SNDRV_DEV_JACK, so a
retrying hs_detect_work can call snd_jack_report() concurrently with
snd_jack_input_dev_register() setting up jack->input_dev.  Under
CONFIG_PM=3Dn, cs_pm_ready() is already true inside cs_init(), allowing
hs_detect_work to run before cs_build_controls() creates jack kctls or sets
jack->block_report =3D 1.

During S3/S4 resume under CONFIG_PM=3Dy, pm_runtime_force_resume() invokes
cs_init() before pm_runtime_enable(), so cs_pm_ready() returns false and
shortens the debounce delay in cs_init() from 500 ms to 100 ms.

[ ... ]

> +static void cs4208_mb81_mic_autoswitch(struct hda_codec *codec,
> +				       struct hda_jack_callback *cb)
> +{
> +	struct cs_spec *spec =3D codec->spec;
> +	struct cs4208_mb81_data *mb81 =3D spec->mb81;
> +
> +	if (!mb81)
> +		return;
> +
> +	mutex_lock(&mb81->hs_mutex);
> +	cs4208_mb81_sync_mic_jack(codec, false);
> +	mutex_unlock(&mb81->hs_mutex);
> +}

[Severity: Medium]
Does acquiring mb81->hs_mutex without first pinning runtime PM invert the
runtime PM -> hs_mutex lock order?

cs4208_mb81_sync_mic_jack() calls snd_hda_gen_mic_autoswitch() ->
mux_select(), which issues HDA verbs via call_exec_verb() ->
pm_runtime_get_sync() when codec->core.in_pm =3D=3D 0.  When reached from t=
he
Channel Mode kcontrol path (ch_mode_put() -> set_multi_io() ->
update_automute_all(), e.g. after pin reconfiguration enables multi-IO), no
runtime PM reference is held:

CPU0 (mixer write)                CPU1 (pm_wq)
----                              ----
lock(&mb81->hs_mutex)
                                  hda_codec_runtime_suspend()
pm_runtime_get_sync()               cs_suspend()
                                      lock(&mb81->hs_mutex)

 *** DEADLOCK ***

CPU0: ch_mode_put() -> set_multi_io() -> cs4208_mb81_mic_autoswitch()
CPU1: hda_codec_runtime_suspend() -> cs_suspend()

If the codec is already suspended, pm_runtime_get_sync() re-enters cs_init()
and self-deadlocks on mb81->hs_mutex.  Adding CLASS(snd_hda_power_pm, pm)
before locking mb81->hs_mutex, matching cs4208_mb81_update_gpio(), avoids
this.

[ ... ]

> @@ -337,25 +656,62 @@ static void init_digital_coef(struct hda_codec *cod=
ec)

[ ... ]

> +			cs_vendor_coef_set(codec, CS4208_COEF_HSDET_CTL,
> +					   CS4208_HSDET_MANUAL_DIS);
> +			cs_vendor_coef_set(codec, CS4208_COEF_HS_SWITCH_CTL,
> +					   CS4208_HS_SW_HEADPHONE);
> +			cs4208_mb81_sync_mic_jack(codec, true);
> +			if (!READ_ONCE(mb81->hs_stopping) &&
> +			    !atomic_read(&mb81->hs_detecting)) {
> +				unsigned long delay =3D cs_pm_ready(codec) ?
> +					msecs_to_jiffies(500) :
> +					msecs_to_jiffies(100);
> +
> +				mb81->hs_seq++;
> +				queue_delayed_work(system_freezable_power_efficient_wq,
> +						   &mb81->hs_detect_work,
> +						   delay);
> +			}

[Severity: Medium]
Will grounding HS3/HS4 and deferring detection by 500 ms on every runtime
resume cause silent capture and extend D0 residency?

Because cs_codec_ops.resume is NULL, every runtime resume (including
azx_pcm_open() after idle) runs cs_init(), which writes
CS4208_HS_SW_HEADPHONE while leaving hs_mic_present true.  Capture streams
opened after idle therefore record at least ~720 ms of silence (500 ms
debounce, 100 ms VREF ramp, and ~120-400 ms auto-detect) before the switch
is restored.  In addition, every brief wake with 3-pole headphones runs the
200 ms manual comparator fallback and resets the autosuspend timer via
snd_hda_power_down().

[ ... ]

> @@ -845,19 +1235,36 @@ static void cs4208_fixup_mb81(struct hda_codec *co=
dec,

[ ... ]

> +		/*
> +		 * Keep headset mic pin 0x18 powered in D0 while AFG is active:
> +		 * dyn_adc_switch hot-swapping an already-open capture stream
> +		 * from 0x06/0x19 to 0x07/0x18 does not update stream_enabled
> +		 * on the newly selected input pin, leaving 0x18 in D3.
> +		 */
> +		err =3D snd_hda_gen_fix_pin_power(codec, 0x18);

[Severity: Low]
This comment (and point 4 of the commit message) states that dyn_adc_switch
does not update stream_enabled on pin 0x18, but is that accurate?

mux_select() -> dyn_adc_pcm_resetup() -> snd_hda_codec_setup_stream() calls
snd_hda_gen_stream_pm() -> set_path_power(), which does set
path->stream_enabled =3D true.  What remains false is path->pin_enabled,
because pin 0x18 has no mechanical jack-sense switch and its unsol event is
disabled, so pin_power_up_callback() never runs and is_active_nid() skips
the path unless pin_fixed is set.

[ ... ]

> @@ -988,17 +1406,74 @@ static int cs4208_probe(struct hda_codec *codec)

[ ... ]

> +	if (shutting_down) {
> +		/*
> +		 * On shutdown, abort any in-flight detection and drain
> +		 * hs_mutex without waiting on runtime PM (lock order is
> +		 * always runtime PM -> hs_mutex).
> +		 */
> +		WRITE_ONCE(mb81->hs_stopping, true);
> +		complete_all(&mb81->hs_stop_comp);
> +	}

[Severity: Low]
Is cs_suspend() ever called on shutdown when CONFIG_PM is disabled?

snd_hda_codec_shutdown() invokes ops->suspend via
pm_runtime_force_suspend(), which is a no-op stub returning 0 under
CONFIG_PM=3Dn, so hs_detect_work is never cancelled or drained via hs_mutex=
 on
shutdown in that configuration.

> +	cancel_delayed_work(&mb81->hs_detect_work);
> +	mutex_lock(&mb81->hs_mutex);
> +	mb81->hs_seq++;

[Severity: Medium]
Can runtime autosuspend cancel pending headset detection here?

hda_codec_runtime_suspend() calls cs_suspend() on runtime autosuspend as
well as system sleep, and neither cs4208_mb81_hp_cb() nor cs_init() holds a
runtime PM reference across the 500 ms debounce window.  If autosuspend
fires within 500 ms (for example with autosuspend_delay_ms <=3D 500),
cs_suspend() cancels hs_detect_work and bumps hs_seq, leaving newly inserted
headsets undetected and CS4208_COEF_HS_SWITCH_CTL stuck in
CS4208_HS_SW_HEADPHONE after brief wakes.

[ ... ]

> +	if (mb81) {
> +		WRITE_ONCE(mb81->hs_stopping, true);
> +		complete_all(&mb81->hs_stop_comp);
> +		disable_delayed_work_sync(&mb81->hs_detect_work);
> +		mutex_destroy(&mb81->hs_mutex);
> +		mutex_destroy(&mb81->gpio_mutex);
> +		kfree(mb81);
>  		spec->mb81 =3D NULL;
>  	}
>  	snd_hda_gen_remove(codec);

[Severity: High]
Can cs_remove() race with runtime PM and trigger a use-after-free in
cs_suspend()?

__device_release_driver() drops its runtime PM reference before calling
device_remove(), and hda_codec_driver_remove() invokes cs_remove() before
snd_hda_codec_cleanup_for_unbind() disables runtime PM.  An active
hs_detect_work calls snd_hda_power_down() right before
disable_delayed_work_sync() returns, which can schedule asynchronous runtime
suspend into cs_suspend():

CPU0 (unbind / rmmod)             CPU1 (pm_wq)
cs_remove()
  disable_delayed_work_sync()
  mutex_destroy(&mb81->hs_mutex)
  kfree(mb81)
  snd_hda_gen_remove(codec)
                                  hda_codec_runtime_suspend()
                                    cs_suspend(codec)
                                      cancel_delayed_work(&mb81->...)
                                      mutex_lock(&mb81->hs_mutex)
                                        <-- use-after-free

A concurrent runtime resume into cs_init() has the same use-after-free on
codec->spec and mb81.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208143548.7333=
-1-fourdollars@debian.org?part=3D2
