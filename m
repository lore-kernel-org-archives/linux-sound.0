Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797378494;
	b=nBkCzgPpaBCQvEMAhFTZ7sspP75QHUD2q1Raf5mSMFS5ixG0TX5uOw0RUl7wlrKiBGeZ
	 PValgfV9KxwJh6AVLEwXKwPXUoY553NR9p5tAq/JtXKhGcXicTrC4j3H9G9bQ5nW6yC/e
	 HQIS9xEqe3nJI89cYVdYBHGel3wye6/FS5ykAtU+TKtZIfVJ2EX97DpYMYeDcDl4vEJoV
	 5Eb34f1J91rn6aEJ+QMCqgeevtDeL6Ld5JE1AugnPoWa9LuqQbpLB1k1aC56hm9pLBpLb
	 wxd2/f+cWM7nK4WdeAVQntpdGfZU2Ckj36tAmOBbQCYmPi+j1UczxT/yzRNluK1ss8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=f0S5bVygsWB49pI9wj56Qw/N8mqQVOMzwCelDhob+OQ=;
	b=lNLvYuPXUH8oo1NDeFRxAp0y+tncV8ZQJLnbvDeVxjKVKmBjhq0mbDxJLJ1qhb7fIuMy
	 ++qY0uwfvugZVDUyCMN5i8SvWzr9n/uMohEviYxLzsu6Q1TR4/aEnMEDZuHvWm5bQmJM0
	 dDMZFcfszSJ0LGoctlUXZwoE6NK9Qq8lck8Ac9FkbtnYYbq+9Aub4k9gLXVgjDrJnTHuG
	 wS9tuov76D/PEuBFo1S6ub/ovEjnMzYOi1dG/PRjUO+gsoK7X2hBuhKLkVlqQx3i7ANnT
	 L9LsZqwq2XeQ6H2QBWBjwG8OxuJRhetaKiYJH3uvLhlfHbv/bINDnmWF7WCcq8FWYlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C23GHCIQ;
	arc=fail smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB28606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 23:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C23GHCIQ
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso1169737e87.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 15:48:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797378492; cv=none;
        d=google.com; s=arc-20260327;
        b=dVWqTw/rVdK9Me7KJZP/dwQ/DQmy5a1mTbKEmZY9CbJJt36RzcCj/I7DVJ81DyTgcj
         g+Ee84Qcj8hda3s+2i7DBFGjcMzUfKRFB0k+0jqeqxdxC+nv39nuQX8fYZtUewOBtTVE
         E18r+kC3eXYn7LASwShis4JjxfCUlad858z0ofFpo4URK1L7m/fic8A8IAyT+ElcPo9i
         8RyqpbqfeDBpUe9CrGekVDBYnJGSJa9Ub+G1FCNdgUXNyrdYaoQIkjiCapkTOeAoLvXc
         2zbpmpI0H25LA9CMtsKoHGVG9Lx+ac94/Z87n4VdpfaCBxezF0GSp+xDi5swciVxj+Cs
         B/sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f0S5bVygsWB49pI9wj56Qw/N8mqQVOMzwCelDhob+OQ=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=XcorlvDnq51QneUP2rt6ByznYaGsJSkqgLYA2ksmWryv+/sAxJ3CAGOh/bBP0KRCU0
         3Xu9ZaKcphMva2lINURSIqpbjmoZq9jmCQhdl2g3VyIt+dGxzSAPOHR8NkToN+1uzZw+
         /SFwl3PxGckajwNs6VNx14Xne7mUyaDbudS8HFhXo76jD+yBWGAa5rzUx6wxoeIkuOzS
         u+RSLiuKKpSFrAdL+MkD20pEX7hzF3ZNxPYG7+xofAG9VbSHFF1nG/CQ9DrBRYfkYJ7l
         yqrILC/TD3mQG9I5oxSUGfl0VUI67oSpY0k6ibsvhZ/S8OHFx0c4qKEzMPRphJWVV1w9
         PK8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378492; x=1797983292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f0S5bVygsWB49pI9wj56Qw/N8mqQVOMzwCelDhob+OQ=;
        b=C23GHCIQABkKgAUJOibZj+FyBgW1ErrfEodeUqrrIcYnoxIPL47EsyR1qxFadoUCKw
         /LYJ+zULhqeiVBrG0LJj+VKUM9OJWF0LqvImCR8iyh8NUoURzoc/J0ksQBK7fNXAzJXA
         4HS/YJHsVeuQcp+UElNXQSpvs5KJgSBiUZ1c6nd7qUyLFJW9olFPbMJmB2PT2EudJfEA
         bO+RNcjthveQIUSaNksYIccfEq3J3da5ArpfEwlWiAjHD48Jx6o2OnBAonGqV8dyHIr3
         V0JqQWJtY4noAah6XIVze/qWhGrcyCiYkeVzWVtyggz6mPt5nXTFWN8c+WD4wUhuIQYg
         7BAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378492; x=1797983292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f0S5bVygsWB49pI9wj56Qw/N8mqQVOMzwCelDhob+OQ=;
        b=hPg/gtg4O7mcsE1QY4UlMB6avfDXBWXzS0Gt4J9l4IwUGrWuLP/cN/Ett2U9Ok4Cov
         Gsh5/xpVJtTlKh+7eAqslx3qZwnzJaPmUdYjGEEIv8ur1GX699EEIqLbH0djPcgzYhI5
         8JW2P83LDLP8zUsfezTwAllccbV5KafxafS/dCK8V0LmiEDh8wsRLXobaZC2RKm7JmTQ
         MZimP9r46Bu43dUxdzaifSq2WzryRh1qRLb2YGbHu6LNILD5D6jv98Tqko8jxhZhSmR8
         fOvy0dF+9eWnfKuIsQ1J2WRFEVHokSivD/7d0xsnYwVCV46lpPorGNyfW7UrPRqindBs
         zcyw==
