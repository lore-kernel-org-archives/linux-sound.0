Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828594;
	b=reMeHqYbBc8gL2dH/TPJJ1vJGd2INPDeopuFFbNiuRPRsvdzzcEVy0Al7XOIfadw8EcI
	 Eds9GXgUDtAHTuj/9CeVKa+7z0TwQHG/g8gUPJ9B/yjpKE+sW3a7UK6VnZpHI63ZJJ/ud
	 XCjYVWvsyAz5Kz7TWml48u16z3xdIJXyJ6ANgBK325DlnNC6mO6q50Bg68Sz2HRNfyZUP
	 njWSUWNnjfXGp4gP0+XQT6hol0Tkk0jpdcxPlaB+6Rc435NssNPbiolHdutxyWSomLxkH
	 8A9bE+zJsLCIdKP95nCaNv+KoNKFeZe1ZL6RpyTZJmxukyXfCPoRjDuUZb4VSktGsWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tXnMgiHYH71slq0iTTYCtTXKFF7K01wvJVyXHftheyg=;
	b=Hm7XMtpUIuA8SQIqrhEtq9CpjRKNz9UuGMJLJMXkGLGPSqkL1MZeEo4AEG9X8vueaWCC
	 jW+HRhHaKrEuyL3S9YNJ579TYIt+Kx0afo5jw+TAcDukxYZhY2jWWnE8nc1Whqw4T+UxQ
	 pey+98BxZWzdXGjExS43LdQ4+QxGdpxxKoKrZAwvQFt2IMzU/HGmqkD9ncVoNsXovvtsz
	 mp+oy0OrMeVOOSPee6vg+N+ZigxIQHFbhX4KmJXERBHUCsQft06FZTKtllEqYWxaCSMIx
	 Ix1hdwOpsXwtLu56pw+gViMafTCiEwheWbjTKsidbtCO547bBc+/XQITE2vmUb8P9VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyKNNG30;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73050606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 15:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyKNNG30
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 109EB1F00A11;
	Wed,  9 Dec 2026 15:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828594;
	bh=tXnMgiHYH71slq0iTTYCtTXKFF7K01wvJVyXHftheyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PyKNNG30osdGQxw4KmiAQ0YzaE5MpBSSZP24rNnPkWsl+H0R4miHnGSLenXu65qxk
	 El6/NT++fqZdutXSfqj9CnaWAVpIt7gxuS+Tn0W9hRBxZONVqKLsNXvKcrCfAUuHNO
	 eZ1QP6TodI7LSx3OOVIRf7H69mOMSYga7JuPfhK6o6TCZkFyMs6dxonYvCuIip8G+V
	 HHobCzYfbL0rIGKd0Ga9xJNNDf5CmQwvbZCgLJIfCkVnYoZePKjf50QsFMyPDLSbY4
	 N6rxVNu7m7waGIq69eVlpH8Cdv0IOd2kUKmEhBQbLB9+dd1jiuP5QEDB3DX9KA1xGt
	 iMKVAyUcCqLEw==
Message-ID: <sashiko-outbox-258982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] ALSA: hda/cs420x: Support headset mic type
 detection on MacBook8,1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shih-Yuan Lee" <fourdollars@debian.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209143431.19529-4-fourdollars@debian.org>
References: <20261209143431.19529-1-fourdollars@debian.org>
 <20261209143431.19529-4-fourdollars@debian.org>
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
Date: Wed, 09 Dec 2026 15:03:13 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ALSA: hda/cs420x: runtime PM leak racing cs4208_mb81_hp_cb()
  with disconnect
- [Medium] ALSA: hda/cs420x: bus error in cs4208_mb81_hs_detect_locked()
  desyncs mic
- [Medium] ALSA: hda/cs420x: hs_detect_work drops debounce PM ref on
  jack bounce race
- [Medium] ALSA: hda/cs420x: runtime resume detection disrupts active
  audio and PM
