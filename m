Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860925;
	b=2kIsIYd/aXmEBa7eWy/Bykw2H1EUJkZ1CEmIP2NayEdWara0qd7qhDGEI9r7jeqOpAVY
	 52Z9f4ipz7ZXNAHCcH52izjDkdbmZkbVueiEwIFr0yGDASR5YcXO87315Jm2/J48/p30c
	 NxOH+a0Gkea3LBiE0/EJDCX9qV+5DzdGXZTcgWLFmTlQ0XyyJS17UGLNpHSAyJKc9rZO8
	 /yD8MkGbSagZr0DKXldt+ljoM6DBuTmkq4Aa29MLcWOMmHGwTnzVI4ITUNlcz+NscUdc7
	 4tQBxLEd2gVphDw4+gD1OScxyhbpGGwStBqfbybXb4MbWiMvSYmr1lb8x2jlboLAQDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nq8HSUVDKZikZOukOaEfY9rAgBuK+K/6ybPe0HSAGKQ=;
	b=gMWlo+8PpKfX8ZYM3JEjnJNOduHe/5NSiK3T4z/nvCmAQgyHrbf90pEaUkA33YgyZgWD
	 wLxqYsqqQiiltwPNuhU7yG424+/1iYxi3qmKJDeVFlCx+r0mw+nHs7GuqrurvPqFS39G7
	 G3S0757J69ItlLJqoRs1Fijv6jQaLWMmIhqcafadPmEWQVjGXR/Sj1zboz5aN4JtippMO
	 nZfzevq4rbpvkVH4wDf22hKM2m88QLyTwTT49WX+dP72oevUTZte8Pqguj6JWKbrjvmgF
	 2QnvjgBC9Ewuz4mE7g+JzIa/cEm5JB0peIAPmjI0SqmavAoiEOJ6UjdxDzombdPRr7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnWLmUTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FACD606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 13:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnWLmUTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E32921F000D9;
	Mon, 21 Dec 2026 13:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860925;
	bh=Nq8HSUVDKZikZOukOaEfY9rAgBuK+K/6ybPe0HSAGKQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RnWLmUTkLelc+Q30mYoOUJsDEyXdTlQDTI9euaK/M5VuG7K0ugaVe9sSYhfu+fyud
	 qC1mJUo5JL3CwSGYTeRipsWcDZzyr1ko3E2ohKSiERC8rVDjphdlUUa+DfUSOo+G2H
	 hZci+XUTSJimmwadCevaOKnZDGXJUd6oEyUcwOko6RvZJgoDX1Q7rWdGUwRdUJlnPi
	 DzBubMRp3UFzz4W/y7WKcYfmXrvjwiV7e+YLB7WWnAnSIdPpp1IxtoVZCTCaeGGCqW
	 KiipZkyM9CwAWhOQ5PBAo2sRRYctw+tBnvuUFCvjN8jJhX4KQ8tB0Gu05hOHf552vz
	 48Gw0qL0UXsQg==
Message-ID: <sashiko-outbox-281735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] slimbus: qcom-ngd-ctrl: Guard TX buffer access across
 DMA teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261221133113.1013146-1-liguangshuo@mail.sdu.edu.cn>
References: <20261221133113.1013146-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Mon, 21 Dec 2026 13:48:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] slimbus: qcom-ngd-ctrl: RX DMA torn down before tx_lock
  stalls teardown
--

commit 48692811e25534bbdce6a9d972582914cc493ece
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

slimbus: qcom-ngd-ctrl: Guard TX buffer access across DMA teardown

This commit checks ctrl->tx_base for NULL in qcom_slim_ngd_tx_msg_get(),
extends ctrl->tx_lock coverage across buffer acquisition and formatting in
qcom_slim_ngd_xfer_msg(), and serializes TX DMA teardown in
qcom_slim_ngd_exit_dma() under ctrl->tx_lock and ctrl->tx_buf_lock.

> diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-c=
trl.c
> index a29e573030463..8db8e03fe1af2 100644
> --- a/drivers/slimbus/qcom-ngd-ctrl.c
> +++ b/drivers/slimbus/qcom-ngd-ctrl.c

[ ... ]

> @@ -1219,18 +1223,28 @@ static int qcom_slim_ngd_exit_dma(struct qcom_sli=
m_ngd_ctrl *ctrl)
>  				  ctrl->rx_base, ctrl->rx_phys_base);
>  		ctrl->rx_base =3D NULL;
>  		dma_release_channel(ctrl->dma_rx_channel);
> +		ctrl->dma_rx_channel =3D NULL;
>  	}
> =20
> +	mutex_lock(&ctrl->tx_lock);
>  	if (ctrl->dma_tx_channel) {
> +		unsigned long flags;
> +		void *tx_base;
> +
>  		dmaengine_terminate_sync(ctrl->dma_tx_channel);
> +		spin_lock_irqsave(&ctrl->tx_buf_lock, flags);
> +		tx_base =3D ctrl->tx_base;
> +		ctrl->tx_base =3D NULL;
> +		ctrl->tx_tail =3D 0;
> +		ctrl->tx_head =3D 0;
> +		spin_unlock_irqrestore(&ctrl->tx_buf_lock, flags);
>  		dma_free_coherent(ctrl->dev,
>  				  (QCOM_SLIM_NGD_DESC_NUM + 1) * SLIM_MSGQ_BUF_LEN,
> -				  ctrl->tx_base, ctrl->tx_phys_base);
> -		ctrl->tx_base =3D NULL;
> +				  tx_base, ctrl->tx_phys_base);
>  		dma_release_channel(ctrl->dma_tx_channel);
> +		ctrl->dma_tx_channel =3D NULL;
>  	}
> -
> -	ctrl->dma_tx_channel =3D ctrl->dma_rx_channel =3D NULL;
> +	mutex_unlock(&ctrl->tx_lock);
> =20
>  	return 0;
>  }

[Severity: Medium]
Can tearing down ctrl->dma_rx_channel before acquiring ctrl->tx_lock stall
qcom_slim_ngd_exit_dma() for up to HZ?

In qcom_slim_ngd_xfer_msg(), port control messages (such as
SLIM_MSG_MC_CONNECT_SOURCE) hold ctrl->tx_lock across
wait_for_completion_timeout(&done, HZ).  That completion is woken by
SLIM_USR_MC_GENERIC_ACK on ctrl->dma_rx_channel via qcom_slim_ngd_rx().

CPU0                              CPU1
qcom_slim_ngd_xfer_msg()          qcom_slim_ngd_ssr_pdr_notify()
  mutex_lock(&ctrl->tx_lock)        qcom_slim_ngd_exit_dma()
  qcom_slim_ngd_tx_msg_post()         dmaengine_terminate_sync(rx)
  wait_for_completion_timeout(        dma_release_channel(rx)
      &done, HZ)                      mutex_lock(&ctrl->tx_lock)  <-- blocks
  ... ACK cut off, times out
      after HZ (-ETIMEDOUT)
  mutex_unlock(&ctrl->tx_lock)

If qcom_slim_ngd_exit_dma() terminates RX first, the ACK never arrives,
failing the transfer with -ETIMEDOUT and stalling teardown for a full secon=
d.
Tearing down TX under ctrl->tx_lock before tearing down RX would let
in-flight ACKs complete and prevent new transfers from starting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221133113.1013=
146-1-liguangshuo@mail.sdu.edu.cn?part=3D1
