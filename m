Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798673736;
	b=FUyca0/iJbUT/rZL96OzP7S+p8ZosLyrAG/TtmTqTMM6CZFzb1GDfSHTx5H9DHJhXQvd
	 XG5sLPwCnzWyfc/GsfPD6RzIevrDHIg3RbQl0QfPT6J95MmM1BllcXr/c/0swTgLRH3Vs
	 R7sEI5jFCQnK7kh4HHrBndai67IO6DzklfxcoTH1bBxZ5wBoVnggFaRscz2WOl7W4d0nO
	 OhsUo4xxFvlESgZ6aylCZ7xA4z5BuQYt3WGJzd/MJdt+x79V6egGS/c7HQ2jwM7jynTNT
	 y7QKOFVpH5C5mLc3PVbavC2y+Bvk8EZR7Cvzhw6QkdmBoA+7GwhDm5RnofWnTKGW6xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/1k3rgJh6AFG2s+qQUfUM/ejHaatRRl3KPIcpaApaV8=;
	b=wPrwIzYoamJn40mwna02342JGLdneBYaF6b2ClsxOGtRrWm12g4nE6Rlu9lMluCpJ2A7
	 ++B4Hk6mqILcuIHtmAAZ8e658jtCPz2JSYUyl48Tj2fwhEGeziWgVAVlsEDxqfeJeNmTE
	 5vxwzbgM4pEMCwUVoFSXxKxG9ikCRA4lmv7gMiBnVlxscibbPvbYgmfmrcYjqjzRD/iRx
	 gupOkU0DgNdyc576O7PWWmK4mfkbzHMtkpDFJotoGuS3UZdpU7QPPSxHRHS/pvzggP6CQ
	 IiBMp9nxAtqm/ip77fhA7wDWM/ommkJg9xWoQYyPGXrZDs2RYBUX9Y51Z0cBkivauLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvJRjFve;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172D1606A683
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 23:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172D1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvJRjFve
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3be89e2dd94so52979431fa.0
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 15:35:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798673734; cv=none;
        d=google.com; s=arc-20260327;
        b=oEZOzoObODle8DP2hvt0pAq4swCKaAsBMcr4AgjdvuocFM2fh9rHcMgAL3vl0oh7dd
         04sVCkur7Lehd2gKFdlPkwSL5Cn9a8phPxUm0Ms2+/etTGkUlJtqkmZWZfHYir5dJOK9
         nTbS+er0OGMPAHOxgWAkWEtpO5azb3amVa915K0W0tSh0+wltUurWZ4iJ9MOLVoH+fzn
         qTHuZGN9ZkmZ+FppujIqswEMxf0QiN5EcEJUf8GEEKFT2EPCY8QLm4Y1IgXLe8pvrTkM
         fqzfCl80dCfH6ox37vTUYJNPTRibUQ7rLyjx0ZbHlxR9TDx/y46nlyYaHhD4/FtfiO8i
         Tdow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/1k3rgJh6AFG2s+qQUfUM/ejHaatRRl3KPIcpaApaV8=;
        fh=fUKUBnGrTCdGm4E1AU1e8kgE1hmNACI1QEaqPzK52+U=;
        b=MG0cn8agotOu7heewetrgigSUwoIli9MowZpHP6nC0vOhpKt50wiPgIJ6RucOFZIJv
         jLoqxjvwLvu/Abgc5g3JUVE1tdOyBnx+wigRohOt/9pv8TKSJmGCAqe5n31jaqaP0LJj
         0TQrl9I4OzLUFpVZXDcWqpgZdrHRWVS2iuUeuGmQPZlCN+CnjPSYT6THs2rtKYH4XUT6
         TMGPGQjDXuIHXqVwsfDQOWEvzm5AsV95zVt/N3735phhkTVQlNdEsBgdIzK+WVuXuQWb
         ZZu862M23tT3bxctVGSmvG2adtVEd/WxgqZG/6Y5oCGmVCVfsLgIEAV8aoOozOZFoWds
         jXcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798673734; x=1799278534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/1k3rgJh6AFG2s+qQUfUM/ejHaatRRl3KPIcpaApaV8=;
        b=qvJRjFve1IZLsx6mhe0/deKJ4fTj8sxWR6ThgQiuuUqwEkNfHSq/KaWnRltpjx0xeo
         Zjcsc2Xo9OjHTZlpLL/XbQ3vKhyCK/fK3cdZ9eQ0sve6tex4P4c/8Pbefqwtuj/R5ps7
         /Ho7KoBuWxlwpOayJfH6WP2hHZHuJB2265+73uu3uz+05hUBQ465uHtP3qehSuaBx6pm
         FiKGwYffgnlf6BzTo5tyL7m/CHopIramac+jH9reNQ5rBha7EzTb7lVXby5GwbhdGry0
         dJmhKl4eBzvBxY4AVmPzE/HXv/3hTg02B4gzTrrAqsbXE3rPaFrd+g9wCoptZDUfcTSB
         ju+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798673734; x=1799278534;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/1k3rgJh6AFG2s+qQUfUM/ejHaatRRl3KPIcpaApaV8=;
        b=JfYhl6txjdAbNFFht3NZGq7TUPrukcnvj6x+hC1dsLEaVA2Hfq7RmMTlb8VivEtYx5
         zJwXMFnYff59eDBIjVnajLaI3WS33Zt95HEIN0J0DXgv2+vF+coCCOhS9FKlrwYPdBTD
         55cRCsePc4hfzANAmm7EGMYk0aDSq+zHoUahXAg4fe4IIR8iH2LC9m9MtzCUr1iVdqH1
         fTL4LATr1GiYMHFoNRB8N1LQe6TeebJ0/H6M/sCim+cs4w7PnwcmA6or9hhLsooix8UT
         1n5yEBnM2WhrH/ar8GwMVtwANQe/O+NDxwlc9mr0jaLfbAZ6jqg43XtscASAKJP945mb
         V3IA==
