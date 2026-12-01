Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114575;
	b=so/UkzZfG3ENnltGrVxninzgxTLPYB4gE8yK5aIH2qskI7LTgkx14f3XtpkoXo/+F7Eh
	 UjJg4A1hT2sFele5es5OIeGO5076/1hGytEfigk36BYVVhMEaCmYDC5K+PXfaO6HqkcCA
	 KO2YsJZLWEz5c092r43eTWuCY77ah+RLFAYr+ZrjV0nGReYKi6sS4FRrJwBysqi1bzdbP
	 VoO8BOazEL9x3gUuzEQSj10OifCGjyZSR5yL59ODxRDLzKqsq7dBFG3NV1fTFQzA/XSzP
	 5g3mYfwbo9MKn9JIFsg2pO2wBNACf4/38IJlF0iOeS+euygDhtGKSb7aCyQ1ZM2SU6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BIMjvjnpMQwB54GydYm2zhzl6iwLdqxsuko1tU2qNMo=;
	b=P6yNKuVivi3RJiaX7a4vP7qh8w1ivnrChPu34MSPkZYw8watu8h6eDX8+krUd2D6rpuk
	 /YC85pSbB500YtCPcAGNVJlRYMKE39S+0hBGBPwAX026ydbh+fhaVYhyRNbtkBrg2WhrD
	 ML8NuOp6Rg4yepKNMVXmFl1op1F1hSgVI6/PgWSOhvQfMK5qUazq5Z2FD7LQ0IWsssdBU
	 n2nLoXg85Wd0S2FtEkdS/bpJDr8I5dL8FkNZQNN0NxvHTucCetP9x8/dTYLWZA7fX/Wl+
	 EANX9YhErUR3RGyrMns/o6Uyx189aZJ/9j1VUOEOj424FQwCz2twY+OOhe69L1Duywg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=BlilGxHc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741DF606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 08:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=BlilGxHc
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso998846166b.2
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 00:42:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114573; cv=none;
        d=google.com; s=arc-20260327;
        b=Zr0g9mKCUvDFJh72MQ8ljtduijXYXhVdtwi/6HgD7lN60jihV1hyXx6w63Q+b2Aywp
         55p61XWndlQVqm2EHzUWDJBrA4Cc77GRSDNjf58VStCwX5OwpWdC0BCtAwzjDS2GoV+a
         M+61/fHUFkFWashLtF9DKBiXulu2i8jjErW4SeSI57izHZ4OORbnCRh4rGv73z/QdSkt
         abIoK+LZ9clFArnGbpTiDogoM/m3mSNG/LAKK0kyRNBws4jb/QDz3Db4Zit11MAf9zhq
         KpkmePf94uDJUAVvbnecXRU5GR9OPm40pFaM/kdmKbHIoTMvS+w7q+rQTHDuVjSwieu9
         8+0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BIMjvjnpMQwB54GydYm2zhzl6iwLdqxsuko1tU2qNMo=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=BaD92qyV15JfUHaN5P66Qd2SF3DP1CqeEJDVFa6Kfa9ImFUhkEmGJMnZGTTZnN8xoY
         yK6+1UnklxE0woWYW3cQr2CXHsLE2ux/wuoLjphBO+/7TJLiDpQXQ5oodrhHNygiFOF8
         dMhW4dv0syd7lL+RsU0zaHk3AhuaToKkmZ/5w2zFzQe6XRnJErA65XiNWoqUrFMVjMCc
         0E9Z7G9XW/jxVd+1t9IMWWTndSgc0N+ZtdDiDMtlVQcJ2mmvRpefISireTJKB19bT4MD
         QgwG+jLtkkyn6tWLq6xuSDiguQlnqCDCDHi8xy1R0kisFc4QLgmrEHmGHBAdoPC+HhZp
         6P9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796114573; x=1796719373; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BIMjvjnpMQwB54GydYm2zhzl6iwLdqxsuko1tU2qNMo=;
        b=BlilGxHc5s3Tnjw6zvdMQkLG0V0Z2Fww2dHaZE90/Gdxmm593tL6m8blJZ3h0veG/o
         BTqX0mUBVBoTYc5mcY1gBE94yy2l6wJaKep8PdR9+J4MyNqVUC7GtVKdq8+1tIBW9qNH
         7UX30hvV1lB02ENBALOpNKT5ku3m5zkRHEn4ZanAxvduU5l2xTXa5RiCdgMxTDkzxq3J
         srwk2LDPAeSJwSYKftjHW3hQP1cpDjOzRICaWlc2S+WCpfa+vr9jRRUiqzqTeL0Sk5JK
         04C+VeVhzPlPlzMbi/QCYkba6AX88hUAOZz9U+IYafSLBo6Az5Z5eUAeuTwAMuF74GuK
         SntQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114573; x=1796719373;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIMjvjnpMQwB54GydYm2zhzl6iwLdqxsuko1tU2qNMo=;
        b=qkvuhxVa4uNW5JaedoXoRpaO7OQI5Fn/VSYxD7JzXv+IyWb0nCBV18pu78NihnDZit
         gveoyN4jxLf7TiKcdh6aUwWhs7qwyf0VUp9m//mboV23b6F56p10jfUEHZFSrf5gK0iy
         wHCnbuwDFQe4Af7anmN5hIFAVQ4DCLJMlSgc9ePZ9uIq43govlS+Kbta2Nfn6Zof/T7q
         42kvylzzieQORWydB7mp0BsydAAcY51+f/PnXhf0vAA83MBN5Qf0lTwFDsClu45AsXB1
         OQQ0h780v1QfguGVtbWKfk6b5iMKbV90ohNmyWJeHUGNKmZqukDymkFk496oS0zitE3d
         v56A==
