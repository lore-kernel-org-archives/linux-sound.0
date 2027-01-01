Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763131;
	b=e8TN/Imi/0Ij4toJdGzxdsT4MRpGmm2GjdulIRbWY9JKIrNxkXIP4oqM8LqwyQqaCZfx
	 QW1sGI+sGdYbbd2F980yRsmRE/VXxwuXyEU51lt7ecAiMrJCU2gS/MptMTf6LSOpuMZb/
	 /edgOcKjtVOP6w0KiMTA6Y9lAZbpVFrmJ73lM7NdLcypOvSVb+dryZMa48k0mYRAQyHhN
	 XyIP6YXttv52E1AA9ysIfPAQ0UmYzDscVNGdE0IAgxpku6ugiEY3KLMMII93KkbhskdM/
	 SRYeQ5MbrJOZmu0UlHn0FlaxJW+OijqZ4sGfl+bGAOjgnsuDPY/XZdVx21U+alY7MHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jRkE7kXN25a5C8AR1t5WtCfNiITenA7fyhIKFckOj1g=;
	b=uZ1kT1ywWr8oNVR+qNvPmmf0rsbIHE/MDPQgpk/zn76b0UddNW/qZRL7ezo1vyiEesd6
	 C33EiDWzUFtxeyRuW6qiKXsCCpFrGdvvFMSw5f0YOx0Kf/BH5Se1B0WoaMjpRXlhoqR0W
	 fS8FHTE3UAoNqaYNUPCTwlox84cJih0wsrpdDMz9Zlsp+gUtKvJ85JV7uYS/FJsjLMYxz
	 UAFjUT1FjlX82gSBiKhz8EqdbRQxWu2fGib2y66uJ9L3ozVeQdJK5NbqtGpmUMYJKHlym
	 uZm9vlRVoKuhSv9lEjAtuFIXXe+5q61g224JpVGZUs57WZNgocbh/nFaXkIMglrAb2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR2GbGz9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB5A606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 00:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR2GbGz9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9641B1F000CA;
	Fri,  1 Jan 2027 00:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763130;
	bh=jRkE7kXN25a5C8AR1t5WtCfNiITenA7fyhIKFckOj1g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WR2GbGz96OVVwpVZnXzOPMTZtyvSvpRKWdymonlLYoyrNfxnq3hrUDQSQBHnio/XM
	 sBrGG1sj3aRZSk2JKPLRU6NgU7wxoWipCTkgcDU/wQGA4y1LTKx5FXtdwhvnCshD7n
	 RAjTmAOTXVlDsZSgxLa1w/L1q82zlE3hQew2QkhPliixhXmckk1gWsz+P1S9QiAsin
	 4QrFHVLwFmed1QI/uI0tmPPjQNlgUsGJmbGERvMoyVlS/2tfc2s2887WaTgweKTGEv
	 SwhR7IidaorR2OZEHKT2oPevP6uKq1qToY+AJ7cEAOooeDgx56FxofxaU8XaM98MQx
	 /gxCaDW3LxrTg==
Message-ID: <sashiko-outbox-294376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] ASoC: codecs: aw88166: make volume control
 usable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261231-aw88166-cleanup-v2-6-b968f5d8a411@gmail.com>
References: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
 <20261231-aw88166-cleanup-v2-6-b968f5d8a411@gmail.com>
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
Date: Fri, 01 Jan 2027 00:25:30 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ASoC: aw88166: profile switch resets ctl_volume to 0 (0 dB max
  volume)
- [High] ASoC: aw88166: broken volume_tlv dB scale and no-op
  DB_TO_REG_VAL()
- [Medium] ASoC: aw88166: odd MUTE_VOL breaks 0 dB reachability and
  default volume
- [Medium] ASoC: aw88166: leak aw88166->aw_cfg on component remove and
  re-probe
- [Medium] ASoC: aw88166: wrong unit for default ctl_volume in
  aw88166_init()
--

commit 8d5f42e98e4736885bdea3f75035cebe036b5070
Author: Aaron Kling <webgeek1234@gmail.com>

ASoC: codecs: aw88166: make volume control usable

This commit inverts the aw88166 playback volume control, adds TLV dB
metadata, renames the control to Digital Playback Volume, and simplifies
aw_dev_set_volume() to use regmap_update_bits() without adding the
profile's initial volume.

> diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
> index 520ad4194b43e..13f2bdbf79ee7 100644
> --- a/sound/soc/codecs/aw88166.c
> +++ b/sound/soc/codecs/aw88166.c

[ ... ]

> @@ -648,26 +649,12 @@ static int aw_dev_dsp_check(struct aw_device *aw_de=
v)
>  	return ret;
>  }
> =20
> -static int aw_dev_set_volume(struct aw_device *aw_dev, unsigned int valu=
e)
> +static void aw_dev_set_volume(struct aw_device *aw_dev, unsigned int val=
ue)
>  {
> -	struct aw_volume_desc *vol_desc =3D &aw_dev->volume_desc;
> -	unsigned int reg_value;
> -	u16 real_value;
> -	int ret;
> -
> -	real_value =3D min((value + vol_desc->init_volume), (unsigned int)AW881=
66_MUTE_VOL);
> -
> -	ret =3D regmap_read(aw_dev->regmap, AW88166_SYSCTRL2_REG, &reg_value);
> -	if (ret)
> -		return ret;
> -
> -	dev_dbg(aw_dev->dev, "value 0x%x , reg:0x%x", value, real_value);
> +	unsigned int volume =3D min(value, (unsigned int)AW88166_MUTE_VOL);
> =20
> -	real_value =3D (real_value << AW88166_VOL_START_BIT) | (reg_value & AW8=
8166_VOL_MASK);
> -
> -	ret =3D regmap_write(aw_dev->regmap, AW88166_SYSCTRL2_REG, real_value);
> -
> -	return ret;
> +	regmap_update_bits(aw_dev->regmap, AW88166_SYSCTRL2_REG,
> +		~AW88166_VOL_MASK, DB_TO_REG_VAL(volume));
>  }

[Severity: High]
Does switching profiles still reset vol_desc->ctl_volume to 0, now blasting
full 0 dB output?

The commit message says not to reset the volume while switching profiles,
but aw_dev_update_reg_container() was not updated:

sound/soc/codecs/aw88166.c:aw_dev_update_reg_container() {
	...
	if (aw_dev->prof_cur !=3D aw_dev->prof_index)
		vol_desc->ctl_volume =3D 0;
	else
		aw_dev_set_volume(aw_dev, vol_desc->ctl_volume);
	...
}

Previously, aw_dev_set_volume() added vol_desc->init_volume, so 0 restored
the profile default.  With init_volume removed, switching profiles via
aw88166_profile_set() resets ctl_volume to 0 and the subsequent unmute in
aw88166_dev_mute() writes 0 dB attenuation directly to the amplifier.

aw_dev_update_reg_container() also still parses AW88166_SYSCTRL2_REG into
vol_desc.init_volume even though nothing reads it anymore.

[ ... ]

