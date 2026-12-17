Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548934;
	b=Ca2z/q0NI/E8BDKhEcAQ5M8FNJakT41eqG/SZIYy1JEe6JjLu7SpnOL/PlF+ojC86Q7K
	 WANIa6Kdg19h68Vx1Y1o2m+lZNlZUTb1OX3WE65UlH+9xp1hY2K9O8xn5bLFeNf4Ckpdn
	 a/mX/NGWtnnztGSUpeZpOIu38rk/iZpganacPIHsaw/yW+g6lofrfg5FU+e7ilb43hWrT
	 23iu8CwiEp9yKoPC2T5IZPJlpHMDeFRARQF0ftI/80DbAjK7ync8IxlYx4Ke9+gf5F26Y
	 shSHMyoSmQ1mmc70v3jjeLEMtkIPCDMD8+jd6VlGyF7cOPxS3TLJX+Dt8IHm85tMtpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kzPwUPHrTq5U9FJx23xxLQPd1CBVfrK72bp8otzjlgM=;
	b=0nrHURUUkY3vgmqrLptBACBLhg87asXY6WH28yT4Ej1J8LHaFPKY/MjAeEFTVOXkW68t
	 3bG0R5ktxydTwxlNiklIju1H4T+fBbhlwmVx9FEOkNcnYWCalFN8T3eU+7L16s/FzYmsR
	 cKKde0F8mi5zt1pvB0BstY13xYuzoIcTGzuiqaC2M11VFitpRo9zj8NMMFpX6vCBShpos
	 gxRutJrwqrW9Hxa5IPMWl78dXgp0ZAGF2ycMs4YuuVDGluG7Ic9g1BP1cyOnQYk72cTzm
	 0ib9HWuyizJtfiB8c4nj+OCb6Izoc0Vehn7pjIoNBmvZVmABcexZzBwCU8otJozeSog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4eRSEmP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CC7606A323
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 23:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CC7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4eRSEmP
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso12393941fa.0
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 15:08:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548932; cv=none;
        d=google.com; s=arc-20260327;
        b=f90ijjd/32AVYeWDoMXtT54mrh7Ydm+y4XRvkVtVoI+HmRZ0qxlPNRvWs/sQI3oOMT
         1zEbuUW1GMDgK96EOVXB2wIZbnuDl+c0mF41q4yKeAB1eKhbpBqj67JC/OzdZMXU5IEE
         W0z5ZJ0FqmKeX1H4yHKAz0+5+z/VM/kYxzL/2cxeT7gAWvo2q7Dizz4xr9T7+lIsRASZ
         5VYyGn6ubtEeBNnZA55744+1sENY2VlIgDA6W3dh1gTT5p5uXMgPY+pIFYtt2o/xUeLU
         /IeO8fK/doQmAx3vS8oOlofoG1X7jY3Qd/VKRq2/1tF8vJN3SjCQ/rkSKihTNgFcAmJX
         lCQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kzPwUPHrTq5U9FJx23xxLQPd1CBVfrK72bp8otzjlgM=;
        fh=abUwbh60MNqKEYhny2Pce+Z7A4G+aw3sxAGw3ftoZFE=;
        b=NVGZ+M3cm+mV3ozQs2bhOz/GoDpqzlBVBqBc6pzJVMRhjyeKKZMmoAGgHSimmizkAL
         KDdvKf7ACm8Aaorahqz7G2T/Q7HVgcLlJ+6fhaI1KAZ35a21+CcbuWzjepk+KofTU+er
         jLMf36DhFkVQ97eQmq7+DPbYX6VknprQB4E+I32NuW3iHVt6UBQwaZ7dno+qCovb6y7g
         KwC/89esx0nsBUUxVfbeNA8tWJxBd2jrKY7BiIy9h0vlshR8WyOUivPeb8j/ZxT7HKZ0
         d2cqMg9T+TdFhjeO0WhItsQIRnc56clEq978NGE3So7bDUChWezlie89tbvajJ0G/vkW
         qHrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797548932; x=1798153732; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kzPwUPHrTq5U9FJx23xxLQPd1CBVfrK72bp8otzjlgM=;
        b=E4eRSEmPbofbt5Q0iyQ/gKETEYrw6HR5X3b/mqznTx+n72T/73DG2XcV8clnHwudk0
         9fLkpgPjmw6wCEnZ5QLBoPKz+B+4dDvc7nuo5nOlQO9TNvuSXcOL2AFNO9WSrz0JOufh
         8WMpSLmdLjsRGV/gl/Z+3GCU6aNuXApyApR6+g2bb8ATbVA1M2BT76sTbp7mV28efB0R
         cSre4SiGOwuCGE3P4kekWYdhb7oEz1xQ2l6mBvoNDlqnVRsM98GQUP4bCp0ljyMIE/jP
         yHe6GbXp8PMSkaDJWLiWDCUO3gLNX91az06yEsh0Hu0gUmx6PGwPhOpKfokv8Am+o79P
         kZiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548932; x=1798153732;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzPwUPHrTq5U9FJx23xxLQPd1CBVfrK72bp8otzjlgM=;
        b=uGia06Af07Iq4tzpWVPaEG/4hRKmGQm0mUoO3F+rbOxiAWYne/rk8hQ6cKLREfSLT5
         fd7bWYSSC7zjDjzkF94gRMtBK13Ga7FHxujG2Bve/sQB4pvYurmQOvLpV0i2u1nrChIM
         6/D3UaxsnYo+8BL0y/gaFstquLGkkU4zSOxD8+j658HLr94PjvouaEoH/TaKCKMDVMUk
         iQSsDj+1VfkC+fo42bwnRkFfGlPzvPOCevPPhzDjts45ROI6Zz6bI2ARBLcifQf0u20g
         nLNpbPS/PqxEYua2I+xGnJtnGdlupXpQmOdniBTBaLGBflUUUfs8sFV2K7h10u69RVgg
         kSnA==
