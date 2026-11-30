Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029148;
	b=cRM0sui601wW/czXoRyqyRRBJxZpIBEVzUdairekMs/MC/2dpE274ekqKZQEewUcH06/
	 goPTBEzo3/+nijhVbsnl/FBlVo7ETLCUxaVqiD38KVjwn1WbTC96kJrZpcEaxMgrnKwGg
	 XAf1GX2bqs0cIUHibj5SRZYdkLZd+TWxEh2Qw6y9qKANad35B6TJI6dP3hiyDlk3TzZoa
	 8JYwwbYTPokmjbXTl/2CQC21kIAK9oj6OEfF/aGn+wX9SNfP+bSkaUeK3Eb04E4YWkO9J
	 dGAti36hdT7z9SOPp35tifImA0vpVBcEjFiJxYuiHunHF3FkYuyqxUr5xmENARXMfFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mIyqclugtGN99S7D4wfXWA3Tyrnq0IZwVebqS8CiCnw=;
	b=XTngWim1zjiosU9F0wUtARdQY2HrC776rQIIJTJVtXqPM3TtjZMGo9O1r7nNHYGpybEE
	 QQRt9C1Gzl1qBGNC80/+AUWRkxndnEK7qeSf0A/DK3ChJkhXiI+t9JIW2Bj6TuMLXQHk+
	 94/c5hFS9v426Cdv7MaGpLc7f4ZEU81XdCBky6ralkXNpp6xEsdOgtTOsgG7SzPmWHHW6
	 WpVRM3XlgQS7KMvWpX9bdCKpzQmu7ot+Yy8nlEfn+cJfagfnFKTOyElEO4fK6Aa6DYQHV
	 jJvwSy2m9q5LO93wB/sKaz30x6da9pWfIRSJxXhgE0HM5ZDFUMh1Kjngl6M0VhIaqRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKDRQEpj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A87606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A87606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKDRQEpj
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b88b74e54eso12315110a12.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 00:59:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029146; cv=none;
        d=google.com; s=arc-20260327;
        b=TDDHGekfc9E6xL7Bcgiyzg/fPkrQMAcxPDPl3Sa6mmtRo48Rn2ehSt9+VCFU6xWCfD
         yL+ndV8KnqMBLvHm4/5DtdWUq51RQrxZ6hpVc36LWl/GPAuCgv9+MCaHD6jlriI5nPcL
         vB0zf5Y2p9YLWBr3Zds7mlP4j5iyU80h3DLUdG9ASflboxIncn3Z4ta/Bf0eGChxB/T0
         DRb2n1jLLbUQgPkS+Wl+3ezMHKqEeBHKzpGfu/j0rYkPbKHbRe8Ty6tbrGcLpi1hiJmY
         jaKgLa+ZmqMv9v/rRvT1KTNbo9A3M3CEehGjuiA+fimvb9gLsmFBQVuP7VYspRTeTcnp
         AzHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mIyqclugtGN99S7D4wfXWA3Tyrnq0IZwVebqS8CiCnw=;
        fh=LaWmxfVHn/RWZE2pkJmnMEu4fnUNw+b68jPy75AtBUA=;
        b=fMKaUe3PzG/8AJllhnk+CcS/1Y7mYfEdynkd53x0oOk/LUEnI2Cnxq3UAO5Kb23k4K
         LUHTGDpUytN/4z+FC9O3bIxSVMQhxzq4b+1C2W3qMtnvpLbfmzIzLYrFo/RITVw6X71v
         X0qh32HahIlz2lKyV45W1Mo+LaWvfiNHylrUeJ0ozPD0FHUR/cd07FP/2oEbXLHa7V47
         g/v08idHddoVVau9d2aAxuWXf3Pyz23s5/JKnVTXZSPoPE6CoOhOcrXW2NORjKRt3VrP
         TqI7ACgi/0Cb5DGJf+AFwu2rZJImZaGIHFnfH8W+uSEJao957ioMRP4V0XUagWLjhz7z
         ANmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796029146; x=1796633946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mIyqclugtGN99S7D4wfXWA3Tyrnq0IZwVebqS8CiCnw=;
        b=bKDRQEpjXUP1yR7xOZsBYAli4T9CfltWFmkyFIbWuue41euVHZpY3sdChSoqZD0/9z
         qa95BER4FsPlNdW/QwfiSRc0TGCybksAbjXbr+eYA6n/e4v2YSXIPETn01qRXYziai+j
         BTY8JzDD9gPR0f6sJsLTR/N0EuYQDpNQzgRgYoZq4VjcWqQ19VVr5S1tRGCk40h1a8/N
         XjFXr5LZTmBaOE0JuJEXslp/t212lsf2mlsmJoko1U29bqIX2O0sEwO4vt2tqxXabttu
         lF5RcQbo6cyWzTDO/bWQ/G951vW5cEE9sL+QEGGy0qK+NIiJLtrV+sy/yDe1qyOkIfNr
         0cUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029146; x=1796633946;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mIyqclugtGN99S7D4wfXWA3Tyrnq0IZwVebqS8CiCnw=;
        b=lGfUq6nijYhNUpIp+gNY5yNiGJ5XyyapYUFrYMQ+6loojEP7mDRgERWIYElRYwmIvP
         Apl1QuYlHhKvArNptU6rB0knqknzZY2mFOIDFrETuDgWCyqnubh+DL/LzhFhNa5PlbT/
         lKu+oium0SuRa/HyH9eOxj8GatIFwJGitoP8O5qcJIsktDbM1YP7oAX9Gp8u+ydG7Nd3
         UP+TyKnHde5NDqr/BY6yrcT/6xl3pi7uhsxxjUGDKSvEiMwq+WZ4zNwwHA7JINmODY80
         rQNqUl49lzzfjI0N5yUQu9csgs4i82thOfhZpuDEl36y/aqHmQ5Fs+h1hDqDzdbD+eeE
         0ymg==
