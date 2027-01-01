Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798830283;
	b=YuREOqsjBgcdLJh4wUHxNc5oLMdAF99pXyL66hd19efm6+fHE5UUOsnm7XGMtE82psPA
	 f2srE7fds2BWPQvdetITzjKu16Iq3iCnygmdYeuES1iNG6kl4stx7mjZOO+MI6VwabGjK
	 btCuOy1sUKZqkIHduQZJrdCbD9H2y6q/wz2qSkybaTJE732eIJIGeXFfpCrH7CGhp/VrH
	 d8EEtG8hHYjMy/SV0qPxKi5ApQJqMfuYhFObfIDYNuJcxmdk7apYxgrJI7YMmFJuee4wM
	 VuIAa0v5GcYGPB+4xSbVywmTvYBuxYz2hNFjz4oZJjcT8LEAYcMHzonB0612jMLWbng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830283;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0LqXnV1fkYUIhT/rkQv/pe8P8jbB5pILcs5uH5JY4kA=;
	b=IKbjTdd8/ryM/0Zu94AtwA9QJybgUUO0OLa0SN9zvg95ZAjIWhe5NXpNAXR+NspveMtC
	 yW7e7IXow8MECKxFlzwPebRYHcn1Dr2T4aSYSthYN22I6f091DKVIOsKa83s5S328NoH9
	 FLg66KTg6h0Xyo95l1ojVqDXI4YdumqIvKNj6RIcDPqt86YQfupvMVjGvEKT/cRfCvlAw
	 AmmHbsW7KIHHfNQpeiojvDk01xm/XrvYRAgTwrc9j6laqCUc3q20flXOz8qll+aiehEMv
	 vNh4pa9B+R7eyVlslSAPlXgwsQj0gtbBRKiw8+m3nNNOlVxgqWZ4eHRWrpg8F73VFtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3ELWD3E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34EA606A683
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 19:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3ELWD3E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8660F1F000C4;
	Fri,  1 Jan 2027 19:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798830282;
	bh=0LqXnV1fkYUIhT/rkQv/pe8P8jbB5pILcs5uH5JY4kA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y3ELWD3Em4738HR0xnWCaY0jvsbLkZ3QppQsp6SYXCDdibXclR62MZ5kz1JbB8pB/
	 QMKmZ+fcb+NtqSWR2rGN18zVVWvYeaJkvYsidZuqh4a7d3a/w7zotJBA/VRY4LKBO5
	 zX0Xc7pW9SQUpt0OaNXQ4Mcw5KwDscDpFK2I28Gxo3aO0Vuws/ju/NJ5TODMTwsLTA
	 34ppqgy5BkzWKCK6lFNdhR7tBMk/Ph2EZHaxt7I4IqqPNoPUNdfI5gLohlayecaEbf
	 wZeORiya2UE/o3wMgzkx+Guxdm5/07N6CtRFRQC9/7hcTfy60z50lBdb+uPcS8jotc
	 OrwolmvJiCsIw==
Message-ID: <sashiko-outbox-294953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] ALSA: hda/conexant: Fix speaker and headphone
 routing on Huawei MateBook 16s
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xie Youtian" <xiedada@xiedada.net>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20270102024734.56934-1-xiedada@xiedada.net>
References: <20270102024734.56934-1-xiedada@xiedada.net>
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
Date: Fri, 01 Jan 2027 19:04:42 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ALSA: hda/conexant: follow_jack overrides switches in
  cxt_mb16s_hp_automute()
- [Medium] ALSA: hda/conexant: snd_hda_power_up_pm() in
  cxt_mb16s_update_output() PM race
- [Low] ALSA: hda/conexant: TOCTOU race on automute flags in
  cxt_mb16s_hp_automute()
- [Low] ALSA: hda/conexant: cxt_mb16s_select_output() switches DAC
  before GPIO1 mute
--

commit 42e51ecdc4abaac339f3d7c21a671301ef596a0a
Author: Xie Youtian <xiedada@xiedada.net>

