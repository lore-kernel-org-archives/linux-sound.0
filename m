Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868006;
	b=r2JLDU0aPTr275wsM8EjA43QQDDbRQyQLGeJTz1raeXsoBQVDFGPDeaZ7Dgnwob6ENfs
	 x9+96p1uxqG5YpmdK0qc5T3VQ0Ju/FDr5pJyCeAcf9AshYmB/qIAVAV8wiSdcwy8gQ4Zc
	 JUACkENYeM1FBWw5se6HP8BPHNiwd6rkbCrqQeerXpYjaHg8gcpvaTQ4vFVdZtrxSMrO7
	 /vFb2aN90BGnG99AfX7EPC+DSnvLgsKOSkMrXDPueOsgfS4SZjXjT+pMC/qKclHVeKhGg
	 55J8v2CQv/hWkXO7lIRofmZNM08wW4tYj3DDoUOuSVGcq4L3k3L5fMip3Ll/2q8tuqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868006;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G1fWt3N8sx8/UevC8QkIb3U6afwbV3lTPgwLOluG48w=;
	b=prb6NycKrqUOiN+pFmO8+6dvKjPXDf43Z42v8odFjXehV1sU4X84CBD1YtKJAsj0Kc8T
	 4XAi13lb6HPl1geG3DmLeva1n+MBqxsO71eDdyUfJBdXXjA+4YSAgc/CZKW0sck5m7sM3
	 BorAgiLKGhk3WKdFVqggpqYrCG1bZZFy9J343UQaZgcDcLCnNrNvEYzuKzvCriw29jqn3
	 x1SW67Gb5/JADl8Lx5e30eSHyfuMqfrMYfG7LuLekDsjpVETxIptJDqo0S2V7c+6jTMZp
	 3d1hTsdNJ0BwoA4LMrNanb1hxnaHLfSNOMBZqchEfTBFvq9IEBWZds5+MCQOetEKZaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOwz0N5n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2AD606A31A;
	Mon, 21 Dec 2026 15:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOwz0N5n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3DA01F000D9;
	Mon, 21 Dec 2026 15:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797868006;
	bh=G1fWt3N8sx8/UevC8QkIb3U6afwbV3lTPgwLOluG48w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oOwz0N5n2SGVGCkyQ1A/PLTsJKNS8mbxqktOfFfksd15wZ1meQU0Tlb+YMHPKQUNt
	 uJUdh8sitHnFk82JqgADeH0fB2ZVIfNKKCYyREQh/MZajEcfpnvk/VFFRHlGgZTrM7
	 oCxARLPRzFVnQ1woYzNRObQG8/KgdWAXZcsEEQxOlv3hCDYNg3t2e8+uuPyRs74Yj/
	 1IaYkNJu0ntz0I6EvFkTPL/Z87ll9yNMMylibMWnkvn+8dKBMejHVq1Vp7aoJLizue
	 VFgDhQO5/MkrewroIWTOp9H6ayFtTbhWFjtvLO3uqvWh/PRG0S9Zejq+zI4Cq5Q5Lr
	 5E+h0aEyu5NLw==
Message-ID: <sashiko-outbox-281894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 6/8] ALSA: usb: babyfacepro: add the front-panel
 poll and controls
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221153136.355620-7-ismail@ismailbahloul.com>
References: <20261221153136.355620-1-ismail@ismailbahloul.com>
 <20261221153136.355620-7-ismail@ismailbahloul.com>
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
Date: Mon, 21 Dec 2026 15:46:45 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] ALSA: babyfacepro: unchecked USB writes in front-panel
  handlers corrupt state
- [Medium] ALSA: babyfacepro: bf_xpoint_put() leaves panel_mix_db2 stale
  in MIX mode
- [Medium] ALSA: babyfacepro: blocking USB poll on system_percpu_wq
  without backoff
- [Medium] ALSA: usb: babyfacepro: BF_REG_PANEL_GAIN collides with
  BF_REG_MASTER_8
- [Low] ALSA: babyfacepro: bf_panel_out_resync() skips resync when a
  channel is muted