X-Forwarded-Encrypted: i=1; AL+hErG72tRbFR8Zxj+TgvmM7JSVRU4eg77ClxDJov+ylLgIb+JusTJ4kfMY63FQBXMB/pqaOc7RNSRK226yVw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8qDTsa4GHbRWszP5KO8Lm1zU59CvLa0VhI6XWZmPQ+zdGXD3VR
	9KZIN+UMtMp4EyUXuP0gs+I9j8DBpkuGqSaaiG31MDpPpE36W9iuQ5F02+KORVWPEn2SNX49yNk
	IlfJ0tDXywhDZE7zo2uS6ee2fIF+0y9Y=
X-Gm-Gg: AZFdTZfCQZZbOmvnQytY/OgCLbjr9ibwQpUHn5MyLn4NYUX8vrlJinBGXLRWmETUyev
	1qYQeA1U98A1wQgAWah5WOJcQC1Dju4V9fcrCSlz1gagKH5DSFfs00K8AnYvi5Yaa83/d42030J
	L0Gcft/JoH0uRjA/qPSpG7kkZ9mVH19nGhdVz7Lhncvfcs62XM1+fI2SxVveeb+7qnfRXCgINOW
	BMQ3fpDcpVstGEuocYuXyXu9seenBvmsDZ+06oC+Dl+RjR2fWnJ5fTQ/CDZ3sw4TsVtreVD1Bx4
	Xcmq4JiCPc9DfRJs+PzwDJdlUkq19MlXc5bpmI1s3WRz/pYLu1yrpuVRQb+WKvzHmg8om50Ge4U
	t7JlppoirPRk62AP5PjL54dLw7vvJBUc6hVOUfDlk0wW9OvY3VzdhMbHGwZk=
X-Received: by 2002:a17:906:3e1b:b0:c50:93b6:52ed with SMTP id
 a640c23a62f3a-c513aab27ccmr1836580066b.40.1796029146446; Mon, 30 Nov 2026
 00:59:06 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130080038.789541-1-lijun01@kylinos.cn> <1441643b-65f4-4665-af7b-51b89e297ef3@loongson.cn>
In-Reply-To: <1441643b-65f4-4665-af7b-51b89e297ef3@loongson.cn>
From: Binbin Zhou <zhoubb.aaron@gmail.com>
Date: Mon, 30 Nov 2026 16:58:54 +0800
X-Gm-Features: Aa3M54qPzJ7rfzdZeSSBd2_zjhtyjBPaOT55HK0U72LJnlwqeMtNUxwotRe52yU
Message-ID: <CAMpQs4LpokLoEX8Q+2Cx_ev6JJPqHis3KEnQOCSS=Y9Xp9YWPA@mail.gmail.com>
Subject: Re: [PATCH v2] ASoC: loongson: Check sysclk in hw_params
To: Binbin Zhou <zhoubinbin@loongson.cn>
Cc: Li Jun <lijun01@kylinos.cn>, lgirdwood@gmail.com, broonie@kernel.org, 
	perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 4:39=E2=80=AFPM Binbin Zhou <zhoubinbin@loongson.cn=
> wrote:
>
> Hi Jun:
>
> Thanks for your patch
>
> On 2026/11/30 16:00, Li Jun wrote:
> > loongson_i2s_hw_params() uses i2s->sysclk as a divisor when computing
> > the bclk and mclk ratios, so a zero sysclk would cause a division by
> > zero.
> > Return -EINVAL before the revision switch when sysclk is zero.
> >
> > Fixes: d84881e06836 ("ASoC: Add support for Loongson I2S controller")
> > Signed-off-by: Li Jun <lijun01@kylinos.cn>
> > ---
> > changelogs:
> > --add Fixes message.
> > ---
> >   sound/soc/loongson/loongson_i2s.c | 5 +++++
> >   1 file changed, 5 insertions(+)
> >
> > diff --git a/sound/soc/loongson/loongson_i2s.c b/sound/soc/loongson/loo=
ngson_i2s.c
> > index 438bbae0888f..76741ec139fe 100644
> > --- a/sound/soc/loongson/loongson_i2s.c
> > +++ b/sound/soc/loongson/loongson_i2s.c
> > @@ -73,6 +73,11 @@ static int loongson_i2s_hw_params(struct snd_pcm_sub=
stream *substream,
> >       u32 mask;
> >       u32 val =3D 0;
> >
> > +     if (!sysclk) {
> > +             dev_err(i2s->dev, "invalid sysclk\n");
> > +             return -EINVAL;
> > +     }
> I think this check is unnecessary.

Of course, this is based on my analysis of the code path.
If you encounter a division-by-zero error in a specific environment,
please let me know, and I=E2=80=99ll work with you to reproduce it and conf=
irm
the issue.

> Based on the function call path:
> loongson_card_hw_params() --> loongson_i2s_set_dai_sysclk()
> it is clear that the check for `ls_card->mclk_fs` in
> `loongson_card_hw_params()` is sufficient[1].
>
> [1]:
> https://elixir.bootlin.com/linux/v7.3/source/sound/soc/loongson/loongson_=
card.c#L139
> > +
> >       switch (i2s->rev_id) {
> >       case 0:
> >               bclk_ratio =3D DIV_ROUND_CLOSEST(clk_rate,
>
> --
> Thanks.
> Binbin
>

--=20
Thanks.
Binbin