- [Medium] ALSA: hda/cs420x: deadlock in cs4208_mb81_dev_disconnect() on
  MSI IRQ fallback
- [Medium] ALSA: hda/cs420x: deadlock in cs4208_mb81_dev_disconnect()
  from verb timeout
- [Low] ALSA: hda/cs420x: misuse of SNDRV_DEV_CONTROL in
  cs4208_fixup_mb81()
--

commit 47ad3bbc66b27591a5e1cf2d489b8762ce28a37d
Author: Shih-Yuan Lee <fourdollars@debian.org>

ALSA: hda/cs420x: Support headset mic type detection on MacBook8,1

This commit adds asynchronous CTIA/OMTP/3-pole headset mic type detection
via CS4208 vendor COEFs on MacBook 8,1, along with GPIO4/GPIO5 DFET
enabling, pin 0x18 power fixing, and an ALSA lifecycle device for
synchronizing jack registration and teardown.

> diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/c=
s420x.c
> index c145526a2cb13..c73957104670c 100644
> --- a/sound/hda/codecs/cirrus/cs420x.c
> +++ b/sound/hda/codecs/cirrus/cs420x.c

[ ... ]

> @@ -278,6 +321,396 @@ static const struct hda_verb cs4208_mb81_coef_verbs=
[] =3D {

[ ... ]

> +out_abort:
> +	if (!READ_ONCE(mb81->hs_stopping) && !cs_is_shutting_down()) {
> +		if (pin_saved)
> +			cs4208_mb81_restore_mic_pin(codec, pinctl, pwr);
> +		if (mb81->hs_seq !=3D seq) {
> +			/*
> +			 * Superseded by a newer plug/bounce/suspend event:
> +			 * stop the detector and restore the prior HS switch
> +			 * without clearing hs_mic_present (true unplug already
> +			 * cleared and synced state in hp_cb()).
> +			 */
> +			cs_vendor_coef_set(codec, CS4208_COEF_HSDET_CTL,
> +					   CS4208_HSDET_MANUAL_DIS);
> +			cs_vendor_coef_set(codec, CS4208_COEF_HS_SWITCH_CTL,
> +					   mb81->hs_switch);
> +		} else {
> +			cs4208_mb81_reset_hs_state(codec, true);
> +		}
> +	} else {
> +		cs4208_mb81_reset_hs_state(codec, false);
> +	}
> +	return !READ_ONCE(mb81->hs_stopping) && !cs_is_shutting_down() &&
> +	       !bus_err && mb81->hs_seq =3D=3D seq;
> +}

[Severity: Medium]
Can a bus read error here leave the headset mic grounded in hardware while
ALSA still reports it plugged in?

When bus_err is true and mb81->hs_seq =3D=3D seq, the else branch calls
cs4208_mb81_reset_hs_state(codec, true), clearing mb81->hs_mic_present and
writing CS4208_HS_SW_HEADPHONE to NID 0x24.  Because the return value is
false due to !bus_err, cs4208_mb81_hs_detect_work() skips
cs4208_mb81_sync_mic_jack(codec, true), leaving jack->pin_sense set and
ADC2 routed to the grounded pin 0x18 instead of falling back to the
internal mic.

Handling bus_err alongside mb81->hs_seq !=3D seq (restoring the prior
mb81->hs_switch) or syncing the reset state avoids this desynchronization.

[ ... ]

> +static void cs4208_mb81_stop_detect(struct cs4208_mb81_data *mb81)
> +{
> +	WRITE_ONCE(mb81->hs_stopping, true);
> +	complete_all(&mb81->hs_stop_comp);
> +	disable_delayed_work_sync(&mb81->hs_detect_work);
> +	mutex_lock(&mb81->hs_mutex);
> +	cs4208_mb81_release_pm_locked(mb81);
> +	mutex_unlock(&mb81->hs_mutex);
> +}

[Severity: Medium]
Can cs4208_mb81_stop_detect() self-deadlock if an HDA verb timeout inside
hs_detect_work triggers MSI-to-INTx fallback?

