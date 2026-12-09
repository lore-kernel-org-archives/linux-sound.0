Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849918;
	b=ijJRYRdLurrxjHGkfirbyI+U0ZFDYV3VArH1s3rTKLOJ/W9nDiTuqIjdNlhcJfVqYVdS
	 iaDmk2Hw7Azb9r53aU38qz23PXVCdryaTjqVP/bC+ks+qPV5pXQPiJufH+6aEZrVc5NHT
	 96uB67TMrwpshw/Dt68K+IUE+YZicTaG64m/dW+82wg9AIqaKXwh8Cto06e3WV/IZjiVI
	 bbNHsIiPgVpYNRgrL4Z0AsM4w7WRsBqIKhSSvcEN6nXXtZ9YQIc1dTor7VvBMPkyNoqxr
	 mlh4GerWoUxwEaoFwV5dBaNegCab5JQ0VOwSw+z7plp0pE/SN+MU3KqwIrWumKGcv0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xbPb9wPrPsfJVgl8aqodW9asjf5LXytmoLdKarGelJk=;
	b=wPTbgut+a28+zKOYAVv0UdH0Srl2iMlr643fVvQWdjjfl0mpl0uTBchDtjfhjnsgsj9h
	 dVLSi53Cfcmar9HpU/a/7NmnAPogpt5YAMdlIeM7oETblhraOkqoLF7mMrKqkKF08tDho
	 ucaQfqkhtLz7J8G8xzH3gZ7+Yva4bgDG4srYMD2TS3qIcfeaQYNSmm5aop4uuutu8Gkdq
	 /qUfLZXn7XnXSUxUZ21OPtmo97xvpj0zwD7RLVimSd/GhBa+SphPlBRb9MG0hfJ2gat9P
	 oL05O+G2M+8roMcHfRtPm1f78g8punmCTdDEIi/kdsFdqsWoO1+mIh5zgh9V/iQ94lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GtL9bEoo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54413606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 20:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54413606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GtL9bEoo
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02ee04378so12695965ad.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 12:58:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849916; cv=none;
        d=google.com; s=arc-20260327;
        b=NXaW0j4ugJggMGZbrnpBiq6sl63WoIpTJunYGz+tRPWh+gGpxWSfUxOZgnkaVNxWeP
         +PRQrDYZNiLHY+ZXskTqByw/s4VL3s2GBQTRR0VbneigR392NYmXxA+adZSV7Zjz3dtK
         BlCq1SKmEy6igLrAUfN/nQ867zXcOSRGXuXHbLwUcgkziTN5rU69w9vr+M4XerMh/jUn
         xg2g13P/OCTFJRzn0+KGxKWmugHdtBKKOiVWum69X40LNF57G6oaA/7trBjdZ9UwYO1Q
         2dk+xYGhs+l0iqBhVle6vGbDLFbyig2kw4G+2hcsLV1ocOhVU6O7cIbYNVhFEJaD3BZD
         /JTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xbPb9wPrPsfJVgl8aqodW9asjf5LXytmoLdKarGelJk=;
        fh=SzhjzbewoeFjyu3uMpZ0ct7yIM6RD6Xkic20eBhH2sQ=;
        b=suydZ3pebgh2SqzpOJ74rR77qSNahrOvHccu9Ib8JaXfFB3Pc5AeT49znW4f+mVEkQ
         N7TIddi7oMUKhMQC5zSfbdHrZzmA5PxGLTJ5oA46re1fVp6c/IGQBe6dmhAYY+RZa3zS
         tU/BlaNFgPSgkeSqGQuLe+jQLcqekc7ySGHKZ849RmEFnqcMz2Ouigl8MR0ZtsATEBWT
         1icv4HdhSNLHnUd3y5WTFIwU/gsG0WFm5/2c24eFEjcy8gCECQgsaG7fPe9ZgYLxB3i1
         l9L8SbceZo3l1E9Ubk7yJHAVzMXrnPNhS+4Iv+zZZ5upKQ+5yIa9fjjWfIotXKzt+jph
         u+7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796849916; x=1797454716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xbPb9wPrPsfJVgl8aqodW9asjf5LXytmoLdKarGelJk=;
        b=GtL9bEoouKFAJZkOX777CLAZ1eiFf1w14f0IpSQEhhTcpPKm7FPrfVH90QVxDBNKwt
         GLgsBhN8wBd9I7e0bM1iKCEHnYeApvT1gQB5pWwmew1hrTlKYxsbGkp4wa3D2ABU2QVc
         QOlDHELfzu05Tq13eHp+GmNo+Jt3wHR5hzDF4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849916; x=1797454716;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xbPb9wPrPsfJVgl8aqodW9asjf5LXytmoLdKarGelJk=;
        b=c42QjIV2pNd5Jm2bvb68H0rKAbf6TBEQmlM6bQ7Bd6+6sSwRcDV6QSYPNNO8r8n2Jl
         2E5Dj6QA/Swg066CnWTwuvE7Mz4W1Oo9ImH/UourAcLgH704zp13IWfT0hIpddKMMAUz
         dCMU+xV3xbdsfvgcKfmtt7+Nb/Kzwp6TJl6OO0bupekzcQF7iYPOHU7b+X0yedx2o2Mu
         Lg1DN4PmkF6Tw9fy/l9lnKG8+PwoNEPcP2TWQxRQX9gBhOqGPzftUMCkKhL8kuCxoRfl
         4It9J47yUVpdd/G27l1S5sU2YikG+gHO0AQl2yoHyYaalI63qi7RVwrqdFy1x4it5/mY
         7W8A==
