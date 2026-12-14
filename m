Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270887;
	b=RBfQ4SfDgj/Qfd6Q2Pkr3DnffIcVOPlpXPxrQuatlzW0Buxf5InwqtBtfjEwEl63nr/m
	 EhDPhMKvxdhk4BJnAPXQa3IkFc6hu3bYukLs/JNLxP5X/IrdrZrF8obIc+nqoMBw6DFaO
	 YEVU7lIYWvvB/LouooRWAONEAE+rQ820fdWlPyw3TNdTBQ2fJCzlrMgBqvpq0r5m6PTyJ
	 jl109yMzUm+rKT03EqjQYR6oK8yy2NWpBN1De3W7QaofK9pAVRwV/x7lsa+9c8ThqGVZx
	 n8dDffT5AZr+RzW+QR6+cCqye7KCDBD5xUoTbTmdXVzBA5a5OtNfKjVeiYsgNf4Tbbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270887;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7Cj6tntNiHYsg8+mf82SF56qPaB6zIZmC350OODxUH0=;
	b=3lAG5XNTvFWYkCh1QzhPMX12mYUvKDUn7sZZtH73nVnchweKhIEQ71j/HxJZon/jucPG
	 /KS15MkGYoGx7cxWhBdDLdiKm/K4doDpICsacbc51CDSJfEGkOajxC4fTVeBrAae2GN3s
	 WLNAmqT0Aez2SiMw682b+JpMC9vh1Tty5UQfqKTfVQ9JsLAoDqJTTMW6A3kOEMdnt7ih4
	 mQa8tsruVj5OcTnu2o3uTayRyaks7jov2Y5DLFVefJtY19OU9zQHxqt5QZZH9Rs4mAkC4
	 Ht06f1pI1sMwLWp4cNHQgOwCNyXdAKpHcrng7aEpwtOyg9NhFAfzhl3EZq8YaNR3K9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ7O4V9f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86767606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 17:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ7O4V9f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B8B1F01564;
	Mon, 14 Dec 2026 17:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270887;
	bh=7Cj6tntNiHYsg8+mf82SF56qPaB6zIZmC350OODxUH0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NZ7O4V9fqz3n6zpfuokN0xhpi6UWy/GNk3DwWIQEMTAff//upo5OdvbBVWDPVHxa/
	 /FlILjUCNkkX4kFGL82S3XM8V8BSR5pQyf3Oj3QghkN0qP4md0a8Acqkl6KOnuZCCc
	 kYST39gsTMei0iRFxGTa5sLqVF8rH8XjabPF1JzG+OS/HkM2XUrkVC6f1+ZU7etBDR
	 unNodSed0qKg4hb/XWQ4BLZ+1BEjmZgCXo74IBGB3eJWLD+i+TMXexkURg305ix71r
	 SWXs9qQAqwkaDtqUrdnKi+wM2ykVO5L1qnH9BizIKfRbUyrK5/ueQ+aQp1G5v0Teap
	 iupWn5nz+yHFg==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] ASoC: stm32: spdifrx: Stop control DMA before
 disabling kclk
From: Mark Brown <broonie@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, linux-sound@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261209-for-next-v1-1-d6202f37668f@foss.st.com>
References: <20261209-for-next-v1-1-d6202f37668f@foss.st.com>
Date: Mon, 14 Dec 2026 17:54:41 +0000
Message-Id: <179727088163.34690.307489530267509920.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1411; i=broonie@kernel.org;
 h=from:subject:message-id; bh=hO0BHr7z0gfHp5uAEw///tPSFbqcvdzGJyIj0Y5GbAE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVdJNF6yfPa+lKu/2WPfbSWu4Vl6fISqbYeopv31z00
 XtmzwGLjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExk5jNGhuk2Zs/vf/3ccl7Z
 srTTQfhdcMuxCT4SCsHxjEc7n73Mf8TIcC/BRYQpLX3u8owkV+7l11Xu6NZ8PrZclH1vK9eF9il
 MTAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The control capture path can start DMA before kclk is enabled and
> release kclk before the transfer has stopped.
> 
> Enable kclk before starting control DMA. Once control DMA has started,
> terminate it synchronously on exit path. This ensures that no transfer or
> completion callback is still running when the driver releases kclk.

> @@ -315,7 +315,7 @@ static int stm32_spdifrx_dma_ctrl_start(struct stm32_spdifrx_data *spdifrx)
>  
>  static void stm32_spdifrx_dma_ctrl_stop(struct stm32_spdifrx_data *spdifrx)
>  {
> -	dmaengine_terminate_async(spdifrx->ctrl_chan);
> +	dmaengine_terminate_sync(spdifrx->ctrl_chan);
>  }
>  
>  static int stm32_spdifrx_start_sync(struct stm32_spdifrx_data *spdifrx)
> @@ -464,16 +464,16 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
>  	memset(spdifrx->cs, 0, SPDIFRX_CS_BYTES_NB);
>  	memset(spdifrx->ub, 0, SPDIFRX_UB_BYTES_NB);
>  
> -	ret = stm32_spdifrx_dma_ctrl_start(spdifrx);
> -	if (ret < 0)
> -		return ret;
> -
>  	ret = clk_prepare_enable(spdifrx->kclk);
>  	if (ret) {
>  		dev_err(&spdifrx->pdev->dev, "Enable kclk failed: %d\n", ret);
> -		goto dma_stop;
> +		return ret;
>  	}

This is an improvement, but we're in a get() callback here so there's
only a read lock on the control and we could have two things going
through the function at once.

-- 
Mark Brown <broonie@kernel.org>
