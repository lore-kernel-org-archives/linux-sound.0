Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247956;
	b=xZvoBdZhDxJxmBPnooErqSGF8yrivkvgTuFOQ/x9I2BN6yZqXqL6Xc2vuntynmVOtKax
	 EN+zCJPD3pVBs+RfaP6lB3VWMWLesvAgZAlaDw6/ShKfpLgRNxbFbszBtEdkMyfHs6WGg
	 kUbl5CY8mCGgb74g7iYloJzS5/fSmXR3X9IRgjvoiOEt42obPb4/yaqaxIuTZmKxqQPbC
	 3W+SQhQM/KPyNHUtdl9btF6CNjlNYZDC1oaXfi//BwDxf2X/E68+uA767XqSrpDizg/ux
	 k3fJTBYUpc/4RCSrFElv2o0UYXYQGNsQ9CcvTLFjYWS5Tf4I8pp3Viy1GqBAWIXUJcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u/BIcaJ2epYUjDDavhSkCLsFEaM+XBvmsK95BP/e1bI=;
	b=4n+stQDL4YKb0Oh+wisj1C3VTyJnPIlPDndyNCO4vgkEfczIDXJuo6nuYsRmYIHui0ak
	 w4txqOTSheRBX5RXNse3aEtOunYf8pIwwRF5QUhOmqziKmbBaAjYtD16Zv33qhoqpBWNQ
	 JTFi0VvWrGW+R9/vbDTcFz0SOK9U5nwTyAT7Z047uRRCvor7G1rCFSC2+M9jDdTBKIc8M
	 OGiornJ+BpxORSEfUOEB7AmrGMGjc8LVoDKiaBm/k2Sqdo0oWTEa3dt4cVmbdQ6Nqts86
	 l26NtXsMpLqNAwWQ7eGsXtq2fxUoaT2acdqI2ZzPMEuuxnzQ/QRNBZ+cHIDRBwsiO8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ay7jpWQ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4D9606A69F
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ay7jpWQ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C364B1F01563;
	Mon, 14 Dec 2026 11:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247955;
	bh=u/BIcaJ2epYUjDDavhSkCLsFEaM+XBvmsK95BP/e1bI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ay7jpWQ7kY7RgUYIcRofxLqUyKTbyiVxRLt7fhZC6TFiT4G8LKxD4SwXozle1uVqQ
	 vqmmcLZAAWg12rVnNOoHI30hZnEvOWg3G9FHNriwb5CCGZxBRs+r71bpnd0GdrgAaT
	 8ocYvsg/2E6hS12gybszde4pRFnqXNd1boCXU3EBm+CGFE/UiCwSytZniV1bp5+EsL
	 1LJl2exNC63wJUm1R9o6Rgt6tT7c9vLBFxVE4yxiYUamRVPjOlM++Sg0YqWvZcIwSJ
	 CbFGdlAWIfTYTsFMSAuPNuJCF54GFlzxG0dNVeni6s3voYtlRbomy9lTDjL2n6fl03
	 fleEm0SPQxfvg==
Message-ID: <sashiko-outbox-268444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ASoC: rockchip: rockchip_sai: Propagate optional
 IRQ lookup errors
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214112640.532744-4-phucduc.bui@gmail.com>
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
 <20261214112640.532744-4-phucduc.bui@gmail.com>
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
Date: Mon, 14 Dec 2026 11:32:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: rockchip: missing Fixes trailer on IRQ error propagation
  fix
--

commit 1b6d515990448e54e74dd8494797a67ff8f96e1e
Author: bui duc phuc <phucduc.bui@gmail.com>

> ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors
>
> platform_get_irq_optional() can return errors other than
> -EPROBE_DEFER. Propagate these errors instead of silently
> continuing, while treating -ENXIO as the absence of an IRQ.
>
> Tested-by: bui duc phuc <phucduc.bui@gmail.com>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

[Severity: Low]
This fixes missing error propagation from platform_get_irq_optional() in
rockchip_sai_probe(), which was introduced with the driver and only
partially addressed for -EPROBE_DEFER in c97bdbf862c6 ("ASoC: rockchip:
rockchip_sai: Propagate -EPROBE_DEFER from IRQ lookup").  Should this
include:

  Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) dr=
iver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214112640.5327=
44-1-phucduc.bui@gmail.com?part=3D3
