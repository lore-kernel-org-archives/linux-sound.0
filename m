Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798231440;
	b=hR9xE1MRPnTxh35UYUm74V0DhNHZFAx36MXEkW+dZ0Xs6oXUhzLS2Ifz0SBO4vG972GG
	 uKSk2L0Hxmt/vMS8V6AI1HsnvKpGx2mNiuBUD5GIQPquS7/3V97XH2CmHWGJsqHKP3VOX
	 HogzveovVXJIEcVoy0sDwdIBAdleRWJtdkYs+lshd2TOEKGpJOSdwLku1p2+kBiFoEWPv
	 Fnx4xkGbKHEVOaC7bmLrdFRr+4arNcJ5gRvK/OA45Z/bdzSVA9cnMnOwNKzg4XDWoqrhv
	 NXuqnJGq3C4AJ8mltsHNjhI7n1/+xJXs3WaThjwWfkH1Im1g6jLAvy5r14bWm2qHfRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
	b=jirxooFsb2x+zFFg+bJMx5W6nQ6IRef8je9KlbVwAB3Log69HXLkCytM1pVQBXg0vtkq
	 DP24T89JDZ0FdV/oWB2Y7XHMNLAt+l6xPGd988J5YDX7e4+Xfo3YC7DXVNzqcqFSQ+WxP
	 SyB87K5ENEaS+/qz1RmWLWcuGZz+H0vuC7PP3P74Ps79HtHEVA2Ps7F+DSt9NDzJyxSwN
	 eHxVCi87/JQah0GkXKymTyv5mDeY8G5MM4XUzo2DsfFmo+SjsrAsy7rQDPwWgsdg1dZe+
	 WqHFID8bbbK3WkCuML8JuDANOoPlUqAuRXlnXiKr0ultm71odwq2P0IqBXf/2et8lYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUEgVJCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14D7606A327
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 20:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14D7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUEgVJCa
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a36a4e133eso1774214241.2
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 12:43:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798231438; cv=none;
        d=google.com; s=arc-20260327;
        b=ZDbzCZWEVArTKNb3mjMj5vA3567tHq+X+jYYEr4/qpveUHwoqz6wjPKD+szOo4AEgi
         KJhEBm1VA7wZMtZlvF69Nbj0JoibMeMLPyyUxfoFsImfG/ffffXhVim20XiYe4F7aYjo
         Y7RsmBP+WU2Sp2x/GT5foA3H6BY9DMRdeGrDi7ZxHzhIXBrz4CnrDN7xnjAlF8yPePm5
         VLOZdf2nTm4UfqmYq0q186ItvxBq1OCpZcKtKXCXcxnIS3X8DKjq7AtW3d/Bn586F8hH
         1DklpRwmnonMMMr33Qq3Rc+XosuVMAsvqyZkDKv6vIg6PTDnADjPcXpBfRB3GHusSkmq
         tNiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
        fh=CnHC0+WLL+4jKQhywHQjxqkOaCeopFJzVvZzKF9E7rE=;
        b=HA5NqsUOqy/MrE5AsqsINRByuy+zwoQqk5KQOWyZJljpaU1V5gG8yuhKjyBEKYKG/c
         KDHMmN3LU1ehQyWhlcHV6w5rdf5AAZf1NGqrjALCQcOmIHMKndJ23Zv8O2HB1uxsN/op
         kIfIgN9nBjmOT6tOcDNGlOUjuI0t8QHjK7fPa6nE3xsdK1QTUnEb/2B7CjnOz5Bd8c/c
         /lGtb0VBLr8JJwpHgXOC1n7l9tqwt2VjeFlELfHUzVMGfWymuCB/xOkmeDg45G7KiLhr
         RRBrnxKXy+xJho3Usp25JKZRXky7509kj6aUh9VRxV+sHh6sjxOxu+lcpemLXKwnXPYX
         WZUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798231438; x=1798836238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
        b=jUEgVJCaFFCMMz3jBVQe4izckjM+xF4kH63+XjB04fwvxKlBIyTZbRpoE7boRB6IsG
         u68q7rH8YIa1S1tA0ucG37RGyMVE6qFhbDrRKEbLzx+L6agTHE0iPxrjSt0wJPD32ec7
         uvYaIDNsCa7GzfR5XlsUHFiZf+1xOVhMH6zj+hfRwlHu7qjsWyfGWkqs6YAd4gzvZnDO
         DSUgT1IMD/oPrXUdHOrSs5NsfvQwMBs6fWbJ3w4cq8oL1gMox661xu/2ZtkvoGzbH4X1
         t3fx4kR+Wvr8pyEZ86uj5IRkHRa465T7NJ4aai6W/4zTNXFxSawLuVuyEarU5kIoQJi2
         1kNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798231438; x=1798836238;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
        b=W5AaLF6T77xMs8G+cqSFIF6fI/l3fxR2iFJl6PAVR11ItotGzAiW0T0e+fkGmFk3xL
         z2Z84S4sI9mdjiaaJ8GJ2BSKr/kH807pllj55Lm/L64EKs7wPBZ40ezDd2j7g5C1BPl+
         5ASpbT8zJjUR9/P/SfmWMZ4xaZVThDR2eTnLcj9ycJwzQU+Qj37b7832KDsFCSjRdfnR
         dL3cyNy+dKpTLLNPceBBfRmp/ty9V2xG8l6egS/p4d5VaQtubiMw5Rh6HWpGwwteZOV5
         1GLcewHndwndwzhGjeXucLIGnQBtsXk4el7cpgKaTHKGvD9RKAkE3MJC16GT/NvWxfZ8
         VLEA==
