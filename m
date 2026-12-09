Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791849;
	b=FkAm5VLyugzztifUzDreLRGQfTwnvTmATItJKlSU2NQ2W/3D8xgV9gd9ZgANkaWmqtR5
	 20FhPFLxZaqEkuXzYa+ob3BvGD0xLHV0I5Ovs34cmOTiRsjLQwjoCEdjEw+7iw2G3N4Sp
	 VwA/2OBBbC2rE3oW6gcC7tmr8Mi1baPrJr4p7AuWpjyQRE3fY36pefknQru5moyEc7mIM
	 fQRfXsNvaoq6rE9IaN8NyAObMKRBVJeM+PStug7UmeEtE/YWoyhnmQF9ZEs/mt0tHSbFe
	 yeBj+2oevNMxzt+GIV8JehT9aJLjjGCR+EvEmBhUPQcqphxAJXhLuK0YECMrjmBm1QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lmSMOXxQkAs2n3qhe0z/jUFu4yeOgzp3gVTOQDkz75A=;
	b=0vwU56M8yl05EWWGdsPYwP6+YT7omzabZBvK3KgkjLYUAigI3Rq9uhJVZZnIW2bmwaWZ
	 lGm/6IZj2wnuu1rS0RgSXMpxa02c6GcpBKPpmfbWWdTJPY7ZgkttYgXHSMD3+KS0ZVV2h
	 RiPPp+tC3hDOyth4trGDQyPQyVX49W/JR4R0/OIqsAP3XQLxEJaYSzH/DVRDuTa/NIt4e
	 IUQjvl0GUjcUTsvs1NoXL7lZ5TNWN2k3Mxe6RPLpniMd80KKEjWD017cqkuTYPRx3A6bf
	 lDhl/xQ8bRQZOj33811VWW1qshpg7DhJfGTfSYIfE+KG5FJarJaWC5N4TXF9XQeDg2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyeqMYHn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD1A606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 04:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyeqMYHn
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso4450695e9.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 20:50:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791847; cv=none;
        d=google.com; s=arc-20260327;
        b=VN5mw1zb9jT+Nv6533siw0mGjdXNHfI9NGuk8vGixCzb5veUVzQRqM9yV8gRJuwcbl
         rrGY7MKXAYhTau6sTSIv4ByGTz+seoWnGKlyx1ZGCsQzZB4hP0+N8CMDxDIiLQK3MqmM
         Qr60/NzYD6isMACHabQ9eOWNoyJUkJ6j2oR1vpCE/1sSGIwXGsOkcmTj284uwseV1cAu
         HWcrLESsZUEyOgJ17Ypmg3oGgDPEVR5OcwfcyK2xNQ4BooSIM+D8IxHzwr4yVlb6MvNC
         U609svO1PnUb6z5heRwiRB3IQJIWjfM5sjb2zT4zqeYbXOT1eyBDI01S1kx9kjU1vEQO
         74Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lmSMOXxQkAs2n3qhe0z/jUFu4yeOgzp3gVTOQDkz75A=;
        fh=c/Va38JwtPvgfKayl+zkVoF5ngr7yLDZsVAOplxT9aI=;
        b=YIcG0pR7kkI+xVZSoIbrkIO/Lq9fftwBYoO/fgjzAl5z0Jwvt8um8XP7DQng5EUgwm
         vDEkBya1N10HZGvfU1kHD0ZD39UaLGid1h8rcSPPO7c/akW9+DCg9hgqJ3onaI8SFh01
         6wllazl66EGg5RwQN88Esl1WbuslTLSA6izc2mVM2tCemsl0mwTips+2EI3eQn6baSOQ
         4k7ithDw15Kv+Q3XvWxiyxV2G3cTGLW9inPjGrCchU36P1j9TAJaK8G6T+GO6e/jMljs
         lFnjIlX4Y74ZwLay4EfV/gUxD5jz+K1tM3Qpfjad//zFFHQOE4OwOePU0GEd2BO9Q+dX
         FAxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791847; x=1797396647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lmSMOXxQkAs2n3qhe0z/jUFu4yeOgzp3gVTOQDkz75A=;
        b=DyeqMYHnRpOrO2KkoIeUbm9OxdoHaJVUARHCPp2udOCR4lLE2JOXsJMSHAmXb4Oigh
         G4VXRs+labcHZFtS2knGGzBbT+FZxaNqVowWFR6M9Ll4HEXdNm8v+w4oV9FWkAAs0Hr7
         lWo/whlK6UkTM3TkG0tflM8iGbEktj4PPhIU8Ow11IBiD6R5hQzk8Vv3foXItaofx93e
         PTSUxDyIBsfcqNGQ824yviRzNi+LYXxtOKHESdXLO9+cfGtivNG6xR0B9L9aWKAFJEMG
         FsLYogtdY7N4KLqPYuJncAHk9DUkv7w7bQjkVyQHhIF+VMtiFRqpEZNozypJi/NBpj/x
         ulpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791847; x=1797396647;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lmSMOXxQkAs2n3qhe0z/jUFu4yeOgzp3gVTOQDkz75A=;
        b=Ge6/APFEfaPRVc/mEsqr6+otAH48Pp8mzjGGhPwJsmChP/FS8FeRitr3C+KtL/i42Z
         1aJgHoF/E3Y2xiLk//EQjiQmUNB1btfPPtfPDJaGYRqYq51fQb38DpjDzptpMh+A8CT2
         Rh/Uwlb0h8lwx58KDe6EmL4t8uMaWNPTeeDA8B9X6ja8kD5vRRPMzXI1RwGeZzX7leqj
         WtkOlCp6uhlERgJdmFitAMmZk4Vkh3cazeoLRdKrYsgen0a45SiL0mQRrmYE3t9XYNa2
         cMr9incEW6WdLumgEHx8m8e4SeSF6wE1vAyjdaGvS70ws5vtqV5uecvY32Lq7bNXTaB/
         ObzQ==
