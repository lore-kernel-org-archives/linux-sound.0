Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042647;
	b=RUkNeaSJsngsn2ic/mEbzNn7P1r1euqYRrdZyvKjQmIyZfOaMkSai0TLHFN/tiOXZQ+g
	 sVtoyVllokGKHeaoTiQmenSVQinnll1M5pX+Fye47AcgWREM61HtQ/qaQpCb+Eqy8GKXW
	 9qS6EgRK/QoXBfU/16rGzHskzysKGewYSIFeXY6/FnNGbXHfMQwajpFXSRhVXY4CBlNxk
	 muriOtuxvLPvC+VW7t30gGDyrh1WWFb0AUy/tuhq3jTN/EZrRr73ZCaGzLCC7IbA4SC8p
	 vLwe2z9lukU1aqJ0JKH2npmdPEjkDJExg+s8jFvbFnGM7GnovHL28JYKO1MPYRNg6Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042647;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3lqHJxnp60umpfyVk6v0KcPH18y5AkK2sDumduq897w=;
	b=XiQNHeoxg/MD6CziYQJeqYG9obmYbGyUp6wFi/tjLSjzPxRIYSyKVTxxu/o1UhfLQ+yw
	 AfEnQgaXNeY3rOs2h9i+GWzo2f3cFRLLjIQKV/zhSRH86VN+Qc2orsjQ2PXJqybzLFcZN
	 tBmmVl/XVcaMvufv1go9/j+BQy3AxUQso8PDc9HDvD3iNqq5WGhw4LzBPzAvieV/CB3R3
	 0W8wV/shyrmBW8B1dxBZGEiGTfIGDGQHEG/P8dS2Ypu2Ks6VCI6JDHtmZNXohd3nEdHgH
	 kCGm7c99fbwdiDvVPn/PISFU/K1O5aIOwsgJJlfaoHVEW/NOnNJpug+gr3Z/f25ylmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIXdO3qO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516BD606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 16:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIXdO3qO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E52E11F000D9;
	Wed, 23 Dec 2026 16:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042647;
	bh=3lqHJxnp60umpfyVk6v0KcPH18y5AkK2sDumduq897w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nIXdO3qOqWGTefXQOTLpDycE9PLNBF79fYlMnV1LSi9NTnH5niE/ThtrzNKVeMPPt
	 p0+A20R9TfVZbA3STwLLQSjBiNrKEkvX7yCTcp4sT1buRINoV64ZpVrxzMJUkdmFe6
	 qSlpgvGnwSta3t+KZzdP+U6C6brnyq18KtvyurupImM1fEHv7GipMZQiAD9h5MXSwv
	 ivHk/IwL2Pupn9uYe7cjjmBH8dTr3Vq0GSYQphMnBUgOfKZ0A0sMn5wvuhNJlNqTVa
	 Xv6ga2GYgGHOk/bTbwYm/oC39rn/fNJ+8l8TV13VIBAPTVNkXflzJExqaGldEpNKGh
	 WpgXKN1cMcTXQ==
Message-ID: <sashiko-outbox-286367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Enable the subwoofers on Lenovo Yoga
 C930
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marco Lents" <lentsmarco@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261223160304.13588-1-lentsmarco@gmail.com>
References: <20261223160304.13588-1-lentsmarco@gmail.com>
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
Date: Wed, 23 Dec 2026 16:17:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ALSA: hda/realtek: Yoga C930 quirk bypasses Lenovo XPAD ACPI
  vendor fixup
- [Medium] ALSA: hda/realtek: Yoga C930 MAX98373 amps stay enabled on
  idle and suspend
- [Low] ALSA: hda/realtek: broken COEF poll and error handling in Yoga
  C930 amp write
- [Low] ALSA: hda/realtek: live SW_RESET on enabled Yoga C930 MAX98373
  amps on resume
- [Low] ALSA: hda/realtek: full amp reset and I2C init runs on every
  runtime resume
--

commit b6597cd89f422286f3add7ed8a19d8ed38f9987c
Author: Marco Lents <lentsmarco@gmail.com>

ALSA: hda/realtek: Enable the subwoofers on Lenovo Yoga C930

This commit adds an ALC298 fixup for the Lenovo Yoga C930 (codec SSID
17aa:3812) to configure pin 0x17 as a built-in speaker, route the
subwoofers to DAC 0x02, and initialize the two MAX98373 smart amplifiers
behind the codec's I2C master.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 4c0da98cfe426..7a4e839845089 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -2289,6 +2289,120 @@ static void alc298_lg_gram_style_init_amps(struct=
 hda_codec *codec)

[ ... ]

> +static void alc298_yoga_c930_write_amp(struct hda_codec *codec,
> +				       unsigned short reg, unsigned short val)
> +{
> +	int i;
> +
> +	alc_write_coef_idx(codec, 0x23, reg);
> +	alc_write_coef_idx(codec, 0x24, 0);
> +	alc_write_coef_idx(codec, 0x25, val);
> +	alc_write_coef_idx(codec, 0x26, 0xb011);
> +
> +	/* reads back 0xf011 while the transfer is running */
> +	for (i =3D 0; i < 20; i++) {
> +		if (alc_read_coef_idx(codec, 0x26) !=3D 0xf011)
> +			return;
> +		usleep_range(100, 200);
> +	}
> +	codec_dbg(codec, "yoga_c930: amp write 0x%04x timed out\n", reg);
> +}

