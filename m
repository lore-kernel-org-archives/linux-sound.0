Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797943281;
	b=iiNEZejHJVNntGKhDydeP7KLGRFkCSYPk1TS4YWJpt1nURZwFdcMnR0oov2zD/hrV4k0
	 PQFHpnmD8Fz/9jcwK9zmLqsaifqhrE3SiJ5FJk2M0DZsw0rDWQlKwipyNuliGozw8i5z0
	 ZQvk7NjjzVmqwi6EIfHT1QkHxn35d0f7zI9wZCYbVKptXj3D6V9Cko3qlH6ajEKmof80a
	 MxW2lLp+HFH3ASuLVRlpyOKbBOo5TXKJMLlBdz7LA6vvg7P45JYzprof5Qcy78/40/UgY
	 8MLrUrk7UEm/ljBrsa6JwyC6Ty4qzgUubAfFN8/1wAd06Z2X4ECZKxq9bIn+slLR72A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q889jz6EBaPHwVKuOPCRNVvV65qTI+ZJSTsvBWJq7rM=;
	b=EJzR+wl/tAGddsBkTl2Z7AKKlC7DW2DThyL1AdyWs6jmHifRhiczByOex+SLWPJpJeb9
	 8yWYYV4M8aqkuqgIF2Q9xLH3l6tgxCjEOR98SuN/drwoduyU8JpxxnaKf5H+xk8YKj/0x
	 JWKHYwk6wo4gAfzOELYkHuHkIX1ERdr8IMgjHdRS9T2mnm3gARFcwCc99GdXIJJAGKKt2
	 2QkE8MttnAyM33OGsAwY4D/7Kt0K0JJvyEWH0QQgSt6qZuzUWUpZ0vR4Xofb4AqSV7UZ4
	 OggRnInu0L8pTjLVLwEniSHgriO/0kNmyFmRo0M6ryUPCEu6QcDL0h4SZHbNzo4aEJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csL4XRj8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F9D606A31A
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 12:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csL4XRj8
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso325146a91.2
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 04:41:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797943280; cv=none;
        d=google.com; s=arc-20260327;
        b=TdT5OO4mjCX/2S/kKbwzctw9NHXko/q45+TAmYCOLhnqNUREaf1wwDedHldLYqUbXI
         1wi9UbaoxHe+6nQWdDLvwo1NQnRf+q5acV+jSaeqe6aIVOqgyv5ykeAFnnhnv5NKc4hS
         M96yv1Pe7oD5Zp0AG6fpxMfzqsa5OC5Yb3ZdY/n5Vmdz6NNruQNU+0FNs85Sc4120jhQ
         0Y8/HjEopK+f/mrqkeH6JP/SQc7kkN9q5piSIjsdtqJtn2SO/ajMeq2pfXFAm3mVcvr+
         Hs7Inmp76oPWqsR2eMmySlt8kk5ejmcE3918OWtn+eq9VE6lmVXgbUraRv+6BjCjNCjm
         1mUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q889jz6EBaPHwVKuOPCRNVvV65qTI+ZJSTsvBWJq7rM=;
        fh=x2FK/oN7PpyHQGIEYgSYOySIHKLTKkM7Gh2JRq085qU=;
        b=MEAtrKHRBCmVuweElfVn8sQcmeCCG7VY2/u24jF+ybr3zxCPayXq7G/lC66w6h+5nu
         pNLOhuS95Yo5JWpnge/ba9XTdKgAHUbYhPCBTwGBF15q1m+RExJzlTEikiUjcdzInka2
         aQOjw1CZOJA4aGVbTUtZ6Aeq4wQ9BeLOigdRSwohMdGr+vjjc0pULT6tGUBVIT/+Bqep
         xDqMxRqsCN2KkVdaxvszsbMpAk201KS40bWnHzfQQ9/RlKf2u+IAfn0TVHTmxH/PllLh
         He83NAUeXkUTUvzZMenaSB5K7dLbd2M+M0yY22rYG6If6Pfat99n44OHXHjgm/tLvtHy
         AvEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943280; x=1798548080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q889jz6EBaPHwVKuOPCRNVvV65qTI+ZJSTsvBWJq7rM=;
        b=csL4XRj8Z80khWDFJz6FRUKOJD8vKyLh2BsnZUHEMmgz9cfqCxREtfh3XyZOU8aJy+
         K1l2txDIOlHTzUKBPwpBboLfcTcj0s683VBbAm7JJ4ScDarWf7PUA8zY6Vw0P1rKROZZ
         pHYbCjyI3X3aH+f8TI3SlcnONKN9z6bxQCq/QxbTMAmjC7bbhEiyyrMJOl1qvicwPqWE
         2nRjOyAS35JBQhuCixi4+UPUOSQyn5u3XwNWl1hjCgviiWaCuhgGzFumH58WzsiudgOK
         mhiYdhEEfPZzxvGhYDGv7vpI4dXHhAAj5IUJ7bAjdamCE1wkDIiJj8DeVFduKnOIgXyH
         CWbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943280; x=1798548080;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q889jz6EBaPHwVKuOPCRNVvV65qTI+ZJSTsvBWJq7rM=;
        b=AEhl31g1vIXCFTe/B4kJDbqpTMjNxYalOlNp4OKCed0VmCUt+MZ2W8XNy2e2o0sP4Y
         5WB1kNUhfZR9Z5s9lPJyqs3PXhhQLi7DF3cNnyH4TUI0WUZR7c/b/uGzo2CdBhkP843B
         P7zgvhFbfE85oLtm730+CtH2Em8sk95A778tZSk9+eTnV+EJ9IlxkYuZAeUS/GfhP2Im
         5k7EFp/wXjbiIV+LzrBMMgQKndP6PZQ4w7tNdWHdtBv+2U/KcM2W3ISZ/zaj4ORqEmdR
         XhSl0cX4d0jAeFugzDlCmlcnOM7tSYX65vJaBoGh+e3aWN4FE8IQo8joifpqesyAt5t1
         9H/A==
