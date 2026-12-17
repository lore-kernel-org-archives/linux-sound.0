Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537451;
	b=AQ3+sufoUlj/4I+XO59BzfUTCJiTwXT5dsTnoSDBMwPEBib7RrfwTe31orGI7P4Qfkq9
	 iyj5pSQ/0mIWX4HuXHPN7xdnYQKuKWCcvpCZdhsAqNRNGskIOrbG8fObnlHmAroP0elnN
	 EY6YcLDlUwtz1jGMUZcjhgZSxLknqg6YyRqRqiOdBDXEOzwXrzsiIcc/teQ7CpdPSM065
	 Q5eL/9EQjpvA18OHBSXv60OP0vDhP4BLtvyvp7GWYpqqsOsUKd4PV5cb5nzfbO8ou13gp
	 7ow3lKyJpKijwDMolU6wmn/tX15kqcdXZfypSJAu/CVenlsiiHbqOWZqF1k0Umg7D/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537451;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aE9Wk8nPIlafRpUQ/4/N4YYIkKAeHAddYsWqsIVf3Jk=;
	b=DaWs3EewLWoFbWBgCtlRfaFiNo1y+rUf5ZsmxoNGjsTFZDRlg0gRIbCxbYWs3OYezm1j
	 HakX0+Th9E5KYFhwa+RFlXX4x0E3GYTuSGSZ6J4hWV0QK+c8I7nZl50uBqQHxCSTmlvQK
	 /V7+Wf84469xCkyDqvBd/5JH2KafIY8/WIyOnKqHIaleOyF3jGjE4sKYu9hpRpePmn81K
	 euA7qZu2Ka/a2ber3WzKusJmnSI6sK8ScYQGV6QhjfwCwEH9nKSsOKBc9fwm6gOy+ea4R
	 vvXm8ndEA/MSoYGiOUDKa70XSWv7+FKi8WhH/bAPrYyriJCPSj06O6H+i/aDl9nvQQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nhGp/LUD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF5B606A32C
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 19:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhGp/LUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1821F000D9;
	Thu, 17 Dec 2026 19:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537451;
	bh=aE9Wk8nPIlafRpUQ/4/N4YYIkKAeHAddYsWqsIVf3Jk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nhGp/LUDLtoObB365tDqx+IZFSBNuuZjQn81bw7iteV91j66S7cej+LGNhgW8Z0nI
	 7sLemv+dUlLh5EZZ0COwYN+dNmb8ef5P8Ity/bd+0PI105xe3Seq391oIRh3ruCVuT
	 FDLVG3OuUpo2Hgh/734VWCdYUA//KoMaIEVAKushuxsi41aMVbEDxUZNWuQ5s5pIhr
	 Tt5FyJhnOJ2o8AkZH6sB1Pk7qyIXEPne77zOvwzmC+jPn1ZHC6VM6OCfJ/AY67Aw+3
	 1ohQVfO9fiauN9e/EEBox7m/tTxDAnKdxkXsb+JVFZ+geTbIGYNiNDp847yE6ETblO
	 KWEWW4IsaRS1Q==
Message-ID: <sashiko-outbox-276099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: hda/conexant: Fix speaker and headphone on
 Huawei MateBook 16s
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hyaXN0b3BoIE3DvGxsbmVy?= <christophm30@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217194131.6491-1-christophm30@gmail.com>
References: <20261217194131.6491-1-christophm30@gmail.com>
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
Date: Thu, 17 Dec 2026 19:57:30 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ALSA: hda/conexant: snd_hda_power_up_pm() races with runtime
  suspend/resume
- [Low] ALSA: hda/conexant: duplicate cxt_mb16s_update_output() on
  auto-mute
- [Low] ALSA: hda/conexant: follow_jack overrides disabled auto-mute and
  switches
- [Low] ALSA: hda/conexant: unlocked bitfield reads in
  cxt_mb16s_update_output()
- [Low] ALSA: hda/conexant: pin 0x16 mux switched before GPIO1 disables
  HP amp
--

commit 21ce1acf2d3d64baaf7aba4645610fb5ae81a34e
Author: Christoph M=C3=BCllner <christophm30@gmail.com>

ALSA: hda/conexant: Fix speaker and headphone on Huawei MateBook 16s

This commit adds a quirk for the Huawei MateBook 16s (SN6140, PCI SSID
19e5:3e5f) that switches pin 0x16's connection select, GPIO1, and the
speaker/headphone EAPDs in response to jack events, Auto-Mute Mode
changes, and playback switch changes, serialized by a new mutex.

> diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
> index 5f2b0b55ab6ea..89a1f6305c9db 100644
> --- a/sound/hda/codecs/conexant.c
> +++ b/sound/hda/codecs/conexant.c

[ ... ]

