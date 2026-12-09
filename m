Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840703;
	b=eGLtttLViEHuWYKSIJe6ygYpnyMnqsWBKgVkKRep4WUEoFR8uJcUZggLJ11pQ4QTSnOI
	 J+TE32jXjYcsTdyM5FtV4B1kXrA6Kf11H0btjjydREbCJwgFKfA/ZEYEKa/mtCb6MApMo
	 EU4rxbGDdBQWRD1Ok17whv/seRCxclFyOXQXLJEpqpsLFdmIpZDNbkK9awew8m4dpNU9N
	 3yhOyi/kJ7gzt3ijYErU5RClKUkYVJketmr2FiOgILS+V+l/WWZyqUA9LAc1J6mWrCVWX
	 RiCxkm71Rfcm8GCFPsbWvDDw/D+jzdJHsWigK4CfLpxQSpsu5azCHCNvSqOQb7TPzPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mLwEV+Ozj3QJhObe2BjTwzMVsh3Uteam7O1EzlRVf7s=;
	b=4OV+dSEo735BnaeXaj+GUxaKotXeJFgrxvI66WRJuYrEVVrINONq4YMtky/mr2qyuWPY
	 a1w/pe0UDGcB4YDqGYlMluBA8N4S5zh1R4cdfW9Mu/yXHORJ3xtiooi522J1/HXac3PCU
	 m1EVfcZTe3jTPumIi3YXgIyhlSyfMOVObrN2ccpzDLLn+bUizaFGyfdMy3Mmd/nN8DhNI
	 PBl+QBATc1jHK+p1uEkdG3CnMfU+rqGmCI1cogjNleSCMqAFqAVH1nO9wOn7irtl0bJ5E
	 kYPcpgnboNmne9Mr3x8lPhh+W5xsmem37KwVH0gHqiMT0oWisL8sHBnbGSoUc5sMIkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0pm3cBS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1A7606A31A;
	Wed,  9 Dec 2026 18:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0pm3cBS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02EEA1F0092B;
	Wed,  9 Dec 2026 18:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840703;
	bh=mLwEV+Ozj3QJhObe2BjTwzMVsh3Uteam7O1EzlRVf7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I0pm3cBSxaCY7/kj7FFTPllPhKvcpgiHzzS5dGCsANwpPQ8yDp+zvxQSedkEnn4LC
	 PO6jzRjNsaF8yuoVUEbzOhcLmEoQoOd395rN1RI2PH3Cce32M14oyvMCevs0S0F6eV
	 LwPiWjaN9aQ0hxFajPqxI4ZlHmuy07fRld6vxWlwsS8MOu/OzOZ1qQ3n1XsDkEkin7
	 zhNCOWXA9xucQ5X7s3CEHKR8fkplB3ithAT34856puOwfzS2EYCmPh08ud+nHeFE7k
	 S+eTlNloxo7wSNZj1DCH9GkENS7g78j5swXE9xINQs2vBTLmzTRMkTYR42Hggm9gJn
	 Bd2UutcmvSK2w==
Message-ID: <sashiko-outbox-259358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 6/8] ALSA: usb: babyfacepro: add the front-panel poll
 and controls
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209172901.61994-7-ismail@ismailbahloul.com>
References: <20261209172901.61994-1-ismail@ismailbahloul.com>
 <20261209172901.61994-7-ismail@ismailbahloul.com>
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
Date: Wed, 09 Dec 2026 18:25:02 +0000

Thank you for your contribution! Sashiko AI review found 21 potential
issues to consider:
- [Medium] ALSA: babyfacepro: 32-bit jiffies wrap in
  panel_start/panel_fast_until
- [Medium] ALSA: babyfacepro: unlocked BF_REQ_PREAMP writes in
  bf_panel_tick()
- [Medium] ALSA: babyfacepro: data races on control cache and panel
  state
- [Medium] ALSA: babyfacepro: unchecked USB writes and missing shutdown
  checks in panel
- [Medium] ALSA: babyfacepro: pressing SET in OUT mode toggles +48V
  phantom power
