Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226838;
	b=anMZ9+bc1e4ZHVX5yu5Vr0He/7h/dLyP70mUtOVDs1gJB4HQozAMUbnGyGxJFQfugGSK
	 xw2BZ9Hf1bN3rgMcklTkfkAoqUDgFUolYenqGMYesK5f1ao5o8bwgVoVh1X/oc2L8cYj4
	 gHFvAlV1xmmqNMwYo0o3I0VD1Lk+j9D9/MwCJcq5rPRuPYmaj9WIKbtMt/bXR5ROCfmz6
	 7mMi7hV89cjGyI3CjiQDgdQXmcNACREIQu8/WOIEWQwbHpnLC23FFyyVKwl1sVxArveMl
	 7xFJWD6bvzorP+/3lAIZiw3mnzIawihtBaxMNhO5AjX3l3/rrokpTilEO2yZg+XRFJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226838;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ip+xMat2sl8ArattsXeH9mqTYAZaV0MyGK4qwbEKIlU=;
	b=3wX8Dx47L6jYtdNt0n5MHj1dPo3Lxm1Bx2IbT87e1r3EhXzRpL/+KprQQnGktTvq9lO2
	 R3+HunCnk2qnWrTeHgPoFox5Kh4Dn/RnYUIA8CZ9t+R6nlCwI7QcQi5AoFvan5DwImam6
	 GzwR+d1jJltB2u0kqxj0nANFyuUmWgbPTKd/H3VWLA9Sn0xGrjl0cwxi7hz+MXXE6imug
	 CwZjwazGxN5oyCyywJ8ImWBb3iOws5aB2XAFMOw4gczTEByuGGaEKztZBHax/QZ2AgELG
	 tioRS0bhgRN85hlMW5UuaUxDNI/fyE5uCHMnNK/K1/eU7SEZsIAfzzgSW4BQDSYlsJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713D9606A327
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 713D9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so5166042fac.1
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 07:53:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226837; x=1796831637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ip+xMat2sl8ArattsXeH9mqTYAZaV0MyGK4qwbEKIlU=;
        b=1G4yp58mGqqoDtE6ib6YoaHclXNtU7qDpzUJGpBPAQgR2tzFi/QNhNZIB8T3lK7/mZ
         dODhSGBlzDbtCx1mN+8J5VSUiPOU/8fOn+570drx8CpayFZlfaXjStKW8p/7f0DKuaZJ
         CkcdCaDOwIWny+oEamofgsqEgblwjYOa1WxEqilGMVhNSFnFJxQN8mJXr9DMchU+vnWA
         FPyZGHe1Rhm0iJV6DF8yNQdUwehxZD/yMMcRoVUY3QHyzuz5eH7eoV/9unbfXHWDidty
         N5scT7hXpVgoFk66+xcRzi60KRH92/aWXCxFoFFVHXL4ISYb66qSqLHNk1ZcQ7EOCGHM
         dFBQ==
X-Gm-Message-State: APuU4Z8qVLBxmVRBBVoZmdspcxMqmdQYWWClzKAbtL8H7bwXROi59X2H
	a1ipSpt6kdcU3KuTnAhLli+I+9nF6axfgfNtJboZvo9UDp4zOvezpk+i9kn0umI=
X-Gm-Gg: AZFdTZdLa5jqCAj/ouUTHO2ksmtdEUekayKnbQOccHPkZXNHGsvV3QRB9vgZeU0kBaR
	3e6dze+Hp+ixlYAheY3x5LkwTxTXIzoiD+o7DnECPdVzVI2fZP3j7j3w+S6yHKjLRZZzMQV8US9
	BSKj1ALOKeXElCC4icE+6VngpzUJHhjqG+yFF2v8iJlqiRj67+VKs4GY0mE4pG5ph/rNZP1oBBw
	yvi04TGoEGzbf7a90gdrj1gf3mDv7KVC+/BTPjxEi4g1mbo2Efhi0NYl/M0muGBebTjbOwc77a9
	IgIAdoDyH92ULbHJjTY1fVMm11SRSAotrAJ2SxHtdxHLT3/4hcMY0dMA6pdBtJtHJeEIFszDbh+
	HD39faUzwWgAgTf3QctLcIqs1s5R4OprofaYh7JzkLLhIKfLj/2KaHIeg6EzeTbahXUtbKNLhYo
	MuVpdFmX77Yhd/ejAYtqob2RTAtxoET15E+uwA7LOPshmqQSyA/KZhOL9QCizQxBRuOjLOPCYH/
	XHbfe0TWIBR7KWJ1stp655+vBz13eGOFI0TqiESj6qhr6xTc3vOg8/phfsk2Ytqu+2laikbYsxw
	havLivWZva2dVveL1DZgWC/yUnfGlikO2eEbbUwAqfv/2wWJ7KnAD4/tszdBQXCTTVgwsuQlf07
	H2atanR2WQ8V1LU8lzvZOYHc=
