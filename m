Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838276;
	b=L1H44EQCsnTp3bEHOBWEbf0GiNO5vzwr+QtSehMTKrXXQHJ6pgBMG+y5qb44E45wRye8
	 15Yh95RDfqepYqLzRr5f934A1vTFnsEY3zekF4I9x5NsKXggxHBGcE1fNdiaAZ0+o0YQ5
	 CHZ01VdWlQHgQtAQPOpoMn+3Jdpn+OewNJ8RjdBzGjV/AK0w+Pw2Xz23vZk4BgNU2CE59
	 9PPa2LyMGPGTkoEkZ9lDFTDKR1TssZUYV9frT3rxFYcduaJWI6XejxnwxR822LFP+DPjp
	 gkhoNlT3mbYF0QUMCSepnGtnIlKLUyQwInvOr6wzfKtIhGsVzPh158ieE54MrQzG8yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1NkrWWL+cMEtS1dknUJPTfjerNVx/rWR2cKj90jfXEY=;
	b=niTfWuth/9wc/ttihtuQ0gW2Cnj2wSYsrSb/xi3b459isGnAa9fnFtPcr6WnbD7HspRF
	 LNZCgUx1Rn3DVkKjZ1kjhZmcbsZQmDkRpjyJu96phJKC0uKJKr78YAt82O/ve8ufkG/Oi
	 qYQowkb4Pvklh76j9luRZGrcTqRcCi/wS0fN7oNRlruXEaBS/+B4RPq2N5DmKHoiPAHps
	 jPBFNVZ9udEisTrikdzoLdllKWhY1PHWex8Q6GdQQ7dsAAaHxSbq1qeC/lTRcuK1k1rck
	 vQq60rtSFS35hqexTp8uRZTsrnuhzFKV5wkHDNmeLHvk+6ozea/EHmQXvaM9cNSsV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJ9EuUpt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE023606A31D;
	Wed,  9 Dec 2026 17:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJ9EuUpt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FC6C1F00A10;
	Wed,  9 Dec 2026 17:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838276;
	bh=1NkrWWL+cMEtS1dknUJPTfjerNVx/rWR2cKj90jfXEY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KJ9EuUptHyaVKNTsExGpDMWIELjzNhOZXM1AprkcefJCiP+n7HVF0pKinFLZkhEp2
	 lsbsY8nGVN33H8TxA4N3caJIALcRnyYSya9shfUw37sn0lKEvYw0u94KKidM7mSKZw
	 qljKYSnCf7Ht6nEZumWq/dL3O6ELJEic9i40WLtYhb1zBFphrKZ+h4ovmL00pkRCrJ
	 4I0I6/sXiZrFh2Ye8oyoBKT5ULc5dXlKqzBVx13XAhOThpWerCi9Kz2mC3Y+Wj78sC
	 WeR2SsFk+Nl5eYVI8Z5ISFzo4vpcshBlpcOaoAihcj4nK8b5XeAt6vnbWOxQHP8zcg
	 /lxQ8+Atzeh2w==
Message-ID: <sashiko-outbox-259312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/8] ALSA: usb: babyfacepro: add output masters and
 crosspoint routing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209172901.61994-3-ismail@ismailbahloul.com>
References: <20261209172901.61994-1-ismail@ismailbahloul.com>
 <20261209172901.61994-3-ismail@ismailbahloul.com>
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
Date: Wed, 09 Dec 2026 17:44:35 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ALSA: usb: babyfacepro: colliding mixer names and missing
  crosspoint targets
- [Medium] ALSA: usb: babyfacepro: partial USB write error desyncs mixer
  cache
- [Medium] ALSA: babyfacepro: missing chip->mutex lock in mixer get
  callbacks
- [Low] ALSA: usb: babyfacepro: duplicated four-register output master
  writes
- [Low] ALSA: usb: babyfacepro: data race on chip->shutdown during
  disconnect
- [Low] ALSA: usb: babyfacepro: file-local helpers and table missing
  static
- [Low] ALSA: usb: babyfacepro: header comments falsely claim re-probe
  persistence
--

commit 2aaf1f031fcd6dd44bf273f3a145fb6f04524744
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: babyfacepro: add output masters and crosspoint routing

This commit adds ALSA mixer controls for the six output masters (volume
and mute) and the 6x14 crosspoint matrix, along with host-side state
caching and power-on defaults.

> diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyface=
pro/babyfacepro-ctl.c
> new file mode 100644
> index 0000000000000..2095db588d596
> --- /dev/null
> +++ b/sound/usb/babyfacepro/babyfacepro-ctl.c
> @@ -0,0 +1,626 @@

[ ... ]

