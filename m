Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377732;
	b=Jc4TLDIxXNH2OKj12etER7Yt+uD6F33syiskrh0rHFyR1cd1F8qGExEvsXFxHAIQgEBd
	 yEY9ho1ykNV5VC8Lc4yF78DI1n12U8KvfJX9Os0YjCR2nK2X5QlXmJWTGMND2nja1kxH4
	 5fefA1lO/gkawLB3jYrx7I6t1IgtdiepKchgjN+BUMT1UeaZ1nkmKBO+GkY8jEg1sx0nE
	 pqRGhAthWb+yFzYytl11QjxlwKEf9ncH0gi/OJr+tcpuYxEUMVjC3fEWpYuVlr+yIkMgN
	 O76/jGsvj5O5zZ0vGGu43hWcaPSuF/jHvPF602kw1gPz0jcej2T8Xp2GegIGTGT+cHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k9L0VovKLWyrF8QKTC+5inSTnLJjgVA7suqsLSYVO8o=;
	b=MuxH3Us2C69q5nThcugjati9gmHx2m/ANlj01YQD1jA5J73LZcXYIH99M0A4pakgsxou
	 NPZF5iwK85tGlSPDkCwcmBFCJFdntC/cxHASHtTp0RRPj6oVCcCDK3f0EVbiU+oFPSzaL
	 Y5u46cx7b3keegJmj7vGzz7QKOUlFFdm6jdWm3asZnBH3OAUnDQbGaUCIStNBjm3+IfMQ
	 526BK4eDVDL5WIiUST23W0SP9veTLxV1BYwTOC7WT46FUPSyAKG3lSHznCfzqleggbcJr
	 zm1m1nMKKswHUODCIOSEjo1AY+/4b+k8lMM4m+MS98/5tJkl/0U+/ZUlJfrpaC1Nx+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVrShuS4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866AA606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 23:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVrShuS4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 063A21F00936;
	Tue, 15 Dec 2026 23:35:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377732;
	bh=k9L0VovKLWyrF8QKTC+5inSTnLJjgVA7suqsLSYVO8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OVrShuS4g5Ya4un/h9ZtEpXrt4PNtqwXUrXucs27w1CcRR5GR1XIH9+IYY8IdlI/E
	 vpCI2B72aSgDKuhLXVdYTGt2HrTJ0Zh5XFuXpAuUtu/J9y4liLHWQMPY9g2SH17Ayt
	 P2k2nRDd+vqO6iyWNeLZJauQsluz9j1u202XIhHUvw+ilC4eiKMBKnswHQ8C1EyKLF
	 lNUyfm4olBnbLNMljXf9r9sLVlQY1pgJePnXSOh525n2AXW/9ZJ6TEmlmVYM4Bhzp9
	 0mRMZhdgoGkSxQkKurZe/NOglRpQTx7oqSx6FxafZ7ePmug3DztAwt2TIyiTD0JG27
	 LThlKALQczupg==
Message-ID: <sashiko-outbox-271606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/conexant: Fix speaker and headphone on Huawei
 MateBook 16s
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hyaXN0b3BoIE3DvGxsbmVy?= <christophm30@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261215232101.2409182-1-christophm30@gmail.com>
References: <20261215232101.2409182-1-christophm30@gmail.com>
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
Date: Tue, 15 Dec 2026 23:35:31 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ALSA: hda/conexant: missing automute_hook in
  cxt_fixup_matebook16s_sn6140()
- [Medium] ALSA: hda/conexant: unsynchronized output switching on
  MateBook 16s
- [Medium] hda/conexant: unserialized verbs in cxt_mb16s_select_output()
- [Low] ALSA: hda/conexant: cxt_mb16s_hp_automute() ignores disabled
  auto-mute mode
- [Low] ALSA: hda/conexant: cxt_mb16s_dac_muted() ignores right channel
  mute state
--

commit fe19456414f602d2cbc31175264c09ce615373aa
Author: Christoph M=C3=BCllner <christophm30@gmail.com>

ALSA: hda/conexant: Fix speaker and headphone on Huawei MateBook 16s