X-Received: by 2002:a05:6871:cc:b0:4a7:4324:1807 with SMTP id 586e51a60fabf-4bc819a3790mr39824844fac.12.1796226837442;
        Wed, 02 Dec 2026 07:53:57 -0800 (PST)
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com. [209.85.160.48])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d57csm34754966fac.1.2026.12.02.07.53.56
        for <linux-sound@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:53:57 -0800 (PST)
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4a77761ff8aso7066708fac.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 07:53:56 -0800 (PST)
X-Received: by 2002:a05:6870:b0d6:b0:4ad:8667:442f with SMTP id
 586e51a60fabf-4bc8289cfebmr37306178fac.25.1796226836614; Wed, 02 Dec 2026
 07:53:56 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201153214.25157-1-fourdollars@debian.org>
 <20261201153214.25157-2-fourdollars@debian.org> <sashiko-outbox-243637@kernel.org>
In-Reply-To: <sashiko-outbox-243637@kernel.org>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Wed, 2 Dec 2026 23:53:44 +0800
X-Gmail-Original-Message-ID: <CAAT15mPCm=b5g-yYOELTzfAq08n2xoZQWf=28BsCzisoynYMMA@mail.gmail.com>
X-Gm-Features: Aa3M54p__Vggx3igGiVPYqciYFSTWNKNlmSWVOjN6x_tJwXofKdKCHoh7PTFTfs
Message-ID: <CAAT15mPCm=b5g-yYOELTzfAq08n2xoZQWf=28BsCzisoynYMMA@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:05=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ALSA: hda/cs420x: lock inversion between gpio_mutex and
>   runtime PM
> --
>
> commit fa5307267e50e6ff89619572855f03b4f32adc6e
> Author: Shih-Yuan Lee <fourdollars@debian.org>
>
> ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1
>
> This commit adds a CS4208 fixup for the 12-inch MacBook (MacBook8,1) to
> configure its 4-channel TDM digital speaker link, pin defaults, vendor
> coefficients, and GPIO0 speaker amplifier control.
>
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D110561
>
> > diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus=
/cs420x.c
> > index 6cba01228c271..d389fd8961d60 100644
> > --- a/sound/hda/codecs/cirrus/cs420x.c
> > +++ b/sound/hda/codecs/cirrus/cs420x.c
> [ ... ]
> > @@ -118,12 +126,55 @@ static inline void cs_vendor_coef_set(struct hda_=
codec *codec, unsigned int idx,
> >   * HP/SPK/SPDIF
> >   */
> >
> > +static hda_nid_t cs4208_mb81_hp_pin(struct hda_codec *codec)
> > +{
> > +     struct cs_spec *spec =3D codec->spec;
> > +     const struct auto_pin_cfg *cfg =3D &spec->gen.autocfg;
> > +
> > +     if (cfg->hp_outs)
> > +             return cfg->hp_pins[0];
> > +     if (cfg->line_outs && cfg->line_out_type =3D=3D AUTO_PIN_HP_OUT)
> > +             return cfg->line_out_pins[0];
> > +     return 0;
> > +}
> > +
> > +static bool cs4208_mb81_hp_present(struct hda_codec *codec)
> > +{
> > +     hda_nid_t hp_pin =3D cs4208_mb81_hp_pin(codec);
> > +
> > +     return hp_pin && snd_hda_jack_detect(codec, hp_pin);
> > +}
> > +
> > +static void cs4208_mb81_update_gpio(struct hda_codec *codec, bool writ=
e_mask)
> > +{
> > +     struct cs_spec *spec =3D codec->spec;
> > +     struct cs4208_mb81_data *mb81 =3D spec->mb81;
> > +     bool hp_present;
> > +
> > +     mutex_lock(&mb81->gpio_mutex);
> > +     hp_present =3D cs4208_mb81_hp_present(codec);
> > +     spec->gpio_data =3D hp_present ?
> > +             spec->gpio_eapd_hp : spec->gpio_eapd_speaker;
> > +     if (write_mask)
> > +             snd_hda_codec_set_gpio(codec, spec->gpio_mask, spec->gpio=
_dir,
> > +                                    spec->gpio_data, 0);
> > +     else
> > +             snd_hda_codec_write(codec, 0x01, 0,
> > +                                 AC_VERB_SET_GPIO_DATA, spec->gpio_dat=
a);
> > +     mutex_unlock(&mb81->gpio_mutex);
> > +}
>
> [Severity: Medium]
> Can cs4208_mb81_update_gpio() deadlock between mb81->gpio_mutex and codec
> runtime PM?
>
> During runtime resume, hda_codec_runtime_resume() calls cs_init() ->
> cs4208_mb81_update_gpio(codec, true), acquiring mb81->gpio_mutex inside
> the runtime resume callback.  However, cs4208_mb81_update_gpio() also
> issues HDA verbs while holding mb81->gpio_mutex, and each verb in
> call_exec_verb() calls snd_hda_power_up_pm(codec) ->
> pm_runtime_get_sync():
>
> cs_automute()
>   cs4208_mb81_update_gpio(codec, false)
>     mutex_lock(&mb81->gpio_mutex)
>     snd_hda_codec_write()
>       ...
>         call_exec_verb()
>           snd_hda_power_up_pm()
>             pm_runtime_get_sync()
>               hda_codec_runtime_resume()
>                 ...
>                   cs_init()
>                     cs4208_mb81_update_gpio(codec, true)
>                       mutex_lock(&mb81->gpio_mutex)  <-- deadlocks
>
> When cs_automute() runs without the caller pinning runtime PM (such as
> from snd_hda_jack_unsol_event(), or from mixer control callbacks like
> automute_mode_put() even after commit "ALSA: hda/cs420x: Support headset
> mic type detection on MacBook8,1" wraps unsol_event in
> snd_hda_power_up()), snd_hda_gen_update_outputs() releases any temporary
> per-verb runtime PM reference before returning.  If the codec is runtime
> suspended or concurrently resuming when cs4208_mb81_update_gpio() enters
> snd_hda_codec_write(), pm_runtime_get_sync() will run or wait for
> hda_codec_runtime_resume() and deadlock on mb81->gpio_mutex.
>
> Calling snd_hda_power_up_pm(codec) before mutex_lock(&mb81->gpio_mutex)
> and snd_hda_power_down_pm(codec) after mutex_unlock(&mb81->gpio_mutex)
> would keep the lock ordering consistent across all paths.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201153214.25=
157-1-fourdollars@debian.org?part=3D1

Good catch =E2=80=94 this is a real lock ordering inversion between
mb81->gpio_mutex and codec runtime PM, both when patch 1/2 is applied
standalone (via snd_hda_jack_unsol_event()) and with patch 2/2 applied
(for mixer control paths invoking spec->gen.automute_hook without
holding a runtime PM reference).

I have reproduced both the self-deadlock and AB-BA deadlock sequences in
our SPIN model and verified the fix locally on MacBook8,1: adding
CLASS(snd_hda_power_pm, pm)(codec) before mutex_lock(&mb81->gpio_mutex)
in cs4208_mb81_update_gpio() keeps all paths strictly ordered as
runtime PM -> gpio_mutex (matching coef_mutex_lock() in
sound/hda/codecs/realtek/realtek.h).

I will include this fix in v2 (rebased onto tiwai/sound) once
maintainers have had a chance to look at v1 and the design questions in
the cover letter.

Best regards,
Shih-Yuan Lee