X-Forwarded-Encrypted: i=1; AL+hErF3Z5a8dO/CGDA+lsGifPcLpQeJgLxb47OtG7bJOdTO//0Vc/SRmnfqkPH1xL0WXX5v+qQO+gKwc1uErA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7KkZ8SMzJAfo/mK7MScYvtcbimbrtVrSLsmSI6h9WrVoV8caK
	1in2r7ee/N7la/DmSR1FbcWOve/nymsy2z/kibRSdRyvbzNaI9h5Xr8zb0ECxFvZBFwaXDTViMj
	/6NQbhPy5XmczqHNwXXKO0AL1p1Xkl/pImaGiW+kv
X-Gm-Gg: AZFdTZc+kY0/DoFnNjpF2Kq/DeacLbMVYB3FrX8NJlzm8+MTJzomKOxmrDCNLIq1CxE
	nOkbNgbV2IkF49pn8TNQ9t0UsB1np7caK3F8ypX+/x9IDVzey3mqMlzWfVRNFxuRKIQtH4zDIky
	loaIj8aTDlZ/dhZf1lQPdwJHX55oLSgSPsMe/XqHdrcB0zzXNDtzsaRDmp7TzI4UVW8kaElKPg7
	/Av4+gmAn8YOKk2buAz06Zud2B9HeYwO1vWPYOXDJb8e717ywDhIGDRpgXyZLLHGSSS94TvQc5r
	/Gt85PLSp9XcKYdwdrvYXaom2uhKvUnj1NoeXGr8TdD4LCGEs7sARzK4iyn2B+xjrMBovsqKCJF
	4hD1S2yUWHW7/YELho8lz24mQFtsdRyGUBHTvPA==
X-Received: by 2002:a17:902:e884:b0:2ed:2856:6442 with SMTP id
 d9443c01a7336-2f42c41c40emr42769235ad.28.1796849916410; Wed, 09 Dec 2026
 12:58:36 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-gauteng-audio-class-set-v3-1-b8310e16c75e@chromium.org> <87y09yc1nb.wl-tiwai@suse.de>
In-Reply-To: <87y09yc1nb.wl-tiwai@suse.de>
From: Steven Kendall <skend@chromium.org>
Date: Wed, 9 Dec 2026 15:58:19 -0500
X-Gm-Features: Aa3M54rGXoA4_C9QWYSAjKRlFlPY_ytURmOWkKYiiykrAeoE7ECTMQQhea-9S_0
Message-ID: <CAB1bpFC7zYpLEazddSqzT+7y2kHu8aKqAONajqGscwyNxfTimw@mail.gmail.com>
Subject: Re: [PATCH v3] ALSA: hda/intel-dsp-config: Override Apollo Lake PCI
 class on Gauteng W3S
