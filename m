Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839081;
	b=Z43199blTaTNotiuL162gUoGiE2zFjmJn/xbR9PN9YmzIGQ+TB5K6cNt4sDSWoUn0Mof
	 Xko4qG0cxVy4G/EcgJD+uC1mqcGKFMoephLX3Da8xfaYJD2qGsP4lcfqXMWXq+eFmlzLI
	 sdFtdnlf0W2iogRXKTgiYExFNvM1WR/t9TiqhLSnkEDxJi0jH26rFgNovdblHGBwm4VLc
	 dyENE1BPrCVP+0fS057he49+fS6DJ3EkAH1+WiV/s9Oputc8aJHqrb724a9VRRfW4+csa
	 b+q24FdnZy1GwkLrH0uHa9PpJFQuCAgIH1R4hHL8PcizKQKGXn59DT3tTDRfYtX77dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n3ceJlGokxl6J0lbFH0at8Y8b2AhZYnwmK2LrlaxpiU=;
	b=hYhkMngtY545eiov5YYHcaJx3Io0opKaZPNJ+pEZKD/TBm3AcKGj2JPPCvzNkEInyM0f
	 Qn/uHshpFHABfBx77WRT2ZO3/owZtATwCRqMxQZ3ek/AjKeVmehrwDOiEAEHt9PWyKmoh
	 SuNfq9YMPDx/AAKjdG8YEBgFG8s5DhGv9sr1VGKyWBnBYUVEtp7RTjj56TUjwREsNVMh+
	 aGKkDKDO2iSyy+3IUSpMCMwHNMWQDlFr24bcoye5rHN+LdZ7OAFhAHp9K2DGkImR/T2nh
	 0wQdjHyC9JsRv4rjETal1Ita8a6OVGAjF2+NY7+Q7TGmUh56dv0+eVmJrPKq2FFZx2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCDYW07Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F429606A31A;
	Wed,  9 Dec 2026 17:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCDYW07Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BFB71F0092B;
	Wed,  9 Dec 2026 17:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839080;
	bh=n3ceJlGokxl6J0lbFH0at8Y8b2AhZYnwmK2LrlaxpiU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mCDYW07ZChFNXjDaYT5WtBTSjJlhC35zzp2v7i61ANMXBUp65pLX0P2nkVAkeQGNm
	 JpasaDFrjU5GPWuIsiuQZHdHxJAIxkOnf2CCpdqcISADNv63cGtFoNT5rEHxPeVQss
	 zHqPGHoA1oEc4oiusoHXXkOWdUlzgWkYm9hF7nxwdVnNhAuAwLZky8jrwzCzSKiDVt
	 vVvojB83BW8BnD8eeczMZFsrZGp6yAUCOzZCnd4iQ7OyTM0/RynSJ5606luYQsvbQw
	 pl06bM1RIdRh+92Y7uIxTVCnOwxgdIk9+mwNkvqYJfjwMVi2CAwYtkKBRnOGezW+//
	 vwR8/GnVUNozg==
Message-ID: <sashiko-outbox-259320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/8] ALSA: usb: babyfacepro: add mic preamp,
 phantom/pad and input trim
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209172901.61994-4-ismail@ismailbahloul.com>
References: <20261209172901.61994-1-ismail@ismailbahloul.com>
 <20261209172901.61994-4-ismail@ismailbahloul.com>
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
Date: Wed, 09 Dec 2026 17:57:59 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] ALSA: usb: babyfacepro: mislabeled Mic 1 names and missing
  Switch suffixes
- [Medium] ALSA: usb: babyfacepro: inert Stereo Split Switch controls in
  kernel UAPI
- [Medium] ALSA: usb: babyfacepro: AN3/AN4 gain controls drop 0.5 dB
  step resolution
- [Medium] sound/usb: babyface_probe() skips preamp restore when
  readback fails
- [Medium] ALSA: usb: babyfacepro: unlocked preamp and trim control get
  callbacks
- [Medium] ALSA: usb: bf_mono_cell() omits phase inversion on Right
  crosspoint
- [Medium] ALSA: babyfacepro: missing wire rollback on
  bf_preamp_state_write() failure
- [Low] ALSA: usb: babyfacepro: separate mono Trim controls overwrite
  sibling channel
- [Low] sound/usb: unlocked chip->shutdown write in
  babyface_disconnect()
--

commit 2fa71f58037236cdb478739e0fa24fee1db4b5bb
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: babyfacepro: add mic preamp, phantom/pad and input trim

This commit adds the input-side mixer controls for the RME Babyface Pro
(phantom power, pad, instrument reference level, preamp gains, phase
invert, stereo split, and input trim) and preserves preamp state across
cold initialization and state restore.

> diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyface=
pro/babyfacepro-ctl.c
> index 2095db588d596..095d577f074b5 100644
> --- a/sound/usb/babyfacepro/babyfacepro-ctl.c
> +++ b/sound/usb/babyfacepro/babyfacepro-ctl.c
> @@ -446,6 +446,40 @@ static u16 bf_xpoint_top(int src)
>  	return src < BF_SRC_STEREO ? BF_FADER_TOP : BF_FADER_STEREO_TOP;
>  }
> =20

[ ... ]

> +static u16 bf_mono_cell(struct snd_usb_babyface *chip, int out, int src,
> +			u16 level, bool left)
> +{
> +	u32 v =3D level;
> +
> +	if (src >=3D BF_SRC_STEREO)
> +		return level;
> +	if (chip->trim[src]) {
> +		v =3D (v * bf_master_16bit(chip->trim[src] * 2) +
> +		     BF_MASTER_0DB / 2) / BF_MASTER_0DB;
> +		v =3D min_t(u32, v, BF_FADER_TOP);
> +	}
> +	if (left && chip->phase[src] && v)
> +		v =3D (u16)~v;
> +	return (u16)v;
> +}

[ ... ]

> @@ -470,10 +504,14 @@ int bf_xpoint_write(struct snd_usb_babyface *chip, =
int out, int src,
>  	u16 base_r =3D BF_REG_XPOINT_BASE_R + BF_REG_XPOINT_STRIDE * out;
>  	int ret;
> =20
> -	ret =3D bf_vendor_write(chip, BF_REQ_CROSSPOINT, l, base_l + s->idx_l);
> +	ret =3D bf_vendor_write(chip, BF_REQ_CROSSPOINT,
> +			      bf_mono_cell(chip, out, src, l, true),
> +			      base_l + s->idx_l);
>  	if (ret < 0)
>  		return ret;
> -	return bf_vendor_write(chip, BF_REQ_CROSSPOINT, r, base_r + s->idx_r);
> +	return bf_vendor_write(chip, BF_REQ_CROSSPOINT,
> +			       bf_mono_cell(chip, out, src, r, false),
> +			       base_r + s->idx_r);
>  }

[Severity: Medium]
Should phase inversion in bf_mono_cell() apply to the Right crosspoint
register as well, rather than being gated on left?

When a mono input (AN1-4) is routed only to the Right output (l =3D=3D 0,
r > 0), toggling its Phase Switch sends the exact same 0x0000 and r values
on the wire because v =3D=3D 0 skips negation on L and left is false on R.
When routed to both L and R, negating only base_l + s->idx_l leaves the
independent Right channel multiplier positive, putting L and R 180 degrees
out of phase instead of inverting the input polarity.

[ ... ]

> +int bf_preamp_state_write(struct snd_usb_babyface *chip)
> +{
> +	int ret;
> +
> +	ret =3D bf_vendor_write(chip, BF_REQ_PREAMP, chip->preamp, BF_REG_PREAM=
P);
> +	if (ret < 0)
> +		return ret;
> +	/* Boost's 0x21 commit value (0x0003) is NOT a persisted register
> +	 * bit - PROTOCOL.md's "Ref level" section found it only in the
> +	 * one-shot 0x21 value alongside the 0x17 state write, so it has
> +	 * to be re-sent alongside EVERY preamp write (phantom/PAD toggles
> +	 * included), or Boost would silently degrade to plain -10dBV the
> +	 * next time anything else touches this shared byte.
> +	 */
> +	u16 boost =3D 0;
> +	int i;
> +
> +	for (i =3D 0; i < 2; i++)
> +		if (chip->ref_level[i] =3D=3D BF_REF_LEVEL_BOOST)
> +			boost |=3D BIT(i);
> +	return bf_vendor_write(chip, BF_REQ_PREAMP_COMMIT, boost, 0x0000);
> +}

[Severity: Medium]
Can a failure in the BF_REQ_PREAMP_COMMIT write leave the hardware preamp
state out of sync with the cached chip->preamp and chip->ref_level[]?

The preceding BF_REQ_PREAMP (0x17) transfer updates 48V, PAD, and +4dBu
immediately in hardware.  When BF_REQ_PREAMP succeeds and the follow-up
BF_REQ_PREAMP_COMMIT fails transiently, bf_phantom_put() and
bf_reflevel_put() revert only the in-memory cache without attempting a
wire rollback as bf_phase_apply() and bf_trim_put() do.

Enabling 48V phantom power under that failure leaves 48V live on the input
while ALSA reports it off, and switching from +4dBu to -10dBV leaves
hardware at -10dBV while bf_reflevel_put() ignores later attempts to
select +4dBu because the cache still holds BF_REF_LEVEL_4DBU.

[ ... ]