This commit adds a quirk for the Huawei MateBook 16s (SN6140) that
switches pin 0x16 connection select, GPIO1, and speaker EAPD on pin 0x17
from hp_automute_hook and the Headphone and Speaker Playback Switch put
callbacks.

> diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
> index 5b5250043a502..376a05f5c1527 100644
> --- a/sound/hda/codecs/conexant.c
> +++ b/sound/hda/codecs/conexant.c

[ ... ]

> @@ -888,6 +892,101 @@ static void cxt_fixup_matebook14_sn6140(struct hda_=
codec *codec,
>  	cxt_mb14_route_unmute(codec);
>  }
> =20
> +/*
> + * Huawei MateBook 16s (SN6140): the speaker pin 0x17 ignores its own
> + * connection select and follows the one of the headphone pin 0x16, so o=
nly one
> + * of them can be used at a time.  The headphone amp works only while GP=
IO1 is
> + * driven low.
> + */
> +static void cxt_mb16s_select_output(struct hda_codec *codec, bool hp)
> +{
> +	/* The pin control doesn't silence the speaker, only the EAPD does */
> +	if (hp)
> +		snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE, 0);
> +
> +	/* DAC 0x10 for the headphone, DAC 0x11 for the speaker */
> +	snd_hda_codec_write_cache(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL,
> +				  hp ? 0 : 1);
> +	snd_hda_codec_set_gpio(codec, 0x02, 0x02, hp ? 0 : 0x02, 0);
> +
> +	/* Turned off by cx_suspend(), and not turned on by cx_init() */
> +	snd_hda_codec_write(codec, 0x16, 0, AC_VERB_SET_EAPD_BTLENABLE, 0x02);
> +	if (!hp)
> +		snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE, 0x02);
> +}

[Severity: Medium]
Can concurrent calls to cxt_mb16s_select_output() interleave their HDA
verbs and leave pin 0x16, GPIO1, and speaker EAPD 0x17 in a contradictory
state?

call_exec_verb() only holds bus->core.cmd_mutex around each individual
verb.  cxt_mb16s_switch_put() runs under card->controls_rwsem, while
cxt_mb16s_hp_automute() runs from unsolicited jack or jackpoll workqueue
contexts without holding card->controls_rwsem or any codec mutex:

CPU0 (mixer write)                  CPU1 (unsol_work)
cxt_mb16s_switch_put()
  cxt_mb16s_select_output(false)
    write 0x16 CONNECT_SEL =3D 1
                                    cxt_mb16s_hp_automute()
                                      cxt_mb16s_select_output(true)
                                        write 0x17 EAPD =3D 0
                                        write 0x16 CONNECT_SEL =3D 0
                                        set GPIO1 =3D 0
                                        write 0x16 EAPD =3D 0x02
    set GPIO1 =3D 0x02
    write 0x17 EAPD =3D 0x02          <-- DAC 0x10 routed, hp off, spk on

This leaves pin 0x16 (and speaker pin 0x17) routed to headphone DAC 0x10
with the headphone amp disabled and speaker EAPD enabled, causing silent
or misrouted audio until the next switch or jack event.  Serializing the
sequence with a mutex acquired inside runtime PM (so a verb cannot trigger
runtime resume back into cx_init() -> cxt_mb16s_hp_automute()) would
prevent interleaving.

> +
> +static bool cxt_mb16s_dac_muted(struct hda_codec *codec, hda_nid_t nid)
> +{
> +	return snd_hda_codec_amp_read(codec, nid, 0, HDA_OUTPUT, 0) & HDA_AMP_M=
UTE;
> +}

[Severity: Low]
Should cxt_mb16s_dac_muted() check channel 1 as well as channel 0?

Stereo playback switches update the left and right channels independently
in snd_hda_mixer_amp_switch_put().  If the speaker left channel is muted
while the right channel is unmuted (with headphones plugged in, muted, and
Auto-Mute Mode disabled), both hp_muted and spk_muted evaluate to true, so
cxt_mb16s_update_output() falls back to hp_jack_present and turns off
speaker EAPD 0x17, silencing the active right channel.

