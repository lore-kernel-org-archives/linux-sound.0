Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656688;
	b=E4GLw3BCptGcSg7WMTM+efshzxyrNM5iVoRAswCwHNyZqr5ozOh5JGrgvGEcTcgEf/fd
	 sifwUDHkHLOkAhqOJvXajZ0n9TQZS6MDjxmTJ76ouDHOPTF5TwP0hwrJb3SD94AW7rncg
	 stSxZGZNW5Q9Q8QAmT59XsnX1n9Ooqx8E6vZyqj+8w2O0LNUWMuMYW3Gw2Vvu1WITMfYK
	 7ZSnC6uT8BSdoNQWqpOLmXo8Xpaqtlabr1dmy2HYIrPWQ6LAbI2lzBuVQs9pxnSZAH1mB
	 QP7hdHbM9fsoApqW3c3p8fd5kWChqfzqsgjVCvZCdLwfQu6wWLylzVLxjWYMHkUNojw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4HqA7rfkGQWze0q2zKWIQBp95CiZuxwPay4QIJIrsLw=;
	b=4Ah6MoMVMAjpQsdQngMj12TjiXhIsrle3VesulCUmyxKt1c1QQxKi+/SjBIFRKUIgVZp
	 sskJaMrdIlJ3mU+3yelPMrrOpu1GJffYpXUBjwd64Wb0DCNvrLkY4ycdxxxRoZTKM9Ow+
	 5lzbFyDuDO+WrKy2oO48Q9agobmZezs8wmO+Fims/lhcE3e4jwh3Kbcqr1HQ4kwRL9iSs
	 37DhRvMqjI+Z7xMqqUblky/I4v1dQ1Kqx950arpVB4QlJCS2mge8c4svOzms4+e4PLtkO
	 i1PSvRW3tMR5esU/jObmFt/yz/NeFCsMx/X/MsZ2qaKkM2OD+y/Z1hqUPtvXd22ZecQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPD2IcMK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100DE606A691
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100DE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPD2IcMK
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so21313175e9.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 07:18:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796656686; cv=none;
        d=google.com; s=arc-20260327;
        b=dbtb3Em/d5MrU+JbJTYPzzpDBEbJ+6IUCmpgc9cTwGEHC4G2WkGZEnR5c4ZApU1VZv
         7tnW9CtMjNhCK9uEH/ae5ZMn0ptMimN1PO2b6JHbb+wRSrvVuZeRlohxCOKrnGQ21k8Y
         Pp3WGv9KXOIlh8IGKsFgKu2na5vlT7kOyW+V08fpOTFneXzNE/JlLSZwZUPl73j0s+gO
         SsESzHXmMHfj4x/qqzNs+b8R/W7v4x5+8Oi6MuH5z+287CIdd+xFeLgyeBWm6CxHrXQz
         riXMga4Q50B5UBAeNL4MKAX5r5YAtXu1YghQhItHnWCG/FDoSJYcukZNd1SuZMQN5Nem
         uBNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4HqA7rfkGQWze0q2zKWIQBp95CiZuxwPay4QIJIrsLw=;
        fh=tGppzb/R1RJSBxEH1L6DXfEUfV0uo58QP9ftNYZF9oE=;
        b=oMLEALbClz3lv9jL8y6xsdC/vMpldHtXhPUj6yDs7MqzPPYziYNwE8eQNLR7pNo+ek
         aVie6yg9u7jBBdCWHx3DAS9l9t7Xy4LmU1AKjyIwcCHFoQgkxWFIdBAA5XteH2Gpycq4
         PgojM19RhqdPx2I9kJynFMMvp18cm29B7CNElUgv9YeclnQa8+T7rWaCljRCh3BP1n4g
         cAnN4o7SCIXd3kNxf18ZhrvfCUCt26HRzcA7+EQ3VDbJ10B9gCDhfuigoorLoMC7Nq1/
         iNfoc6O3Nz0KG8wwqtjsYJzahOrEF+Q7mdTuTwdwMUI8Y5m0+05G0MMBb2JhcvG35Rcu
         w7ug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656686; x=1797261486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4HqA7rfkGQWze0q2zKWIQBp95CiZuxwPay4QIJIrsLw=;
        b=CPD2IcMKf8bdr6PelgP+8L3qhImi6IYdD3aAQ+s0fJypn3g1MXiGD1dA/PTwZ8u4x+
         G1kUHqSKUWzc8hZ1WhoD9N4LE9gyIkMUab+K9Ng16ygB6/lqg9Ehu3eenSUQOCpF6fzR
         Neu2mygxVTukJWNIrNg+Vq5AHo08VEfICPzHB2rq7BkRZB5iSYA8MywDLMvb41PFlvzk
         QF8HOd6YNpkYMP+6EVpMETyLgRCFbJYmpm+i+aFzIQw+s2LRfkoiVB0nxae4a9/MA2Mw
         lqzIY7L9T+bZh2H1Qeczqh5vL2CoU8/U2llxsCqqeJqSyBSDgT1ELrK91kuL/WSqjHhy
         gT2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656686; x=1797261486;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4HqA7rfkGQWze0q2zKWIQBp95CiZuxwPay4QIJIrsLw=;
        b=S1oNXU88abWdRjEz0S9PuHwhdMqwI5U1NNpWBcA+K68xuzVEmGteEMVcmuYXpMs0lR
         I0t8/4crKKG6dlTnoBIXS5WtaRvkPx+L0p7XxofApG1/MkFqR+dz3PWLILIHzIZUwE0+
         tSbwvNHUVkwc8zyP2xKLqsbEWPRxi/Hu+/incy8AV56TxMukR2+ShjNdxPopQtQrMED2
         lanvxQQqZijrlPehcgN2Q6vvp9P+8EYz02+Pv+4CaxQG72EurRq4Qqz1Xd/IMMQdvnYQ
         fbOEM+C22JSPwMkRHot9yJhFoB7C4+X0Ft00V5Glk7q+WyvxYooLQVlGe7dEv+1tIDfj
         z7qQ==