X-Forwarded-Encrypted: i=1; AL+hErFYtdeco2+kOn1DxZaqjMifYRWH1Z2ebquroeg4kKUtEjufgjKjRZngMVyZ6xkx8YPd9Haf17h/vuyvMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5CJw6JLOOtTboTBIXXtC2ul3AxBz5j4EOUUOIYksV5DEzvijr
	gd/KYA4QCObLBGiw0sXnitQtyXcfESn1Gaf/lSKBpoQMAvNikfH1x8T1fAFXhYM3BK6Rb3lHbVy
	YhCU9mE2vj/pByQXiqCNp7A3/DESM2+/Vhg==
X-Gm-Gg: AZFdTZcWhOIkETquP2+9jGbtK2M5XSLLeJ5tL8zBROaojkJyXCTVbEyEkZ4CSCIemby
	Rp05Ctv7QGGnL+M7kai3PkcIVT3rkwhP1Nv45P1M3V3B6dwogDoHKhtwgfe42kQ9j/rMGMVp2Yr
	oACPqh6L/P+Fy0ktbD782Kc3BJnupt6q3tMiepoUZpUlbkGoyMDUy691yMAcq8tbk2AFEPB4lUW
	jidp4Z3PdwrjOGvM3/umj/a+wXs4LvmjIl2VfGWJ8YgV8JLVwn+HADik7bQXB4mW5Sgri/lphP+
	wRrKsmUr6jgJtKcm6PnoN++67AR1P0Hfbv1+Z5Qr2Qx/KTqnT9ie0PNxmFtwSlfvTPMwAzLCHFh
	dDimmwkFG4nFBxDz6CgdRt0taTAFF2iDlM9kIJuYO9JJ6JLC4KCdUo8XEpmbbSWxjAmrQLEPqO3
	otzgvu
X-Received: by 2002:a17:90b:3852:b0:3b8:ba9b:d4ce with SMTP id
 98e67ed59e1d1-3bbbbbcae9amr1600119a91.58.1797943280282; Tue, 22 Dec 2026
 04:41:20 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222091136.3683034-1-shengjiu.wang@oss.nxp.com>