> +static int bf_phase_put(struct snd_kcontrol *kctl,
> +			struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_usb_babyface *chip =3D snd_kcontrol_chip(kctl);
> +	int mic =3D kctl->private_value;
> +	bool invert =3D ucontrol->value.integer.value[0];
> +	int ret =3D 0;
> +
> +	guard(mutex)(&chip->mutex);
> +	if (chip->shutdown)
> +		return -ENODEV;

[Severity: Low]
Does reading chip->shutdown under chip->mutex in bf_phase_put() (and the
other new put callbacks) race with babyface_disconnect()?

babyface_disconnect() checks and sets chip->shutdown just outside
chip->mutex:

sound/usb/babyfacepro/babyfacepro.c:babyface_disconnect() {
	...
	if (chip->shutdown)
		return;

	chip->shutdown =3D true;
	scoped_guard(mutex, &chip->mutex) {
	...
}

Because disconnect can run concurrently with a control write holding
chip->mutex, this is a plain data race on chip->shutdown.  Moving the
shutdown check and assignment inside the scoped_guard(mutex, &chip->mutex)
block serializes it with all readers.

[ ... ]

> +static int bf_split_put(struct snd_kcontrol *kctl,
> +			struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_usb_babyface *chip =3D snd_kcontrol_chip(kctl);
> +	int pb =3D kctl->private_value;
> +	bool split =3D ucontrol->value.integer.value[0];
> +
> +	guard(mutex)(&chip->mutex);
> +	if (chip->shutdown)
> +		return -ENODEV;
> +	if (split =3D=3D chip->split[pb])
> +		return 0;
> +	chip->split[pb] =3D split;
> +	return 1;
> +}

[Severity: Medium]
Should the six Stereo Split Switch controls be exposed as kernel ALSA
mixer controls when they do not touch hardware or affect driver behavior?

bf_split_put() only updates chip->split[], which is never read anywhere
outside bf_split_get() and bf_split_put().  Adding six no-op switches to
the permanent kernel UAPI misleads standard mixer clients such as
alsamixer and PipeWire; application GUI layout state belongs in userspace
or user-defined ALSA controls (SNDRV_CTL_IOCTL_ELEM_ADD).

[ ... ]

> +static int bf_trim_get(struct snd_kcontrol *kctl, struct snd_ctl_elem_va=
lue *ucontrol)
> +{
> +	struct snd_usb_babyface *chip =3D snd_kcontrol_chip(kctl);
> +	int mic =3D kctl->private_value;
> +
> +	ucontrol->value.integer.value[0] =3D chip->trim[mic];
> +	return 0;
> +}

[Severity: Medium]
Can bf_trim_get() (and bf_phase_get(), bf_split_get(), bf_phantom_get(),
bf_reflevel_get(), and bf_gain_get()) race with concurrent writers because
none of the get callbacks acquire chip->mutex?

While ALSA core holds a write lock on card->controls_rwsem around
snd_ctl_elem_write(), OSS mixer emulation (snd_mixer_oss_put_volume1_vol()
and snd_mixer_oss_put_volume1_sw()) invokes kctl->put() under only a
shared read lock, and commit "ALSA: usb: babyfacepro: add the front-panel
poll and controls" later in the series mutates chip->preamp and
chip->gain[] from babyface_panel_work() without card->controls_rwsem:

CPU0 (panel work / OSS put)       CPU1 (snd_ctl_elem_read)
lock(&chip->mutex)
  chip->trim[mic] =3D db
  chip->trim[sib] =3D db
  bf_trim_apply()  /* USB I/O */
                                  bf_trim_get()
                                    reads chip->trim[mic]  <-- data race
  /* USB I/O fails; rolls back */
  chip->trim[mic] =3D old
  chip->trim[sib] =3D old
unlock(&chip->mutex)

In addition to KCSAN data races, a concurrent reader can observe
speculative uncommitted values that are rolled back on USB failure, or a
torn pair in chip->trim[] or chip->ref_level[].  Acquiring
guard(mutex)(&chip->mutex) in the get callbacks matches the existing
controls_rwsem -> chip->mutex lock order and closes the race.

[ ... ]

> +		chip->trim[mic] =3D db;
> +		chip->trim[sib] =3D db;
> +		ret =3D bf_trim_apply(chip, mic);

[Severity: Low]
Why do the four separate mono Trim Volume controls (AN1..AN4) overwrite
the adjacent channel's trim in bf_trim_put()?

bf_mono_cell() applies chip->trim[src] per channel with no hardware
coupling between channels, so exposing four mono controls where writing
AN1 silently overwrites AN2 (and AN3 overwrites AN4) prevents independent
per-channel trim on unlinked mono inputs.  Either each mono channel should
be independent like Phase Switch and Capture Volume, or pair-wide trim
should be exposed as two pair controls (AN1/2 and AN3/4).

[ ... ]

> +int bf_gain_max_db(int mic)
> +{
> +	return mic < 2 ? BF_GAIN_MAX_DB : 9;
> +}
> +
> +u8 bf_gain_raw(int mic, int db)
> +{
> +	int coarse, fine;
> +
> +	if (mic >=3D 2)
> +		return db * 2;

[Severity: Medium]
Does capping bf_gain_max_db() at 9 and doubling the wire value in
bf_gain_raw() permanently drop the 0.5 dB gain steps on AN3 and AN4?

The instrument inputs accept 0..18 in 0.5 dB steps (matching
SND_BBFPRO_GAIN_VAL_LINE_MAX in sound/usb/mixer_quirks.c), so sharing the
1 dB scale with AN1/AN2 makes all odd 0.5 dB hardware steps unreachable
and freezes a lossy range into the ALSA UAPI.  Giving AN3/AN4 a 0..18
range with a 0.5 dB TLV scale would expose the full hardware resolution.

[ ... ]

> +	for (i =3D 0; i < 2; i++) {
> +		u16 bit =3D i =3D=3D 0 ? BF_PREAMP_48V_MIC1 : BF_PREAMP_48V_MIC2;
> +
> +		kctl =3D snd_ctl_new1(&(struct snd_kcontrol_new){
> +			.iface =3D SNDRV_CTL_ELEM_IFACE_MIXER,
> +			.name =3D "Phantom Power Mic 1",
> +			.index =3D i,

[ ... ]

> +	for (i =3D 0; i < 2; i++) {
> +		u16 bit =3D i =3D=3D 0 ? BF_PREAMP_PAD_MIC1 : BF_PREAMP_PAD_MIC2;
> +
> +		kctl =3D snd_ctl_new1(&(struct snd_kcontrol_new){
> +			.iface =3D SNDRV_CTL_ELEM_IFACE_MIXER,
> +			.name =3D "Pad Mic 1",
> +			.index =3D i,

[ ... ]

> +	for (i =3D 0; i < 4; i++) {
> +		kctl =3D snd_ctl_new1(&(struct snd_kcontrol_new){
> +			.iface =3D SNDRV_CTL_ELEM_IFACE_MIXER,
> +			.name =3D "Mic 1 Capture Volume",
> +			.index =3D i,

[Severity: Medium]
Should the preamp controls in babyface_create_preamp() avoid hardcoding
"Mic 1" for other channels and include the standard ALSA "Switch" suffix?

Here Mic 2 is named "Phantom Power Mic 1" and "Pad Mic 1" (with index 1),
and Mic 2 as well as the Hi-Z/Line instrument inputs AN3 and AN4 are all
named "Mic 1 Capture Volume".  Omitting the "Switch" suffix on the phantom
power and pad booleans also prevents alsa-lib simple mixer tools such as
alsamixer from classifying them as switches, and would freeze non-standard
names into permanent UAPI.

> diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/=
babyfacepro.c
> index 44d44ec3d7dfa..d1c11517e1fa0 100644
> --- a/sound/usb/babyfacepro/babyfacepro.c
> +++ b/sound/usb/babyfacepro/babyfacepro.c

[ ... ]

> +	err =3D bf_vendor_read(chip, BF_REQ_PREAMP, BF_REG_PREAMP_READ, st);
> +	preamp_read =3D err >=3D 0;
> +	if (!preamp_read) {
> +		dev_dbg(&intf->dev, "preamp readback failed: %d\n", err);
> +	} else {

[ ... ]

>  	err =3D bf_cold_init(chip);
>  	if (err < 0) {
>  		dev_err(&intf->dev, "cold init failed: %d\n", err);
>  		goto error;
>  	}
> +	if (preamp_read) {
> +		err =3D bf_preamp_state_write(chip);
> +		if (err < 0) {
> +			dev_err(&intf->dev, "preamp restore failed: %d\n", err);
> +			goto error;
> +		}
> +	}

[Severity: Medium]
Does gating bf_preamp_state_write() on preamp_read leave hardware and
software state out of sync when the initial preamp readback fails?

babyface_probe() initializes chip->preamp to BF_PREAMP_BASE (+4dBu for IN3
and IN4) and chip->ref_level[] to BF_REF_LEVEL_4DBU, then bf_cold_init()
clears the hardware preamp register to 0x0000 (-10dBV) without restoring
BF_REG_PREAMP.  If bf_vendor_read() failed, skipping
bf_preamp_state_write() leaves hardware at -10dBV while ALSA reports +4dBu
and bf_reflevel_put() ignores later attempts to write +4dBu as a no-op.
Calling bf_preamp_state_write() unconditionally after bf_cold_init() keeps
hardware and cache aligned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209172901.6199=
4-1-ismail@ismailbahloul.com?part=3D3