X-Gm-Message-State: APuU4Z8fUw3G0SwocwY9x1d8x8okBmmWD25eDZCXVTvF8FrXBcg3UovU
	/igvhulYTO+EryooMOBsB9GQL13s9Ia8leKuQLrhlDXvOxLpMZQlZXuRRRdF/+2G9el/QjcgARR
	VQ2E3/qqDMdxUfsp5JcTOwZ28LuhF/dmNHr4fwPnEUjIXO5kS0HPCHkA=
X-Gm-Gg: AZFdTZf/RN2Rk58zF6yUp8r0qFuyp9AtiBJSdDq2Ml059krNkFSDBmN6+6g/IbwYUjL
	jdXBJJBIs9FCbwajTqGofHLwG6A+4Si3mJz9OwAH7ROmYBXYiiLmy/lDWi+lJaewa+NvdBWOy19
	3AfoNT1gSvtOG+texRPw/SCCakwxzxebw2OtiCufybELeu2nt3b7kkL91RDe/u3pHUO0IVy6s9h
	Bk1kbKGwqUuoLMw+X3xlOXKxAxXQSll1+7c3zX5PCXofIr/BNb50dEK8rOW+FEj++/qG1bzOOUH
	8ApYLRDj2Z4CBytuR2qoaWSPmFvnXzWS+sGKqCUs6wnJXUpVES+5c/sbdQr79KvaG7lq4xbJfc3
	5YXhw6/gr9STlXYroqjUxjgc5iMw7aUQzpptBNxApGEtCtq/Du6xW8YAhZB7ifdzLOSUvcJehiv
	6e0t6/EnaMDIqpulY=
X-Received: by 2002:a17:906:579a:b0:c4d:5820:325e with SMTP id
 a640c23a62f3a-c513a5ecfc2mr2262173966b.13.1796114572833; Tue, 01 Dec 2026
 00:42:52 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-nau8822-gain-boost-v1-1-963846584511@flipper.net> <sashiko-outbox-242842@kernel.org>
