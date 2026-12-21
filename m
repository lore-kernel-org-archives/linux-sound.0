Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867771;
	b=RRrckrESS/NLvLU05tk0k+kzfY2E2WbPXr4XOQdl+VahuJopmzJf/9SbySEnEw9rWlSi
	 KCP+sBQr4WOErDJcCEQaczGaAkW3TQGWs3xCt5X7O2WMFjSlKAxWtqsHBLPOIgT4xs3Rh
	 aR2uEBCr87GRYNx2dmUbok/R7Tifz9SZ5O1lrIYbJpRKgKlkJPXLmgNN4o2x6e987QFts
	 X7fJ4lEhdpIDr2eXErDKM07KC0nUCXBAEpTI6GfXOoEUp8poylOD/kZTnbfBzaaezXUMm
	 EG9ZAXWOxHpBKg+Z9Zk28Xi7jX/2TZw9JLq6SDnt6Mh+d6x0WzvkEXz2atj2g+CxBPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2EOdMovisMjRWKXnfMlO9+g7AzFxxfeRk8BW58ih0FY=;
	b=otel4iyQYjXFvEk4L74GsGyFJebFeqUZy0UOFs5PgZb1tR1oXkPzk2rtYVaRS2ygrAaf
	 hJUBjS7RVnnrqQlVgluR9YMdgtkDqXprTjP6nAhrqE6AHLJDJvrh8EskFVLzZCvHdM4Cb
	 5bJbDi/52O7ZC4iN448l3Cgrj36K2Avno2vi+mv9ejWrLgcLMYuFpegwkrSb69b5oxPLK
	 vV7R/szNBe/yc+L+wIpDgHMH8WOM0c9Wx2Y/qOb5Sk1e/pzGvmofdp5NEgv4BC9yFz/Wo
	 PKlVcpT5100J/dMAkZjgseaYWDZFSW32N8VJYX0NOONbS+fwg3zYsrkV3K5syV+4nhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9XsvAZK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6D5606A31A;
	Mon, 21 Dec 2026 15:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9XsvAZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55BBB1F000DA;
	Mon, 21 Dec 2026 15:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867771;
	bh=2EOdMovisMjRWKXnfMlO9+g7AzFxxfeRk8BW58ih0FY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j9XsvAZKAHkooQPpQuuWhx5Pq7b+act1X6RjSCclRn0KIwnKxLLzwLu6t4cIt/SB3
	 kR3R92CCtH7L2oCuwgnKKiYDaCFmAiOYf/NQG097a3x5SdT+U3xXOeGK5xJA3vVWtx
	 bTx3ZzCMziZ52pMVlVCqQU3SEUUGfQaIzv098oFkgn4jsVsGJJTRAxBtj6jbr5y5rs
	 QwZ0yQ5caAIU11ofh7k5mm9ESucr+1palkoXCB2gBUDFjHWqW16FNlQ/CiSVw+2bb2
	 /g8LpDmX8jASwuS2G88nRs3Yil36HmlOzDHWJ7i8PydcqljFQsjNP4CIEpKJ2GgN/T
	 jxbXs0l4Q+CjQ==
Message-ID: <sashiko-outbox-281891@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/8] ALSA: usb: babyfacepro: add mic preamp,
 phantom/pad and input trim
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221153136.355620-4-ismail@ismailbahloul.com>
References: <20261221153136.355620-1-ismail@ismailbahloul.com>
 <20261221153136.355620-4-ismail@ismailbahloul.com>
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
Date: Mon, 21 Dec 2026 15:42:50 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ALSA: usb: babyfacepro: mislabeled Mic 1 names and missing
  Switch suffixes
- [Medium] ALSA: usb: babyfacepro: bf_mono_cell() skips phase invert on
  Right output
- [Medium] ALSA: usb: babyfacepro: missing wire rollback on preamp write
  failure
- [Medium] ALSA: usb: babyfacepro: AN3/AN4 gain controls drop 0.5 dB
  step resolution