In-Reply-To: <20261222091136.3683034-1-shengjiu.wang@oss.nxp.com>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Tue, 22 Dec 2026 20:40:55 +0800
X-Gm-Features: Aa3M54qWwqOKOmpIBScVcWSwoJiugpgMpzMF3n_kj2mjaNVgtVF0z5VepV7pQbM
Message-ID: <CAA+D8AOGTTTc4gg6yyBaiFWiFCVmzKNu8X7HSK1rnQfPUgLCgQ@mail.gmail.com>
Subject: Re: [PATCH] ASoC: fsl_asrc_dma: Unwind partial cyclic DMA setup
To: shengjiu.wang@oss.nxp.com
Cc: Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Varka Bhadram <varkabhadram@gmail.com>, linux-sound@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, Shengjiu Wang <shengjiu.wang@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 5:10=E2=80=AFPM <shengjiu.wang@oss.nxp.com> wrote:
>
> From: Shengjiu Wang <shengjiu.wang@nxp.com>
>
> The Front-End cyclic descriptor is submitted before the Back-End
> descriptor is prepared. If Back-End preparation fails, the Front-End
> descriptor remains queued and a later retry can issue it. ASoC does
> not call STOP on the component whose START failed, so the component
> must unwind its own partial setup.
>
> Check both submission results and clear the stored descriptor pointers
> after submission. Cancel queued work with dmaengine_terminate_async()
> because trigger callbacks may run in atomic context.
>
> A direct START retry can bypass both prepare and sync_stop. Mark DMA
> cleanup pending when unwinding partial setup and reject restart triggers
> with -EBUSY until prepare or sync_stop synchronizes the channels.
> Preserve the original setup error on the failed trigger.

Received comments from Sashiko.  I will address them, then send another ver=
sion.