X-Gm-Message-State: AB4q+uFt4vsbqvHSMffvVadhGyVDFVXRaDqvy9Tuzx0O8yPJ4qI9aJIz
	yzXArzXrm9qsYEi0/retR4Z977LSKkrFQUP8iGdXiqWtr3tal90oDwam6+X363kyQ11r8AHJ2Zt
	L6fViyqvODPkqFmAYCSHQGfASQybzHRc=
X-Gm-Gg: AZFdTZdC4c7RJUbbnC3va6P8F7nj8I2ccNgraPk8v4eUIdaTUnx8RLDXPAr6IhXjrmM
	r70bzVVFHbLoVadBVY/RL4LNMaYx8WIvINHjwxvQRnpfAOw4X/jKh+bfqS3e1MU+xCSbpvQpdCq
	P/jdxtY3AcexWibBC5asMFTKnvkmVwfDCjR9vvm/GwV6ZDtAHAkKIMRxPNgr/Z0VGn7k/4yJvyL
	Jf68tI9McypIV95bHc1GaDnnMQlQ6JmE0LnZ9h2MAGtAFYNAd+i8dx8VOtz1jbTwITmZtUid4gt
	mHe90mKahh4yovT+wmJOXq4oGWQvT/23LTm6nkeUziZfJ5seUYow26sf3xRppknE3tUi4LtCGge
	zYwTra4bDzPqSoQCALSX/WgBymG0i9AZD4I/9KRZQmIcIrg1dwFGEqdO025ESUo9c8xEFrgUF3F
	+uEbbsrKA8yGhXL8X5OBayliZBPKh8ahA+3Droc4SRmVolgvb7EGOqPoyHlywg
X-Received: by 2002:ac2:4c52:0:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c54dd3ceb7mr100820e87.57.1797378492303; Tue, 15 Dec 2026
 15:48:12 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215232101.2409182-1-christophm30@gmail.com> <sashiko-outbox-271606@kernel.org>