- [Medium] sound/usb: babyface_probe() skips preamp write on readback
  failure
- [Low] ALSA: usb: babyfacepro: mono Trim controls overwrite sibling
  channel
- [Low] sound/usb: BF_REG_PREAMP comment contradicts ref-level control
--

commit 2199069f197746c06678badf2d973f72b9f0c7cc
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: babyfacepro: add mic preamp, phantom/pad and input trim

This commit adds the input mixer controls for the RME Babyface Pro,
including phantom power, pad, instrument reference level, preamp gain,
phase invert, and input trim, along with preamp state readback and
restore during probe and state recovery.

> diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyface=
pro/babyfacepro-ctl.c
> index f749d7bf6123d..4809c31ce87da 100644
> --- a/sound/usb/babyfacepro/babyfacepro-ctl.c
> +++ b/sound/usb/babyfacepro/babyfacepro-ctl.c
> @@ -382,6 +382,40 @@ static u16 bf_xpoint_top(int src)
>  	return src < BF_SRC_STEREO ? BF_FADER_TOP : BF_FADER_STEREO_TOP;
>  }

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
> @@ -406,10 +440,14 @@ int bf_xpoint_write(struct snd_usb_babyface *chip, =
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
Should bf_mono_cell() also invert the right output cell when phase invert
is enabled?

Because negation is gated on left and bf_xpoint_write() passes false for
base_r + s->idx_r, a mono input routed only to the right channel (l =3D=3D =
0,
r > 0) sends the exact same wire values regardless of chip->phase[src].
When routed to both channels (l > 0, r > 0), negating only the left
register puts Left and Right 180 degrees out of phase instead of inverting
input polarity, since bReq 0x12 addresses independent symmetric gain cells
for Left and Right (as seen in snd_bbfpro_controls_create() in
sound/usb/mixer_quirks.c).

[ ... ]

> +static int bf_trim_put(struct snd_kcontrol *kctl, struct snd_ctl_elem_va=
lue *ucontrol)
> +{

[ ... ]

> +		chip->trim[mic] =3D db;
> +		chip->trim[sib] =3D db;
> +		ret =3D bf_trim_apply(chip, mic);

[Severity: Low]
Should the AN1-AN4 Trim Volume controls be independent per channel rather
than overwriting the sibling channel?

Trim is computed purely in software per mono input in bf_mono_cell() with
no hardware pair coupling, yet babyface_create_trim() registers four
separate mono controls where changing AN1 silently overwrites AN2 (and AN3
overwrites AN4) across all six outputs.  Either each mono control should
trim only its own input, or pair-wide trim should be exposed as two pair
controls.

[ ... ]

> +static int bf_phantom_put(struct snd_kcontrol *kctl,
> +			  struct snd_ctl_elem_value *ucontrol)
> +{

[ ... ]

> +	chip->preamp =3D on ? (chip->preamp | bit) : (chip->preamp & ~bit);
> +	ret =3D bf_preamp_state_write(chip);
> +	if (ret < 0) {
> +		/* Do not leave the cache claiming a state the device
> +		 * never took.
> +		 */
> +		chip->preamp =3D old;
> +		return ret;
> +	}
> +	return on !=3D cur;
> +}

[ ... ]

> +static int bf_reflevel_put(struct snd_kcontrol *kctl,
> +			   struct snd_ctl_elem_value *ucontrol)
> +{

[ ... ]

> +	if ((int)item[0] =3D=3D chip->ref_level[0] &&
> +	    (int)item[1] =3D=3D chip->ref_level[1])
> +		return 0;
> +	old_preamp =3D chip->preamp;
> +	memcpy(old_ref_level, chip->ref_level, sizeof(old_ref_level));
> +	for (i =3D 0; i < 2; i++) {
> +		chip->preamp &=3D ~ref_bit[i];
> +		if (item[i] =3D=3D BF_REF_LEVEL_4DBU)
> +			chip->preamp |=3D ref_bit[i];
> +		chip->ref_level[i] =3D item[i];
> +	}
> +	ret =3D bf_preamp_state_write(chip);
> +	if (ret < 0) {
> +		chip->preamp =3D old_preamp;
> +		memcpy(chip->ref_level, old_ref_level, sizeof(old_ref_level));
> +		return ret;
> +	}
> +	return 1;
> +}

[Severity: Medium]
Can a failure in the second USB transfer of bf_preamp_state_write() leave
the hardware out of sync with chip->preamp and chip->ref_level?

bf_preamp_state_write() sends BF_REQ_PREAMP (0x17), which takes effect
immediately in hardware (as snd_bbfpro_ctl_update() in
sound/usb/mixer_quirks.c relies on), followed by BF_REQ_PREAMP_COMMIT
(0x21).  If 0x17 succeeds and 0x21 fails, both bf_phantom_put() and
bf_reflevel_put() restore only the in-memory cache without a best-effort
wire rollback: 48V phantom power can remain enabled while ALSA reports it
off, or IN3/IN4 can remain at -10dBV while chip->ref_level caches +4dBu
and short-circuits subsequent attempts to select +4dBu.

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
> +	coarse =3D min(db / 3, BF_GAIN_COARSE_MAX);
> +	fine =3D db - 3 * coarse;
> +	return (u8)((fine << BF_GAIN_FINE_SHIFT) | coarse);
> +}

[ ... ]

> +static const DECLARE_TLV_DB_SCALE(bf_gain_tlv, 0, 100, 0);

[Severity: Medium]
Does capping AN3/AN4 gain to 0..9 with a 1 dB TLV scale drop half of the
hardware's 0.5 dB step resolution?

The hardware accepts 0..18 in 0.5 dB increments for the instrument inputs
(matching SND_BBFPRO_GAIN_VAL_LINE_MAX in sound/usb/mixer_quirks.c), but
multiplying db by 2 in bf_gain_raw() makes all odd 0.5 dB steps
unreachable.  Changing this range later would break saved asound.state
values by a factor of two, so giving AN3/AN4 a 0..18 range with a 0.5 dB
TLV scale now avoids freezing a reduced UAPI.

[ ... ]

> +int babyface_create_preamp(struct snd_usb_babyface *chip)
> +{
> +	struct snd_kcontrol *kctl;
> +	int i, err;
> +
> +	/* The control name is the type and .index is the channel (0 =3D
> +	 * Mic 1/AN1, 1 =3D Mic 2/AN2), the convention the companion mixer
> +	 * and existing asound.state files use.
> +	 */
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
Should these control names avoid hardcoding "Mic 1" across every channel
index and include the standard "Switch" suffix on boolean controls?

Using "Phantom Power Mic 1", "Pad Mic 1", and "Mic 1 Capture Volume" for
all indices mislabels Mic 2 and the Hi-Z instrument inputs AN3/AN4 as Mic
1, contradicting the comment above and the per-channel naming used in
babyface_create_trim().  Omitting the "Switch" suffix required by
Documentation/sound/designs/control-names.rst also prevents alsa-lib
simple mixer tools such as alsamixer from classifying Phantom Power and
Pad as boolean switches, freezing non-standard UAPI names on initial
merge.

> diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/=
babyfacepro.c
> index 6ed2ead651c0c..f27860fae64e0 100644
> --- a/sound/usb/babyfacepro/babyfacepro.c
> +++ b/sound/usb/babyfacepro/babyfacepro.c

[ ... ]

> @@ -1533,6 +1548,7 @@ static int babyface_probe(struct usb_interface *int=
f,
>  	chip->rate =3D 48000;
>  	chip->alt =3D BF_ALT_1;
>  	chip->frame_bytes =3D 56;
> +	chip->preamp =3D BF_PREAMP_BASE;
>  	mutex_init(&chip->mutex);
>  	spin_lock_init(&chip->lock);
>  	atomic_set(&chip->urb_err, 0);
> @@ -1582,11 +1598,42 @@ static int babyface_probe(struct usb_interface *i=
ntf,
>  	}
>  	alt_set =3D true;
> =20
> +	/* Sync the preamp state from the 0x17 readback: byte 0 mirrors
> +	 * the 48V/PAD bits and the ref level, and the unit keeps them
> +	 * across power cycles.  Read it at wIndex 0, the index TotalMix
> +	 * polls (a read at the write index, 0x003F, returns 0), and
> +	 * before the cold init, whose 0x16 clears zero it; it is written
> +	 * back after.  Boost shares -10dBV's bits and only exists in the
> +	 * one-shot commit value, so it cannot be recovered here.
> +	 */
> +	err =3D bf_vendor_read(chip, BF_REQ_PREAMP, BF_REG_PREAMP_READ, st);
> +	preamp_read =3D err >=3D 0;
> +	if (!preamp_read) {
> +		dev_dbg(&intf->dev, "preamp readback failed: %d\n", err);
> +	} else {
> +		chip->preamp =3D st[0] & (BF_PREAMP_REF_MASK |
> +					BF_PREAMP_48V_MIC1 |
> +					BF_PREAMP_48V_MIC2 |
> +					BF_PREAMP_PAD_MIC1 |
> +					BF_PREAMP_PAD_MIC2);
> +		chip->ref_level[0] =3D chip->preamp & BF_PREAMP_REF_IN3 ?
> +			BF_REF_LEVEL_4DBU : BF_REF_LEVEL_MINUS10DBV;
> +		chip->ref_level[1] =3D chip->preamp & BF_PREAMP_REF_IN4 ?
> +			BF_REF_LEVEL_4DBU : BF_REF_LEVEL_MINUS10DBV;
> +	}
> +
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
Should bf_preamp_state_write() be called unconditionally after
bf_cold_init(), even when the initial preamp readback fails?

If bf_vendor_read() fails transiently during probe, bf_cold_init() still
clears the hardware preamp register to 0x0000 (-10dBV on IN3/IN4) without
touching BF_REG_PREAMP, while chip->preamp remains BF_PREAMP_BASE (0x000c,
+4dBu) and chip->ref_level[] remains BF_REF_LEVEL_4DBU.  Because
bf_reflevel_put() returns 0 early when the requested items match
chip->ref_level[], userspace requests (such as alsactl restore) to set
+4dBu are silently skipped until another control forces a preamp write.

> diff --git a/sound/usb/babyfacepro/babyfacepro.h b/sound/usb/babyfacepro/=
babyfacepro.h
> index 80d24b3be418f..3dd4c12a07d9d 100644
> --- a/sound/usb/babyfacepro/babyfacepro.h
> +++ b/sound/usb/babyfacepro/babyfacepro.h
> @@ -124,6 +124,52 @@
>   */
>  #define BF_SETTINGS_CLOCK_INTERNAL	0x0001
> =20
> +/* Preamp state byte (0x17, wIdx 0x003F - full state, verified).  This
> + * is the write index; the state reads back at BF_REG_PREAMP_READ (a read
> + * at 0x003F returns 0).
> + * NOTE 2026-08-26 (cap_reflevel3.pcap): the 0x0C "base" is NOT a
> + * constant - it is the Instr 3/4 REF-LEVEL bits (bits 2-3, +4dBu =3D
> + * 0x0C set; -10dBV/Boost =3D clear; Boost additionally commits 0x21
> + * wVal 0x0003).  Keeping it always set =3D forcing the default +4dBu,
> + * which is correct for the driver (no ref-level control).
> + */

[Severity: Low]
This comment states that keeping 0x0C always set is correct because the
driver has no ref-level control, which contradicts the Instrument Ref
Level control added immediately below in this same commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221153136.3556=
20-1-ismail@ismailbahloul.com?part=3D3