X-Forwarded-Encrypted: i=1; AL+hErH0Ean2597l52QuY8hrEGoiwRlFAgn3hPnI/wOGzBs8m5lIIi8AqODAyUWNM/OZWhzFwk0/FJ2cvCMrcQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/eb9g8GmcgY2k8zDQMtNi6lo2hFN/W2+UQ/xA0qe5Q+gyNm0O6
	4/Hwogbz8D+VRQg5Sdr9KxsYVmNA5sb82kfFuVXIceSockyoKvCwFHsBQ2HqkkbIWrJegDGOp5J
	ef4TM8AnwPCex5h093vv0dz73hYDucok=
X-Gm-Gg: AZFdTZdw5S5br5bwsgUw4ZYgk8+1ipwPRWGEibA5ttKJyCAZs7X1u1RzGGAwA4eirD1
	HWDiPa0VMEQl5dRoxS/DZuELwWvQkSQkGSjhb7yTf8NC3AiMhSYGIzSjtI4zbu+5sy0LpqMeJGz
	alUkulm4dA0TYghXSxM/lf0XLa8tmz7NHy23fmvvnrAaCQC3SOyUh5h39SBBaOoJe97BMqz0IM6
	HjWluwVd81TGoBMjoxu1BZqI8pfDtaTg713fTkhhA4TI1c1zZQFWd3NaSQ5nd7zh1U9vx9TKoiM
	EAiR/vaIRaxg5q9C/xi4RifHSmChezuOeopjY+Qla1S6eI7BG31Zt0C4UqlHvxQ6+MoJ8x58mtJ
	Xa+cToL4bK38PfMbJhJsuA7cj5xrgsysZwanV6VZio01B42z7Z+jbGoeqClq6yZGXy2qxbvnl6u
	cDA6tX+c6AqY2Ap/0=
X-Received: by 2002:a05:600c:670e:b0:4bb:c507:3d74 with SMTP id
 5b1f17b1804b1-4bbeb8fd385mr204487485e9.30.1796656685754; Mon, 07 Dec 2026
 07:18:05 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-arizona-jack-remove-v2-0-1b6e02205b07@gmail.com>
 <20261207-arizona-jack-remove-v2-2-1b6e02205b07@gmail.com> <41f98fca-a732-40f6-8018-5c3eaedd114a@kernel.org>
In-Reply-To: <41f98fca-a732-40f6-8018-5c3eaedd114a@kernel.org>
From: Wong Steve <shyckless@gmail.com>
Date: Mon, 7 Dec 2026 23:17:52 +0800
X-Gm-Features: Aa3M54pt6tOBAutFX4StktKlcX3P5zuZeWlEmm3vUyzkGqHFnw-DPH01xs7W4Jo
Message-ID: <CA+X8SdiA91br9WSj7GxGbZ69SCcS=mnA4jBrBHw4BDcJ_jPt2w@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] ASoC: arizona: Disable jack detection when the
 component is removed