X-Gm-Message-State: AB4q+uGQgZPGyUNW1bzjvvmWVnEyGDMzo6yKp/LjxC96PTH3rHaC0BGC
	nOYpBG/pz9Hzzl0YnztFmP4IV2jyzR9NZi2/ZqR184cjIOFTTpSCSdXXQST0AyEScZz+pmX7PPv
	zM2GUY9aILDIOjRAlY0MtPUL4iSX5ZprGDxy7me0aww==
X-Gm-Gg: AZFdTZfZOm8lB1B6Yn/LmauN/KkZC02ok8Eux60Ie7zGsPeZdpp0KWjf21sxXYks6JA
	26S3Xh9zpM7a9zaMzfRusaqSP6Vz8nhKVWc9HzIQxIoxJsHx9S/djCLyyn2Q7lt9CdI6srTx9dr
	vFdn/j43dxSGGPKcqB4VF9M2mcIV+1ZVPToqKciCLQo/3IWmr8V7YUZDF8ZDJ0RiBg+Gw/Ebiha
	Ds1/I7FCHOMzB39SNLJdH4rlsYyWO2T2NyDX4oe2729dDpflpb4EdqBPZKdZefcjGpmC3j8IUur
	AxN7ZxvFWmK7ADiza8JEKO5Gb1xkssx06zTzafcMYF+E1BtSwaGJff7bLJAt5YNlzKkzLdJxWcC
	ymwtzn2afNWDq6JxWXtMcWe/x1jnJxRX9GhydcL37UnhzVrTdQiKFvopt2hWI8UYRy4jz7wHkB2
	ALTXPrS4soiHNVWtVkPcUjoctOHP9gGBXtW5q3ezoMpPpqBa1xDr+XHkgTyOAVwUoHE3KK1q/8W
	JxLlov1
X-Received: by 2002:a05:651c:a32c:b0:3b9:ccae:4284 with SMTP id
 38308e7fff4ca-3bba50266c4mr8119281fa.7.1797548931966; Thu, 17 Dec 2026
 15:08:51 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217194131.6491-1-christophm30@gmail.com> <sashiko-outbox-276099@kernel.org>
In-Reply-To: <sashiko-outbox-276099@kernel.org>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Fri, 18 Dec 2026 00:08:39 +0100
X-Gm-Features: Aa3M54oM3CQS5FGZt52oHGdNINJrx1XEvblqK2FX3-aBGI0fw99zE2kKO8DWgOs
Message-ID: <CAHB2gtQnjLqx+s2PTAu4CEnw_8y5QJm=hO6f+rFa4mEcpygJBQ@mail.gmail.com>
Subject: Re: [PATCH v2] ALSA: hda/conexant: Fix speaker and headphone on
 Huawei MateBook 16s