- [Medium] ALSA: babyfacepro: bf_panel_tick() misdecodes byte2 carries
  past 0x9f
- [Medium] ALSA: babyfacepro: bf_panel_tick() dispatches wheel before
  updating state
- [Medium] ALSA: babyfacepro: unlocked control get callbacks race with
  panel_work
- [Medium] ALSA: babyfacepro: TOCTOU reads of panel_select outside
  chip->mutex
- [Medium] ALSA: babyfacepro: DIM breaks bf_dim_step(0) and
  bf_panel_out_resync()
- [Medium] ALSA: babyfacepro: bf_panel_tick() applies wheel delta before
  IN/OUT update
- [Medium] ALSA: usb: babyfacepro: undisclosed urb_split param
  under-queues large periods
- [Medium] ALSA: babyfacepro: time-gated write drop in
  bf_panel_select_put()
- [Medium] ALSA: babyfacepro: TOCTOU race on panel_select before
  chip->mutex
- [Low] ALSA: babyfacepro: babyface_panel_start() keeps stale state
  across resume
- [Low] ALSA: babyfacepro: rapid OUT switch drops pending 8-bit master
  resync
- [Low] ALSA: babyfacepro: undisclosed urb_split module_param in
  front-panel commit
- [Low] ALSA: usb: babyfacepro: bf_seen_keys not rolled back on probe
  failure
- [Low] ALSA: usb: babyfacepro: data races on shared front-panel state
  fields
- [Low] ALSA: usb: babyfacepro: bf_panel_button_info() uses opaque
  integer codes
- [Low] ALSA: usb: unlocked panel_master_last write in
  babyface_panel_start()
--

commit c52a712abd9477175d4b96039e7f0fb951c48ab0
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: babyfacepro: add the front-panel poll and controls

This commit adds periodic polling of the Babyface Pro front-panel readback
(request 0x17), exposes ALSA controls for the decoded front-panel state, and
handles wheel, SET, SELECT, and MIX actions in the driver.

> diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyface=
pro/babyfacepro-ctl.c
> index 8335b10a7bd58..ca2c5a34631d2 100644
> --- a/sound/usb/babyfacepro/babyfacepro-ctl.c
> +++ b/sound/usb/babyfacepro/babyfacepro-ctl.c

[ ... ]