> @@ -888,6 +894,121 @@ static void cxt_fixup_matebook14_sn6140(struct hda_=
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

[Severity: Low]
When switching from headphone to speaker (hp =3D=3D false), should GPIO1 be
driven high before changing pin 0x16's connection select?

cxt_mb16s_switch_put() unmutes speaker DAC 0x11 before calling
cxt_mb16s_update_output(), so switching pin 0x16 to DAC 0x11 first briefly
feeds speaker audio into the still-enabled headphone amp across the three
synchronous verbs of snd_hda_codec_set_gpio().  Disabling GPIO1 before
AC_VERB_SET_CONNECT_SEL when !hp would keep break-before-make ordering in
both directions.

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
Can snd_hda_power_up_pm() slip past an in-progress runtime suspend or
resume here?

Unlike snd_hda_power_up(), snd_hdac_power_up_pm() skips
pm_runtime_get_sync() whenever codec->core.in_pm is non-zero.  Because
cxt_mb16s_switch_put(), cxt_mb16s_automute(), and cxt_mb16s_hp_automute()
do not hold a runtime PM reference from snd_hda_power_up(), a switch write
or jack event can race with hda_call_codec_suspend():

CPU0                                CPU1
hda_call_codec_suspend()
  snd_hdac_enter_pm() /* in_pm=3D1 */
  cx_suspend()
    cx_auto_turn_eapd(..., false)
                                    cxt_mb16s_switch_put()
                                      cxt_mb16s_update_output()
                                        snd_hda_power_up_pm() /* in_pm=3D2 =
*/
                                        mutex_lock(&spec->output_mutex)
  hda_set_power_state(..., D3)
  snd_hdac_leave_pm() /* in_pm=3D1 */
  snd_hdac_codec_link_down()
                                        cxt_mb16s_select_output()
                                          /* verbs to D3/link-down codec */

This can re-enable EAPD on pins 0x16 and 0x17 after cx_suspend() turns
them off, or send uncached verbs to a codec already in D3 with its link
down.  A similar window exists during hda_call_codec_resume() before D0
power-up finishes.

Taking a runtime PM reference with snd_hda_power_up() and
snd_hda_power_down() in the non-PM callers (or serializing cx_suspend()
against output_mutex) would close this race.

> +
> +	hp_muted =3D cxt_mb16s_dac_muted(codec, 0x10);
> +	spk_muted =3D cxt_mb16s_dac_muted(codec, 0x11);
> +
> +	if (follow_jack || hp_muted =3D=3D spk_muted ||
> +	    (spec->gen.automute_speaker && spec->gen.hp_jack_present))
> +		cxt_mb16s_select_output(codec, spec->gen.hp_jack_present);
> +	else
> +		cxt_mb16s_select_output(codec, spk_muted);
> +
> +	mutex_unlock(&spec->output_mutex);
> +	snd_hda_power_down_pm(codec);
> +}

[Severity: Low]
Are spec->gen.hp_jack_present and spec->gen.automute_speaker safely read
here under output_mutex?

Both fields are bitfields in the same word of struct hda_gen_spec, but
snd_hda_gen_hp_automute() updates hp_jack_present outside output_mutex
and automute_mode_put() updates automute_speaker under controls_rwsem.
Besides the KCSAN data race, reading spec->gen.hp_jack_present twice can
see it drop from 1 to 0 between the condition and the
cxt_mb16s_select_output() call when a switch write races with an unplug,
transiently selecting the speaker instead of the headphone.

> +
> +/* Called when the auto-mute mode is changed */
> +static void cxt_mb16s_automute(struct hda_codec *codec)
> +{
> +	snd_hda_gen_update_outputs(codec);
> +	cxt_mb16s_update_output(codec, false);
> +}
> +
> +static void cxt_mb16s_hp_automute(struct hda_codec *codec,
> +				  struct hda_jack_callback *jack)
> +{
> +	snd_hda_gen_hp_automute(codec, jack);
> +
> +	/* Don't wait for user space to change the switches on jack events */
> +	cxt_mb16s_update_output(codec, !!jack);
> +}

[Severity: Low]
When auto-mute is enabled, doesn't cxt_mb16s_hp_automute() run
cxt_mb16s_update_output() twice on every boot, resume, and jack event?

snd_hda_gen_hp_automute() calls call_update_outputs(), which invokes
cxt_mb16s_automute() -> cxt_mb16s_update_output(codec, false) before
cxt_mb16s_hp_automute() calls cxt_mb16s_update_output(codec, !!jack) a
second time.  On headphone unplug with Headphone Playback Switch unmuted
and Speaker Playback Switch muted, the first call transiently switches
the hardware to Headphone before the second call flips it back to
Speaker.  The comment above cxt_mb16s_automute() is also inaccurate, as
automute_hook runs on jack automute updates as well as mode changes.

[Severity: Low]
Should follow_jack override disabled Auto-Mute Mode and the playback
switches on every non-NULL jack callback?

When Auto-Mute Mode is disabled with Speaker unmuted and Headphone muted,
plugging in headphones passes follow_jack =3D true, turning off speaker
EAPD 0x17 and routing pin 0x16 to the muted DAC 0x10; if userspace does
not toggle the switches, audio goes silent until a resume calls
cxt_mb16s_hp_automute(codec, NULL) with follow_jack =3D false and flips
routing back to Speaker for the same mixer and jack state.

Even under UCM when the user manually selects Speaker with headphones
plugged in, a spurious unsolicited event on pin 0x16 invokes
cxt_mb16s_hp_automute() with a non-NULL jack before
snd_hda_jack_report_sync() filters unchanged state, silencing the speaker
without notifying userspace.  In the v1 discussion this override on
plug-in was noted as an intentional tradeoff for UCM switchover latency,
though the resume divergence and spurious-event silence remain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217194131.6491=
-1-christophm30@gmail.com?part=3D1