Best regards
Shengjiu Wang
>
> Fixes: 3117bb3109dc ("ASoC: fsl_asrc: Add ASRC ASoC CPU DAI and platform =
drivers")
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
> ---
>  sound/soc/fsl/fsl_asrc_common.h |  2 ++
>  sound/soc/fsl/fsl_asrc_dma.c    | 43 ++++++++++++++++++++++++++++++---
>  2 files changed, 42 insertions(+), 3 deletions(-)
>
> diff --git a/sound/soc/fsl/fsl_asrc_common.h b/sound/soc/fsl/fsl_asrc_com=
mon.h
> index 4e6b00cb5d63..d2be859c1ef0 100644
> --- a/sound/soc/fsl/fsl_asrc_common.h
> +++ b/sound/soc/fsl/fsl_asrc_common.h
> @@ -53,6 +53,7 @@ struct fsl_asrc_m2m_cap {
>   * @dma_data: private dma data
>   * @pos: hardware pointer position
>   * @req_dma_chan: flag to release dev_to_dev chan
> + * @dma_cleanup_pending: partial cyclic setup needs DMA synchronization
>   * @dma_params: DMA parameters for transmit/receive channel
>   * @private: pair private area
>   * @complete: dma task complete
> @@ -76,6 +77,7 @@ struct fsl_asrc_pair {
>         struct imx_dma_data dma_data;
>         unsigned int pos;
>         bool req_dma_chan;
> +       bool dma_cleanup_pending;
>
>         struct snd_dmaengine_dai_dma_data dma_params;
>
> diff --git a/sound/soc/fsl/fsl_asrc_dma.c b/sound/soc/fsl/fsl_asrc_dma.c
> index 6e53f4c5af28..d01a6d195625 100644
> --- a/sound/soc/fsl/fsl_asrc_dma.c
> +++ b/sound/soc/fsl/fsl_asrc_dma.c
> @@ -60,6 +60,7 @@ static int fsl_asrc_dma_prepare_and_submit(struct snd_p=
cm_substream *substream,
>         struct fsl_asrc_pair *pair =3D runtime->private_data;
>         struct device *dev =3D component->dev;
>         unsigned long flags =3D DMA_CTRL_ACK;
> +       int ret;
>
>         /* Prepare and submit Front-End DMA channel */
>         if (!substream->runtime->no_period_wakeup)
> @@ -78,19 +79,34 @@ static int fsl_asrc_dma_prepare_and_submit(struct snd=
_pcm_substream *substream,
>
>         dmaengine_desc_set_callback(pair->desc[!dir], fsl_asrc_dma_comple=
te, NULL, substream);
>
> -       dmaengine_submit(pair->desc[!dir]);
> +       ret =3D dma_submit_error(dmaengine_submit(pair->desc[!dir]));
> +       pair->desc[!dir] =3D NULL;
> +       if (ret)
> +               goto terminate_fe;
>
>         /* Prepare and submit Back-End DMA channel */
>         pair->desc[dir] =3D dmaengine_prep_dma_cyclic(
>                         pair->dma_chan[dir], 0xffff, 64, 64, DMA_DEV_TO_D=
EV, 0);
>         if (!pair->desc[dir]) {
>                 dev_err(dev, "failed to prepare slave DMA for Back-End\n"=
);
> -               return -ENOMEM;
> +               ret =3D -ENOMEM;
> +               goto terminate_fe;
>         }
>
> -       dmaengine_submit(pair->desc[dir]);
> +       ret =3D dma_submit_error(dmaengine_submit(pair->desc[dir]));
> +       pair->desc[dir] =3D NULL;
> +       if (ret) {
> +               dmaengine_terminate_async(pair->dma_chan[dir]);
> +               goto terminate_fe;
> +       }
>
>         return 0;
> +
> +terminate_fe:
> +       /* Trigger callbacks may run in atomic context. */
> +       dmaengine_terminate_async(pair->dma_chan[!dir]);
> +       WRITE_ONCE(pair->dma_cleanup_pending, true);
> +       return ret;
>  }
>
>  static int fsl_asrc_dma_trigger(struct snd_soc_component *component,
> @@ -104,6 +120,9 @@ static int fsl_asrc_dma_trigger(struct snd_soc_compon=
ent *component,
>         case SNDRV_PCM_TRIGGER_START:
>         case SNDRV_PCM_TRIGGER_RESUME:
>         case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
> +               if (READ_ONCE(pair->dma_cleanup_pending))
> +                       return -EBUSY;
> +
>                 ret =3D fsl_asrc_dma_prepare_and_submit(substream, compon=
ent);
>                 if (ret)
>                         return ret;
> @@ -123,6 +142,21 @@ static int fsl_asrc_dma_trigger(struct snd_soc_compo=
nent *component,
>         return 0;
>  }
>
> +static int fsl_asrc_dma_sync_stop(struct snd_soc_component *component,
> +                                 struct snd_pcm_substream *substream)
> +{
> +       struct fsl_asrc_pair *pair =3D substream->runtime->private_data;
> +
> +       if (pair->dma_chan[IN])
> +               dmaengine_synchronize(pair->dma_chan[IN]);
> +       if (pair->dma_chan[OUT])
> +               dmaengine_synchronize(pair->dma_chan[OUT]);
> +
> +       WRITE_ONCE(pair->dma_cleanup_pending, false);
> +
> +       return 0;
> +}
> +
>  static void fsl_asrc_dma_release_chans(struct fsl_asrc_pair *pair, u8 di=
r)
>  {
>         if (pair->dma_chan[!dir])
> @@ -554,6 +588,9 @@ struct snd_soc_component_driver fsl_asrc_component =
=3D {
>         .hw_params      =3D fsl_asrc_dma_hw_params,
>         .hw_free        =3D fsl_asrc_dma_hw_free,
>         .trigger        =3D fsl_asrc_dma_trigger,
> +       /* Also synchronize partial setup after a failed trigger. */
> +       .prepare        =3D fsl_asrc_dma_sync_stop,
> +       .sync_stop      =3D fsl_asrc_dma_sync_stop,
>         .open           =3D fsl_asrc_dma_startup,
>         .close          =3D fsl_asrc_dma_shutdown,
>         .pointer        =3D fsl_asrc_dma_pcm_pointer,
> --
> 2.34.1
>