- [Low] ALSA: babyfacepro: rapid OUT switch drops pending 8-bit master
  resync
- [Low] ALSA: babyfacepro: unlocked panel_master_last init in
  babyface_panel_start()
- [Low] ALSA: babyfacepro: data race on dim_press_count in
  bf_panel_tick()
- [Low] ALSA: babyfacepro: missing shutdown checks in front-panel write
  helpers
- [Low] ALSA: babyfacepro: unmarked write to dim_press_count in
  bf_panel_tick()
- [Low] ALSA: babyfacepro: stale panel state retained across
  suspend/resume
- [Low] ALSA: usb: babyfacepro: missing bf_seen_keys rollback on probe
  failure
--

commit 174fad45049da4edb96b51aabadac247192bed85
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: babyfacepro: add the front-panel poll and controls

This commit adds periodic 0x17 polling for the Babyface Pro front panel,
exposes the decoded button, wheel, and selection states as ALSA controls,
and drives preamp gain, phantom power, output masters, balance, and MIX
monitoring levels from front-panel input.

> diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyface=
pro/babyfacepro-ctl.c
> index d3151cbd53c21..faea2916ac842 100644
> --- a/sound/usb/babyfacepro/babyfacepro-ctl.c
> +++ b/sound/usb/babyfacepro/babyfacepro-ctl.c

[ ... ]

> @@ -1948,3 +2055,1406 @@ int babyface_create_flags(struct snd_usb_babyfac=
e *chip)

[ ... ]

> +static void bf_panel_mix_wheel(struct snd_usb_babyface *chip, int delta)
> +{
> +	int out =3D bf_panel_out_pair(chip);
> +	u8 targets[2];
> +	int n;
> +	int db2;
> +	u16 raw;
> +	int i;
> +
> +	/* Locked before the selection is read: a "Front Panel Selection"
> +	 * write in between would re-seed the level for another channel.
> +	 */
> +	guard(mutex)(&chip->mutex);
> +	n =3D bf_panel_mix_targets(chip, targets);
> +	if (!n) {
> +		bf_panel_sel_hint(chip);
> +		return;
> +	}
> +
> +	db2 =3D clamp(chip->panel_mix_db2 + delta, BF_FADER_DB2_INF, 12);
> +	chip->panel_mix_db2 =3D db2;
> +	raw =3D bf_fader_db2_to_raw(db2);

[Severity: Medium]
Can bf_xpoint_put() leave chip->panel_mix_db2 stale while MIX mode is
active?

Unlike bf_master_put(), which calls bf_panel_master_set() to re-base the
OUT wheel, bf_xpoint_put() updates chip->xpoint without re-seeding
chip->panel_mix_db2.  If an ALSA mixer client mutes or changes the active
MIX crosspoint while MIX stays engaged, the next click on the wheel steps
from the stale panel_mix_db2 and jumps the monitoring level back toward
the pre-edit value.

[ ... ]

> +	chip->panel_out_wheel_t =3D now;
> +	chip->panel_out_wheel_dir =3D dir;
> +	chip->panel_out_wheel_out =3D out;
> +	chip->panel_out_resync =3D true;
> +}

[Severity: Low]
Can switching OUT and turning the wheel within 150 ms drop a pending
8-bit master resync for the previous output?

chip->panel_out_wheel_out and chip->panel_out_resync only track a single
output, and switching OUT in bf_panel_tick() does not flush a pending
resync.  Turning the wheel on a second output before
BF_OUT_WHEEL_RESYNC_MS elapses overwrites panel_out_wheel_out, leaving
any click-speed misprediction on the first output uncorrected in hardware.

[ ... ]

> +	for (ch =3D 0; ch < 2; ch++) {
> +		if (chip->master[out][ch] !=3D chip->panel_master_last[out][ch])
> +			return;
> +		/* The level on the wire: 20 dB lower under DIM. */
> +		db[ch] =3D chip->panel_out_hdb[out][ch] -
> +			 (dim ? BF_DIM_STEPS : 0);
> +		if (db[ch] < BF_OUT_WHEEL_8BIT_MIN)
> +			return;
> +	}
> +	if (!chip->muted[out])
> +		bf_master_write(chip, out, false, dim, chip->master[out][0],
> +				chip->master[out][1]);