X-Forwarded-Encrypted: i=1; AL+hErFCmq5CLnZoTuKfs6KzuqWswteY2G5fe2fg1DZd3PqA0oRgg5t/JSyzTjqMREbAKQu33kV9E8IlxnvuGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEz2trY7QNMv75C0N5foAo61nQA7QYY3Gos7Rm7nQAKUIlItvJE
	tSKGt688xeB3JmpxhSF0eGdNvHgsX/7unMDkqgYmIDDy6YSN22J5g3VWBmrVECUrRYynH8Hk/Mn
	jfDt/jgpMxwA8Wr8ZKMk26yNlR44Yl90=
X-Gm-Gg: AZFdTZeJ+Dyrqxn4KDI+r6GncvR5Ff0UGDDidrlCmr9aNo2KWr6mEPmFHxJj1qIOrfP
	j5nRWBNahIIjW6YLDYKw/7bF6S1pV0DQkHa6GEc4qxVSI/UQdxpUaABDjKXbWe2o5QCU1SE085O
	Ad5ImwTO/L1CCq8X0S/IYNDgeXJELKF6KLxDGAbYv1gesjufMSEprd+eu1Uoys0KVzy9gh2Bcgi
	KkycIN7h7MhN6Smsi1WghmXC9bTNlw5IR75Fh/UxPmfmGPOsgeIYxJE/8ZRxs8JcBYXA9jdexjn
	N7+HOw/0zBeWh1mJifZ0DfwUngG86W2Nzx2ylNwGy0M3+58GpckuDmtceT+pJXH4k7QPo6DQiR9
	0kVc2xNFy3QGjBFM+7XE0v2v2aOV5VB7zIcswf1TA9q8mdhol+6i7wmUTEBSFN1a5HRnFHhwHkM
	+2HP8kwPHMmKJqFE8XnB1M7BwIZVSL2qMpuC9pLjNMe3RgVO7ilYoHZzIJp1oYUis8yyRPpGi2+
	PEzZI+fnh4g9Ji9WsNWTclrx2tYRg==