In-Reply-To: <sashiko-outbox-271606@kernel.org>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 00:48:01 +0100
X-Gm-Features: Aa3M54orDurcj_PmOlZmXGUSyPZrHAiNYRiYaGyL95IPPhUSwO7CWytGYiqd_qk
Message-ID: <CAHB2gtR=WH588UyKMUv8uYpB3T1tiboUpsvpoNBg+7DTErugug@mail.gmail.com>
Subject: Re: [PATCH] ALSA: hda/conexant: Fix speaker and headphone on Huawei
 MateBook 16s
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:35=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] ALSA: hda/conexant: missing automute_hook in
>   cxt_fixup_matebook16s_sn6140()
> - [Medium] ALSA: hda/conexant: unsynchronized output switching on
>   MateBook 16s
> - [Medium] hda/conexant: unserialized verbs in cxt_mb16s_select_output()
> - [Low] ALSA: hda/conexant: cxt_mb16s_hp_automute() ignores disabled
>   auto-mute mode
> - [Low] ALSA: hda/conexant: cxt_mb16s_dac_muted() ignores right channel
>   mute state
> --
>
> commit fe19456414f602d2cbc31175264c09ce615373aa
> Author: Christoph M=C3=BCllner <christophm30@gmail.com>
>
> ALSA: hda/conexant: Fix speaker and headphone on Huawei MateBook 16s
>
> This commit adds a quirk for the Huawei MateBook 16s (SN6140) that
> switches pin 0x16 connection select, GPIO1, and speaker EAPD on pin 0x17
> from hp_automute_hook and the Headphone and Speaker Playback Switch put
> callbacks.
>
> > diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
> > index 5b5250043a502..376a05f5c1527 100644
> > --- a/sound/hda/codecs/conexant.c
> > +++ b/sound/hda/codecs/conexant.c
>
> [ ... ]
>
> > @@ -888,6 +892,101 @@ static void cxt_fixup_matebook14_sn6140(struct hd=
a_codec *codec,
> >       cxt_mb14_route_unmute(codec);
> >  }
> >
> > +/*
> > + * Huawei MateBook 16s (SN6140): the speaker pin 0x17 ignores its own
> > + * connection select and follows the one of the headphone pin 0x16, so=
 only one
> > + * of them can be used at a time.  The headphone amp works only while =
GPIO1 is
> > + * driven low.
> > + */
> > +static void cxt_mb16s_select_output(struct hda_codec *codec, bool hp)
> > +{
> > +     /* The pin control doesn't silence the speaker, only the EAPD doe=
s */
> > +     if (hp)
> > +             snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLE=
NABLE, 0);
> > +
> > +     /* DAC 0x10 for the headphone, DAC 0x11 for the speaker */
> > +     snd_hda_codec_write_cache(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL=
,
> > +                               hp ? 0 : 1);
> > +     snd_hda_codec_set_gpio(codec, 0x02, 0x02, hp ? 0 : 0x02, 0);
> > +
> > +     /* Turned off by cx_suspend(), and not turned on by cx_init() */
> > +     snd_hda_codec_write(codec, 0x16, 0, AC_VERB_SET_EAPD_BTLENABLE, 0=
x02);
> > +     if (!hp)
> > +             snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLE=
NABLE, 0x02);
> > +}
>
> [Severity: Medium]
> Can concurrent calls to cxt_mb16s_select_output() interleave their HDA
> verbs and leave pin 0x16, GPIO1, and speaker EAPD 0x17 in a contradictory
> state?

Yes, see below.

>
> call_exec_verb() only holds bus->core.cmd_mutex around each individual
> verb.  cxt_mb16s_switch_put() runs under card->controls_rwsem, while
> cxt_mb16s_hp_automute() runs from unsolicited jack or jackpoll workqueue
> contexts without holding card->controls_rwsem or any codec mutex:
>
> CPU0 (mixer write)                  CPU1 (unsol_work)
> cxt_mb16s_switch_put()
>   cxt_mb16s_select_output(false)
>     write 0x16 CONNECT_SEL =3D 1
>                                     cxt_mb16s_hp_automute()
>                                       cxt_mb16s_select_output(true)
>                                         write 0x17 EAPD =3D 0
>                                         write 0x16 CONNECT_SEL =3D 0
>                                         set GPIO1 =3D 0
>                                         write 0x16 EAPD =3D 0x02
>     set GPIO1 =3D 0x02
>     write 0x17 EAPD =3D 0x02          <-- DAC 0x10 routed, hp off, spk on
>
> This leaves pin 0x16 (and speaker pin 0x17) routed to headphone DAC 0x10
> with the headphone amp disabled and speaker EAPD enabled, causing silent
> or misrouted audio until the next switch or jack event.  Serializing the
> sequence with a mutex acquired inside runtime PM (so a verb cannot trigge=
r
> runtime resume back into cx_init() -> cxt_mb16s_hp_automute()) would
> prevent interleaving.
>
> > +
> > +static bool cxt_mb16s_dac_muted(struct hda_codec *codec, hda_nid_t nid=
)
> > +{
> > +     return snd_hda_codec_amp_read(codec, nid, 0, HDA_OUTPUT, 0) & HDA=
_AMP_MUTE;
> > +}
>
> [Severity: Low]
> Should cxt_mb16s_dac_muted() check channel 1 as well as channel 0?

Yes, I'll check both channels in v2.

>
> Stereo playback switches update the left and right channels independently
> in snd_hda_mixer_amp_switch_put().  If the speaker left channel is muted
> while the right channel is unmuted (with headphones plugged in, muted, an=
d
> Auto-Mute Mode disabled), both hp_muted and spk_muted evaluate to true, s=
o
> cxt_mb16s_update_output() falls back to hp_jack_present and turns off
> speaker EAPD 0x17, silencing the active right channel.
>
> > +
> > +/* Select the output that is switched on, or let the jack decide */
> > +static void cxt_mb16s_update_output(struct hda_codec *codec)
> > +{
> > +     struct conexant_spec *spec =3D codec->spec;
> > +     bool hp_muted =3D cxt_mb16s_dac_muted(codec, 0x10);
> > +     bool spk_muted =3D cxt_mb16s_dac_muted(codec, 0x11);
> > +
> > +     if (hp_muted =3D=3D spk_muted ||
> > +         (spec->gen.automute_speaker && spec->gen.hp_jack_present))
> > +             cxt_mb16s_select_output(codec, spec->gen.hp_jack_present)=
;
> > +     else
> > +             cxt_mb16s_select_output(codec, spk_muted);
> > +}
>
> [Severity: Medium]
> Can cxt_mb16s_update_output() race with cxt_mb16s_hp_automute() and
> overwrite a newer jack state with a stale routing decision?