In-Reply-To: <sashiko-outbox-242842@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 12:42:44 +0400
X-Gm-Features: Aa3M54p9ydCbrOVYeMGNn1RaFNr76i9HkvaQCy1dtjV2f0lZauEJQHbc49T1Mqw
Message-ID: <CAKTNdwEjXZPxWCeGh7xwpxK0sRstdY6mauU71HDd90J67Bttdg@mail.gmail.com>
Subject: Re: [PATCH] ASoC: codecs: nau8822: add support for speaker gain boost setting
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:31=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] ASoC: nau8822: unshifted value 0x7 in nau8822_i2c_probe() boost
>   update
> - [High] ASoC: nau8822: probe failure in nau8822_i2c_probe() on dummy
>   VDDSPK supply
> - [Medium] ASoC: nau8822: unbalanced regulator enable in
>   nau8822_i2c_probe() error path
> - [Low] ASoC: nau8822: duplicate linux/regulator/consumer.h include in
>   nau8822.c
> --
>
> commit 7be433b1cfde07c405213d2c8857611f51145778
> Author: Alexey Charkov <alchark@flipper.net>
>
> ASoC: codecs: nau8822: add support for speaker gain boost setting
>
> This commit queries the VDDSPK regulator voltage during probe and enables
> the speaker and AUX gain boost bits when the supply exceeds 3.6V.
>
> > diff --git a/sound/soc/codecs/nau8822.c b/sound/soc/codecs/nau8822.c
> > index 17b8ee0ab22c3..1e90e00c99f22 100644
> > --- a/sound/soc/codecs/nau8822.c
> > +++ b/sound/soc/codecs/nau8822.c
> > @@ -10,6 +10,7 @@
> >  //
> >  // Based on WM8974.c
> >
> > +#include "linux/regulator/consumer.h"
> >  #include <linux/module.h>
> >  #include <linux/moduleparam.h>
> >  #include <linux/kernel.h>
>
> [Severity: Low]
> <linux/regulator/consumer.h> is already included a few lines below, so th=
is
> duplicate include can be dropped.

Indeed. It's my IDE playing games, will fix in v2.

> > @@ -1189,7 +1190,7 @@ static int nau8822_i2c_probe(struct i2c_client *i=
2c)
> >  {
> >       struct device *dev =3D &i2c->dev;
> >       struct nau8822 *nau8822 =3D dev_get_platdata(dev);
> > -     int ret, i;
> > +     int ret, i, vddspk;
> >
> >       if (!nau8822) {
> >               nau8822 =3D devm_kzalloc_obj(dev, *nau8822);
> > @@ -1210,6 +1211,11 @@ static int nau8822_i2c_probe(struct i2c_client *=
i2c)
> >       if (ret)
> >               return dev_err_probe(dev, ret, "Failed to get regulators\=
n");
> >
> > +     vddspk =3D regulator_get_voltage(nau8822->supplies[SUPPLY_VDDSPK]=
.consumer);
> > +     if (vddspk < 0 && vddspk !=3D -ENODEV)
> > +             return dev_err_probe(dev, vddspk,
> > +                                  "Failed to get VDDSPK voltage\n");
>
> [Severity: High]
> Does this cause nau8822_i2c_probe() to fail with -EINVAL when vddspk-supp=
ly
> is omitted from the device tree?
>
> devm_regulator_bulk_get() substitutes the dummy regulator when an optiona=
l
> supply is absent, and regulator_get_voltage() returns -EINVAL (not -ENODE=
V)
> for regulators without voltage query operations or a fixed voltage.

Valid, will fix in v2.

> >       nau8822->regmap =3D devm_regmap_init_i2c(i2c, &nau8822_regmap_con=
fig);
> >       if (IS_ERR(nau8822->regmap)) {
> >               ret =3D PTR_ERR(nau8822->regmap);
> > @@ -1231,6 +1237,17 @@ static int nau8822_i2c_probe(struct i2c_client *=
i2c)
> >               goto err_reg;
> >       }
> >
> > +     if (vddspk > 3600000) {
> > +             ret =3D regmap_update_bits(nau8822->regmap,
> > +                                      NAU8822_REG_OUTPUT_CONTROL,
> > +                                      NAU8822_SPKBST |
> > +                                      NAU8822_AUX2BST |
> > +                                      NAU8822_AUX1BST, 0x7);
>
> [Severity: High]
> Does passing 0x7 to regmap_update_bits() leave NAU8822_AUX2BST and
> NAU8822_AUX1BST cleared?
>
> NAU8822_SPKBST, NAU8822_AUX2BST, and NAU8822_AUX1BST are defined at bits
> 2..4 (mask 0x1c), and regmap_update_bits() does not shift val to the mask
> position, so (0x7 & 0x1c) only sets bit 2 (NAU8822_SPKBST).  Passing the
> combined bitmask as val (or using regmap_set_bits()) would set all three
> bits.

Valid, will fix in v2.

> > +             if (ret !=3D 0)
> > +                     return dev_err_probe(dev, ret,
> > +                             "Failed to update gain boost control\n");
> > +     }
>
> [Severity: Medium]
> Does this error return leak the regulator enable reference counts from
> regulator_bulk_enable() earlier in nau8822_i2c_probe()?  Jumping to err_r=
eg
> would disable the bulk supplies on failure.

Valid, will fix in v2.