> +const struct bf_source bf_sources[14] =3D {

[Severity: Low]
Can bf_sources, bf_master_16bit(), bf_master_reg8(), and bf_master_reg16()
be marked static and removed from babyfacepro.h?  None of them are
referenced outside babyfacepro-ctl.c.

[ ... ]

> +static int bf_master_get(struct snd_kcontrol *kctl,
> +			 struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_usb_babyface *chip =3D snd_kcontrol_chip(kctl);
> +	int out =3D bf_master_out[kctl->private_value];
> +
> +	ucontrol->value.integer.value[0] =3D chip->master[out][0];
> +	ucontrol->value.integer.value[1] =3D chip->master[out][1];
> +	return 0;
> +}

[Severity: Medium]
Can bf_master_get(), bf_mute_get(), and bf_xpoint_get() race with
concurrent writers to chip->master, chip->muted, and chip->xpoint?

ALSA's card->controls_rwsem does not universally serialize kctl->get()
against kctl->put().  For example, OSS mixer emulation in
snd_mixer_oss_put_volume1_vol() calls kctl->put() under a shared read
lock on card->controls_rwsem, and the control LED layer invokes
kctl->get() without holding it at all:

CPU0                                CPU1
snd_ctl_elem_read()                 snd_mixer_oss_put_volume1_vol()
  down_read(&card->controls_rwsem)    down_read(&card->controls_rwsem)
  bf_master_get()                     bf_master_put()
                                        mutex_lock(&chip->mutex)
    read chip->master[out][0]           chip->master[out][0] =3D l
                                        chip->master[out][1] =3D r
    read chip->master[out][1]  <-- data race / torn L/R read

This causes KCSAN data races and allows torn stereo reads where one
channel reflects the old value and the other the new value.  Taking
guard(mutex)(&chip->mutex) in the three get callbacks avoids the race.

> +static int bf_master_put(struct snd_kcontrol *kctl,
> +			 struct snd_ctl_elem_value *ucontrol)
> +{

[ ... ]

> +	guard(mutex)(&chip->mutex);
> +	if (chip->shutdown)
> +		return -ENODEV;

[Severity: Low]
Is there a data race on chip->shutdown between bf_master_put(),
bf_mute_put(), and bf_xpoint_put() and babyface_disconnect()?

In babyfacepro.c, babyface_disconnect() reads and sets chip->shutdown
before taking chip->mutex:

sound/usb/babyfacepro/babyfacepro.c:babyface_disconnect() {
	...
	if (chip->shutdown)
		return;

	chip->shutdown =3D true;
	...
	scoped_guard(mutex, &chip->mutex) {
	...
}

Because the mixer write callbacks read chip->shutdown under chip->mutex,
a concurrent disconnect triggers a KCSAN data race.  Moving the
chip->shutdown check and store inside the scoped_guard(mutex,
&chip->mutex) block in babyface_disconnect() would serialize them.

> +	if (l =3D=3D chip->master[out][0] && r =3D=3D chip->master[out][1])
> +		return 0;
> +
> +	wire_l =3D chip->muted[out] ? 0 : l;
> +	wire_r =3D chip->muted[out] ? 0 : r;
> +
> +	/* Both registers, as TotalMix writes them: the 8-bit is the analog
> +	 * level, the 16-bit the digital one.
> +	 */
> +	ret =3D bf_vendor_write(chip, BF_REQ_GAIN, bf_master_reg8(wire_l),
> +			      BF_REG_MASTER_8 + 2 * out);
> +	if (ret < 0)
> +		return ret;
> +	ret =3D bf_vendor_write(chip, BF_REQ_GAIN, bf_master_reg8(wire_r),
> +			      BF_REG_MASTER_8 + 2 * out + 1);
> +	if (ret < 0)
> +		return ret;

[Severity: Medium]
Can a transient USB error mid-update leave the hardware registers out of
sync with chip->master, chip->muted, and chip->xpoint?

In bf_master_put(), bf_mute_put(), and bf_xpoint_put(), if the second or
later bf_vendor_write() fails after earlier writes succeeded, the
write-only hardware is left half-updated while the cache retains the old
value.  A subsequent attempt from userspace to restore that old value
then hits the early equality check and returns 0 without sending any USB
writes.

In bf_master_put(), updating the volume while chip->muted[out] is true
also sends four redundant mute writes before updating chip->master, so a
transient error on those writes prevents updating the cached pre-mute
level.

[ ... ]

> +	if (muted) {
> +		ret =3D bf_vendor_write(chip, BF_REQ_GAIN, BF_MASTER_MUTE,
> +				      BF_REG_MASTER_8 + 2 * out);
> +		if (ret < 0)
> +			return ret;
> +		ret =3D bf_vendor_write(chip, BF_REQ_GAIN, BF_MASTER_MUTE,
> +				      BF_REG_MASTER_8 + 2 * out + 1);
> +		if (ret < 0)
> +			return ret;
> +		ret =3D bf_vendor_write(chip, BF_REQ_CROSSPOINT, 0x0000,
> +				      BF_REG_MASTER_16 + 2 * out);
> +		if (ret < 0)
> +			return ret;
> +		ret =3D bf_vendor_write(chip, BF_REQ_CROSSPOINT, 0x0000,
> +				      BF_REG_MASTER_16 + 2 * out + 1);
> +		if (ret < 0)
> +			return ret;
> +	} else {

[Severity: Low]
The four-register master write sequence (8-bit L/R and 16-bit L/R) is
open-coded five times across babyface_write_default_mixer(),
bf_apply_masters(), bf_master_put(), and both branches of bf_mute_put(),
even though bf_master_reg8(0) and bf_master_reg16(0) already yield the
mute values.  Could this be factored into a small helper like
bf_master_write(chip, out, l, r), matching bf_xpoint_write()?

[ ... ]

> +int babyface_create_xpoints(struct snd_usb_babyface *chip)
> +{
> +	struct snd_kcontrol *kctl;
> +	int out, src, err;
> +
> +	for (out =3D 0; out < 6; out++) {
> +		for (src =3D 0; src < 14; src++) {
> +			kctl =3D snd_ctl_new1(&(struct snd_kcontrol_new){
> +				.iface =3D SNDRV_CTL_ELEM_IFACE_MIXER,
> +				.name =3D "Playback Volume",
> +				.index =3D out * 14 + src,
> +				.access =3D SNDRV_CTL_ELEM_ACCESS_READWRITE |
> +					  SNDRV_CTL_ELEM_ACCESS_TLV_READ,
> +				.info =3D bf_xpoint_info,
> +				.get =3D bf_xpoint_get,
> +				.put =3D bf_xpoint_put,
> +				.tlv.p =3D bf_xpoint_tlv,
> +				.private_value =3D (out << 8) | src,
> +			}, chip);
> +			if (!kctl)
> +				return -ENOMEM;
> +			/* Name the control by its source: "AN1 Playback Volume",
> +			 * "PB1 Playback Volume"... with a unique index.
> +			 */
> +			strscpy(kctl->id.name, bf_sources[src].name,
> +				sizeof(kctl->id.name));
> +			strlcat(kctl->id.name, " Playback Volume",
> +				sizeof(kctl->id.name));
> +			err =3D snd_ctl_add(chip->card, kctl);
> +			if (err < 0)
> +				return err;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +int babyface_create_masters(struct snd_usb_babyface *chip)
> +{
> +	static const char * const out_names[6] =3D {
> +		"AN1/2", "PH3/4", "AS1/2", "ADAT3/4", "ADAT5/6", "ADAT7/8"
> +	};
> +	struct snd_kcontrol *kctl;
> +	int i, err;
> +
> +	for (i =3D 0; i < 6; i++) {
> +		kctl =3D snd_ctl_new1(&(struct snd_kcontrol_new){
> +			.iface =3D SNDRV_CTL_ELEM_IFACE_MIXER,
> +			.name =3D out_names[i],
> +			.index =3D i,

[Severity: Medium]
Do the control names and indices here create an ambiguous mixer ABI?

Four names (AS1/2, ADAT3/4, ADAT5/6, and ADAT7/8 Playback Volume) are
shared between two incompatible control types: the logarithmic 0.5 dB
output masters (paired with a Playback Switch) and the 16-bit linear
crosspoint sends.  snd_ctl_add() only avoids -EBUSY because AN1-4 shift
the first crosspoint indices for AS1/2..ADAT7/8 to 4..7 while the masters
sit at indices 2..5.

In addition, all 84 crosspoints omit the destination output from their
names, so tools like alsamixer, amixer, and WirePlumber cannot tell which
output a crosspoint feeds without inverting out * 14 + src.  The uniquely
named output masters (PH3/4 through ADAT7/8) also get non-zero indices
(1..5), breaking standard index-0 lookup by name.

For comparison, snd_bbfpro_controls_create() in sound/usb/mixer_quirks.c
for this hardware in class-compliant mode includes both source and
destination in crosspoint names and uses index 0.

> diff --git a/sound/usb/babyfacepro/babyfacepro.h b/sound/usb/babyfacepro/=
babyfacepro.h
> index 55a8a4dda49f9..2d80fbb00c042 100644
> --- a/sound/usb/babyfacepro/babyfacepro.h
> +++ b/sound/usb/babyfacepro/babyfacepro.h
> @@ -11,7 +11,10 @@
>   * standalone (snd-usb-caiaq-style interrupt streaming) instead of an
>   * snd-usb-audio quirk.
>   *
> - * babyfacepro.c holds the card lifecycle and the PCM stream.
> + * babyfacepro.c holds the card lifecycle, the PCM stream and the
> + * mixer-state persistence across re-probes;
> + * babyfacepro-ctl.c holds the ALSA control surface - the hardware
> + * mixer.

[ ... ]

> +/* Mixer-state persistence across interface re-probes. */
> +int babyface_restore_state(struct snd_usb_babyface *chip);

[Severity: Low]
Are these comments accurate about mixer-state persistence across
re-probes?

babyface_probe() allocates a fresh chip and writes the factory default
mixer via babyface_write_default_mixer(), relying on userspace alsactl to
restore settings after a re-probe (as the commit message also notes).
babyface_restore_state() is only for suspend/resume, not re-probes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209172901.6199=
4-1-ismail@ismailbahloul.com?part=3D2