X-Received: by 2002:a2e:be06:0:b0:3c3:ec5a:60e9 with SMTP id
 38308e7fff4ca-3c3ec5a62c8mr53144801fa.19.1798673733862; Wed, 30 Dec 2026
 15:35:33 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228104533.54009-0-xiedada@xiedada.net> <20261228104533.54009-1-xiedada@xiedada.net>
In-Reply-To: <20261228104533.54009-1-xiedada@xiedada.net>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Thu, 31 Dec 2026 00:35:22 +0100
X-Gm-Features: Aa3M54rwt94ZMm1KYYEGADyVTtDTwUgpQRjooz_mZg3xJDQa7lUKrKlMS8cjZo4
Message-ID: <CAHB2gtTd7JCHWG3MCLe3KzoXzGapYXpXP57MBYKAxcjaWN0eQg@mail.gmail.com>
Subject: Re: [PATCH v5 1/1] ALSA: hda/conexant: Fix speaker and headphone
 routing on Huawei MateBook 16s
To: Xie Youtian <xiedada@xiedada.net>
Cc: tiwai@suse.com, perex@perex.cz, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, qbarabanov@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 3:46=E2=80=AFAM Xie Youtian <xiedada@xiedada.net> w=
rote:
>
> On the Huawei MateBook 16s with an SN6140 codec, the speaker amplifier
> on pin 0x17 and the headphone jack on pin 0x16 share the analog output
> line of pin 0x16.  Pin 0x17 ignores its own connection select and follows
> pin 0x16.  The headphone tap is enabled only while GPIO1 is driven low.
> The EAPD of pin 0x17 gates the speaker amplifier.
>
> Set the pin configuration explicitly for both pins.  Pin 0x16 is HP out
> with presence detect and pin 0x17 is an internal speaker.  The generic
> parser registers the jack and builds the headphone and speaker paths.

Thanks for CCing me and working on this.

On the CREF-XX the BIOS defaults are 0x03211040 for pin 0x16 and
0x91170110 for pin 0x17, so the parser sees a headphone jack with
presence detect and an internal speaker there already.  Is that
different on the CREFG-XX?

> The automute hooks select the shared DAC, GPIO1 and the EAPDs:
>
>  - 0x16 CONNECT_SEL =3D DAC 0x10 for the headphone, DAC 0x11 for the spea=
ker
>  - GPIO1 low for the headphone, high for the speaker
>  - 0x17 EAPD off for the headphone, on for the speaker
>
> dynamic_eapd prevents cx_init() from turning the speaker EAPD back on.
> The ALSA UCM profile disables Auto-Mute Mode and selects the output with
> the playback switches, so the quirk installs hp_automute_hook.  That hook
> calls the generic HP automute helper to update hp_jack_present, then
> applies the routing.

This is the one case where our patches behave differently.
With a headphone plugged in, the user can still select the speaker,
e.g. in the GNOME sound settings.
UCM then mutes the headphone DAC 0x10 and unmutes the speaker DAC 0x11.
If the routing follows the jack only, pin 0x16 stays connected to DAC 0x10 =
and
the speaker EAPD stays off, so I'd expect no sound at all.
That is why my patch follows the switches.
Could you check what happens on your machine?

