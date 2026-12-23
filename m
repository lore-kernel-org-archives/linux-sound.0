Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007595;
	b=Xv9dpq/pxOVcP3wLqeTeFX+5LIARtVOl6mcq93B/b8Knjm38N0mJAQUKG6li9tnjDvIk
	 B7ahSdj16kmbyL3PZwDoarKcOo+NjetDyp0qeXmzKUKCxZSwjbuWQTW5tfzISVAc9+Bfl
	 nQPR7StG/yB2EQpLIUInWNQr2nSVUx2nRP+ZVcjVYrWh2RBgl5oUssa0d808eoj8rd+nU
	 XtLX9AnTYe/PxbCpMWuIL8ob4b3CLhNR8C4brC3BLEBOdhaK9RwpXWiyHijbzQCch8EFY
	 Hquobc1m7A6Ixf2Ti9lfF6hRuGhDpRCcrXHpVQJ4qilMm5UfO9tUb/neVsFzKB0qo+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007595;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QwY/zm9UPivCuvjxerF5l+MJsR61lmXRed/K5ejb/CI=;
	b=UbSyYOu+Nbrbw5DHvr+UHhVM3UloA9lsCJ/S44uVE+QMsWzuClXIdzuoZdzU/fHcR0KP
	 b3k5Cdk+9wdxvNOfvkXm0IhLPL/eqLt94dNfgqsXhafqGRmsh4qNACN82Vw/kgvs09Msk
	 QI2+QYYJF7lq6fXou9A1ulVse4TEEJz/EYexznK/F3OLr7ngTLJG26WBNLGLxRz04DACV
	 ekFZ6EwWlbFH/cFeOwA8ZwkN+hvqpcUvHYBd2Qjp7UW41j6t78WAsaafqch3BWl/MFAc9
	 0SMP6OaG6ydjaxkSou+jEskD6GiRYdz8+o8+bM6hjLG/jWeZ7S2mOZE96KwuvDGdkSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egK97fVK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B7E606A682
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 06:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egK97fVK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417081F000D9;
	Wed, 23 Dec 2026 06:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007595;
	bh=QwY/zm9UPivCuvjxerF5l+MJsR61lmXRed/K5ejb/CI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=egK97fVKbuxoQBbZHNDAfVeCzkN3nkCSQ054OKEjQZNTwUQJeziLp0qC0DKO1To1o
	 b7V+BenyEKGq3hdB2RaQKJh+UWt3uvkaqgEKSFqZqDyPUGV6SeA2yfaw7bj9+os/kB
	 hUkFpz2ez0Cwhid6pRCKsLK18wginnskszbGFJzxVHJ3CqQJX+zYySI+m+qqbV4mQH
	 lJSQ701VBLKJFnWsMXMo8VXQ+h+QbHvOHl/gCDBCN5QSarT37Mrgwonz7Iyx78X0eN
	 2H6H7rlZjWUhBI7yuMWdpJfsOWSofQPendSC1VqQ0oKI+IfUQTnylhvPZv6JrSeyVr
	 vBGwSpILFDZ0A==
Message-ID: <sashiko-outbox-285648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: fsl_asrc_dma: Cancel Front-End DMA on Back-End
 prep failure
Reply-To: sashiko-reviews@lists.linux.dev
To: shengjiu.wang@oss.nxp.com, linux-sound@vger.kernel.org
In-Reply-To: <20261223061729.4011497-1-shengjiu.wang@oss.nxp.com>
References: <20261223061729.4011497-1-shengjiu.wang@oss.nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 06:33:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: fsl_asrc_dma: terminate_async fails to cancel unissued
  SDMA descriptor
--

commit 6bf15e9b56bc558b649eed3efc64caab70452ea6
Author: Shengjiu Wang <shengjiu.wang@nxp.com>

ASoC: fsl_asrc_dma: Cancel Front-End DMA on Back-End prep failure

This commit terminates the Front-End DMA channel asynchronously and clears
its descriptor pointer when Back-End cyclic DMA preparation fails in
fsl_asrc_dma_prepare_and_submit().

> diff --git a/sound/soc/fsl/fsl_asrc_dma.c b/sound/soc/fsl/fsl_asrc_dma.c
> index 6e53f4c5af28a..a562b6901dd41 100644
> --- a/sound/soc/fsl/fsl_asrc_dma.c
> +++ b/sound/soc/fsl/fsl_asrc_dma.c
> @@ -85,6 +85,8 @@ static int fsl_asrc_dma_prepare_and_submit(struct snd_p=
cm_substream *substream,
>  			pair->dma_chan[dir], 0xffff, 64, 64, DMA_DEV_TO_DEV, 0);
>  	if (!pair->desc[dir]) {
>  		dev_err(dev, "failed to prepare slave DMA for Back-End\n");
> +		dmaengine_terminate_async(pair->dma_chan[!dir]);
> +		pair->desc[!dir] =3D NULL;
>  		return -ENOMEM;
>  	}

[Severity: High]
Does dmaengine_terminate_async() actually cancel the unissued Front-End
descriptor on imx-sdma?

At this point pair->desc[!dir] has been queued onto sdmac->vc.desc_submitted
by dmaengine_submit(), but dma_async_issue_pending() has not run yet, so
sdmac->desc is still NULL.  In imx-sdma, draining the virtual channel is
skipped when sdmac->desc is NULL:

drivers/dma/imx-sdma.c:sdma_terminate_all() {
    ...
	if (sdmac->desc) {
		vchan_terminate_vdesc(&sdmac->desc->vd);
		...
		vchan_get_all_descriptors(&sdmac->vc, &sdmac->terminated);
		sdmac->desc =3D NULL;
		schedule_work(&sdmac->terminate_worker);
	}
    ...
}

Because sdma_terminate_all() leaves the descriptor queued, a subsequent sta=
rt
still issues the stale Front-End descriptor ahead of the new one.

If the stream is closed instead, sdma_free_chan_resources() relies on
sdma_terminate_all(), leaking the descriptor on the channel.  When a later
client starts that channel, fsl_asrc_dma_complete() runs with the closed
substream, causing a NULL pointer dereference or use-after-free.

Preparing both descriptors before calling dmaengine_submit() on either would
avoid queueing the Front-End descriptor when Back-End preparation fails,
though sdma_terminate_all() also needs to drain virtual channel descriptors
when sdmac->desc is NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223061729.4011=
497-1-shengjiu.wang@oss.nxp.com?part=3D1