> @@ -1553,7 +1540,8 @@ static int aw88166_volume_get(struct snd_kcontrol *=
kcontrol,
>  	struct aw88166 *aw88166 =3D snd_soc_component_get_drvdata(codec);
>  	struct aw_volume_desc *vol_desc =3D &aw88166->aw_pa->volume_desc;
> =20
> -	ucontrol->value.integer.value[0] =3D vol_desc->ctl_volume;
> +	ucontrol->value.integer.value[0] =3D
> +		(AW88166_MUTE_VOL - vol_desc->ctl_volume) / 2;
> =20
>  	return 0;
>  }
> @@ -1566,12 +1554,13 @@ static int aw88166_volume_set(struct snd_kcontrol=
 *kcontrol,
>  	struct aw_volume_desc *vol_desc =3D &aw88166->aw_pa->volume_desc;
>  	struct soc_mixer_control *mc =3D
>  		(struct soc_mixer_control *)kcontrol->private_value;
> -	int value;
> +	int value =3D ucontrol->value.integer.value[0];
> =20
> -	value =3D ucontrol->value.integer.value[0];
>  	if (value < mc->min || value > mc->max)
>  		return -EINVAL;
> =20
> +	value =3D AW88166_MUTE_VOL - (value * 2);
> +
>  	if (vol_desc->ctl_volume !=3D value) {
>  		vol_desc->ctl_volume =3D value;
>  		aw_dev_set_volume(aw88166->aw_pa, vol_desc->ctl_volume);

[Severity: Medium]
Can userspace ever reach 0 dB (ctl_volume =3D=3D 0) when AW88166_MUTE_VOL is
odd?

AW88166_MUTE_VOL is 1023, so AW88166_CTL_MAX_VOL (AW88166_MUTE_VOL / 2)
truncates to 511.  At mc->max =3D=3D 511, aw88166_volume_set() computes
1023 - (511 * 2) =3D 1 instead of 0, so ctl_volume =3D=3D 0 is unreachable.

If ctl_volume is 0, aw88166_volume_get() returns (1023 - 0) / 2 =3D 511, and
writing 511 back mutates ctl_volume to 1 and reports a spurious change.

[ ... ]

> @@ -1695,10 +1684,18 @@ static int aw88166_request_firmware_file(struct a=
w88166 *aw88166)
>  	return ret;
>  }

[Severity: Medium]
Is aw88166->aw_cfg leaked on component removal or re-probe?

aw88166_request_firmware_file() allocates aw88166->aw_cfg with non-devm
kzalloc_flex(), and aw88166_codec_probe() only frees it on error.  Commit
"ASoC: codecs: aw88166: remove async start" in this series removed
aw88166_codec_remove() without keeping kfree(aw88166->aw_cfg).

> +/*
> + * The field contains 4 bits in units of 6dB + 6 bits in units of 0.125dB
> + * which is too precise for TLV (!) so we have to multiply the scale by =
2.
> + *
> + * The range is clamped at -90dB to prevent overflowing the 4-bit part.
> + */
> +static const DECLARE_TLV_DB_SCALE(volume_tlv, -9000, 25, 0);
> +
>  static const struct snd_kcontrol_new aw88166_controls[] =3D {
> -	SOC_SINGLE_EXT("PCM Playback Volume", AW88166_SYSCTRL2_REG,
> -		6, AW88166_MUTE_VOL, 0, aw88166_volume_get,
> -		aw88166_volume_set),
> +	SOC_SINGLE_EXT_TLV("Digital Playback Volume", AW88166_SYSCTRL2_REG,
> +		6, AW88166_CTL_MAX_VOL, 1,
> +		aw88166_volume_get, aw88166_volume_set, volume_tlv),

[Severity: High]
Does volume_tlv advertise a bogus -90.00 dB to +37.75 dB range, and is
DB_TO_REG_VAL() a no-op?

AW88166_MUTE_VOL is still 1023, so AW88166_CTL_MAX_VOL is 511 rather than
360 (720 / 2).  With volume_tlv (-9000, 25, 0), ALSA reports +37.75 dB at
max and 0 dB at control value 360 (raw attenuation 303), throwing off
userspace mixers such as PipeWire and ALSA UCM.

In aw88166.h, AW88166_VOLUME_STEP_DB is 64 and AW88166_VOL_6DB_START is 6,
so DB_TO_REG_VAL(v) reduces to ((v / 64) << 6) + (v % 64) =3D=3D v, and the=
 new
REG_VAL_TO_DB() macro is also an unused no-op.

If the hardware uses the split 6 dB + 0.125 dB encoding described in the
comment, AW88166_MUTE_VOL should be 720 and AW88166_VOLUME_STEP_DB 48.  If
it uses linear 10-bit attenuation, the TLV scale, divide-by-2 math, and
comment need to match that instead.

[ ... ]

> @@ -1824,7 +1821,7 @@ static int aw88166_init(struct aw88166 *aw88166, st=
ruct i2c_client *i2c, struct
>  	aw_dev->channel =3D AW88166_DEV_DEFAULT_CH;
>  	aw_dev->fw_status =3D AW88166_DEV_FW_FAILED;
> =20
> -	aw_dev->volume_desc.ctl_volume =3D AW88166_VOL_DEFAULT_VALUE;
> +	aw_dev->volume_desc.ctl_volume =3D AW88166_CTL_DEFAULT_VOL;
> =20
>  	aw88166_parse_channel_dt(aw88166);

[Severity: Medium]
Does this assign a userspace-scale constant to raw attenuation ctl_volume?

AW88166_CTL_DEFAULT_VOL is AW88166_CTL_MAX_VOL / 2 (255, one quarter of
AW88166_MUTE_VOL), while vol_desc.ctl_volume stores raw 0..AW88166_MUTE_VOL
attenuation.  aw88166_volume_get() therefore reports (1023 - 255) / 2 =3D 3=
84
out of 511 (75% of full scale) on probe instead of 50%.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-aw88166-cl=
eanup-v2-0-b968f5d8a411@gmail.com?part=3D6