[Severity: Low]
Can alc_read_coef_idx() returning -1 on a codec read error be mistaken for
a completed I2C transfer here?

__alc_read_coefex_idx() returns -1 when snd_hda_codec_read() fails, which
satisfies !=3D 0xf011 and returns silently without logging an error.  On the
last iteration, the loop also sleeps before timing out without re-reading
COEF 0x26.

In addition, because alc298_yoga_c930_write_amp() returns void,
alc298_yoga_c930_init_amps() ignores reset or configuration failures and
still proceeds to enable the speaker amp (0x2043) and chip (0x20ff).

[ ... ]

> +		{ 0x2047, 0x03 }, /* I/V sense on */
> +		{ 0x2052, 0x10 }, /* supply voltage measurement: filter */
> +		{ 0x2056, 0x01 }, /* supply voltage measurement: on */
> +		{ 0x20d1, 0x0a }, /* dynamic headroom tracking: config */
> +		{ 0x20d3, 0x0b }, /* dynamic headroom tracking: release */
> +		{ 0x20d4, 0x01 }, /* dynamic headroom tracking: on */
> +		{ 0x2043, 0x01 }, /* speaker amp on */
> +		{ 0x20ff, 0x01 }, /* chip on */
> +	};

[Severity: Medium]
Do both MAX98373 amplifiers stay powered on permanently when idle or
suspended?

alc298_yoga_c930_init_amps() enables the I/V sense and PVDD ADCs, speaker
amp (0x2043), and global enable (0x20ff), while
alc298_fixup_lenovo_yoga_c930() registers neither
spec->gen.pcm_playback_hook nor spec->power_hook/spec->shutup.

On ALC298, alc_suspend() only shuts up codec pins, so the amps stay active
during idle, headphone playback, and runtime D3 or s2idle suspend, causing a
power regression.  Gating 0x20ff via spec->gen.pcm_playback_hook, as
alc298_lg_gram_style_init_amps() does, would keep them in shutdown when idl=
e.

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(amps); i++) {
> +		alc_write_coef_idx(codec, 0x22, amps[i].addr);
> +		alc298_yoga_c930_write_amp(codec, 0x2000, 0x01); /* reset */
> +	}
> +	usleep_range(10000, 11000);

[Severity: Low]
Is it safe to issue a software reset (0x2000 =3D 0x01) while both MAX98373
amplifiers are still enabled?

Because the amps are never disabled on suspend, every runtime PM or s2idle
resume resets them live while 0x2043 and 0x20ff are set, risking pops or
output stage stress.  For comparison, max98373_dac_event() clears
MAX98373_R20FF_GLOBAL_SHDN with a 30-31 ms ramp-down first.

[ ... ]

> +	case HDA_FIXUP_ACT_INIT:
> +		/* the codec feeds the amps only if 0x17 is a built-in speaker
> +		 * in its own config register, not just in the driver's
> +		 */
> +		snd_hda_codec_write(codec, 0x17, 0,
> +				    AC_VERB_SET_CONFIG_DEFAULT_BYTES_3, 0x90);
> +		alc298_yoga_c930_init_amps(codec);
> +		break;

[Severity: Low]
Does alc298_yoga_c930_init_amps() need to run on every runtime PM resume?

Every runtime wakeup goes through hda_codec_runtime_resume() ->
alc269_resume() -> alc_init() -> HDA_FIXUP_ACT_INIT, unconditionally running
the 10-11 ms reset sleep and 42 polled I2C writes even for mixer queries or
headphone playback.

This adds roughly 15-30 ms of synchronous blocking latency per runtime resu=
me
(and up to 94-179 ms if an amp times out).  Gating the external amp init on
first boot and S3/S4 resume, as alc225_init() does, would avoid the delay on
runtime wakeups.

[ ... ]

> @@ -7077,6 +7192,10 @@ static const struct hda_fixup alc269_fixups[] =3D {
>  		.chained =3D true,
>  		.chain_id =3D ALC269_FIXUP_HEADSET_MODE,
>  	},
> +	[ALC298_FIXUP_LENOVO_YOGA_C930] =3D {
> +		.type =3D HDA_FIXUP_FUNC,
> +		.v.func =3D alc298_fixup_lenovo_yoga_c930,
> +	},

[Severity: Medium]
Should ALC298_FIXUP_LENOVO_YOGA_C930 chain ALC269_FIXUP_LENOVO_XPAD_ACPI?

Adding 17aa:3812 to alc269_fixup_tbl sets codec->fixup_id before
alc269_probe() consults alc269_fixup_vendor_tbl, so the Lenovo vendor
fallback (ALC269_FIXUP_LENOVO_XPAD_ACPI) is now skipped.

Without chaining it, the Yoga C930 loses IdeaPad/Yoga ACPI mute and mic-mute
LED registration via hda_fixup_ideapad_acpi(), no-shutup click suppression,
and ALC269_FIXUP_SKU_IGNORE.  Setting .chained =3D true and
.chain_id =3D ALC269_FIXUP_LENOVO_XPAD_ACPI would preserve those fixups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223160304.1358=
8-1-lentsmarco@gmail.com?part=3D1