To: Hans de Goede <hansg@kernel.org>
Cc: lgirdwood@gmail.com, broonie@kernel.org, ckeepax@opensource.cirrus.com, 
	perex@perex.cz, patches@opensource.cirrus.com, linux-kernel@vger.kernel.org, 
	linux-sound@vger.kernel.org, tiwai@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> So it seems that the correct fix would be to add such exit callbacks
  > to all sound/soc/intel/boards/*.c drivers missing this.
  >
  > Calling arizona_jack_set_jack(component, NULL, NULL); from the codec
  > drivers is NOT the correct thing todo here. Instead the drivers calling
  > snd_soc_component_set_jack(component, foo, NULL); in the first place
  > should be the one doing the cleanup.

  Thanks, that makes sense. v3 will drop the codec changes and add an
  exit callback to bytcr_wm5102 instead.

  I went through sound/soc/intel/boards/*.c: the other drivers already
  clear the jack, in an exit callback or in their remove function. Besides
  bytcr_wm5102, only bytcht_cx2072x never does. Its jack is static, and
  cx2072x_set_jack(NULL) only disables detection without removing the
  jack GPIO it added, so I left it out. I can add an exit callback there
  too if you want.

  v3 keeps 1/2, since set_jack(NULL) goes through
  arizona_jack_disable_jack_detect(). It also fixes two problems Sashiko
  found in it: the HPDET IRQ is now freed last, so no new measurement can
  start while disabling, and the HPDET status latched while the IRQ is
  masked is cleared.

  Thanks,
  Suyuan

Hans de Goede <hansg@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=887=E6=97=
=A5=E5=91=A8=E4=B8=80 22:42=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi,
>
> On 7-Dec-26 14:54, Suyuan Wang via B4 Relay wrote:
> > From: Suyuan Wang <stevewong@hust.edu.cn>
> >
> > The wm5102, wm5110, wm8997 and wm8998 codecs start jack detection when
> > the machine driver calls snd_soc_component_set_jack().
> > arizona_jack_enable_jack_detect() then requests the jack, MICDET and
> > HPDET interrupts of the arizona MFD with the codec's struct arizona_pri=
v
> > as the cookie, and keeps the snd_soc_jack pointer in info->jack. Only
> > set_jack(NULL) frees these interrupts and cancels the detection works.
> >
> > Nothing calls set_jack(NULL) on teardown. The component_remove
> > callbacks don't, and neither does bytcr_wm5102, the only machine driver
> > that sets a jack on these codecs. The interrupts belong to the MFD, so
> > they stay registered after the card or the codec goes away:
> >
> > - When the card is unbound, the snd_soc_jack in the machine driver's
> >   private data is freed, but jack detection stays active and can still
> >   report events to it.
> > - When the codec is unbound, its private data, which contains struct
> >   arizona_priv, is freed while the interrupts still use it as cookie.
> >
> > A later headphone plug or unplug can then run the handlers, or the
> > works they queue, on freed memory.
> >
> > Before commit 37dbabf14ff6 ("ASoC: arizona: Make the wm5102, wm5110,
> > wm8997 and wm8998 drivers use the new jack library"), jack detection
> > was done by the extcon-arizona driver, which freed these interrupts and
> > cancelled the works in its own remove callback.
> >
> > Disable jack detection in the component_remove callbacks. The component
> > is removed both when the card and when the codec is unbound, and
> > disabling does nothing if no jack is set. When the card is bound again,
> > the machine driver sets the jack again.
> >
> > The codecs register their component with devm, so on codec unbind
> > their platform remove callback runs before the component is removed,
> > and puts the micd-pol GPIO that the jack handlers still use. Register
> > the component explicitly instead, and unregister it first in the
> > platform remove callback. Card and codec unbind then both stop jack
> > detection through component_remove, serialized by the ASoC core, before
> > the codec releases anything else.
> >
> > Found with a static analysis tool and checked by hand.
> >
> > Fixes: 37dbabf14ff6 ("ASoC: arizona: Make the wm5102, wm5110, wm8997 an=
d wm8998 drivers use the new jack library")
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
>
> Since it is sound/soc/intel/boards/bytcr_wm5102.c which calls
>
>         snd_soc_component_set_jack(component, &priv->jack, NULL);
>
> from byt_wm5102_init() it should also call:
>
>         snd_soc_component_set_jack(component, NULL, NULL);
>
> from an exit callback matching the init callback.
>
> The reason why it does not is because I'm pretty sure that the
> soc core code used to call snd_soc_component_set_jack(component, NULL, NU=
LL);
> on component remove / teardown itself in the past so various machine
> drivers did not bother with explicitly calling this.
>
> If you look at all the machine drivers calling set_jack() in:
>
> sound/soc/intel/boards/*.c
>
> then you will see this pattern over and over.
>
> I see in the newer drivers in sound/soc/intel/avs/boards/*.c
>
> that they all define exit callbacks calling:
>
>         snd_soc_component_set_jack(component, NULL, NULL);
>
> So it seems that the correct fix would be to add such exit callbacks
> to all sound/soc/intel/boards/*.c drivers missing this.
>
> Calling arizona_jack_set_jack(component, NULL, NULL); from the codec
> drivers is NOT the correct thing todo here. Instead the drivers calling
> snd_soc_component_set_jack(component, foo, NULL); in the first place
> should be the one doing the cleanup.
>
> NACK since this is not the correct fix.
>
> Regards,
>
> Hans
>
>
>
>
>
> > ---
> > Compile tested on x86_64 (W=3D1, no new warnings). I don't have hardwar=
e
> > with these codecs.
> > ---
> >  sound/soc/codecs/wm5102.c | 12 ++++++++----
> >  sound/soc/codecs/wm5110.c | 12 ++++++++----
> >  sound/soc/codecs/wm8997.c | 12 ++++++++----
> >  sound/soc/codecs/wm8998.c | 12 ++++++++----
> >  4 files changed, 32 insertions(+), 16 deletions(-)
> >
> > diff --git a/sound/soc/codecs/wm5102.c b/sound/soc/codecs/wm5102.c
> > index b52f1d30c3c0..38156a511f38 100644
> > --- a/sound/soc/codecs/wm5102.c
> > +++ b/sound/soc/codecs/wm5102.c
> > @@ -1982,6 +1982,8 @@ static void wm5102_component_remove(struct snd_so=
c_component *component)
> >  {
> >       struct wm5102_priv *priv =3D snd_soc_component_get_drvdata(compon=
ent);
> >
> > +     arizona_jack_set_jack(component, NULL, NULL);
> > +
> >       wm_adsp2_component_remove(&priv->core.adsp[0], component);
> >
> >       priv->core.arizona->dapm =3D NULL;
> > @@ -2117,10 +2119,10 @@ static int wm5102_probe(struct platform_device =
*pdev)
> >       if (ret < 0)
> >               goto err_dsp_irq;
> >
> > -     ret =3D devm_snd_soc_register_component(&pdev->dev,
> > -                                           &soc_component_dev_wm5102,
> > -                                           wm5102_dai,
> > -                                           ARRAY_SIZE(wm5102_dai));
> > +     ret =3D snd_soc_register_component(&pdev->dev,
> > +                                      &soc_component_dev_wm5102,
> > +                                      wm5102_dai,
> > +                                      ARRAY_SIZE(wm5102_dai));
> >       if (ret < 0) {
> >               dev_err(&pdev->dev, "Failed to register component: %d\n",=
 ret);
> >               goto err_spk_irqs;
> > @@ -2145,6 +2147,8 @@ static void wm5102_remove(struct platform_device =
*pdev)
> >       struct wm5102_priv *wm5102 =3D platform_get_drvdata(pdev);
> >       struct arizona *arizona =3D wm5102->core.arizona;
> >
> > +     snd_soc_unregister_component(&pdev->dev);
> > +
> >       pm_runtime_disable(&pdev->dev);
> >
> >       wm_adsp2_remove(&wm5102->core.adsp[0]);
> > diff --git a/sound/soc/codecs/wm5110.c b/sound/soc/codecs/wm5110.c
> > index 34a6ef555530..55f887eb33e5 100644
> > --- a/sound/soc/codecs/wm5110.c
> > +++ b/sound/soc/codecs/wm5110.c
> > @@ -2340,6 +2340,8 @@ static void wm5110_component_remove(struct snd_so=
c_component *component)
> >       struct wm5110_priv *priv =3D snd_soc_component_get_drvdata(compon=
ent);
> >       int i;
> >
> > +     arizona_jack_set_jack(component, NULL, NULL);
> > +
> >       for (i =3D 0; i < WM5110_NUM_ADSP; ++i)
> >               wm_adsp2_component_remove(&priv->core.adsp[i], component)=
;
> >
> > @@ -2480,10 +2482,10 @@ static int wm5110_probe(struct platform_device =
*pdev)
> >       if (ret < 0)
> >               goto err_dsp_irq;
> >
> > -     ret =3D devm_snd_soc_register_component(&pdev->dev,
> > -                                           &soc_component_dev_wm5110,
> > -                                           wm5110_dai,
> > -                                           ARRAY_SIZE(wm5110_dai));
> > +     ret =3D snd_soc_register_component(&pdev->dev,
> > +                                      &soc_component_dev_wm5110,
> > +                                      wm5110_dai,
> > +                                      ARRAY_SIZE(wm5110_dai));
> >       if (ret < 0) {
> >               dev_err(&pdev->dev, "Failed to register component: %d\n",=
 ret);
> >               goto err_spk_irqs;
> > @@ -2509,6 +2511,8 @@ static void wm5110_remove(struct platform_device =
*pdev)
> >       struct arizona *arizona =3D wm5110->core.arizona;
> >       int i;
> >
> > +     snd_soc_unregister_component(&pdev->dev);
> > +
> >       pm_runtime_disable(&pdev->dev);
> >
> >       for (i =3D 0; i < WM5110_NUM_ADSP; i++)
> > diff --git a/sound/soc/codecs/wm8997.c b/sound/soc/codecs/wm8997.c
> > index f4608c1f16bb..f497011c86cd 100644
> > --- a/sound/soc/codecs/wm8997.c
> > +++ b/sound/soc/codecs/wm8997.c
> > @@ -1077,6 +1077,8 @@ static void wm8997_component_remove(struct snd_so=
c_component *component)
> >  {
> >       struct wm8997_priv *priv =3D snd_soc_component_get_drvdata(compon=
ent);
> >
> > +     arizona_jack_set_jack(component, NULL, NULL);
> > +
> >       priv->core.arizona->dapm =3D NULL;
> >  }
> >
> > @@ -1166,10 +1168,10 @@ static int wm8997_probe(struct platform_device =
*pdev)
> >       if (ret < 0)
> >               goto err_jack_codec_dev;
> >
> > -     ret =3D devm_snd_soc_register_component(&pdev->dev,
> > -                                           &soc_component_dev_wm8997,
> > -                                           wm8997_dai,
> > -                                           ARRAY_SIZE(wm8997_dai));
> > +     ret =3D snd_soc_register_component(&pdev->dev,
> > +                                      &soc_component_dev_wm8997,
> > +                                      wm8997_dai,
> > +                                      ARRAY_SIZE(wm8997_dai));
> >       if (ret < 0) {
> >               dev_err(&pdev->dev, "Failed to register component: %d\n",=
 ret);
> >               goto err_spk_irqs;
> > @@ -1191,6 +1193,8 @@ static void wm8997_remove(struct platform_device =
*pdev)
> >       struct wm8997_priv *wm8997 =3D platform_get_drvdata(pdev);
> >       struct arizona *arizona =3D wm8997->core.arizona;
> >
> > +     snd_soc_unregister_component(&pdev->dev);
> > +
> >       pm_runtime_disable(&pdev->dev);
> >
> >       arizona_free_spk_irqs(arizona);
> > diff --git a/sound/soc/codecs/wm8998.c b/sound/soc/codecs/wm8998.c
> > index 9eb82d46346c..758f50ae145c 100644
> > --- a/sound/soc/codecs/wm8998.c
> > +++ b/sound/soc/codecs/wm8998.c
> > @@ -1301,6 +1301,8 @@ static void wm8998_component_remove(struct snd_so=
c_component *component)
> >  {
> >       struct wm8998_priv *priv =3D snd_soc_component_get_drvdata(compon=
ent);
> >
> > +     arizona_jack_set_jack(component, NULL, NULL);
> > +
> >       priv->core.arizona->dapm =3D NULL;
> >  }
> >
> > @@ -1382,10 +1384,10 @@ static int wm8998_probe(struct platform_device =
*pdev)
> >       if (ret < 0)
> >               goto err_pm_disable;
> >
> > -     ret =3D devm_snd_soc_register_component(&pdev->dev,
> > -                                           &soc_component_dev_wm8998,
> > -                                           wm8998_dai,
> > -                                           ARRAY_SIZE(wm8998_dai));
> > +     ret =3D snd_soc_register_component(&pdev->dev,
> > +                                      &soc_component_dev_wm8998,
> > +                                      wm8998_dai,
> > +                                      ARRAY_SIZE(wm8998_dai));
> >       if (ret < 0) {
> >               dev_err(&pdev->dev, "Failed to register component: %d\n",=
 ret);
> >               goto err_spk_irqs;
> > @@ -1407,6 +1409,8 @@ static void wm8998_remove(struct platform_device =
*pdev)
> >       struct wm8998_priv *wm8998 =3D platform_get_drvdata(pdev);
> >       struct arizona *arizona =3D wm8998->core.arizona;
> >
> > +     snd_soc_unregister_component(&pdev->dev);
> > +
> >       pm_runtime_disable(&pdev->dev);
> >
> >       arizona_free_spk_irqs(arizona);
> >
>