On Intel HDA with MSI enabled, a persistent verb read timeout in
cs4208_mb81_hs_detect_work() or cs4208_mb81_hs_detect_locked() calls
azx_rirb_get_response() -> disable_msi_reset_irq() -> azx_acquire_irq().
If request_irq() fails, azx_acquire_irq() calls snd_card_disconnect()
synchronously on the worker thread while mb81->hs_mutex is held:

cs4208_mb81_hs_detect_work()
  mutex_lock(&mb81->hs_mutex)
  snd_hda_codec_read()
    ... -> azx_rirb_get_response()
      disable_msi_reset_irq() -> azx_acquire_irq()
        snd_card_disconnect()
          cs4208_mb81_dev_disconnect()
            cs4208_mb81_stop_detect()
              disable_delayed_work_sync(&mb81->hs_detect_work) <-- deadlock
              mutex_lock(&mb81->hs_mutex)                      <-- deadlock

This permanently hangs the worker with bus->core.cmd_mutex and
mb81->hs_mutex held, wedging all HD-Audio bus operations.

[ ... ]

> +static int cs4208_mb81_dev_disconnect(struct snd_device *device)
> +{
> +	struct cs4208_mb81_data *mb81 =3D device->device_data;
> +
> +	cs4208_mb81_stop_detect(mb81);
> +	return 0;
> +}

[Severity: Medium]
Can cs4208_mb81_dev_disconnect() also ABBA-deadlock with
bus->core.cmd_mutex when an unrelated HDA verb triggers
snd_card_disconnect()?

call_exec_verb() holds bus->core.cmd_mutex across azx_rirb_get_response()
-> disable_msi_reset_irq() -> azx_acquire_irq() -> snd_card_disconnect().
If hs_detect_work is concurrently blocked on bus->core.cmd_mutex, setting
hs_stopping and completing hs_stop_comp cannot wake it:

CPU0                              CPU1
----                              ----
lock(&bus->core.cmd_mutex)
                                  [hs_detect_work running]
                                  lock(&bus->core.cmd_mutex)
disable_delayed_work_sync(
  &mb81->hs_detect_work)

 *** DEADLOCK ***

CPU0: call_exec_verb() -> azx_rirb_get_response() -> azx_acquire_irq() ->
      snd_card_disconnect() -> cs4208_mb81_dev_disconnect()
CPU1: cs4208_mb81_hs_detect_work() -> snd_hda_codec_read() ->
      call_exec_verb()

Triggering the same disconnect path from a verb issued under
mb81->hs_mutex in cs_init(), cs4208_mb81_hp_cb(), or
cs4208_mb81_mic_autoswitch() also recursively deadlocks on
mb81->hs_mutex.

[ ... ]