To: sashiko-reviews@lists.linux.dev, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:57=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] ALSA: hda/conexant: snd_hda_power_up_pm() races with runtime
>   suspend/resume
> - [Low] ALSA: hda/conexant: duplicate cxt_mb16s_update_output() on
>   auto-mute
> - [Low] ALSA: hda/conexant: follow_jack overrides disabled auto-mute and
>   switches
> - [Low] ALSA: hda/conexant: unlocked bitfield reads in
>   cxt_mb16s_update_output()
> - [Low] ALSA: hda/conexant: pin 0x16 mux switched before GPIO1 disables
>   HP amp
> --
>
> commit 21ce1acf2d3d64baaf7aba4645610fb5ae81a34e
> Author: Christoph M=C3=BCllner <christophm30@gmail.com>
>
> ALSA: hda/conexant: Fix speaker and headphone on Huawei MateBook 16s
>
> This commit adds a quirk for the Huawei MateBook 16s (SN6140, PCI SSID
> 19e5:3e5f) that switches pin 0x16's connection select, GPIO1, and the
> speaker/headphone EAPDs in response to jack events, Auto-Mute Mode
> changes, and playback switch changes, serialized by a new mutex.
>
> > diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
> > index 5f2b0b55ab6ea..89a1f6305c9db 100644
> > --- a/sound/hda/codecs/conexant.c
> > +++ b/sound/hda/codecs/conexant.c
>
> [ ... ]
>
> > @@ -888,6 +894,121 @@ static void cxt_fixup_matebook14_sn6140(struct hd=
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
> [Severity: Low]
> When switching from headphone to speaker (hp =3D=3D false), should GPIO1 =
be
> driven high before changing pin 0x16's connection select?

That is the better order. As it is, the headphone amp gets the signal of
the speaker DAC for the time of three verbs. I'll swap the two for the
speaker case.

>
> cxt_mb16s_switch_put() unmutes speaker DAC 0x11 before calling
> cxt_mb16s_update_output(), so switching pin 0x16 to DAC 0x11 first briefl=
y
> feeds speaker audio into the still-enabled headphone amp across the three
> synchronous verbs of snd_hda_codec_set_gpio().  Disabling GPIO1 before
> AC_VERB_SET_CONNECT_SEL when !hp would keep break-before-make ordering in
> both directions.
>
> [ ... ]
>
> > +/* Select the output that is switched on, or let the jack decide */
> > +static void cxt_mb16s_update_output(struct hda_codec *codec, bool foll=
ow_jack)
> > +{
> > +     struct conexant_spec *spec =3D codec->spec;
> > +     bool hp_muted, spk_muted;
> > +
> > +     /*
> > +      * This is called from the jack work and from the controls.  Powe=
r up
> > +      * before taking the mutex, because resuming the codec ends up he=
re
> > +      * again, see coef_mutex_lock() of the Realtek codecs.
> > +      */
> > +     snd_hda_power_up_pm(codec);
> > +     mutex_lock(&spec->output_mutex);
>
> [Severity: Medium]
> Can snd_hda_power_up_pm() slip past an in-progress runtime suspend or
> resume here?

snd_hda_power_up_pm() is what codec_exec_verb() calls for every verb, and
what coef_mutex_lock() of the Realtek codecs calls. So a control that
writes a verb while the codec is being suspended has the same window
without this patch. I'd rather not handle this differently in one quirk.

>
> Unlike snd_hda_power_up(), snd_hdac_power_up_pm() skips
> pm_runtime_get_sync() whenever codec->core.in_pm is non-zero.  Because
> cxt_mb16s_switch_put(), cxt_mb16s_automute(), and cxt_mb16s_hp_automute()
> do not hold a runtime PM reference from snd_hda_power_up(), a switch writ=
e
> or jack event can race with hda_call_codec_suspend():
>
> CPU0                                CPU1
> hda_call_codec_suspend()
>   snd_hdac_enter_pm() /* in_pm=3D1 */
>   cx_suspend()
>     cx_auto_turn_eapd(..., false)
>                                     cxt_mb16s_switch_put()
>                                       cxt_mb16s_update_output()
>                                         snd_hda_power_up_pm() /* in_pm=3D=
2 */
>                                         mutex_lock(&spec->output_mutex)
>   hda_set_power_state(..., D3)
>   snd_hdac_leave_pm() /* in_pm=3D1 */
>   snd_hdac_codec_link_down()
>                                         cxt_mb16s_select_output()
>                                           /* verbs to D3/link-down codec =
*/
>
> This can re-enable EAPD on pins 0x16 and 0x17 after cx_suspend() turns
> them off, or send uncached verbs to a codec already in D3 with its link
> down.  A similar window exists during hda_call_codec_resume() before D0
> power-up finishes.
>
> Taking a runtime PM reference with snd_hda_power_up() and
> snd_hda_power_down() in the non-PM callers (or serializing cx_suspend()
> against output_mutex) would close this race.
>
> > +
> > +     hp_muted =3D cxt_mb16s_dac_muted(codec, 0x10);
> > +     spk_muted =3D cxt_mb16s_dac_muted(codec, 0x11);
> > +
> > +     if (follow_jack || hp_muted =3D=3D spk_muted ||
> > +         (spec->gen.automute_speaker && spec->gen.hp_jack_present))
> > +             cxt_mb16s_select_output(codec, spec->gen.hp_jack_present)=
;
> > +     else
> > +             cxt_mb16s_select_output(codec, spk_muted);
> > +
> > +     mutex_unlock(&spec->output_mutex);
> > +     snd_hda_power_down_pm(codec);
> > +}
>
> [Severity: Low]
> Are spec->gen.hp_jack_present and spec->gen.automute_speaker safely read
> here under output_mutex?

They are read in the same way as in snd_hda_gen_update_outputs(). If the
jack state changes in between, the jack work selects the output again
right afterwards.

>
> Both fields are bitfields in the same word of struct hda_gen_spec, but
> snd_hda_gen_hp_automute() updates hp_jack_present outside output_mutex
> and automute_mode_put() updates automute_speaker under controls_rwsem.
> Besides the KCSAN data race, reading spec->gen.hp_jack_present twice can
> see it drop from 1 to 0 between the condition and the
> cxt_mb16s_select_output() call when a switch write races with an unplug,
> transiently selecting the speaker instead of the headphone.
>
> > +
> > +/* Called when the auto-mute mode is changed */
> > +static void cxt_mb16s_automute(struct hda_codec *codec)
> > +{
> > +     snd_hda_gen_update_outputs(codec);
> > +     cxt_mb16s_update_output(codec, false);
> > +}
> > +
> > +static void cxt_mb16s_hp_automute(struct hda_codec *codec,
> > +                               struct hda_jack_callback *jack)
> > +{
> > +     snd_hda_gen_hp_automute(codec, jack);
> > +
> > +     /* Don't wait for user space to change the switches on jack event=
s */
> > +     cxt_mb16s_update_output(codec, !!jack);
> > +}
>
> [Severity: Low]
> When auto-mute is enabled, doesn't cxt_mb16s_hp_automute() run
> cxt_mb16s_update_output() twice on every boot, resume, and jack event?

Yes, with auto-mute enabled the output is selected twice. The second call
is needed for the case that auto-mute is disabled, where
snd_hda_gen_hp_automute() returns before calling the hook. The comment
above cxt_mb16s_automute() is wrong about this, I'll correct it.

>
> snd_hda_gen_hp_automute() calls call_update_outputs(), which invokes
> cxt_mb16s_automute() -> cxt_mb16s_update_output(codec, false) before
> cxt_mb16s_hp_automute() calls cxt_mb16s_update_output(codec, !!jack) a
> second time.  On headphone unplug with Headphone Playback Switch unmuted
> and Speaker Playback Switch muted, the first call transiently switches
> the hardware to Headphone before the second call flips it back to
> Speaker.  The comment above cxt_mb16s_automute() is also inaccurate, as
> automute_hook runs on jack automute updates as well as mode changes.
>
> [Severity: Low]
> Should follow_jack override disabled Auto-Mute Mode and the playback
> switches on every non-NULL jack callback?

On a plug or unplug, yes, as explained for v1. A jack event without a
change of the jack state should not do this. I haven't seen one on this
machine, but I can limit it to real changes of hp_jack_present.

Takashi, these are three small changes (order of GPIO1, the comment, jack
events without a change). I can send them as v3, or on top if you prefer
that.

Thanks,
Christoph

>
> When Auto-Mute Mode is disabled with Speaker unmuted and Headphone muted,
> plugging in headphones passes follow_jack =3D true, turning off speaker
> EAPD 0x17 and routing pin 0x16 to the muted DAC 0x10; if userspace does
> not toggle the switches, audio goes silent until a resume calls
> cxt_mb16s_hp_automute(codec, NULL) with follow_jack =3D false and flips
> routing back to Speaker for the same mixer and jack state.
>
> Even under UCM when the user manually selects Speaker with headphones
> plugged in, a spurious unsolicited event on pin 0x16 invokes
> cxt_mb16s_hp_automute() with a non-NULL jack before
> snd_hda_jack_report_sync() filters unchanged state, silencing the speaker
> without notifying userspace.  In the v1 discussion this override on
> plug-in was noted as an intentional tradeoff for UCM switchover latency,
> though the resume divergence and spurious-event silence remain.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217194131.64=
91-1-christophm30@gmail.com?part=3D1