[Severity: Low]
Should this loop exempt a muted channel (chip->master[out][ch] =3D=3D 0) fr=
om
the BF_OUT_WHEEL_8BIT_MIN check?

A muted channel has panel_out_hdb at or below BF_OUT_WHEEL_MUTED (-181),
so bf_panel_out_resync() returns early and skips bf_master_write() for
the entire stereo pair.  Unlike levels between -90 dB and -64 dB, step 0
maps directly to BF_MASTER_MUTE in bf_master_reg8(), so skipping resync
leaves a hard-panned output's audible side uncorrected or can leave a
muted output faintly unmuted if the driver reached step 0 ahead of the
firmware.

[ ... ]

> +	/* DIM is a software-assignable button. Report presses without
> +	 * choosing a monitor output or changing any gain in the driver.
> +	 */
> +	if (st[3] =3D=3D BF_PANEL_FLASH_DIM &&
> +	    chip->panel_prev[3] !=3D BF_PANEL_FLASH_DIM) {
> +		chip->dim_press_count =3D (chip->dim_press_count + 1) & 0x7fffffff;
> +		if (chip->dim_press_kctl)
> +			snd_ctl_notify(chip->card, SNDRV_CTL_EVENT_MASK_VALUE,
> +				       &chip->dim_press_kctl->id);
> +	}

[Severity: Low]
Should chip->dim_press_count be updated with WRITE_ONCE() here?

bf_dim_press_get() reads chip->dim_press_count locklessly via READ_ONCE(),
while bf_panel_tick() writes it without chip->mutex or WRITE_ONCE(),
causing a KCSAN data race unlike the other shared front-panel fields.

[ ... ]