> +	atomic_inc(&mb81->hs_detecting);
> +
> +	err =3D snd_hda_power_up(codec);
> +	mutex_lock(&mb81->hs_mutex);
> +	/* Hand off debounce PM ref to snd_hda_power_up() above */
> +	cs4208_mb81_release_pm_locked(mb81);
> +	if (err >=3D 0 && !READ_ONCE(mb81->hs_stopping) &&
> +	    !cs_is_shutting_down()) {
> +		seq =3D mb81->hs_seq;

[Severity: Medium]
Can a jack bounce while cs4208_mb81_hs_detect_work() is in
snd_hda_power_up() cause it to drop the new debounce runtime PM reference
and run detection with no debounce?

CPU0                              CPU1
cs4208_mb81_hs_detect_work()
  snd_hda_power_up()
                                  cs4208_mb81_hp_cb()
                                    mutex_lock(&mb81->hs_mutex)
                                    mb81->hs_seq++
                                    cs4208_mb81_acquire_pm_locked()
                                    mod_delayed_work(..., 500 ms)
                                    mutex_unlock(&mb81->hs_mutex)
  mutex_lock(&mb81->hs_mutex)
  cs4208_mb81_release_pm_locked() <-- drops CPU1's debounce PM ref
  seq =3D mb81->hs_seq              <-- runs immediately with 0 ms debounce

Because the pending bit is already cleared when the worker starts,
cs4208_mb81_hp_cb() can arm a fresh 500 ms timer and set hs_pm_held before
CPU0 locks hs_mutex.  CPU0 then drops hs_pm_held without checking
delayed_work_pending(&mb81->hs_detect_work) and adopts the new hs_seq,
leaving CPU1's pending post-debounce work unprotected against autosuspend
and cs_suspend() cancellation.

Separately, cs4208_mb81_hp_cb() on unplug and cs_suspend() call
cancel_delayed_work() outside mb81->hs_mutex, so a concurrent queue or mod
under hs_mutex can leave hs_detect_work queued after hs_pm_held is
released.  Moving cancel_delayed_work() inside hs_mutex and checking
delayed_work_pending(&mb81->hs_detect_work) in
cs4208_mb81_hs_detect_work() keeps hs_detect_work and hs_pm_held
synchronized.

[ ... ]

> @@ -338,25 +771,73 @@ static int cs_init(struct hda_codec *codec)

[ ... ]

> +			if (!stopping && !atomic_read(&mb81->hs_detecting)) {
> +				if (!ready) {
> +					mb81->need_boot_detect =3D true;
> +				} else {
> +					mb81->hs_seq++;
> +					if (sys_resume)
> +						cs4208_mb81_acquire_pm_locked(mb81);
> +					mod_delayed_work(system_freezable_power_efficient_wq,
> +							 &mb81->hs_detect_work,
> +							 msecs_to_jiffies(500));
> +				}
> +			}

[Severity: Medium]
Does unconditionally queuing hs_detect_work on every runtime resume
disrupt active capture streams and inflate runtime PM active residency?

When capture starts from runtime-suspended D3 with a headset plugged in,
cs_init() restores mb81->hs_switch immediately, but hs_detect_work then
fires 500 ms into the live stream and writes CS4208_HS_SW_HEADPHONE
(grounding HS3/HS4) during impedance detection, causing a 120-600 ms
mid-stream mic dropout.

In addition, Intel HDA power_save timeouts are at least 1000 ms
(set_default_power_save() scales by 1000), so any brief runtime wake
cannot autosuspend before hs_detect_work fires at +500 ms, acquires
snd_hda_power_up(), runs 220-700 ms of detection (always 420-700 ms with
3-pole headphones due to the manual comparator fallback), and restarts the
full autosuspend delay.

[ ... ]

> @@ -800,12 +1281,54 @@ static int cs4208_mb81_dig_playback_prepare(struct=
 hda_pcm_stream *hinfo,
>  static void cs4208_mb81_hp_cb(struct hda_codec *codec,
>  			      struct hda_jack_callback *cb)
>  {
> +	struct cs_spec *spec =3D codec->spec;
> +	struct cs4208_mb81_data *mb81 =3D spec->mb81;
> +
>  	cs_automute(codec);
> +	if (!mb81 || READ_ONCE(mb81->hs_stopping))
> +		return;
> +
> +	if (cs4208_mb81_hp_present(codec)) {
> +		mutex_lock(&mb81->hs_mutex);
> +		mb81->hs_seq++;
> +		if (READ_ONCE(mb81->ready)) {
> +			/*
> +			 * Debounce 3.5 mm TRRS insertion (matches Cirrus INF
> +			 * URSettlingTime =3D 500 ms) and pin runtime PM across
> +			 * the debounce window so short autosuspend delays do
> +			 * not cancel pending detection.
> +			 */
> +			cs4208_mb81_acquire_pm_locked(mb81);
> +			mod_delayed_work(system_freezable_power_efficient_wq,
> +					 &mb81->hs_detect_work,
> +					 msecs_to_jiffies(500));
> +		} else {
> +			mb81->need_boot_detect =3D true;
> +		}
> +		mutex_unlock(&mb81->hs_mutex);
> +	} else {
> +		/*
> +		 * On unplug, cancel pending detection and clear pin 0x18
> +		 * synchronously under hs_mutex (which is never held across
> +		 * sleeps) so userspace sees the disconnect immediately.
> +		 */
> +		cancel_delayed_work(&mb81->hs_detect_work);
> +		mutex_lock(&mb81->hs_mutex);
> +		mb81->hs_seq++;
> +		mb81->need_boot_detect =3D false;
> +		cs4208_mb81_release_pm_locked(mb81);
> +		cs4208_mb81_reset_hs_state(codec, true);
> +		cs4208_mb81_sync_mic_jack(codec,
> +					  READ_ONCE(mb81->ready) &&
> +					  !READ_ONCE(mb81->hs_stopping));
> +		mutex_unlock(&mb81->hs_mutex);
> +	}
>  }

[Severity: Medium]
Can cs4208_mb81_hp_cb() leak a runtime PM reference when racing with
snd_card_disconnect()?

snd_card_disconnect() runs cs4208_mb81_dev_disconnect()
(SNDRV_DEV_CONTROL) before azx_dev_disconnect() (SNDRV_DEV_LOWLEVEL)
cancels bus->unsol_work, so cs4208_mb81_hp_cb() can run concurrently with
cs4208_mb81_stop_detect().  Because hs_stopping is only checked outside
mb81->hs_mutex:

CPU0                              CPU1
cs4208_mb81_hp_cb()
  READ_ONCE(hs_stopping) =3D=3D false
                                  cs4208_mb81_stop_detect()
                                    WRITE_ONCE(hs_stopping, true)
                                    disable_delayed_work_sync(...)
                                    mutex_lock(&mb81->hs_mutex)
                                    cs4208_mb81_release_pm_locked()
                                    mutex_unlock(&mb81->hs_mutex)
  mutex_lock(&mb81->hs_mutex)
  cs4208_mb81_acquire_pm_locked() <-- leaks runtime PM ref
  mod_delayed_work(...)           <-- silently fails (work disabled)

hs_detect_work is already permanently disabled so it never runs to drop
the PM reference, preventing codec runtime suspend until dev_free()
eventually runs.  On the unplug branch, cs4208_mb81_reset_hs_state(codec,
true) also issues COEF writes without re-checking hs_stopping under
mb81->hs_mutex.

Re-checking READ_ONCE(mb81->hs_stopping) after acquiring mb81->hs_mutex
closes both races.

[ ... ]

> @@ -882,8 +1427,34 @@ static void cs4208_fixup_mb81(struct hda_codec *cod=
ec,

[ ... ]

> +		/*
> +		 * Register an SNDRV_DEV_CONTROL lifecycle hook so boot
> +		 * detection starts only after SNDRV_DEV_JACK registration and
> +		 * hs_detect_work is drained before SNDRV_DEV_JACK teardown on
> +		 * card free.
> +		 */
> +		err =3D snd_device_new(codec->card, SNDRV_DEV_CONTROL, mb81,
> +				     &cs4208_mb81_dev_ops);

[Severity: Low]
Should this lifecycle hook use SNDRV_DEV_JACK instead of
SNDRV_DEV_CONTROL?

include/sound/core.h requires SNDRV_DEV_CONTROL to be the last device type
so /dev/snd/controlC%d is registered last and disconnected first.  Because
snd_device_new() appends after existing entries of the same type, adding a
second SNDRV_DEV_CONTROL device exposes /dev/snd/controlC%d before
cs4208_mb81_dev_register() runs and causes snd_device_free_all() to skip
mb81 in pass 1, freeing SNDRV_DEV_JACK devices before mb81's dev_free
callback.

Since snd_hda_gen_build_controls() already added the codec's jack devices
before HDA_FIXUP_ACT_BUILD, registering mb81 as SNDRV_DEV_JACK still
orders it after those jacks while preserving SNDRV_DEV_CONTROL ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143431.1952=
9-1-fourdollars@debian.org?part=3D3