> This follows the approach Takashi asked for in the v4 thread.  Tell the
> parser the truth first and add only the GPIO1 bit that the parser
> cannot know.  Christoph's v2 solves the same machine and samples the DAC
> mute states and wraps the playback switches.  This version needs no
> switch wrapper and no mutex because the routing follows the jack state
> and the parser's automute path.
>
> Readback on the unit verified the routing.  Without a headphone,
> 0x16 CONNECT_SEL is 1, GPIO1 is high and the 0x17 EAPD is on.  With a
> headphone, 0x16 CONNECT_SEL is 0, GPIO1 is low and the 0x17 EAPD is off.
> A static connection list cannot express the GPIO1 and EAPD gating, so
> the small automute hook is required.
>
> As reported by Christoph for his v2, the speaker can remain audible for
> about 40 ms when a headphone is plugged in because the codec reports the
> jack late.
>
> The CREF-XX PCI SSID 19e5:3e5f is covered as reported by Christoph.
> Codec SSIDs 0x3292 through 0x3294 come from the vendor driver's shared
> configuration and are untested.  Only the CREFG-XX with codec SSID
> 19e5:3291 was tested here.
>
> Tested on the CREFG-XX with SN6140 under the SOF driver.  Tests covered
> module load with and without a headphone, hotplug during playback in
> both directions with PipeWire and bare ALSA, and suspend/resume.  The
> legacy snd_hda_intel path was not tested because this platform selects
> SOF through snd-intel-dspcfg.
>
> The problem analysis and initial patch draft were assisted by an AI
> coding assistant.  The submitter reviewed the code, understood it,
> verified the hardware behavior above and takes responsibility for this
> submission.
>
> Signed-off-by: Xie Youtian <xiedada@xiedada.net>
> Cc: Christoph M=C3=BCllner <christophm30@gmail.com>
> Cc: Dmitriy Barabanov <qbarabanov@gmail.com>
> Link: https://github.com/geniusinsanity/huawei-matebook16s-speaker-fix
> ---
>  sound/hda/codecs/conexant.c | 56 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 56 insertions(+)
>
> diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
> index 5b5250043..9ae49dc3d 100644
> --- a/sound/hda/codecs/conexant.c
> +++ b/sound/hda/codecs/conexant.c
> @@ -315,6 +315,7 @@ enum {
>         CXT_FIXUP_ACER_SWIFT_HP,
>         CXT_FIXUP_HUAWEI_MATEBOOK_HP,
>         CXT_FIXUP_MATEBOOK14_SN6140,
> +       CXT_FIXUP_MATEBOOK16S_SN6140,
>  };
>
>  /* for hda_fixup_thinkpad_acpi() */
> @@ -888,6 +889,52 @@ static void cxt_fixup_matebook14_sn6140(struct hda_c=
odec *codec,
>         cxt_mb14_route_unmute(codec);
>  }
>
> +/* Huawei MateBook 16s (SN6140): pin 0x17 ignores its own connection sel=
ect
> + * and follows pin 0x16, so both outputs share one DAC at a time.  The
> + * headphone tap is enabled only while GPIO1 is low.
> + */
> +static void cxt_mb16s_select_output(struct hda_codec *codec)
> +{
> +       struct conexant_spec *spec =3D codec->spec;
> +       bool hp =3D spec->gen.hp_jack_present;
> +
> +       snd_hda_codec_write(codec, 0x16, 0, AC_VERB_SET_EAPD_BTLENABLE, 0=
x02);
> +       snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE,
> +                           hp ? 0x00 : 0x02);
> +       snd_hda_codec_write_cache(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL=
,
> +                                 hp ? 0x00 : 0x01);

A small thing: when going to the speaker, the speaker EAPD is turned on
while pin 0x16 is still connected to the headphone DAC.
Turning it on after the connection select and GPIO1 might avoid a short bli=
p.
I got a similar remark from the review bot about the order in my patch.

I'm not sure if it is worth supporting selecting the speaker with the
headphone plugged in.
I'm fine with either patch as long as these machines get sound.
Let me know if I can help.

Thanks,
Christoph