ALSA: hda/conexant: Fix speaker and headphone routing on Huawei MateBook 16s

This commit adds a quirk for Huawei MateBook 16s laptops with the SN6140
codec to configure the headphone and speaker pins and route the shared anal=
og
output using DAC selection, GPIO1, and EAPD gating.  It also wraps the
Headphone and Speaker Playback Switch controls so routing follows the active
DAC mute state when Auto-Mute Mode is disabled.

Link: https://github.com/geniusinsanity/huawei-matebook16s-speaker-fix
Link: https://lore.kernel.org/linux-sound/20261228104533.54009-0-xiedada@xi=
edada.net/

> diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
> index 5b5250043a502..487556b2be75e 100644
> --- a/sound/hda/codecs/conexant.c
> +++ b/sound/hda/codecs/conexant.c

[ ... ]

> @@ -888,6 +894,133 @@ static void cxt_fixup_matebook14_sn6140(struct hda_=
codec *codec,
>  	cxt_mb14_route_unmute(codec);
>  }
> =20
> +/* Huawei MateBook 16s (SN6140): pin 0x17 ignores its own connection sel=
ect
> + * and follows pin 0x16, so both outputs share one DAC at a time.  The
> + * headphone tap is enabled only while GPIO1 is low.
> + */
> +static void cxt_mb16s_select_output(struct hda_codec *codec, bool hp)
> +{
> +	/* The pin control doesn't silence the speaker, only the EAPD does */
> +	if (hp)
> +		snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE, 0x00);
> +
> +	/* DAC 0x10 for the headphone, DAC 0x11 for the speaker */
> +	snd_hda_codec_write_cache(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL,
> +				  hp ? 0 : 1);
> +	snd_hda_codec_set_gpio(codec, 0x02, 0x02, hp ? 0 : 0x02, 0);

[Severity: Low]
When switching from headphones to the speaker while headphones stay plugged
in, doesn't this briefly drive the headphones from speaker DAC 0x11?

In the !hp path, pin 0x16 CONNECT_SEL switches to DAC 0x11 while GPIO1 is
still low.  snd_hda_codec_set_gpio() then sends three synchronous verbs
before GPIO1 goes high to disconnect the headphone tap, risking a brief pop
or audio bleed.

Driving GPIO1 high before AC_VERB_SET_CONNECT_SEL when !hp (and low after
when hp) would disable the inactive output first in both directions.

[ ... ]

