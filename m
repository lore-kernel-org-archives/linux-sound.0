Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798009784;
	b=C5INa0mkgNS5OoxAW70fqb3yqL2onLg+l4e1CDOdWtk41gMhAnW4AZiAG/OYxSx4L9IP
	 Ha/zLHRWw4ZlmObabZ+OmdqGgWmRjmjX+73b/cGctjBllPM4BMs1befqYJ4V6hyQFB4g7
	 IGFf48lwyxtarmR2YQapWz/Uit5eiL/N+fEenkLXHcLLgsORDAZKKsO6vaOnc/YuZykU8
	 ghgu4EIaovmZtBpf4XMA5yaDFl9kgHrS2Hr/byqI+c94i+JGXmdL7Vg4cDRhq6MmbCZAj
	 /fMArjakAyGDlnOc3DF9lVG03G1auUj90BK2ktnFeTm7zvDySluEXu/Pw4VoXjW42pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/71WZIWfNNlWVeZE4TVgi2Zn0iAEhWtx8nqXAdBAbfA=;
	b=DLUhajzsn9U9/QTKSxnRcBU7CKJxiA0K7FyuRJiikabn6opCyf0O0C5iMO5kx2rgSzyN
	 rzK3kvKFVu+mpxvSEfmTJd3AP9D47leb2Z6ezU6RckRKLYFt2jnEDHvnaI89QRo2+I3wP
	 ZCqy0nbOUIN7/ilhD10fM1vgHOws7e36dvOzt/rgY6oseAGn+SqNH8uBFAO3SmMX8CRUv
	 BfC8ka3u8UEqcqFahTZNLMS5wqk948C5FQJw7lhcVzMrLL6YjT9Azn8RHDk2u2qV2yIyk
	 szyevUYPbb/1P+jQisuwQlATOINZBSsGbnfDcGJduGGiCYQr8ggp8eDIw5lun/acd5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgXH8sBm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD88606A333
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 07:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD88606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgXH8sBm
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f715e64388so11030475ad.0
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 23:09:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798009783; cv=none;
        d=google.com; s=arc-20260327;
        b=USMzCUBbekEZGBpOggijuxQJT+SJTKGfB4EZoyr+qdOMVL28Ayew76i/LFLjL//kXW
         8HZFgYAHw6EXuu1yXZyM52fLfBOWEneeuANgUCKcY9UzLD6vXqWw7UpaC+P7378vqNGg
         udGN7RzEdMyKmZ2sx07Fayh+uz5eJGo2RJ501Ei8ggRHryNG3fKd5NFtio1Xh1YgvN8O
         RTyQJc2fC/jul+0aDUXCxER62B/Po3mYKuDy4iaN4pW/j5ohLDMWFvjAQV5fF31TcXRE
         wnLjtaYiU6s8jpnBCZIBSuMl0VVze/PR6XmhtDT70KsQSlJnzI6v06uCv6XYoaIv6DWk
         PysA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/71WZIWfNNlWVeZE4TVgi2Zn0iAEhWtx8nqXAdBAbfA=;
        fh=t3nVVJBSTZMp+O6G+lrQkvy3C4NE4cTK57kQ/D0sDCo=;
        b=HTRulFWwI3FMyd5GdvEHat/pHt7bjxQuDRKdLg1jW6YNwzKkg180BImvQwuX9eIl8K
         yKvvkQaRXEfw5fZyMaKW9EoaV2pSlKxV0ILd/9atcelNsmnNxvBbxlmsM3bNZI+TPBWb
         K3OYg5y580U5J72GCKrbvfxJgZEO6sA42lQyQivmaMU/6Gye9X0OYjDwC1f5jymsAMyT
         UUml5FLqhYPI1LtH1R2TYvXwAY22ITrEaPJWWiMMkAuqcY05R1GK7h2XLYQQq48TKe8O
         Rn8b97k0JRjoY5iXzHAp0Oi4ZkacaOxJunp8Qz1ZPfkmB9/AqvXFLcEnWftjS+zzDxXr
         Gd4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009783; x=1798614583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/71WZIWfNNlWVeZE4TVgi2Zn0iAEhWtx8nqXAdBAbfA=;
        b=JgXH8sBm6G7xg1oS4HjX9gr6l0J617vG383Ai/FpI0nQgM925iVsJbyGxip3lAWnCP
         /pFfEaAMiLO6XRfe/jBS1N3i6j3d05FM+iPBF5DRWrjo5WD33q07HTeRcX5VSVWxTCMn
         TKGr/kyhhhQYm6CV1OSSPLk7l5lvJHYfz821kUtHTo4Dy12XrqFSHO/b3mTHPrOrfVlS
         3oltcbWiBGWy34EA4TefduGp4ZlBTqxtxFAYgM7sEDeFI6p6MLQIEbT9kawgtO0fk+BW
         jHThHBJ7eyyohrwz95RSYJQluEPjF2dlV9iS4jVPX7EpV0iQ1Rcsow8ualWv7W0ltT37
         JmOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009783; x=1798614583;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/71WZIWfNNlWVeZE4TVgi2Zn0iAEhWtx8nqXAdBAbfA=;
        b=GWS1MDXJn1Kzmq0L7KlACUmAQI8ikumkpV0whMRO/Mlgkk/25GoIKpKbLgUtOwJ8qE
         oS1q1tC7ZdiZcUa9KYXaslqJIdV++IU2AWszefsx5xearquqCZeDXuoFYlZ/uOI9AtJq
         OIeeGEeZExK/GWEsjHrLv0AkT7d0ndoMEY0rg2BKMQdVt5iUz2MEfkq+9vRwU38bZIdF
         rS+g++Cc/kHdmGs44R23NSbmm1hbebIownwl/vbq7mqngS7Xa/uzBqd14xIfUvUu7t+U
         FlJxs9wYWuKC2Ah2JWYHtBHcaPY6YlIU3myCe2JdMQDBOTcL+pZhpr1uYX6syUybCVC8
         RqCA==
