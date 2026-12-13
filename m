Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171227;
	b=EQnvzmuCriC+9eihtumgcEikpkad0nO2eV3IYNPDbmL5bHUl/0tEaaE2ux0b3BEgGHvT
	 hnyRJ6daweqhNjZOAxziK5/+dLM7uSncLVu6asfmuJTL1tIJsUPv1bIIa6VV8qLm3Zd1s
	 1iicSzIhximgxHWhDMR2O62Wys5j8D28DRvl0YpiRAI3JBHHHgKTtvCevxwpucVP0dTOj
	 YXLWOmPtLFK66n5+rnDbF0L7TbhXUzF4Y3Vef6uErKUAObA+eeGv2BSf2zb/9Cl41WEps
	 N1T0qX2ZG6/J/V+r4s/behjN3EQuMLxzl/vvOU73xYkeUrWt5czNY1ghsRAh87dtV1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171227;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iO4pOGJmwr++c0yZzWsT6f6HrauElTCd1LFWmm7pOCc=;
	b=FlSQwRfLLkaHDzkJ/+LBteKoOIpYcsWW1ozfFHyqSd1FAjgGQthC52SlRpD6dGGWeZyy
	 JXicb4Z/AVmRJC31fLuVKWr4F/A+a3N3Cba4XpIqH2XaTL+JxQzrdHg0yC4KEwSnHqZJW
	 cdZTZ/ZL2q2EM9p1Y2K2CPKSvZJydO+pEchRA1L92PuY16l2NlP9kS++C6Uxn5i/LQESI
	 vpfH7E3g7aZDr2DRRU5axlMBmzLrHeVBJAmjvUfGyrXn5Q+7So9kNiqHt0VAC/WF9Bwq6
	 gfWkuujzqyAz9fUJmYyKeGbwfmqNmgpl5W9QyJdZ5gOpfcHL94nZCKDP4pCOY6AU6wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRpeP2Ed;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA5B606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 14:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRpeP2Ed
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B35821F00936;
	Sun, 13 Dec 2026 14:13:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171226;
	bh=iO4pOGJmwr++c0yZzWsT6f6HrauElTCd1LFWmm7pOCc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PRpeP2EdBwYh3oC9JgDSXL1rXk0dNmiQZndebUuQm/eONoUHKzVY6sF0Ws0rH+0dK
	 BpCOvhCRmaJFxJ1yQwN2vS7eLnZXOGMzVD6KjHAiFuxgmVbqlhXQoi70CBo3yLBCKG
	 ZHa27OaZfH2fN580vPR1ztRx6CePymWJvGOSjwVfcRXtO+QbXzUXNiePAgPNuZH9C/
	 JAGrAi8kzrPvWAOzyGr5PkVnF5wuFRh6SKCBAO9xSxv/sskeNvEz8AiQM1dr2/oqob
	 8JYF1J9OC94u7Zm73SevaJPO3ls8CqbnwDqFRztpv877091NYJtkNfeDygIGl21bLz
	 bvzI6OkXFFlHw==
Message-ID: <sashiko-outbox-266851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/conexant: Add quirk for Huawei MateBook 16s
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitriy Barabanov" <qbarabanov@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213140220.40362-1-qbarabanov@gmail.com>
References: <20261213140220.40362-1-qbarabanov@gmail.com>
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
Date: Sun, 13 Dec 2026 14:13:46 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ALSA: hda/conexant: uncached NID 0x16 CONNECT_SEL clobbered on
  codec resume
- [Medium] ALSA: hda/conexant: cxt_mb16s_automute() breaks when
  Auto-Mute Mode is Disabled
- [Medium] ALSA: hda/conexant: NID 0x17 EAPD shutoff overwritten by
  Conexant EAPD management
- [Low] ALSA: hda/conexant: cxt_mb16s_automute() duplicates
  snd_hda_codec_set_gpio()
--

commit c2e1d9bcecaefd8cd48f644a4e57477d3061efad
Author: Dmitriy Barabanov <qbarabanov@gmail.com>

ALSA: hda/conexant: Add quirk for Huawei MateBook 16s

This commit adds a PCI quirk for the Huawei MateBook 16s (SN6140, PCI SSID
19e5:3e5f) that installs an automute hook to switch NID 0x16 connection
select, NID 0x17 EAPD, and GPIO1 based on headphone jack presence.

> diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
> index 5b5250043a502..c6970640c8343 100644
> --- a/sound/hda/codecs/conexant.c
> +++ b/sound/hda/codecs/conexant.c

[ ... ]

> @@ -888,6 +889,35 @@ static void cxt_fixup_matebook14_sn6140(struct hda_c=
odec *codec,
>  	cxt_mb14_route_unmute(codec);
>  }
> =20
> +/* Huawei MateBook 16s (SN6140): switch the headphone pin routing, the
> + * speaker EAPD and GPIO1 according to the headphone jack state.
> + */
> +static void cxt_mb16s_automute(struct hda_codec *codec)
> +{
> +	struct conexant_spec *spec =3D codec->spec;
> +	bool hp;
> +
> +	snd_hda_gen_update_outputs(codec);
> +	hp =3D spec->gen.hp_jack_present;
> +
> +	snd_hda_codec_write(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL, hp ? 0 : 1=
);

[Severity: High]
Will snd_hda_regmap_sync() overwrite this uncached CONNECT_SEL write on
resume?

On runtime PM and system resume, hda_call_codec_resume() marks the regmap
dirty and calls snd_hda_gen_init().  init_multi_out() and init_extra_out()
cache the parser's default connection index for NID 0x16 via
snd_hda_activate_path(), update_automute_all() then runs
cxt_mb16s_automute(), and immediately afterward snd_hda_regmap_sync()
replays the stale cached index back to NID 0x16, breaking speaker routing
whenever no headphones are plugged in.

Using snd_hda_codec_write_cache() here would keep the regmap in sync.

> +	snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE,
> +			    hp ? 0 : 0x02);

[Severity: Medium]
Can Conexant's generic EAPD management immediately re-enable NID 0x17
EAPD while headphones are plugged in?

cx_auto_parse_eapd() adds every EAPD-capable pin to spec->eapds[].  When
!spec->dynamic_eapd, cx_init() calls cx_auto_turn_eapd(..., true) right
after snd_hda_gen_init() runs cxt_mb16s_automute(), writing 0x02 back to
NID 0x17 on boot and resume.  When spec->dynamic_eapd is set,
cx_auto_vmaster_hook() does the same on init and on every Master unmute,
leaving the speaker amplifier enabled while headphones are active.

> +	snd_hda_codec_write(codec, 0x01, 0, AC_VERB_SET_GPIO_MASK, 0x02);
> +	snd_hda_codec_write(codec, 0x01, 0, AC_VERB_SET_GPIO_DIRECTION, 0x02);
> +	snd_hda_codec_write(codec, 0x01, 0, AC_VERB_SET_GPIO_DATA,
> +			    hp ? 0 : 0x02);

[Severity: Low]
Can these three writes be replaced with
snd_hda_codec_set_gpio(codec, 0x02, 0x02, hp ? 0 : 0x02, 0)?  That helper
is already used elsewhere in this file (for example in
cxt_init_gpio_led()) and targets codec->core.afg rather than hardcoding
NID 0x01.

> +}
> +
> +static void cxt_fixup_huawei_mb16s(struct hda_codec *codec,
> +				   const struct hda_fixup *fix, int action)
> +{
> +	struct conexant_spec *spec =3D codec->spec;
> +
> +	if (action =3D=3D HDA_FIXUP_ACT_PRE_PROBE)
> +		spec->gen.automute_hook =3D cxt_mb16s_automute;
> +}

[Severity: Medium]
What happens here if userspace sets Auto-Mute Mode to Disabled?

Because spec->gen.suppress_auto_mute is not set, the Auto-Mute Mode
control is exposed.  If a user disables it while headphones are plugged
in, cxt_mb16s_automute() ignores spec->gen.speaker_muted and leaves NID
0x16, NID 0x17 EAPD, and GPIO1 in headphone state.  After that,
snd_hda_gen_hp_automute() returns early whenever !spec->automute_speaker
&& !spec->automute_lo, so subsequent unplug events and boot/resume never
invoke cxt_mb16s_automute() and the internal speakers stay silent.

Setting spec->gen.suppress_auto_mute (or handling HDA_FIXUP_ACT_INIT and
respecting spec->gen.speaker_muted) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213140220.4036=
2-1-qbarabanov@gmail.com?part=3D1