> +
> +/* Select the output that is switched on, or let the jack decide */
> +static void cxt_mb16s_update_output(struct hda_codec *codec)
> +{
> +	struct conexant_spec *spec =3D codec->spec;
> +	bool hp_muted =3D cxt_mb16s_dac_muted(codec, 0x10);
> +	bool spk_muted =3D cxt_mb16s_dac_muted(codec, 0x11);
> +
> +	if (hp_muted =3D=3D spk_muted ||
> +	    (spec->gen.automute_speaker && spec->gen.hp_jack_present))
> +		cxt_mb16s_select_output(codec, spec->gen.hp_jack_present);
> +	else
> +		cxt_mb16s_select_output(codec, spk_muted);
> +}

[Severity: Medium]
Can cxt_mb16s_update_output() race with cxt_mb16s_hp_automute() and
overwrite a newer jack state with a stale routing decision?

CPU0 (mixer write)                  CPU1 (unsol_work)
cxt_mb16s_switch_put()
  cxt_mb16s_update_output()
    reads hp_jack_present =3D=3D 0
                                    cxt_mb16s_hp_automute()
                                      hp_jack_present =3D 1
                                      cxt_mb16s_select_output(true)
    cxt_mb16s_select_output(false)  <-- overwrites headphone routing

Because cxt_mb16s_switch_put() and cxt_mb16s_hp_automute() share no lock,
reading the DAC mute state and spec->gen.hp_jack_present without
serialization allows a mixer write to overwrite the headphone routing from
a concurrent jack plug-in with stale speaker routing.  Holding a shared
mutex across both the state check and cxt_mb16s_select_output() (taken
inside runtime PM) would close this race.

> +
> +static void cxt_mb16s_hp_automute(struct hda_codec *codec,
> +				  struct hda_jack_callback *jack)
> +{
> +	struct conexant_spec *spec =3D codec->spec;
> +
> +	snd_hda_gen_hp_automute(codec, jack);
> +
> +	/* Don't wait for user space to change the switches on jack events */
> +	if (jack)
> +		cxt_mb16s_select_output(codec, spec->gen.hp_jack_present);
> +	else
> +		cxt_mb16s_update_output(codec);
> +}

[Severity: Low]
Does calling cxt_mb16s_select_output() unconditionally when jack is
non-NULL ignore a disabled Auto-Mute Mode?

When Auto-Mute Mode is disabled with Speaker Playback Switch unmuted and
Headphone Playback Switch muted, plugging in headphones still clears
speaker EAPD 0x17 and switches pin 0x16 to muted DAC 0x10.  If userspace
does not toggle the switches on jack events, both outputs stay silent
until a switch is toggled or suspend/resume runs cxt_mb16s_update_output().

[ ... ]

> +static void cxt_fixup_matebook16s_sn6140(struct hda_codec *codec,
> +					 const struct hda_fixup *fix, int action)
> +{
> +	struct conexant_spec *spec =3D codec->spec;
> +	struct snd_kcontrol_new *kctl;
> +	int i;
> +
> +	switch (action) {
> +	case HDA_FIXUP_ACT_PRE_PROBE:
> +		spec->gen.hp_automute_hook =3D cxt_mb16s_hp_automute;
> +		/* The hook controls the EAPDs, cx_init() must not turn them on */
> +		spec->dynamic_eapd =3D true;
> +		break;

[Severity: Medium]
Should this also set spec->gen.automute_hook?

Changing the Auto-Mute Mode mixer control runs automute_mode_put() ->
call_update_outputs(), which dispatches to spec->gen.automute_hook or
falls back to snd_hda_gen_update_outputs(), never hp_automute_hook.
Because cx_probe() sets spec->gen.own_eapd_ctl =3D 1, set_pin_eapd() returns
early and pin control alone does not silence the speaker, leaving pin
0x16, GPIO1, and speaker EAPD 0x17 out of sync with
spec->gen.automute_speaker.

Installing an automute_hook that calls snd_hda_gen_update_outputs() and
cxt_mb16s_update_output() would keep hardware routing updated when
Auto-Mute Mode changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215232101.2409=
182-1-christophm30@gmail.com?part=3D1