X-Forwarded-Encrypted: i=1; AL+hErHQlFf8ZTUkTCVQnwpdq3l2tvthjj4tCSWAGGgvWpyHuBcg3JnKx+4tcJBzMB3i1nnc92NhisPADukzHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEohXJJyXq30i+gzP6zlGU4fe79ctJmcvxsoUwRPxuQ6BJiZhF9
	xUseflN9MdIXUb7mh+/f5XZTC9nG3SgDvCPeeruvLxJ27wiIKnDmcydK7950ws8mnL+owQks1Ld
	NBdJVxPIUAmnJG6tT3NdX52n7rwS0vpQ=
X-Gm-Gg: AZFdTZcCvvCCczBbKkfmOUglaPGnDoAgqzY1uWdjV5ffRRa2eVBNAkCj5rFL4fGLQYL
	c3V0uxQ7EBhhGpMAqRYaOi6H7hoHwyNTOyiOOQhz5DXxd0Q+wNYjIF7wOkKxSw+WcK2mpiU8G+B
	njG2f0aNYoJoshT+XIsJ6acxGe1B3jwX8/DKQhGtjhrXbAmUG1z4m6IEStXfym1h6dga5qLqHpS
	9jcijg6uoWlPI/CZEUyYPBtAq//Vu+AfbAoB9/h1sVqu+O/aWGkhRtic7x9gjUERDE+Cks+VCQY
	mAzNjTf2GIIKqq/WszXl5JGAbtXnzq6jmk7EfmhPpft9emuNQt/h9zumluaZRYVzU3HPjP6/w9/
	SW7sH55nRAr5f07NcKFgGJSw3m6/IhkL/xc3wG4JUNOzlNUAiWJ8el8WN
X-Received: by 2002:a17:903:1b44:b0:2f7:67dd:d4bb with SMTP id
 d9443c01a7336-2f77233b001mr43983875ad.61.1798009782625; Tue, 22 Dec 2026
 23:09:42 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223061729.4011497-1-shengjiu.wang@oss.nxp.com> <sashiko-outbox-285648@kernel.org>