> +       snd_hda_codec_set_gpio(codec, 0x02, 0x02, hp ? 0x00 : 0x02, 0);
> +}
> +
> +static void cxt_mb16s_automute(struct hda_codec *codec)
> +{
> +       snd_hda_gen_update_outputs(codec);
> +       cxt_mb16s_select_output(codec);
> +}
> +
> +static void cxt_mb16s_hp_automute(struct hda_codec *codec,
> +                                 struct hda_jack_callback *jack)
> +{
> +       snd_hda_gen_hp_automute(codec, jack);
> +       cxt_mb16s_select_output(codec);
> +}
> +
> +static void cxt_fixup_matebook16s_sn6140(struct hda_codec *codec,
> +                                        const struct hda_fixup *fix, int=
 action)
> +{
> +       struct conexant_spec *spec =3D codec->spec;
> +
> +       switch (action) {
> +       case HDA_FIXUP_ACT_PRE_PROBE:
> +               snd_hda_codec_set_pincfg(codec, 0x16, 0x03211020);
> +               snd_hda_codec_set_pincfg(codec, 0x17, 0x90170110);
> +               spec->gen.automute_hook =3D cxt_mb16s_automute;
> +               spec->gen.hp_automute_hook =3D cxt_mb16s_hp_automute;
> +               spec->dynamic_eapd =3D true;
> +               break;
> +       }
> +}
> +
>  /* ThinkPad X200 & co with cxt5051 */
>  static const struct hda_pintbl cxt_pincfg_lenovo_x200[] =3D {
>         { 0x16, 0x042140ff }, /* HP (seq# overridden) */
> @@ -1149,6 +1196,10 @@ static const struct hda_fixup cxt_fixups[] =3D {
>                 .type =3D HDA_FIXUP_FUNC,
>                 .v.func =3D cxt_fixup_matebook14_sn6140,
>         },
> +       [CXT_FIXUP_MATEBOOK16S_SN6140] =3D {
> +               .type =3D HDA_FIXUP_FUNC,
> +               .v.func =3D cxt_fixup_matebook16s_sn6140,
> +       },
>  };
>
>  static const struct hda_quirk cxt5045_fixups[] =3D {
> @@ -1256,6 +1307,11 @@ static const struct hda_quirk cxt5066_fixups[] =3D=
 {
>         SND_PCI_QUIRK_VENDOR(0x17aa, "Thinkpad/Ideapad", CXT_FIXUP_LENOVO=
_XPAD_ACPI),
>         SND_PCI_QUIRK(0x19e5, 0x3289, "Huawei Matebook", CXT_FIXUP_HUAWEI=
_MATEBOOK_HP),
>         SND_PCI_QUIRK(0x19e5, 0x329e, "Huawei MateBook 14", CXT_FIXUP_MAT=
EBOOK14_SN6140),
> +       SND_PCI_QUIRK(0x19e5, 0x3e5f, "Huawei MateBook 16s", CXT_FIXUP_MA=
TEBOOK16S_SN6140),
> +       HDA_CODEC_QUIRK(0x19e5, 0x3291, "Huawei MateBook 16s", CXT_FIXUP_=
MATEBOOK16S_SN6140),
> +       HDA_CODEC_QUIRK(0x19e5, 0x3292, "Huawei MateBook 16s", CXT_FIXUP_=
MATEBOOK16S_SN6140),
> +       HDA_CODEC_QUIRK(0x19e5, 0x3293, "Huawei MateBook 16s", CXT_FIXUP_=
MATEBOOK16S_SN6140),
> +       HDA_CODEC_QUIRK(0x19e5, 0x3294, "Huawei MateBook 16s", CXT_FIXUP_=
MATEBOOK16S_SN6140),
>         SND_PCI_QUIRK(0x1c06, 0x2011, "Lemote A1004", CXT_PINCFG_LEMOTE_A=
1004),
>         SND_PCI_QUIRK(0x1c06, 0x2012, "Lemote A1205", CXT_PINCFG_LEMOTE_A=
1205),
>         SND_PCI_QUIRK(0x1d05, 0x3012, "MECHREVO Wujie 15X Pro", CXT_FIXUP=
_HEADSET_MIC),
> --
> 2.56.1
>