To: Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	Bard Liao <yung-chuan.liao@linux.intel.com>, Daniel Baluta <daniel.baluta@nxp.com>, 
	Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>, Mark Brown <broonie@kernel.org>, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sound-open-firmware@alsa-project.org, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the feedback. In version 1 I had this implemented as a PCI
quirk (I believe as you describe), but I received feedback that it
should be moved here. I'm open to implementing it in either location.

On Wed, Dec 9, 2026 at 3:13=E2=80=AFAM Takashi Iwai <tiwai@suse.de> wrote:
>
> On Tue, 08 Dec 2026 22:08:55 +0100,
> Steven 'Steve' Kendall wrote:
> >
> > Gauteng Education Dept MODEL-W3S laptops advertise PCI class 0x040300
> > (HD Audio, no DSP) on the Intel Apollo Lake audio controller
> > ([8086:5a98]) even though the board uses an I2S ES8336 codec with no
> > analog HDA codec and the firmware otherwise sets up the DSP.
> > Consequently both snd_intel_dsp_driver_probe() and SOF's
> > hda_dsp_probe_early() reject the device for DSP use and fall back to
> > the legacy HDA driver.
> >
> > Add a shared snd_intel_dsp_check_pci_class() helper in
> > intel-dsp-config that treats PCI class 0x040300 as 0x040100 on
> > Gauteng W3S Apollo Lake systems without modifying pci->class, and use
> > it from both snd_intel_dsp_driver_probe() and hda_dsp_probe_early()
> > so SOF can claim the device. This fixes internal speaker and
> > headphone audio output but not jack detection.
> >
> > This patch and its initial changelog were generated by Google
> > Gemini during an interactive debugging session given
> > dmesg, lspci, DMI, and ACPI DSDT dumps from Gauteng W3S and MODEL-W3S
> > laptops to diagnose why SOF failed to bind. This change was tested
> > on physical MODEL-W3S hardware.
> >
> > Signed-off-by: Steven 'Steve' Kendall <skend@chromium.org>
>
> Hmm, isn't this better done in the PCI core quirk, instead?
> It's basically a correction of a wrongly reported PCI class.
>
>
> thanks,
>
> Takashi
>
>
> > ---
> > Changes in v3:
> > - Fix Signed-off-by line
> > - Link to v2: https://patch.msgid.link/20261208-gauteng-audio-class-set=
-v2-1-fb62213aa5f1@chromium.org
> >
> > Changes in v2:
> > - Move the DMI quirk out of drivers/pci/quirks.c into
> >   sound/hda/core/intel-dsp-config.c.
> > - Link to v1: https://patch.msgid.link/20261119-gauteng-audio-class-set=
-v1-1-e81d6fd620ad@chromium.org
> > ---
> >  include/sound/intel-dsp-config.h  |  9 ++++++
> >  sound/hda/core/intel-dsp-config.c | 68 +++++++++++++++++++++++++++++++=
++------
> >  sound/soc/sof/intel/hda.c         | 15 ++++-----
> >  3 files changed, 74 insertions(+), 18 deletions(-)
> >
> > diff --git a/include/sound/intel-dsp-config.h b/include/sound/intel-dsp=
-config.h
> > index 34c975910574..ec584227fd98 100644
> > --- a/include/sound/intel-dsp-config.h
> > +++ b/include/sound/intel-dsp-config.h
> > @@ -8,6 +8,8 @@
> >  #ifndef __INTEL_DSP_CONFIG_H__
> >  #define __INTEL_DSP_CONFIG_H__
> >
> > +#include <linux/pci_ids.h>
> > +
> >  struct pci_dev;
> >
> >  enum {
> > @@ -21,11 +23,18 @@ enum {
> >
> >  #if IS_ENABLED(CONFIG_SND_INTEL_DSP_CONFIG)
> >
> > +int snd_intel_dsp_check_pci_class(struct pci_dev *pci);
> >  int snd_intel_dsp_driver_probe(struct pci_dev *pci);
> >  int snd_intel_acpi_dsp_driver_probe(struct device *dev, const u8 acpi_=
hid[ACPI_ID_LEN]);
> >
> >  #else
> >
> > +static inline int snd_intel_dsp_check_pci_class(struct pci_dev *pci)
> > +{
> > +     /* Assume DSP is present when CONFIG_SND_INTEL_DSP_CONFIG is disa=
bled */
> > +     return PCI_CLASS_MULTIMEDIA_AUDIO << 8;
> > +}
> > +
> >  static inline int snd_intel_dsp_driver_probe(struct pci_dev *pci)
> >  {
> >       return SND_INTEL_DSP_DRIVER_ANY;
> > diff --git a/sound/hda/core/intel-dsp-config.c b/sound/hda/core/intel-d=
sp-config.c
> > index f0a44fd111f3..d11fa89c5553 100644
> > --- a/sound/hda/core/intel-dsp-config.c
> > +++ b/sound/hda/core/intel-dsp-config.c
> > @@ -678,9 +678,63 @@ static int snd_intel_dsp_check_soundwire(struct pc=
i_dev *pci)
> >  }
> >  #endif
> >
> > +/*
> > + * Gauteng Education Dept MODEL-W3S laptops report PCI class 0x040300
> > + * (HD Audio, no DSP) on the Apollo Lake audio controller ([8086:5a98]=
)
> > + * even though the Audio DSP (BAR 4), NHLT ACPI table, and I2S ESSX833=
6
> > + * codec are enabled and no analog HDA codec is present.
> > + */
> > +static const struct dmi_system_id dsp_pci_class_quirk_table[] =3D {
> > +     {
> > +             .ident =3D "Gauteng Education Dept W3S",
> > +             .matches =3D {
> > +                     DMI_MATCH(DMI_SYS_VENDOR, "Gauteng Education Dept=
"),
> > +                     DMI_MATCH(DMI_PRODUCT_NAME, "W3S"),
> > +             }
> > +     },
> > +     {}
> > +};
> > +
> > +/**
> > + * snd_intel_dsp_check_pci_class - Check PCI class for Intel Audio DSP=
 presence
> > + * @pci: PCI device
> > + *
> > + * Return: effective PCI class (0x040100 or 0x040380) if DSP is presen=
t,
> > + * -ENODEV if PCI class indicates legacy HDA only (0x040300), or
> > + * -EINVAL for an unrecognized PCI class.
> > + */
> > +int snd_intel_dsp_check_pci_class(struct pci_dev *pci)
> > +{
> > +     u32 class =3D pci->class;
> > +
> > +     if (pci->vendor =3D=3D PCI_VENDOR_ID_INTEL &&
> > +         pci->device =3D=3D PCI_DEVICE_ID_INTEL_HDA_APL &&
> > +         class =3D=3D 0x040300 &&
> > +         dmi_check_system(dsp_pci_class_quirk_table)) {
> > +             dev_info_once(&pci->dev, FW_BUG "Overriding PCI class 0x0=
40300 -> 0x040100\n");
> > +             class =3D 0x040100;
> > +     }
> > +
> > +     /*
> > +      * detect DSP by checking class/subclass/prog-id information
> > +      * class=3D04 subclass 03 prog-if 00: no DSP, use legacy driver
> > +      * class=3D04 subclass 01 prog-if 00: DSP is present
> > +      *  (and may be required e.g. for DMIC or SSP support)
> > +      * class=3D04 subclass 03 prog-if 80: use DSP or legacy mode
> > +      */
> > +     if (class =3D=3D 0x040300)
> > +             return -ENODEV;
> > +     if (class !=3D 0x040100 && class !=3D 0x040380)
> > +             return -EINVAL;
> > +
> > +     return class;
> > +}
> > +EXPORT_SYMBOL_GPL(snd_intel_dsp_check_pci_class);
> > +
> >  int snd_intel_dsp_driver_probe(struct pci_dev *pci)
> >  {
> >       const struct config_entry *cfg;
> > +     int ret;
> >
> >       /* Intel vendor only */
> >       if (pci->vendor !=3D PCI_VENDOR_ID_INTEL)
> > @@ -703,21 +757,15 @@ int snd_intel_dsp_driver_probe(struct pci_dev *pc=
i)
> >       if (dsp_driver > 0 && dsp_driver <=3D SND_INTEL_DSP_DRIVER_LAST)
> >               return dsp_driver;
> >
> > -     /*
> > -      * detect DSP by checking class/subclass/prog-id information
> > -      * class=3D04 subclass 03 prog-if 00: no DSP, use legacy driver
> > -      * class=3D04 subclass 01 prog-if 00: DSP is present
> > -      *  (and may be required e.g. for DMIC or SSP support)
> > -      * class=3D04 subclass 03 prog-if 80: use DSP or legacy mode
> > -      */
> > -     if (pci->class =3D=3D 0x040300)
> > +     ret =3D snd_intel_dsp_check_pci_class(pci);
> > +     if (ret =3D=3D -ENODEV)
> >               return SND_INTEL_DSP_DRIVER_LEGACY;
> > -     if (pci->class !=3D 0x040100 && pci->class !=3D 0x040380) {
> > +     if (ret < 0) {
> >               dev_err(&pci->dev, "Unknown PCI class/subclass/prog-if in=
formation (0x%06x) found, selecting HDAudio legacy driver\n", pci->class);
> >               return SND_INTEL_DSP_DRIVER_LEGACY;
> >       }
> >
> > -     dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if =
info 0x%06x\n", pci->class);
> > +     dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if =
info 0x%06x\n", ret);
> >
> >       /* find the configuration for the specific device */
> >       cfg =3D snd_intel_dsp_find_config(pci, config_table, ARRAY_SIZE(c=
onfig_table));
> > diff --git a/sound/soc/sof/intel/hda.c b/sound/soc/sof/intel/hda.c
> > index 9fc95806697e..42309d632f89 100644
> > --- a/sound/soc/sof/intel/hda.c
> > +++ b/sound/soc/sof/intel/hda.c
> > @@ -760,22 +760,21 @@ int hda_dsp_probe_early(struct snd_sof_dev *sdev)
> >
> >       if (!sdev->dspless_mode_selected) {
> >               /*
> > -              * detect DSP by checking class/subclass/prog-id informat=
ion
> > -              * class=3D04 subclass 03 prog-if 00: no DSP, legacy driv=
er is required
> > -              * class=3D04 subclass 01 prog-if 00: DSP is present
> > -              *   (and may be required e.g. for DMIC or SSP support)
> > -              * class=3D04 subclass 03 prog-if 80: either of DSP or le=
gacy mode works
> > +              * Detect DSP by checking PCI class/subclass/prog-if
> > +              * (see snd_intel_dsp_check_pci_class() for details).
> >                */
> > -             if (pci->class =3D=3D 0x040300) {
> > +             ret =3D snd_intel_dsp_check_pci_class(pci);
> > +             if (ret =3D=3D -ENODEV) {
> >                       dev_err(sdev->dev, "the DSP is not enabled on thi=
s platform, aborting probe\n");
> >                       return -ENODEV;
> > -             } else if (pci->class !=3D 0x040100 && pci->class !=3D 0x=
040380) {
> > +             }
> > +             if (ret < 0) {
> >                       dev_err(sdev->dev, "unknown PCI class/subclass/pr=
og-if 0x%06x found, aborting probe\n",
> >                               pci->class);
> >                       return -ENODEV;
> >               }
> >               dev_info_once(sdev->dev, "DSP detected with PCI class/sub=
class/prog-if 0x%06x\n",
> > -                           pci->class);
> > +                           ret);
> >       }
> >
> >       chip =3D get_chip_info(sdev->pdata);
> >
> > ---
> > base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> > change-id: 20261119-gauteng-audio-class-set-256f769ca134
> >
> > Best regards,
> > --
> > Steven 'Steve' Kendall <skend@chromium.org>
> >