In-Reply-To: <sashiko-outbox-285648@kernel.org>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Wed, 23 Dec 2026 15:09:17 +0800
X-Gm-Features: Aa3M54oMt6SPVqMngdxnrUqz5W2LC50UaX7UdAZjrPM1tYbbtMOfLPeeRKi0rrU
Message-ID: <CAA+D8AOA1+Nr7036kfvjwL0wTzkcU090JjD2bjS57m_R2efhMg@mail.gmail.com>
Subject: Re: [PATCH v2] ASoC: fsl_asrc_dma: Cancel Front-End DMA on Back-End
 prep failure
To: sashiko-reviews@lists.linux.dev
Cc: shengjiu.wang@oss.nxp.com, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 2:33=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ASoC: fsl_asrc_dma: terminate_async fails to cancel unissued
>   SDMA descriptor
> --
>
> commit 6bf15e9b56bc558b649eed3efc64caab70452ea6
> Author: Shengjiu Wang <shengjiu.wang@nxp.com>
>
> ASoC: fsl_asrc_dma: Cancel Front-End DMA on Back-End prep failure
>
> This commit terminates the Front-End DMA channel asynchronously and clear=
s
> its descriptor pointer when Back-End cyclic DMA preparation fails in
> fsl_asrc_dma_prepare_and_submit().
>
> > diff --git a/sound/soc/fsl/fsl_asrc_dma.c b/sound/soc/fsl/fsl_asrc_dma.=
c
> > index 6e53f4c5af28a..a562b6901dd41 100644
> > --- a/sound/soc/fsl/fsl_asrc_dma.c
> > +++ b/sound/soc/fsl/fsl_asrc_dma.c
> > @@ -85,6 +85,8 @@ static int fsl_asrc_dma_prepare_and_submit(struct snd=
_pcm_substream *substream,
> >                       pair->dma_chan[dir], 0xffff, 64, 64, DMA_DEV_TO_D=
EV, 0);
> >       if (!pair->desc[dir]) {
> >               dev_err(dev, "failed to prepare slave DMA for Back-End\n"=
);
> > +             dmaengine_terminate_async(pair->dma_chan[!dir]);
> > +             pair->desc[!dir] =3D NULL;
> >               return -ENOMEM;
> >       }
>
> [Severity: High]
> Does dmaengine_terminate_async() actually cancel the unissued Front-End
> descriptor on imx-sdma?
>
> At this point pair->desc[!dir] has been queued onto sdmac->vc.desc_submit=
ted
> by dmaengine_submit(), but dma_async_issue_pending() has not run yet, so
> sdmac->desc is still NULL.  In imx-sdma, draining the virtual channel is
> skipped when sdmac->desc is NULL:
>
> drivers/dma/imx-sdma.c:sdma_terminate_all() {
>     ...
>         if (sdmac->desc) {
>                 vchan_terminate_vdesc(&sdmac->desc->vd);
>                 ...
>                 vchan_get_all_descriptors(&sdmac->vc, &sdmac->terminated)=
;
>                 sdmac->desc =3D NULL;
>                 schedule_work(&sdmac->terminate_worker);
>         }
>     ...
> }
>
> Because sdma_terminate_all() leaves the descriptor queued, a subsequent s=
tart
> still issues the stale Front-End descriptor ahead of the new one.
>
> If the stream is closed instead, sdma_free_chan_resources() relies on
> sdma_terminate_all(), leaking the descriptor on the channel.  When a late=
r
> client starts that channel, fsl_asrc_dma_complete() runs with the closed
> substream, causing a NULL pointer dereference or use-after-free.
>
> Preparing both descriptors before calling dmaengine_submit() on either wo=
uld
> avoid queueing the Front-End descriptor when Back-End preparation fails,
> though sdma_terminate_all() also needs to drain virtual channel descripto=
rs
> when sdmac->desc is NULL.
>

This ASRC patch depends on patches 1/3 and 2/3 of the following series:
https://lore.kernel.org/all/20261215101838.3028132-1-shengjiu.wang@oss.nxp.=
com/

They add the virt-dma helper and make SDMA cancel submitted
descriptors on an idle
channel. The SDMA board validation included these prerequisites.

Best regards
Shengjiu Wang

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223061729.40=
11497-1-shengjiu.wang@oss.nxp.com?part=3D1
>
