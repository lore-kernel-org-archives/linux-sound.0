Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158438;
	b=Bl8HuGGnOC/90HdNk+UFtxM0n+XrzHCCwyvnCpkuS6ZWv7yPITbjV3CkZdch2a7ziy/X
	 LFFHbCduR7Bht+QBKpygTZb+4qDtukhHET6gjuGBI0RFyqS+TEwg1fp4RawFkEggvi60s
	 bB20BKTPi5ciPqZ6T2BxUup4A0A8HGsHBOD7DJ249nNFRZFbwOj9ArLUwfCXkeaqQ1dFe
	 Wz/6D+RKHsPj9GOdrcBv5smYBRhkcxmGLoJgwuwJC8l6W0dTRuRygbZipQHVZ4EGPBPp0
	 V73uFvaozpwc4bTtnidFKhMiHAxpqwlptSzdFSzlPKW/wjBUOsrRaposqDrk01Cj28w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VSuqSt0DwozfpyLje/DPgg/bv87cHrC0FFpQ3HQNB4s=;
	b=jsp2276f9NwxlzWWIgAgne+exThmPofVvDYCwl2g/zUcM0pqJz+4AdIftMm1wYz2a3pI
	 Lns7k46PsDtvxrIvXva3XKyxOTe7VYdQ+oEZxPEZCSm1lEzgHW91oXCKPIF1J+37yMiKm
	 QCWc3uRIelWVQScxgjGMnDvpyCZhzeklHqycxZ/lwuYHlJ5tk/qVPquYWpUD/FfcYNZxR
	 UHsVfnwFXJEvnQuENYx7BSRcP36a5QuP74xe7XkK7y4Njpjjky6hwzMsG9AOxrad0pkbr
	 hEBRb895dkpzDScTvKyY4v0iiIE9bIsvLfMmjbXSAYZ8OLLel971utOmZSJ6bjz517g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFBlhzvb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1547D606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 10:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFBlhzvb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DD121F00936;
	Sun, 13 Dec 2026 10:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158437;
	bh=VSuqSt0DwozfpyLje/DPgg/bv87cHrC0FFpQ3HQNB4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZFBlhzvbUij2tACv8VajR/ICIVmQ36SlJp/mt78ThkcoR2lueruAs1RlZBs0vQFzZ
	 XRGTJS4uvywfNIoREpVpS92g4Mj3jsL/6ptg9dWz4ubG5pvviynnE2QhH1/7I4d7EN
	 4X03/DajRRxKHk6b6iyJQ18xM8Vc/r7Sib3QaH9cgVxkcRmtPVo9qQB06ZA+V3OPuk
	 GIrTt236x5bRQ9/iXpTODo2/7QmjA79SouS9wOD0ds5crJPGQUcGoytZmhEqUKqrRf
	 uD+23sNQnDkpdBDdrovShbpwXimMeo/Lv074uZzSpFpb4DvmZnIotpYTS7Dv1rATtX
	 lhrqDnpD3kAkA==
Message-ID: <sashiko-outbox-266643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: amd: yc: free the parent IRQ before removing
 children
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <tencent_15CFB0B379B2E20A7EE02059C19874024409@qq.com>
References: <tencent_15CFB0B379B2E20A7EE02059C19874024409@qq.com>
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
Date: Sun, 13 Dec 2026 10:40:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: amd: yc: clear-before-mask and missing MMIO flush
  before devm_free_irq()
--

commit e978983f15cfdf292449c1936193eec94cea6140
Author: Lingfei Cheng <chenglingfei@foxmail.com>

ASoC: amd: yc: free the parent IRQ before removing children

This commit disables ACP6x interrupts and frees the PCI IRQ at the start of
snd_acp6x_remove(), before unregistering the child platform devices.

> diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
> index baf2baeb99524..0f49a8d9ccaf0 100644
> --- a/sound/soc/amd/yc/pci-acp6x.c
> +++ b/sound/soc/amd/yc/pci-acp6x.c
> @@ -355,6 +355,8 @@ static void snd_acp6x_remove(struct pci_dev *pci)
>  	int ret, index;
> =20
>  	adata =3D pci_get_drvdata(pci);
> +	acp6x_disable_interrupts(adata->acp6x_base);
> +	devm_free_irq(&pci->dev, pci->irq, adata);
>  	if (adata->acp6x_audio_mode =3D=3D ACP6x_PDM_MODE) {
>  		for (index =3D 0; index < ACP6x_DEVS; index++)
>  			platform_device_unregister(adata->pdev[index]);

[Severity: Medium]
Does acp6x_disable_interrupts() actually guarantee the shared IRQ is quiet
before devm_free_irq() detaches acp6x_irq_handler()?

sound/soc/amd/yc/pci-acp6x.c:acp6x_disable_interrupts() {
	acp6x_writel(ACP_EXT_INTR_STAT_CLEAR_MASK, acp_base +
		     ACP_EXTERNAL_INTR_STAT);
	acp6x_writel(0x00, acp_base + ACP_EXTERNAL_INTR_CNTL);
	acp6x_writel(0x00, acp_base + ACP_EXTERNAL_INTR_ENB);
}

acp6x_writel() issues posted PCI MMIO writes with no trailing acp6x_readl()
readback, so the disable writes may not reach hardware before
devm_free_irq() detaches the handler.  On a shared INTx line, __free_irq()
leaves the line enabled, risking an unhandled interrupt until acp6x_deinit(=
).

It also clears ACP_EXTERNAL_INTR_STAT before masking the enables while PDM
DMA is still active.  A watermark event in between can re-latch
BIT(PDM_DMA_STAT), causing __free_irq() under CONFIG_DEBUG_SHIRQ to invoke
acp6x_irq_handler() and call snd_pcm_period_elapsed() during teardown.

Masking ACP_EXTERNAL_INTR_ENB and ACP_EXTERNAL_INTR_CNTL before clearing
ACP_EXTERNAL_INTR_STAT, followed by an acp6x_readl() readback, would close
both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_15CFB0B379B=
2E20A7EE02059C19874024409@qq.com?part=3D1