Both this and the scenario above are possible as far as I can see:
the switch put and the jack work share no lock. I did not see either
in my tests,
and the next switch or jack event corrects the state. As far as I can see, =
the
generic code doesn't serialize these two paths either. Takashi, would you
like a mutex in the quirk for this?

>
> CPU0 (mixer write)                  CPU1 (unsol_work)
> cxt_mb16s_switch_put()
>   cxt_mb16s_update_output()
>     reads hp_jack_present =3D=3D 0
>                                     cxt_mb16s_hp_automute()
>                                       hp_jack_present =3D 1
>                                       cxt_mb16s_select_output(true)
>     cxt_mb16s_select_output(false)  <-- overwrites headphone routing
>
> Because cxt_mb16s_switch_put() and cxt_mb16s_hp_automute() share no lock,
> reading the DAC mute state and spec->gen.hp_jack_present without
> serialization allows a mixer write to overwrite the headphone routing fro=
m
> a concurrent jack plug-in with stale speaker routing.  Holding a shared
> mutex across both the state check and cxt_mb16s_select_output() (taken
> inside runtime PM) would close this race.
>
> > +
> > +static void cxt_mb16s_hp_automute(struct hda_codec *codec,
> > +                               struct hda_jack_callback *jack)
> > +{
> > +     struct conexant_spec *spec =3D codec->spec;
> > +
> > +     snd_hda_gen_hp_automute(codec, jack);
> > +
> > +     /* Don't wait for user space to change the switches on jack event=
s */
> > +     if (jack)
> > +             cxt_mb16s_select_output(codec, spec->gen.hp_jack_present)=
;
> > +     else
> > +             cxt_mb16s_update_output(codec);
> > +}
>
> [Severity: Low]
> Does calling cxt_mb16s_select_output() unconditionally when jack is
> non-NULL ignore a disabled Auto-Mute Mode?

That is on purpose: with ALSA UCM the auto-mute mode is disabled, and
without this the speaker keeps playing after plugging in a headphone
until user space has changed the switches. The case described here
(auto-mute disabled and nothing that changes the switches) is the cost
of that. I can follow the switches alone when the auto-mute mode is
disabled, if that is preferred.

>
> When Auto-Mute Mode is disabled with Speaker Playback Switch unmuted and
> Headphone Playback Switch muted, plugging in headphones still clears
> speaker EAPD 0x17 and switches pin 0x16 to muted DAC 0x10.  If userspace
> does not toggle the switches on jack events, both outputs stay silent
> until a switch is toggled or suspend/resume runs cxt_mb16s_update_output(=
).
>
> [ ... ]
>
> > +static void cxt_fixup_matebook16s_sn6140(struct hda_codec *codec,
> > +                                      const struct hda_fixup *fix, int=
 action)
> > +{
> > +     struct conexant_spec *spec =3D codec->spec;
> > +     struct snd_kcontrol_new *kctl;
> > +     int i;
> > +
> > +     switch (action) {
> > +     case HDA_FIXUP_ACT_PRE_PROBE:
> > +             spec->gen.hp_automute_hook =3D cxt_mb16s_hp_automute;
> > +             /* The hook controls the EAPDs, cx_init() must not turn t=
hem on */
> > +             spec->dynamic_eapd =3D true;
> > +             break;
>
> [Severity: Medium]
> Should this also set spec->gen.automute_hook?

Yes. Changing "Auto-Mute Mode" ends in call_update_outputs(), which
doesn't call hp_automute_hook, so the routing is only updated by the
next switch or jack event. I'll add an automute_hook that updates the
output in v2.

Thanks,
Christoph

>
> Changing the Auto-Mute Mode mixer control runs automute_mode_put() ->
> call_update_outputs(), which dispatches to spec->gen.automute_hook or
> falls back to snd_hda_gen_update_outputs(), never hp_automute_hook.
> Because cx_probe() sets spec->gen.own_eapd_ctl =3D 1, set_pin_eapd() retu=
rns
> early and pin control alone does not silence the speaker, leaving pin
> 0x16, GPIO1, and speaker EAPD 0x17 out of sync with
> spec->gen.automute_speaker.
>
> Installing an automute_hook that calls snd_hda_gen_update_outputs() and
> cxt_mb16s_update_output() would keep hardware routing updated when
> Auto-Mute Mode changes.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215232101.24=
09182-1-christophm30@gmail.com?part=3D1