> +	if (mix_flash) {
> +		if (READ_ONCE(chip->panel_mix)) {
> +			scoped_guard(mutex, &chip->mutex) {
> +				bf_vendor_write(chip, BF_REQ_PREAMP, 0x0400,
> +						0x8000);
> +				bf_vendor_write(chip, BF_REQ_PREAMP, 0x0400,
> +						0x8080);
> +			}
> +			WRITE_ONCE(chip->panel_mix, false);
> +			WRITE_ONCE(chip->panel_saw_fader, false);
> +		} else {
> +			u8 targets[2];
> +			int disp, m, n;
> +
> +			guard(mutex)(&chip->mutex);
> +			bf_vendor_write(chip, BF_REQ_PREAMP, 0x8480, 0x8c80);
> +			WRITE_ONCE(chip->panel_mix, true);

[Severity: Medium]
Can ignoring failed USB writes here wedge MIX mode and desynchronize
cached mixer state from the hardware?

If the 0x8480 MIX-enter write fails, chip->panel_mix is still set to true
while the hardware never enters fader mode, so panel_saw_fader stays false
and the device-driven exit never fires; subsequent IN and OUT wheel turns
then modify crosspoints until MIX is pressed again.  Conversely, if a
MIX-exit write fails, panel_mix is cleared while the hardware remains in
fader mode, dropping wheel turns.

The same unchecked write pattern appears in bf_panel_mix_wheel(),
bf_panel_write_master(), bf_panel_out_wheel_write(),
bf_panel_out_resync(), and bf_panel_gain_wheel(), which update cached
state, notify ALSA, or clear panel_out_resync even when USB transfers
fail.

[ ... ]

> +void babyface_panel_work(struct work_struct *work)
> +{
> +	struct snd_usb_babyface *chip =3D container_of(work,
> +			struct snd_usb_babyface, panel_work.work);
> +	unsigned int ms;
> +
> +	if (READ_ONCE(chip->shutdown))
> +		return;
> +	bf_panel_tick(chip);

[Severity: Low]
Can an in-flight bf_panel_tick() still issue USB writes after
babyface_disconnect() sets chip->shutdown?

  babyface_disconnect()              babyface_panel_work()
                                     if (READ_ONCE(chip->shutdown)) -> false
  mutex_lock(&chip->mutex)
  WRITE_ONCE(chip->shutdown, true)
  mutex_unlock(&chip->mutex)
  babyface_panel_stop(chip)          bf_panel_tick(chip)
    cancel_delayed_work_sync(...)      bf_panel_set_phantom(chip)
                                         mutex_lock(&chip->mutex)
                                         bf_preamp_state_write()  <-- after=
 shutdown

None of the locked write helpers called from bf_panel_tick()
(bf_panel_mix_wheel(), bf_panel_out_wheel(), bf_panel_out_resync(),
bf_panel_gain_wheel(), bf_panel_balance_wheel(), bf_panel_set_phantom(),
and the MIX enter/exit blocks) re-check chip->shutdown after taking
chip->mutex.  During disconnect or usbfs detach, they can still write
hardware registers, mutate mixer caches, and delay
cancel_delayed_work_sync().

[ ... ]

> +	schedule_delayed_work(&chip->panel_work, msecs_to_jiffies(ms));
> +}

[Severity: Medium]
Should this periodic synchronous USB poll avoid system_percpu_wq and back
off on repeated errors?

schedule_delayed_work() queues onto system_percpu_wq, which is documented
not to host long-blocking work items and pins a 50 Hz wakeup to a CPU
while idle, with bf_vendor_read() performing three heap allocations per
poll.  When the control endpoint stalls or times out (BF_CTL_TIMEOUT is
1000 ms), bf_panel_tick() re-arms 20 ms later with no backoff, and
unchecked multi-write sequences under chip->mutex in
bf_panel_write_master() and bf_panel_mix_wheel() can chain multiple
1-second timeouts that stall ALSA callers as well as
cancel_delayed_work_sync() in babyface_disconnect() and
babyface_suspend().

> +void babyface_panel_start(struct snd_usb_babyface *chip)
> +{
> +	chip->panel_seen =3D false;
> +	/* The SELECT channel selection is not in the readback, so the
> +	 * driver follows it from the presses.  The unit keeps one per IN
> +	 * pair across a driver reload and even a power cycle, with the LEDs
> +	 * dark until the next SELECT press, which shows it again instead of
> +	 * stepping (hardware-verified 2026-09-29: after an unplug, the
> +	 * first press lit both channels).  What panel_sel[] holds comes
> +	 * from before a suspend, from alsactl after a boot, or is not
> +	 * known, and an unknown selection targets nothing: SET, the IN
> +	 * wheel and the MIX wheel then do nothing rather than act on the
> +	 * wrong channel, until "Front Panel Select" is set to what the LEDs
> +	 * show.
> +	 */
> +	bf_panel_sel_load(chip);
> +	chip->panel_select_armed =3D false;
> +	chip->panel_fast_until =3D jiffies;
> +	chip->panel_poll_t =3D 0;
> +	/* No master holds 0xffff: the wheel starts from the masters. */
> +	memset(chip->panel_master_last, 0xff, sizeof(chip->panel_master_last));
> +	schedule_delayed_work(&chip->panel_work, 0);
> +}

[Severity: Low]
Should babyface_panel_start() also clear chip->panel_mix_disp[],
chip->panel_out_wheel_t, and chip->panel_sel_down?

Across an S3 suspend/resume, bf_cold_init() clears the hardware
registers, so stale panel_mix_disp[] values can cause bf_panel_mix_wheel()
to skip VU display updates.  Because ktime_get() pauses during suspend, a
stale panel_out_wheel_t can falsely trigger 2x OUT-wheel acceleration
after resume, and a stale panel_sel_down can falsely satisfy
bf_panel_sel_held() if SELECT is pressed alongside an OUT wheel turn on
the second post-resume tick.

[ ... ]

> +static int bf_dim_press_get(struct snd_kcontrol *kctl,
> +			    struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_usb_babyface *chip =3D snd_kcontrol_chip(kctl);
> +
> +	ucontrol->value.integer.value[0] =3D READ_ONCE(chip->dim_press_count);
> +	return 0;
> +}

[Severity: Low]
Does this lockless READ_ONCE() race with the unmarked assignment to
chip->dim_press_count in bf_panel_tick()?

Without WRITE_ONCE() on the writer side, concurrent reads of the DIM
Button Press Count control trigger KCSAN data-race reports and permit
store tearing or exposing an unmasked value on 31-bit wrap.

> diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/=
babyfacepro.c
> index 2446787e84417..bf8d190723499 100644
> --- a/sound/usb/babyfacepro/babyfacepro.c
> +++ b/sound/usb/babyfacepro/babyfacepro.c

[ ... ]

> @@ -1822,12 +1851,32 @@ static int babyface_probe(struct usb_interface *i=
ntf,

[ ... ]

> +	/* Set before the card is visible: the "Front Panel Selection"
> +	 * restore that alsactl issues right after probe must see it.
> +	 */
> +	chip->reprobe =3D bf_seen_before(dev);
> +	/* The "Front Panel Selection" restore window opens here, once: a
> +	 * resume does not reopen it, since alsactl does not restore then.
> +	 */
> +	chip->panel_start =3D jiffies;
> +
>  	err =3D snd_card_register(chip->card);
>  	if (err < 0) {
>  		dev_err(&intf->dev, "snd_card_register failed: %d\n", err);
>  		goto error;
>  	}

[Severity: Low]
If snd_card_register() fails, does the entry inserted by bf_seen_before()
stay in bf_seen_keys[]?

bf_seen_before() records the device key before snd_card_register()
succeeds and the error path never rolls it back.  On a subsequent probe
of the same unit, chip->reprobe will be set even though alsactl never
ran, causing bf_panel_select_put() to reject the initial Front Panel
Selection restore with -EAGAIN.

> +	/* The panel poll mirrors the physical buttons/wheel into the
> +	 * Front Panel controls; it runs for the whole card lifetime.
> +	 */
> +	babyface_panel_start(chip);

[Severity: Low]
Can babyface_panel_start() race with bf_master_put() on
chip->panel_master_last?

  babyface_probe()                    userspace / alsactl
  snd_card_register(chip->card)
                                      bf_master_put()
                                        mutex_lock(&chip->mutex)
                                        bf_panel_master_set(chip, out)
  babyface_panel_start(chip)              panel_master_last[out][0..1] =3D =
0xffff
    memset(panel_master_last, 0xff)       <-- concurrent unmarked write

snd_card_register() exposes the ALSA controls before
babyface_panel_start() runs the unlocked memset(), while all other
accesses to panel_master_last hold chip->mutex.  Initializing
panel_master_last before snd_card_register() or holding chip->mutex in
babyface_panel_start() avoids this KCSAN data race.

> diff --git a/sound/usb/babyfacepro/babyfacepro.h b/sound/usb/babyfacepro/=
babyfacepro.h
> index 2f2402d4b7b18..b67f6246383e4 100644
> --- a/sound/usb/babyfacepro/babyfacepro.h
> +++ b/sound/usb/babyfacepro/babyfacepro.h

[ ... ]

> @@ -208,6 +209,53 @@

[ ... ]

> +#define BF_REG_PANEL_GAIN		0x000a

[Severity: Medium]
Does BF_REG_PANEL_GAIN (0x000a..0x000d for mic 0..3) collide with
BF_REG_MASTER_8 on BF_REQ_GAIN?

BF_REG_MASTER_8 is 0x0004 + 2 * out under the same BF_REQ_GAIN (0x1a)
request, so out =3D 3 (ADAT3/4) and out =3D 4 (ADAT5/6) address 0x000a..0x0=
00d.
Probing (babyface_write_default_mixer()), resuming (bf_apply_masters()),
or updating ADAT3/4 or ADAT5/6 masters writes 8-bit master/mute codes to
the same indices used by bf_panel_gain_wheel() and bf_panel_mix_wheel()
for preamp gain and MIX VU display, clobbering hardware state and
desynchronizing the host cache.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221153136.3556=
20-1-ismail@ismailbahloul.com?part=3D6
