Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499651;
	b=NA3tUZ3Hh5deNnDgTKdG6hd5Qmm+WQP5oV1asIRdAMgRf8bvmbQKQo5YSHdrV40ipTOb
	 hNCaY2F5tDm2U0hHO7HaE3QHcIse/M6Flhl0X66fRu/V1SU+wJYr2PNU4S/hym+Wxc7o+
	 xAg5PB06dAwUYCZajJIRGsmX8KfBAb71RenE6fPqysuUFVTM/LSiEK6UXlgjRqcyTZnGc
	 NIsJm+sHWdLunzTsSUbu5iU6p2vTaRbO3rRfzWTrH3GHEizYbpx3UWMFktE3LRTf0D53c
	 djkrgNrRKtBybd9qDbsKoUEyZ4Qs8MiNiNPHUUkvCaUgxzSk+sm5vCYAWCcwTdjUNMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/WtZebQYa0MhFx9xwsPzu+wdFaXSjwPl8QYu0tCmJ5k=;
	b=oBuOS7i+3cXmlQ79h5zHfe6OsIb2+UJvvhT7QPMuAN4rz9Khdht3kv7tk0nD74Nbxncw
	 5P9PxrBZZkGLOyUrFJvgR1o/AqFGABXutQXP+oabWfAQwBBWWeyV9MALpWmbvfNs497fS
	 FcZLRnIOzwkFikIqdP4UvFGpiwKUXTag6xm0eeXxuPPW5GeUhrkb3yjTpdWzLT8/jl/94
	 xX6xXnmUodL7GP0UH6fwRSu0UulRCAqVcWlI30QMv4oKYyKaZUONEpFNMyuUR5zx1bxTy
	 Ilp7m6X9O5hO4Vju3/TCaTB2CPvMZwYPQycrwA3HOu4HfVPwABavcXgvePbxlYuNmQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I2ZD/Ve9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDBA606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 23:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2ZD/Ve9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7091F000DA;
	Mon, 28 Dec 2026 23:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499650;
	bh=/WtZebQYa0MhFx9xwsPzu+wdFaXSjwPl8QYu0tCmJ5k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I2ZD/Ve9nWOYnY5LYrLcNwaNeQLNlJLJz9VLTf/fATDMExqX7HmR0kf5FDCmXi9l+
	 xDd91Spq302hpfFQY5DXHL5PD/8QN6yL5Lp2d+usDYkrBtLyW1m8bC+1QnE0BJh9BG
	 +1O2+jz4gaw/1hBq3S/QIf5haIQJBioMs87T7zacXla341OLYR2elhifftTYeDCnP4
	 Zb1Dt6itUqNFAjQBQhnSg95i4o8arHfZFDz75rO6DWiWQmaaJqhvdWqb7FGgyrhAUp
	 j0rycL7c5uvXbdcGibdTUMFX9NuDsAIj+cyT5s+cKGM8f76a1BTFRN7NZok0hulmWj
	 oL+guChmo6avQ==
Message-ID: <sashiko-outbox-290984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ALSA: hda/realtek: Wait for headset mic detection
 at probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleg Kucheryavenko" <oleg.kucheryavenko2018@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261228225928.17700-2-oleg.kucheryavenko2018@gmail.com>
References: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
 <20261228225928.17700-2-oleg.kucheryavenko2018@gmail.com>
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
Date: Mon, 28 Dec 2026 23:14:10 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ALSA: hda/realtek: stale jack cache and skipped auto-mic
  after wait
- [Medium] ALSA: hda/realtek: 1s probe sleep in
  alc_wait_headset_mic_detect()
- [Low] ALSA: hda/realtek: raw pin sense read bypasses read_pin_sense()
- [Low] ALSA: hda/realtek: alc2xx_fixup_headset_mic() waits when restart
  no-ops
- [Low] ALSA: hda/realtek: hp_pin sense checked immediately after HP JD
  reset
- [Low] ALSA: hda/realtek: unlocked core.registered read races with
  register
--

commit ff0d0361bb9fc2433a242ec629d5cd5b0511df35
Author: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>

ALSA: hda/realtek: Wait for headset mic detection at probe