> @@ -2020,3 +2127,1356 @@ int babyface_create_flags(struct snd_usb_babyfac=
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
> +	n =3D bf_panel_mix_targets(chip, targets);
> +	if (!n) {
> +		bf_panel_sel_hint(chip);
> +		return;
> +	}
> +
> +	guard(mutex)(&chip->mutex);
> +	db2 =3D clamp(chip->panel_mix_db2 + delta, BF_FADER_DB2_INF, 12);

[ ... ]

[Severity: Medium]
Can bf_panel_mix_wheel() write the newly selected channel's level into the
previously selected channel's crosspoint if Front Panel Selection changes
before chip->mutex is acquired?

kworker                           userspace (bf_panel_select_put)
bf_panel_mix_wheel()
  bf_panel_mix_targets()
    targets[0] =3D AN1
                                  lock(&chip->mutex)
                                  chip->panel_sel[pair] =3D 1 (AN2)
                                  bf_panel_sel_load()
                                  bf_panel_mix_seed() // seeds from AN2
                                  unlock(&chip->mutex)
  lock(&chip->mutex)
  db2 =3D chip->panel_mix_db2 + delta
  bf_xpoint_write(..., AN1, ...)  <-- writes AN2's level into AN1

The same window exists in bf_panel_gain_wheel() and bf_panel_set_phantom(),
which compute their target channels before locking chip->mutex, and all thr=
ee
call bf_panel_sel_hint() for an unlocked plain read of panel_select_known
while bf_panel_sel_load() writes it under chip->mutex.  Taking chip->mutex
before reading panel_select and panel_select_known avoids both issues.

[ ... ]

> +static void bf_panel_out_wheel_write(struct snd_usb_babyface *chip, int =
out,
> +				     u16 l, u16 r)
> +{
> +	bool muted =3D chip->muted[out];
> +	bool dim =3D out =3D=3D 1 && chip->dim;
> +
> +	bf_vendor_write(chip, BF_REQ_CROSSPOINT, bf_out_reg16(muted, dim, l),
> +			BF_REG_MASTER_16 + 2 * out);
> +	bf_vendor_write(chip, BF_REQ_CROSSPOINT, bf_out_reg16(muted, dim, r),
> +			BF_REG_MASTER_16 + 2 * out + 1);
> +	chip->master[out][0] =3D l;
> +	chip->master[out][1] =3D r;

[ ... ]

[Severity: Medium]
Can bf_master_get() observe a torn L/R stereo pair now that panel_work
updates chip->master[] without holding card->controls_rwsem?

Previously, all runtime writes to chip->master, chip->xpoint, chip->gain,
and chip->preamp ran in .put() callbacks serialized against .get() by
controls_rwsem.  With babyface_panel_work() updating those fields under
chip->mutex alone, unlocked bf_master_get() and bf_xpoint_get() can read
mismatched L/R channels, and bf_phantom_get() can observe an uncommitted
chip->preamp while bf_panel_set_phantom() sleeps in bf_preamp_state_write()
before rolling back on error.

Similarly, chip->panel_select_known, chip->panel_sel[], and
chip->dim_press_count have plain accesses racing with lockless READ_ONCE()
or mutex-protected writes.

[ ... ]

> +	chip->panel_out_wheel_t =3D now;
> +	chip->panel_out_wheel_dir =3D dir;
> +	chip->panel_out_wheel_out =3D out;
> +	chip->panel_out_resync =3D true;
> +}

[Severity: Low]
Does switching outputs and turning the OUT wheel within 150 ms drop the
pending 8-bit analog master resync for the previous output?

Because only a single panel_out_wheel_out and panel_out_resync flag are
tracked, turning the wheel on a second output overwrites the first output's
pending resync before bf_panel_out_resync() runs, leaving any speed-guess
discrepancy on that output uncorrected.

[ ... ]

> +static void bf_panel_out_resync(struct snd_usb_babyface *chip)
> +{
> +	int out, ch;
> +	int db[2];
> +
> +	if (!chip->panel_out_resync ||
> +	    ktime_ms_delta(ktime_get(), chip->panel_out_wheel_t) <
> +	    BF_OUT_WHEEL_RESYNC_MS)
> +		return;
> +
> +	guard(mutex)(&chip->mutex);
> +	chip->panel_out_resync =3D false;
> +	out =3D chip->panel_out_wheel_out;
> +	for (ch =3D 0; ch < 2; ch++) {
> +		if (chip->master[out][ch] !=3D chip->panel_master_last[out][ch])
> +			return;
> +		db[ch] =3D chip->panel_out_hdb[out][ch];
> +		if (db[ch] < BF_OUT_WHEEL_8BIT_MIN)
> +			return;
> +	}
> +	if (!chip->muted[out]) {
> +		bool dim =3D out =3D=3D 1 && chip->dim;
> +
> +		bf_vendor_write(chip, BF_REQ_GAIN,
> +				bf_out_reg8(false, dim, chip->master[out][0]),
> +				BF_REG_MASTER_8 + 2 * out);

[ ... ]

[Severity: Medium]
When DIM is engaged on Phones, does bf_panel_out_resync() check the undimmed
level against BF_OUT_WHEEL_8BIT_MIN and accidentally clamp dimmed levels up
to -64 dB?

For undimmed Phones levels between -64 dB and -44.5 dB, the actual dimmed
level is below -64 dB, so the guard passes and bf_out_reg8(false, true, ...)
writes BF_MASTER_8_MIN (-64 dB) after 150 ms, raising the headphone volume.

Also, bf_dim_step() maps step 0 (a muted side from the OUT or balance wheel)
to step 1 instead of preserving 0:

sound/usb/babyfacepro/babyfacepro-ctl.c:bf_dim_step() {
	return step > BF_DIM_STEPS ? step - BF_DIM_STEPS : 1;
}

That causes bf_out_reg8() and bf_out_reg16() to unmute a muted channel to
-64 dB whenever DIM is active.  In addition, storing only a single
panel_out_wheel_out drops a previous output's pending resync on rapid OUT
switches.

[ ... ]

> +static void bf_panel_gain_wheel(struct snd_usb_babyface *chip, int delta)
> +{
> +	int in =3D READ_ONCE(chip->panel_in);
> +	int sel =3D READ_ONCE(chip->panel_select);
> +	int base =3D in =3D=3D 2 ? 2 : 0;
> +	u8 mics[2];
> +	int n =3D 0;
> +	int i;
> +
> +	if (in =3D=3D 3)
> +		return;
> +	if (sel =3D=3D 3) {
> +		bf_panel_sel_hint(chip);
> +		return;
> +	}
> +	mics[n++] =3D base + (sel =3D=3D 1 ? 1 : 0);
> +	if (sel =3D=3D 2)
> +		mics[n++] =3D base + 1;
> +
> +	guard(mutex)(&chip->mutex);

[ ... ]

[Severity: Medium]
Can bf_panel_gain_wheel() adjust gain on a deselected microphone if
bf_panel_select_put() changes panel_select before chip->mutex is acquired?

The same TOCTOU window affects bf_panel_set_phantom() (toggling 48V on a
deselected mic) and bf_panel_mix_wheel() (writing a newly seeded
panel_mix_db2 into a stale targets[] channel), and bf_panel_sel_hint()
performs an unlocked plain read of panel_select_known against the plain
write in bf_panel_sel_load().  Moving guard(mutex)(&chip->mutex) before
reading panel_select and panel_select_known closes these races.

[ ... ]

> +	if (sel =3D=3D 2) {
> +		if ((chip->preamp & bits) =3D=3D bits)
> +			chip->preamp &=3D ~bits;
> +		else
> +			chip->preamp |=3D bits;
> +	} else {
> +		chip->preamp ^=3D bits;
> +	}
> +	if (bf_preamp_state_write(chip) < 0)
> +		chip->preamp =3D old;

[ ... ]

[Severity: Medium]
Can bf_phantom_get() read an uncommitted phantom power state while
bf_panel_set_phantom() sleeps on USB I/O?

kworker                           userspace (bf_phantom_get)
lock(&chip->mutex)
chip->preamp ^=3D bits
bf_preamp_state_write(chip)
  (sleeps on USB transfer)        val =3D !!(chip->preamp & bit)  <-- stale
  (USB transfer fails)
chip->preamp =3D old
unlock(&chip->mutex)

Because babyface_panel_work() runs without card->controls_rwsem, the other
unlocked .get() callbacks (bf_master_get(), bf_xpoint_get(), bf_gain_get())
also race with panel_work writers under chip->mutex, and plain stores to
chip->dim_press_count and chip->panel_sel[] race with READ_ONCE() in their
.get() callbacks.  Acquiring chip->mutex in those .get() callbacks and using
WRITE_ONCE() for dim_press_count and panel_sel[] would close these races.

[ ... ]

> +	cls =3D (st[2] >> 4) =3D=3D 0x8 || (st[2] >> 4) =3D=3D 0x9 ? 1 :
> +	      (st[2] >> 4) =3D=3D 0x0 ? 0 : 2;
> +	pcls =3D (chip->panel_prev[2] >> 4) =3D=3D 0x8 ||
> +	       (chip->panel_prev[2] >> 4) =3D=3D 0x9 ? 1 :
> +	       (chip->panel_prev[2] >> 4) =3D=3D 0x0 ? 0 : 2;

[Severity: Medium]
What happens if the full-byte OUT wheel counter in st[2] carries past 0x9f
into 0xa0..0xff?

Only 0x8x and 0x9x are classified as OUT mode (cls =3D 1), while all other
non-zero upper nibbles fall through to IN mode (cls =3D 2).  A carry from
0x9f to 0xa0 drops that click, disarms panel_select_armed, and routes later
OUT wheel turns to bf_panel_gain_wheel(), altering mic preamp gain.

In addition, decoding panel_in with (st[2] >> BF_PANEL_IN_SHIFT) & 0x7 masks
off bit 7, so OUT counter values 0xcx, 0xdx, and 0xex alias to valid IN
pairs 4, 5, and 6 and corrupt chip->panel_in.

[ ... ]

> +	if (delta && cls =3D=3D pcls) {
> +		WRITE_ONCE(chip->panel_wheel,
> +			   clamp(READ_ONCE(chip->panel_wheel) + delta,
> +				 SHRT_MIN, SHRT_MAX));
> +		bf_panel_notify(chip, BF_PANEL_KCTL_WHEEL);
> +		/* Wheel by mode (LINUX-VALIDATION sec. 12, the TotalMix
> +		 * emulator): MIX -> monitoring level, OUT (0x8x/0x9x) -> the
> +		 * selected output master (or its balance while SELECT is
> +		 * held), IN (0x4x/0x5x/0x6x) -> the SELECT-chosen preamp
> +		 * gain.
> +		 */
> +		if (READ_ONCE(chip->panel_mix))
> +			bf_panel_mix_wheel(chip, delta);
> +		else if (bf_panel_sel_held(chip) && cls =3D=3D 1)
> +			bf_panel_balance_wheel(chip, delta);
> +		else if (cls =3D=3D 1)
> +			bf_panel_out_wheel(chip, delta);
> +		else if (cls =3D=3D 2)
> +			bf_panel_gain_wheel(chip, delta);
> +	}

[Severity: Medium]
Does dispatching the wheel before updating panel_sel_down misroute an OUT
volume turn to bf_panel_balance_wheel() when SELECT is released in the same
poll interval?

Because chip->panel_sel_down is not cleared from st[3] until later in
bf_panel_tick(), bf_panel_sel_held() still returns true on that tick.

[ ... ]

> +	in =3D bf_panel_in_decode((st[2] >> BF_PANEL_IN_SHIFT) & 0x7);
> +	if (in && in !=3D READ_ONCE(chip->panel_in)) {
> +		scoped_guard(mutex, &chip->mutex) {
> +			WRITE_ONCE(chip->panel_in, in);

[ ... ]

> +	out =3D bf_panel_out_decode(st[1] & 0x07);
> +	if (out && out !=3D READ_ONCE(chip->panel_out)) {
> +		WRITE_ONCE(chip->panel_out, out);
> +		bf_panel_notify(chip, BF_PANEL_KCTL_OUT);
> +	}

[Severity: Medium]
Can an IN or OUT pair switch in the same poll interval as a wheel click
apply the wheel delta to the previously selected pair?

Because IN switches stay in cls =3D=3D 2 and OUT switches stay in cls =3D=
=3D 1, the
earlier wheel dispatch runs with cls =3D=3D pcls using the stale panel_in,
panel_select, and panel_out values before these blocks decode st[].

[ ... ]

> +	/* SET (A) press: host-side 48V phantom toggle on the
> +	 * SELECT-chosen mic(s) (see bf_panel_set_phantom).
> +	 */
> +	if (st[3] =3D=3D BF_PANEL_FLASH_SET &&
> +	    chip->panel_prev[3] !=3D BF_PANEL_FLASH_SET)
> +		bf_panel_set_phantom(chip);

[Severity: Medium]
Does pressing SET while in OUT mode unexpectedly toggle +48V phantom power
on Mic 1/2?

When switching from IN (Ch 1/2) to OUT mode, chip->panel_in remains sticky
at 1 and panel_mix is false.  Unlike the SELECT press handler above, this
SET check does not guard against OUT mode (cls =3D=3D 1), so
bf_panel_set_phantom() passes its panel_mix/panel_in check and toggles 48V.

> +	/* DIM is a software-assignable button. Report presses without
> +	 * choosing a monitor output or changing any gain in the driver.
> +	 */
> +	if (st[3] =3D=3D BF_PANEL_FLASH_DIM &&
> +	    chip->panel_prev[3] !=3D BF_PANEL_FLASH_DIM) {
> +		chip->dim_press_count =3D (chip->dim_press_count + 1) & 0x7fffffff;

[Severity: Low]
Does this plain write to chip->dim_press_count race with the lockless
READ_ONCE(chip->dim_press_count) in bf_dim_press_get()?

The same unmarked write vs lockless read pattern appears on
chip->panel_sel[pair] (in bf_panel_select_press() and bf_panel_select_put()
vs bf_panel_select_get()), chip->panel_select_known (in bf_panel_sel_hint()
vs bf_panel_sel_load()), chip->shutdown (in babyface_panel_work() vs
babyface_disconnect()), and chip->panel_master_last (in
babyface_panel_start() vs bf_master_put()).

[ ... ]

> +	if (mix_flash) {
> +		if (READ_ONCE(chip->panel_mix)) {
> +			bf_vendor_write(chip, BF_REQ_PREAMP, 0x0400, 0x8000);
> +			bf_vendor_write(chip, BF_REQ_PREAMP, 0x0400, 0x8080);
> +			WRITE_ONCE(chip->panel_mix, false);
> +			WRITE_ONCE(chip->panel_saw_fader, false);
> +		} else {
> +			u8 targets[2];
> +			int disp, m, n;
> +
> +			bf_vendor_write(chip, BF_REQ_PREAMP, 0x8480, 0x8c80);
> +			WRITE_ONCE(chip->panel_mix, true);

[ ... ]

[Severity: Medium]
Can these unlocked BF_REQ_PREAMP (0x17) writes for MIX entry and exit
interleave on USB EP0 with chip->mutex-serialized 0x17 + 0x21 preamp
transactions?

kworker (bf_panel_tick)           userspace (bf_phantom_put)
                                  lock(&chip->mutex)
                                  bf_vendor_write(0x17, preamp, ...)
bf_vendor_write(0x17, 0x8480...)  <-- interleaves before commit
                                  bf_preamp_commit() (0x21)
                                  unlock(&chip->mutex)

The device-driven MIX exit path below likewise sends two 0x17 writes outside
chip->mutex.  Serializing these writes under chip->mutex keeps them ordered
with bf_preamp_state_write(), bf_an12_put(), bf_link_put(), and
bf_dim_apply().

[Severity: Medium]
What happens if these unchecked bf_vendor_write() calls fail or run after
babyface_disconnect() sets chip->shutdown?

If the MIX-enter write (0x8480, 0x8c80) fails, chip->panel_mix is still set
true while hardware never enters fader mode (panel_saw_fader stays false),
wedging MIX mode on so later IN/OUT wheel turns modify crosspoints; if the
MIX-exit writes fail, hardware stays in fader mode while panel_mix becomes
false and wheel turns stop working.

The other panel write helpers (bf_panel_mix_wheel(), bf_panel_write_master(=
),
bf_panel_out_wheel_write(), bf_panel_out_resync(), bf_panel_gain_wheel())
likewise ignore USB write errors and omit chip->shutdown checks under
chip->mutex, desynchronizing cached mixer state, dropping pending resyncs,
and risking repeated 1000 ms USB timeout stalls during disconnect/suspend.

[ ... ]

> +void babyface_panel_work(struct work_struct *work)
> +{
> +	struct snd_usb_babyface *chip =3D container_of(work,
> +			struct snd_usb_babyface, panel_work.work);
> +	unsigned int ms;
> +
> +	if (chip->shutdown)
> +		return;
> +	bf_panel_tick(chip);
> +	chip->panel_poll_t =3D ktime_get();
> +	/* Poll fast for a moment after an OUT wheel click. */
> +	ms =3D time_before(jiffies, chip->panel_fast_until) ?
> +	     BF_PANEL_FAST_POLL_MS : chip->panel_poll_ms;
> +	schedule_delayed_work(&chip->panel_work, msecs_to_jiffies(ms));
> +}

[Severity: Medium]
On 32-bit kernels, does time_before(jiffies, chip->panel_fast_until) wrap
back to true after 2^31 jiffies (~24.85 days at HZ=3D1000) without an OUT
wheel click?

Once it wraps, babyface_panel_work() is pinned to 5 ms (200 Hz) USB polling
for the next ~24.85 days regardless of panel_poll_ms.  The same 32-bit
wraparound affects time_is_after_jiffies(chip->panel_start + 3 * HZ) in
bf_panel_select_put(), which silently discards all writes to Front Panel
Selection on a re-probed unit for ~24.85 days.  Latching a boolean once each
short window expires or using 64-bit ktime_t avoids the wrap.

> +void babyface_panel_start(struct snd_usb_babyface *chip)
> +{
> +	chip->panel_seen =3D false;
> +	/* The SELECT channel selection is not in the readback, so the

[ ... ]

> +	bf_panel_sel_load(chip);
> +	chip->panel_select_armed =3D false;
> +	chip->panel_fast_until =3D jiffies;
> +	chip->panel_poll_t =3D 0;
> +	/* No master holds 0xffff: the wheel starts from the masters. */
> +	memset(chip->panel_master_last, 0xff, sizeof(chip->panel_master_last));
> +	schedule_delayed_work(&chip->panel_work, 0);
> +}

[Severity: Low]
Does babyface_panel_start() leave stale panel_sel_down, panel_mix_disp[],
and panel_out_wheel_t across system suspend/resume?

If SELECT was held at suspend, the first post-resume tick returns early
without clearing panel_sel_down, so on the second tick bf_panel_sel_held()
still evaluates true and misroutes an OUT wheel turn to
bf_panel_balance_wheel().  Stale panel_mix_disp[] values also prevent
bf_panel_mix_wheel() from rewriting the VU display register after
bf_cold_init() cleared it, and a stale panel_out_wheel_t can trigger false
fast-click acceleration.

[Severity: Low]
Can this unlocked memset(chip->panel_master_last, ...) race with
bf_master_put() right after snd_card_register()?

CPU0 (babyface_probe)             CPU1 (userspace / alsactl)
snd_card_register(chip->card)
                                  bf_master_put()
                                    lock(&chip->mutex)
babyface_panel_start()              bf_panel_master_set()
  memset(panel_master_last, 0xff)     panel_master_last[out][0..1] =3D 0xff=
ff
                                      <-- concurrent unmarked write
                                    unlock(&chip->mutex)

Initializing panel_master_last before snd_card_register() or holding
chip->mutex around the reset in babyface_panel_start() avoids this KCSAN
data race.

[ ... ]

> +static int bf_panel_button_info(struct snd_kcontrol *kctl,
> +				struct snd_ctl_elem_info *uinfo)
> +{
> +	uinfo->type =3D SNDRV_CTL_ELEM_TYPE_INTEGER;
> +	uinfo->count =3D 1;
> +	uinfo->value.integer.min =3D 0;
> +	uinfo->value.integer.max =3D BF_PANEL_BTN_DIM;
> +	uinfo->value.integer.step =3D 1;
> +	return 0;
> +}

[Severity: Low]
Should Front Panel Button use SNDRV_CTL_ELEM_TYPE_ENUMERATED via
snd_ctl_enum_info() instead of opaque integer codes 0..6?

The BF_PANEL_BTN_* mapping only exists in the driver-private header
babyfacepro.h, while sibling controls (Front Panel In, Front Panel Out,
Front Panel Selection) are all self-describing enums.  Changing this after
merge would break userspace ABI.

[ ... ]

> +static int bf_panel_select_put(struct snd_kcontrol *kctl,
> +			       struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_usb_babyface *chip =3D snd_kcontrol_chip(kctl);
> +	unsigned int v =3D ucontrol->value.enumerated.item[0];
> +	int pair =3D kctl->private_value;
> +	/* alsactl restores the values of its last store shortly after
> +	 * every probe.
> +	 */
> +	bool restore =3D time_is_after_jiffies(chip->panel_start + 3 * HZ);
> +	s8 sel =3D v < 4 ? v : -1;
> +
> +	if (v > 4)
> +		return -EINVAL;
> +	/* After a boot they are what there is.  After a re-probe the unit
> +	 * may have taken SELECT presses since that store, and a wrong
> +	 * selection makes SET and the wheels act on a channel that is not
> +	 * the lit one: leave the pair unknown, as for a never-seen pair.
> +	 */
> +	if (restore && chip->reprobe)
> +		return 0;

[Severity: Medium]
Should a writable non-volatile ALSA control silently return 0 while
discarding valid writes during a 3-second post-probe window?

Because the kernel cannot tell alsactl apart from other clients, any write
from a mixer daemon, amixer, or ALSA kselftest mixer-test within 3 seconds
of a re-probe succeeds without updating the value, violating ALSA control
write/readback semantics (and triggering CONFIG_SND_CTL_DEBUG put-verify
mismatches).  In addition, chip->panel_start is never latched, so on 32-bit
kernels restore wraps back to true after ~24.85 days at HZ=3D1000 and drops
all writes for the next ~24.85 days.

> diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/=
babyfacepro.c
> index ccc8b6d53ce0d..bdb0e6d71e8ad 100644
> --- a/sound/usb/babyfacepro/babyfacepro.c
> +++ b/sound/usb/babyfacepro/babyfacepro.c

[ ... ]

> @@ -1449,8 +1476,12 @@ module_param(frames_per_urb, int, 0444);
>  MODULE_PARM_DESC(frames_per_urb, "Largest URB in audio frames, 8..1024 (=
256 =3D default); the period chooses the size below it.");
>  module_param(urb_frames_min, int, 0444);
>  MODULE_PARM_DESC(urb_frames_min, "Smallest URB in audio frames, 8..1024 =
(32 =3D default, 16 =3D low-latency floor).");
> +module_param(urb_split, int, 0444);
> +MODULE_PARM_DESC(urb_split, "Split the period into two URBs, queueing 1.=
5 periods instead of 2: 0 =3D auto (default), 1 =3D never, 2 =3D always.");
>  module_param(nurbs, int, 0444);
>  MODULE_PARM_DESC(nurbs, "Most URBs in flight per direction, 2..16 (8 =3D=
 default).");
> +module_param(panel_poll_ms, int, 0444);
> +MODULE_PARM_DESC(panel_poll_ms, "Front-panel poll interval in ms, 10..10=
00 (20 =3D default, matches Windows' ~50 Hz).");

[Severity: Low]
Was exposing the unrelated PCM streaming parameter urb_split intended in
this front-panel commit?  The commit message only mentions panel_poll_ms
and does not describe this new module parameter ABI.

[Severity: Medium]
Now that urb_split=3D2 is exposed to userspace, does bf_split_period()
under-queue large PCM periods?

sound/usb/babyfacepro/babyfacepro.c:bf_split_period() {
	if (urb_split =3D=3D 1)
		return false;
	if (urb_split > 1)
		return true;
	return period >=3D 128 && period <=3D 256 &&
	       (period / 2) * 750 >=3D r->rate;
}

With urb_split=3D2 and defaults (frames_per_urb=3D256, nurbs=3D8), a 1024-f=
rame
period is already split into four 256-frame URBs, but bf_urb_frames() halves
it again to 128 frames, doubling the interrupt rate and clamping n =3D 15 d=
own
to chip->nurbs =3D 8 in babyface_pcm_hw_params() (only 1.0 period in flight,
or 0.5 period at period=3D2048), causing xruns.

[ ... ]

> @@ -1814,12 +1845,32 @@ static int babyface_probe(struct usb_interface *i=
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
If snd_card_register() fails on the first probe, is the device's entry in
bf_seen_keys[] left behind?

Without rolling back bf_seen_keys[] on the error path, the next probe of
the same unit sets chip->reprobe =3D true and drops alsactl's initial Front
Panel Selection restore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209172901.6199=
4-1-ismail@ismailbahloul.com?part=3D6
