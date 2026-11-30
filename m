Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047767;
	b=Sq/pjD4JMKOO1OUANXL5NGweoaZjN1zKqipYx/AEuUa8XKMhbqzIWwHF9u/7Ymt0tG8G
	 SEoRqcoQ2yRj0DdryxAz6w526AHSJZa+FjJB9j+/nYTy3YxhL6QcmTvNvBCAhWOY7hopS
	 4yOjoG3gyRPdncznSLdvpC78sPFD78WQpGKCLOMsQRpHG/BPfBIxVk4mBa+Jb2/iayfvM
	 DNbeYkoh7L3skuVs7lXF+qrfEyF/7AHUauGEzEaQAUatNgEDnYB5RE/d5t5g/+KbJS/nA
	 oWrJ0xHSqZInzEfLr8xr7T9HpAU0JFprAUyiKmY86w/tbKjQygz/rgVnUA0bWb7t8Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047767;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zlgi0680ZgUmSrb0oah8nffvah9hPlAcylSxhosHp4Q=;
	b=TgQdSZHMVhss2QPyQR6T4WVtEFiQiMEe5sycf1mYKswMyRTXUNOnfK4935Fvkk1rf7/T
	 vTdWKF/QUKt2T8uPVIJ54Kb6i1xeocVufLMsx/cCzubfRBhHMsCze3wwp/fXPxO+MScJe
	 K7kz5kNhxANSqnIgmJGznRTsIPgpNG6pnqdFA1afVgP9aglFUurzhqh68sD+fnUwmNxJ5
	 Iu3aME011QD6eBGxKp1jTbvbISp1cSARFM5F+Gp4QjCI0Gj5NgPtQOdfKL8D3TyHGGSjQ
	 tDXl90tICW/abmFaAE3LC0B7GLPLsSXmV3wtgezz9WJaYKlxNgHU1LKbgJUsb4QgLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDY+C7bv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B221606A338;
	Mon, 30 Nov 2026 14:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDY+C7bv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C8721F00898;
	Mon, 30 Nov 2026 14:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047767;
	bh=zlgi0680ZgUmSrb0oah8nffvah9hPlAcylSxhosHp4Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RDY+C7bv4qc6uvXEE5gXG0RkY6LOkmB6fn2Z6OAHKvQTMYLbu6OYiFsT3E6FQmVB0
	 R/y1TLFYvfwIVcbtNZh1iIA1k611xVm58NJF1rsCgYPi4FACjoZUlq3H5Nil78NV0c
	 X3sFrv0cNEExK8SfPQOXdxzud22j3u/R6qPUVZMVH3z7f6+DbTC/TVMhl0P3lUaojd
	 jrJk+KdOO2VxNFiYPuyk1bYtJmVVZd6xZMftxiVuQF5YnoCnUUsE608WkVgeccCqjO
	 lcyTTfxXGMuGzH7Fry/4kA/r0XlAOKTJrWmjkpqdsDqIo3OvaSwSMQSN51oX8tXUxH
	 QOflWimr+erAg==
Date: Mon, 30 Nov 2026 19:39:22 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org, broonie@kernel.org, arnd@arndb.de,
	peter.ujfalusi@linux.intel.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soundwire: intel: constrain the optional BPT dependency
Message-ID: <aw2Dkt4IArvO2znQ@parshuram>
References: <20261130122919.71184-1-hppiscas@163.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130122919.71184-1-hppiscas@163.com>

On 30-11-26, 20:29, Pengpeng Hou wrote:
> intel_ace2x.c calls the HDA SoundWire BPT helpers when the BPT
> provider is enabled. SOUNDWIRE_INTEL can be selected independently
> of the SOF platform drivers, so SOUNDWIRE_INTEL=y with
> SND_SOC_SOF_HDA_GENERIC=m can still leave SND_SOF_SOF_HDA_SDW_BPT=m.
> The IS_ENABLED() declarations then produce unresolved hda_sdw_bpt_*
> references from built-in code.
> 
> The existing SOF selections handle their own selection paths but do
> not constrain an independently enabled SoundWire driver. Add the
> optional dependency on the BPT provider, as already done for HDA
> MLINK. Leave the BPT-disabled configuration using the existing
> stubs.
> 
> The issue was found by our static-analysis tool and manually reviewed.

It is a build issue, should be easy to repro right? Can you please do
that and share the config and error log please

-- 
~Vinod