This commit adds alc_wait_headset_mic_detect() and calls it from
alc2xx_fixup_headset_mic() during HDA_FIXUP_ACT_INIT to poll pin 0x19
for up to one second at probe when the headphone jack is plugged in.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 4c0da98cfe426..c1ea5093462ae 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -4035,6 +4035,29 @@ static void alc287_fixup_bind_dacs(struct hda_code=
c *codec,

[ ... ]

> +static void alc_wait_headset_mic_detect(struct hda_codec *codec, hda_nid=
_t nid)
> +{
> +	hda_nid_t hp_pin =3D alc_get_hp_pin(codec->spec);
> +	int i;
> +
> +	if (codec->core.registered || !hp_pin ||
> +	    !snd_hda_jack_detect(codec, hp_pin))
> +		return;

[Severity: Low]
Can the unlocked read of codec->core.registered race with
snd_hda_codec_register()?

snd_hda_codec_register() enables runtime PM and calls snd_hda_power_down()
before taking bus->core.reg_lock to set codec->core.registered =3D true.  On
ASoC hdac_hda platforms where pm_runtime_allow() is active without an
autosuspend delay (or during sysfs reconfig_codec() reprobe), the codec can
suspend and then resume concurrently before registered becomes true:

CPU0                                CPU1
snd_hda_codec_register()
  pm_runtime_enable()
  snd_hda_power_down()
                                    print_codec_info()
                                      ...
                                        alc_wait_headset_mic_detect()
                                          codec->core.registered  <-- race
  spin_lock_irq(&bus->core.reg_lock)
  codec->core.registered =3D true
  spin_unlock_irq(&bus->core.reg_lock)

This is a data race on codec->core.registered, and a concurrent runtime
resume observing false will enter the polling loop.

> +
> +	for (i =3D 0; i < 50; i++) {
> +		if (snd_hda_codec_read(codec, nid, 0, AC_VERB_GET_PIN_SENSE, 0) &
> +		    AC_PINSENSE_PRESENCE)
> +			return;
> +		msleep(20);
> +	}
> +}

[Severity: Medium]
Does returning here without invalidating the jack cache leave the headset m=
ic
unplugged and auto-mic stuck on the internal microphone?

During snd_hda_codec_build_controls(), alc_init() runs snd_hda_gen_init()
before HDA_FIXUP_ACT_INIT.  On systems with an HDA internal mic
(spec->auto_mic set), snd_hda_gen_init() calls snd_hda_gen_mic_autoswitch(),
which reads pin 0x19 before alc_combo_jack_hp_jd_restart(), caches the
unplugged state with jack->jack_dirty cleared, and selects the internal mic.

After the wait completes, snd_hda_jack_add_kctls() and
snd_hda_jack_report_sync() call jack_detect_update(), which skips re-reading
pin 0x19 because jack->jack_dirty is 0, and call_mic_autoswitch() is never
re-run.  Marking the jack dirty and running snd_hda_jack_poll_all() after
detection would refresh both the reported jack state and the capture mux.

[Severity: Medium]
Is a synchronous 1-second polling loop here acceptable when probe holds
codec->bus->core.codec_bind_lock and is not always asynchronous?

Whenever mic-less headphones or external speakers are plugged in, the loop
sleeps for 50 * msleep(20) while holding codec_bind_lock, delaying sibling
codecs on the HDA bus, sound card registration, and synchronous paths such =
as
hdac_hda_codec_probe(), cix_ipbloq_hda_probe(), and sysfs reconfig_codec().

Setting codec->core.registered =3D true in snd_hda_codec_register() before
snd_hda_power_down(), then calling snd_hda_jack_set_dirty_all() and
snd_hda_jack_poll_all(), would close the pre-registration unsolicited-event
window for all codecs without adding probe latency.

[Severity: Low]
Should this check is_jack_detectable() and use read_pin_sense() instead of
reading AC_VERB_GET_PIN_SENSE directly?

Unlike snd_hda_jack_detect() above, the raw verb read skips
AC_VERB_SET_PIN_SENSE when AC_PINCAP_TRIG_REQ is set and ignores
codec->inv_jack_detect, so an inverted-sense hint causes the loop to exit
early or time out.  Omitting is_jack_detectable() also lets jack_detect=3D0
hints or non-detectable pins sleep for the full second.

> @@ -4054,6 +4077,7 @@ static void alc2xx_fixup_headset_mic(struct hda_cod=
ec *codec,
>  	case HDA_FIXUP_ACT_INIT:
>  		alc_update_coef_idx(codec, 0x45, 0xf<<12 | 1<<10, 5<<12);
>  		alc_combo_jack_hp_jd_restart(codec);
> +		alc_wait_headset_mic_detect(codec, 0x19);
>  		break;
>  	}
>  }

[Severity: Low]
Can alc_wait_headset_mic_detect() run even when alc_combo_jack_hp_jd_restar=
t()
did nothing?

alc_combo_jack_hp_jd_restart() is a no-op for codecs outside its vendor ID
list, including ALC287 (0x10ec0287), which chains to ALC2XX_FIXUP_HEADSET_M=
IC
via ALC287_FIXUP_ACER_MICMUTE_LED.  Those machines incur the full 1-second
probe stall with mic-less headphones connected even though no HP JD restart
occurred; returning a bool from alc_combo_jack_hp_jd_restart() would gate t=
he
wait cleanly.

[Severity: Low]
Can checking hp_pin right after alc_combo_jack_hp_jd_restart() read a
transient unplugged state and skip the wait?

If hp_pin has no jacktbl entry yet at HDA_FIXUP_ACT_INIT (for example when
spec->suppress_auto_mute is set or fewer than two output types exist),
snd_hda_jack_detect() performs a live hardware read immediately after Reset
HP JD is pulsed, whereas alc225_init() waits msleep(30) after clearing COEF
0x4a bit 15 before reading hp_pin.  Checking hp_pin presence before
alc_combo_jack_hp_jd_restart() would avoid reading it while HP JD is
settling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228225928.1770=
0-1-oleg.kucheryavenko2018@gmail.com?part=3D1