> +/* Select the output that is switched on, or let the jack decide */
> +static void cxt_mb16s_update_output(struct hda_codec *codec, bool follow=
_jack)
> +{
> +	struct conexant_spec *spec =3D codec->spec;
> +	bool hp_muted, spk_muted;
> +
> +	/*
> +	 * This is called from the jack work and from the controls.  Power up
> +	 * before taking the mutex, because resuming the codec ends up here
> +	 * again, see coef_mutex_lock() of the Realtek codecs.
> +	 */
> +	snd_hda_power_up_pm(codec);
> +	mutex_lock(&spec->output_mutex);

[Severity: Medium]
Can snd_hda_power_up_pm() let control writes and jack unsol events race with
runtime suspend or resume?

snd_hdac_power_up_pm() skips pm_runtime_get_sync() whenever codec->core.in_=
pm
is non-zero, so non-PM callers such as cxt_mb16s_switch_put() and
snd_hda_jack_unsol_event() do not wait for an active PM transition:

CPU0 (runtime suspend)              CPU1 (kctl put / unsol_work)
hda_codec_runtime_suspend()
  hda_call_codec_suspend()
    snd_hdac_enter_pm() (in_pm=3D1)
    cx_suspend()
                                    cxt_mb16s_update_output()
                                      snd_hda_power_up_pm() (in_pm=3D2)
                                      mutex_lock(&spec->output_mutex)
    hda_set_power_state(D3)
    snd_hdac_leave_pm() (in_pm=3D1)
  snd_hdac_codec_link_down()
                                      cxt_mb16s_select_output()
                                        <-- verbs after D3 / link down

Because in_pm stays non-zero after CPU0 leaves PM, nested PM guards also sk=
ip
pm_runtime_get_sync().  This can leave speaker or headphone EAPD enabled in
D3, or issue raw EAPD and GPIO verbs over a downed link.

The same bypass occurs during post-S3 asynchronous runtime resume while
cx_set_power_state() sleeps for SN6140_S3_AFG_D0_DELAY_MS before powering
widgets to D0.  Non-PM callers should synchronize with snd_hda_power_up()
instead of snd_hda_power_up_pm().

> +
> +	hp_muted =3D cxt_mb16s_dac_muted(codec, 0x10);
> +	spk_muted =3D cxt_mb16s_dac_muted(codec, 0x11);
> +
> +	if (follow_jack || hp_muted =3D=3D spk_muted ||
> +	    (spec->gen.automute_speaker && spec->gen.hp_jack_present))
> +		cxt_mb16s_select_output(codec, spec->gen.hp_jack_present);
> +	else
> +		cxt_mb16s_select_output(codec, spk_muted);

[ ... ]

> +static void cxt_mb16s_hp_automute(struct hda_codec *codec,
> +				  struct hda_jack_callback *jack)
> +{
> +	struct conexant_spec *spec =3D codec->spec;
> +
> +	snd_hda_gen_hp_automute(codec, jack);
> +	/*
> +	 * With Auto-Mute Mode enabled the helper above already ran
> +	 * call_update_outputs() and selected the output; don't repeat the
> +	 * same verb sequence.
> +	 */
> +	if (!spec->gen.automute_speaker && !spec->gen.automute_lo)
> +		cxt_mb16s_update_output(codec, !!jack);
> +}

[Severity: Medium]
Can passing !!jack as follow_jack silence both outputs and desynchronize
hardware routing from the mixer switches?

With Auto-Mute Mode disabled (the ALSA UCM default),
snd_hda_jack_unsol_event() invokes the jack callback with a non-NULL pointer
on every unsolicited event for pin 0x16, even when pin_sense did not change.
follow_jack then bypasses the DAC mute check in cxt_mb16s_update_output().

If the speaker is selected while headphones are plugged in (DAC 0x10 muted,
DAC 0x11 unmuted), a spurious unsol event routes pin 0x16 to muted DAC 0x10
and disables speaker EAPD 0x17, silencing both outputs.  Re-writing Speaker
Playback Switch on returns 0, leaving routing stuck until toggled off and o=
n.

Dropping follow_jack would still follow hp_jack_present when both switches
have the same state or Auto-Mute Mode is enabled, while keeping the active
playback switch when Auto-Mute Mode is disabled.

[Severity: Low]
Can re-checking spec->gen.automute_speaker and spec->gen.automute_lo after
snd_hda_gen_hp_automute() race with automute_mode_put()?

cxt_mb16s_hp_automute() runs in unsol_work without card->controls_rwsem or
spec->output_mutex, while automute_mode_put() updates those flags under
card->controls_rwsem:

CPU0 (unsol_work)                   CPU1 (automute_mode_put)
cxt_mb16s_hp_automute()
  snd_hda_gen_hp_automute()
    hp_jack_present =3D 0
    sees automute_speaker =3D=3D 0
    returns without update
                                    automute_speaker =3D 1
                                    cxt_mb16s_automute()
                                      cxt_mb16s_update_output(false)
                                        <-- keeps unplugged HP if spk muted
  checks !automute_speaker
  sees automute_speaker =3D=3D 1
  skips cxt_mb16s_update_output()   <-- follow_jack update lost

In the reverse Enabled-to-Disabled transition, CPU0 runs
call_update_outputs() inside snd_hda_gen_hp_automute(), then sees both flags
cleared and calls cxt_mb16s_update_output(codec, !!jack) a second time,
repeating the verb sequence and overriding the playback switches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102024734.5693=
4-1-xiedada@xiedada.net?part=3D1
