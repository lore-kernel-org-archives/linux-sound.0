Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725826;
	b=ZYIUfWv9UXxrrnEFuR5Ij44I+LhB0mfr8G71yQFptPYzRk2z8cIN/KNrRnmfMrMi3oA2
	 5yHwjSoG6oc044G4L2Ue8Zxu9w0AojkQG5K5wI8bmYNUYIjHTOuKtJ89Z1yUH34n2Bq2l
	 GDmVonPjWc8j0strdL6qp9ppGw8IN7qF2UzbpgL5q2CHgeuL2HJEO+HZ0L93bkb/qvB5L
	 kvQTe/twWXQ0DgI1VE6M54DkdvyfsnurwQI8JEMcaR0qq6jcFqXSciFD8Tx+y61rttDJh
	 aR4jh6oTB4Wn/rIGlVzJrNDpbu9/SOFQsH3KHNwFxlsi+Hm5e+mpo4eTv8kRtXLZaZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2sFQakLxMcd9QWkl850OSL2UUIzw/J1WSBRADEiEWNY=;
	b=QCiEKY3xl1xJnDmW0zzdbuC3+K233ngWqYCGI1A4McmIagHyYd1mljh/r/wol64Sa2dQ
	 Gh3C78pWsphszMirhjgczWQCAl6JJvR3OziJquph8FlY8d8voIdkIrJTd/fiNhQ3Ld0kQ
	 D92nzR60mKhxNL3nuxKVQW9b2yqRQwuEhxi7P0l3C5WVQNf2lK5jjjbJK5Bk6LEVKqqco
	 28D39g+ygLP3ewn+x1sVvpM0DHzv0pcVodZJ6RpfUra05y15M/y7vkV2u/HpKn8vPr3Fe
	 kPRt31ueW9p9QEfFiQV6lQTEw//OO+ucVuzVemULPdTiCC9t+WuZLtcuSVzQ9gEFTCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOAu3wZ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B136606A334
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 10:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOAu3wZ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC71A1F0092B;
	Tue,  8 Dec 2026 10:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725825;
	bh=2sFQakLxMcd9QWkl850OSL2UUIzw/J1WSBRADEiEWNY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oOAu3wZ6947h6JYzrHvrXCE+taBVwXYGfJY0QAVLVR2D5MgOfAFf83xZlciiFEKaq
	 aQ5f6gw3CaW0/2+jffmjXu2J/Bkb7EqUbIDMXgxVxVskcV/1lhMp0rNkrmqnNWnbDM
	 K2i5XVhrH3wMQShUQAFAjD1UFSU0QM+KC2lHF1VsYzwWgdVksbpo04kVn9wQ/edsdt
	 0oNe5Gw7B9Jmp+bn0nNL0WHS/IGzXwsnaqQqbJ6ztaY0c7wivb/PJxmxid9AL2JD4d
	 FaJRkdIJNMwej/lj5siF1R0UHMDn9DmIoGBoXzyrx8SiVnnuGfisy+oG0L4RTY+wnQ
	 0bYkVrV6rGAMw==
Message-ID: <sashiko-outbox-256197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ASoC: stm32: spdifrx: Stop control DMA on setup
 errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208-upstream_spdifrx_patches-v1-1-0bcf1d1b1e8b@foss.st.com>
References: <20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com>
 <20261208-upstream_spdifrx_patches-v1-1-0bcf1d1b1e8b@foss.st.com>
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
Date: Tue, 08 Dec 2026 10:30:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: stm32: stm32_spdifrx_get_ctrl_data() disables kclk
  before DMA stop
--

commit 1bae8ae5a2276d0999c206690a3dd17e629cbd39
Author: Olivier Moysan <olivier.moysan@foss.st.com>

ASoC: stm32: spdifrx: Stop control DMA on setup errors

This commit updates stm32_spdifrx_get_ctrl_data() to stop the control DMA
channel on error exits, including when enabling kclk fails, while disabling
kclk only if it was enabled.

> diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
> index f594634c07c43..ff296c25e6b82 100644
> --- a/sound/soc/stm/stm32_spdifrx.c
> +++ b/sound/soc/stm/stm32_spdifrx.c

[ ... ]

> @@ -490,10 +490,10 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32=
_spdifrx_data *spdifrx)
>  	}
> =20
>  	stm32_spdifrx_stop(spdifrx);
> -	stm32_spdifrx_dma_ctrl_stop(spdifrx);
> -
>  end:
>  	clk_disable_unprepare(spdifrx->kclk);
> +dma_stop:
> +	stm32_spdifrx_dma_ctrl_stop(spdifrx);
> =20
>  	return ret;
>  }

[Severity: Medium]
Can disabling spdifrx->kclk before stm32_spdifrx_dma_ctrl_stop() gate the
peripheral clock while the control DMA channel is still active?

When no PCM stream holds kclk and wait_for_completion_interruptible_timeout=
()
times out or is interrupted mid-transfer, SPDIFRX_CR_CBDMAEN remains set and
stm32_spdifrx_stop() does not stop ctrl_chan.

On STM32MP1 and STM32MP25, kclk controls the shared peripheral bus clock
gate, and ctrl_chan reads STM32_SPDIFRX_CSR directly over the bus.

Gating kclk before dmaengine_terminate_async() can cause a DMA bus error or=
 a
disable/suspend timeout while stm32_dma_disable_chan() (up to 1s with IRQs
disabled) or stm32_dma3_chan_stop() polls for active transfers to drain.

Calling clk_prepare_enable(spdifrx->kclk) before
stm32_spdifrx_dma_ctrl_start(spdifrx) would avoid starting DMA on clock
enable failure while keeping stm32_spdifrx_dma_ctrl_stop() before
clk_disable_unprepare().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream_s=
pdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com?part=3D1