X-Forwarded-Encrypted: i=1; AL+hErEInj+HsbZBSUFoY8sooBzxJACVzZXQY+lElXnMtTqeq/m7BjBZ+uNkEQ63R6xTpPytM0i5FYazZpDBxw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/mFftprGNO9TB7sdddNqlkn+vI02Kfb7CDKKlbSERaoECFVUkS
	j7sBNTSB8kC7YHtpXzkfW4xeVfiDWqKrlmu/5NK01wssSmQSi5vzSGM2vFTBwjIcxUzVJXUV7GG
	U7Nkex4SFVnt6AEjSnpI3E3cuxv8btzWkD52c1sA=
X-Gm-Gg: AZFdTZem7UQ3T4eHVKi8ydFX3elnaJRA3cExtkX+CavkdmGpTnvvklUSW9iVzmbFp/b
	3liGL0EUF8ibQ6Jw8smU2aaTvLXvtZpPojsp/oRZfXZHcgQm2R6Jj3RgZ9svuRxvF5MqqxTW2k6
	s/u4q371FWIqwnvKNhSB9YZGZoZhgT2PyI/FHhUL5SZFMtZOR4ihcCZPq/hqJElblEi6ELc41ds
	t1m9ggabtVLI4Vt3oDds9AcC9RySuPMxITKitpuOknwAg8gGVVCzWnSBQHC9x116wd5rt//rSls
	4pyN3Z6qyLVHgs8n5Vbk6HD62f0qsCs2QFyeJsHNoiQ/8K5qPtBN/C+XPA400bdEiTZ1GdV4giJ
	lJzTJpbNCh9WiIm3JN3pl1Slolos2DKpZAz+GpL5bJy6gXoALqnnkyGWrjFlQK4kQZqPiLnJElv
	qVbrchGr6DukN+yHU=
X-Received: by 2002:a05:600c:8b56:b0:4bb:875b:3d91 with SMTP id
 5b1f17b1804b1-4bc0ed447dfmr28286365e9.30.1796791847323; Tue, 08 Dec 2026
 20:50:47 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208111622.1453-1-shyckless@gmail.com> <20261208111622.1453-4-shyckless@gmail.com>
 <axgJjX47X1tmp0JJ@opensource.cirrus.com>
In-Reply-To: <axgJjX47X1tmp0JJ@opensource.cirrus.com>
From: Wong Steve <shyckless@gmail.com>
Date: Wed, 9 Dec 2026 12:50:34 +0800
X-Gm-Features: Aa3M54reZCTpvkKgcnxmyp-_YThUScE1dEtVHgCX_DXMzd12wE7PGPYB3E2guCU
Message-ID: <CA+X8SdhCFzX7xRaQFy-1sdtb4PvGLUz9pYBheHep9G65+CQfjA@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] ASoC: arizona-jack: Undo the rev A MICD workaround
 when disabling jack detection
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: broonie@kernel.org, lgirdwood@gmail.com, hansg@kernel.org, 
	patches@opensource.cirrus.com, perex@perex.cz, tiwai@suse.com, 
	cezary.rojewski@intel.com, liam.r.girdwood@linux.intel.com, 
	peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com, 
	kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

  On Tue, Dec 08, 2026 at 01:43:00PM +0000, Charles Keepax wrote:
  > Probably nicer to factor out the sequence from
  > arizona_stop_mic() rather than duplicate it.

  Thanks. Looking at it again, the disable path should just call
  arizona_stop_mic(): besides the rev A sequence, it also puts MICVDD
  back into bypass and disables the MICBIAS pin forced on by
  micd-force-micbias, which the open-coded version misses. v4 will do
  that, so there is nothing left to duplicate.

  Thanks,
  Suyua

Charles Keepax <ckeepax@opensource.cirrus.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=888=E6=97=A5=E5=91=A8=E4=BA=8C 21:43=E5=86=99=E9=81=93=EF=BC=9A
>
> On Tue, Dec 08, 2026 at 07:16:20PM +0800, Wong Steve wrote:
> > diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona=
-jack.c
> > index 5e888c40c6e4..72eb8b448194 100644
> > --- a/sound/soc/codecs/arizona-jack.c
> > +++ b/sound/soc/codecs/arizona-jack.c
> > @@ -1444,6 +1444,17 @@ static int arizona_jack_disable_jack_detect(stru=
ct arizona_priv *info)
> >       if (ret < 0) {
> >               dev_err(arizona->dev, "Failed to disable micd on remove: =
%d\n", ret);
> >       } else if (change) {
> > +             if (info->micd_reva) {
> > +                     const struct reg_sequence reva[] =3D {
> > +                             { 0x80,  0x3 },
> > +                             { 0x294, 0x2 },
> > +                             { 0x80,  0x0 },
> > +                     };
> > +
> > +                     regmap_multi_reg_write(arizona->regmap, reva,
> > +                                            ARRAY_SIZE(reva));
>
> Probably nicer to factor out the sequence from
> arizona_stop_mic() rather than duplicate it.
>
> Thanks,
> Charles