X-Gm-Message-State: AB4q+uHaBgARaV868lIRUixkheXXDARqZuB5T/n3uNPRwcYdZ7UCM25Z
	Y8jRBTWjphHu791Fy20AKeRk6muYRaTNBtBY/NGXrSi1yB6PAvOA4uNHd7WtsWmZ3gJSAYwZk4Y
	oogTVVpyn8EMkJkn4kYX0YAyjeGASb3E=
X-Gm-Gg: AZFdTZfvKc6poywRXe3OAwIm8irmTzTqc8dlFcFXeV0fp1IlwxUuorR4NbyIsx6kZHx
	Xz6XQ2yxpuw21IjYThRbQdaX48pEIeZHTzE82dz4nmTB06RkaNsIMwk65yYBe5IQcv7fTUWeL3Y
	up/CULNHIN+NvLSRrT4dOk/TuRBPuh7pL33KlG8m4EosLIXebJ95HJIOyel0ql8IYCDwXPWgce7
	7rGbSkreU+2Jkc2nD9GY3cNOggHstvhWa9LzKmPBvYRQCDDvAyAF2CEeNh8fTxZprZZ7j71xXho
	VGU8YWgpQ81MIFv+70ncsVNLRb69So8/BDZLW6/+2Nj5zphgsaRsB2+YnLF3oS2+kp+9wjW0iOX
	sZd4p6+fWJ4671a6FgAIQDCIhbN1Nk/MhegjWqd3cJe0Vw5KQhnZkWybmvwdUEeyiZNcw+1HHdN
	fuPbQQm+z2ax0GtWQfgB7+R495uoqLJzS/sDXzqcA28SKEkN9nWdLDiV7ZzQ==
X-Received: by 2002:a05:6102:5688:b0:7db:27ad:6ce4 with SMTP id
 ada2fe7eead31-7ddc00abe8bmr4587139137.34.1798231438341; Fri, 25 Dec 2026
 12:43:58 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 25 Dec 2026 15:43:57 -0500
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
In-Reply-To: <f4e32627-7390-4de1-8ed4-bd8995d3d60e@web.de>
References: <20261225024641.786815-8-mauriziocasciano7@gmail.com> <f4e32627-7390-4de1-8ed4-bd8995d3d60e@web.de>
Date: Fri, 25 Dec 2026 15:43:57 -0500
X-Gm-Features: Aa3M54q1d8HT-FtcHW2XzIAVxZR0dGMclB1gan9TFgphzSvEilZReG70I-KKGj0
Message-ID: <CAO7O_xg9Lv9DQ_4BiT_U02n5bSXChyP2=PcdiD0yRgts6GDHpA@mail.gmail.com>
Subject: Re: [PATCH v8 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	Mark Brown <broonie@kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	kernel-janitors@vger.kernel.org, Bard Liao <yung-chuan.liao@linux.intel.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, Cezary Rojewski <cezary.rojewski@intel.com>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
	Kai Vehmanen <kai.vehmanen@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Oder Chiou <oder_chiou@realtek.com>, 
	=?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>, 
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, Takashi Iwai <tiwai@suse.com>, 
	Yauhen Kharuzhy <jekhor@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Markus,

Nothing prevents using a guard for dsp_mode_lock here.

The optional DAPM sync needs to complete before acquiring
dsp_mode_lock, as the PREPARE callback also takes that lock.

Moving the register checks into a separate helper using
guard(mutex) would preserve the locking order and simplify
the error paths.

This observation still applies to v10. Thanks for pointing
it out.

With Best Regards,
Maurizio Casciano

On Fri, 25 Dec 2026 20:36:40 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> =E2=80=A6
> > +++ b/sound/soc/codecs/rt5677.c
> =E2=80=A6
> > +static int rt5677_finish_vref(struct rt5677_priv *rt5677)
> > +{
> =E2=80=A6
> > +	guard(mutex)(&rt5677->dsp_mode_lock);
> > +	if (READ_ONCE(rt5677->cache_restore_pending))
> > +		return -EBUSY;
> =E2=80=A6
> +	return ret;
> > +}
> =E2=80=A6
> > +int rt5677_check_headset_bias(struct snd_soc_component *component, boo=
l repair)
> > +{
> =E2=80=A6
> > +	mutex_lock(&rt5677->dsp_mode_lock);
> > +	if (rt5677->is_dsp_mode) {
> > +		ret =3D 1;
> > +		goto out;
> >  	}
> =E2=80=A6
> > +out:
> > +	mutex_unlock(&rt5677->dsp_mode_lock);
> > +	snd_soc_dapm_mutex_unlock(dapm);
> > +	return ret;
> > +}
> =E2=80=A6
>
> What did hinder the application of lock guards at any more source code pl=
aces?
>
> Regards,
> Markus
