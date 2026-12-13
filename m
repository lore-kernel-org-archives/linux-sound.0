Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204719;
	b=a7XJEaCVQBNLzA+JqnXR8PxEzZztPVi8Hw13m6zCLSBblHMEjpjSTVMONud1Q1/z+BUA
	 1YATe1U3orXT16h8i/BiEfYTjDhJFzm6h8ZcTI9UnPA7H8nixLqtIFi2iuXb5+hG7mVod
	 dOyxeaRrweOAMq5wvGWEOKBpChqPVY9TT0rBvt+R5MsmUjbc2oKX2fElg9OJIKqVG7Vxb
	 /LScS7G5HiEsu9Kps0hJHyq9D64sTrw6N4iN0l88iIJCC/ldn8xN80/gpALh/gjtTQzUa
	 S0y1860AAlTByJNJ9XVJPU0w/0yHiciPguM88x747n913N4yK8kWFI4sem9U/n4sk7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204719;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0IlTHuu/dizc/jxMV99XVQne04IlshOgYQ0IxSWQ1jg=;
	b=vW4WPXVAdhRlmzQDdq588hjR2J34LvS5P0oLJr9cS26v5oMUIQHLbdsG1wEtKlcQCxDE
	 GSL06ycSqZtww0bwfJCRbk4yXumQMZa2KE1hIRcBtVrfAQzNTn7xV8VNoKkYrytyRb2vr
	 1/7LBArDNkMd+FcEDaD5p5BCRIypIlr0Or/mErfarYdapEo9Tr8xxsHvm9oFgGmQCm/4r
	 SNxY8UKiv/xCBYjuiA+wkE7oAYWeCzEfhYnYaSpW3tXBsK7kUxnhlVxbU38Btn7zwVmEi
	 grNbDmMPR8ANGPvjxVlJn0ehgRkhnxZGm7yG8eSDA5eIFleGMZs8hZ6975l9/ZeZkgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTyJRZsP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296D9606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 23:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTyJRZsP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62B71F00936;
	Sun, 13 Dec 2026 23:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204719;
	bh=0IlTHuu/dizc/jxMV99XVQne04IlshOgYQ0IxSWQ1jg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oTyJRZsP9AnaqNkF2ZsrTtLV8vRQPjwX+xkFC18euqd4hBPLR1I06Zgf0rl+y4bww
	 OUlAjDOv8UECSsL2iNNEDt9WIissrrR/M46yFYJyE/LScwKsdUrCoa2OPq8S58Czhn
	 ttHtStfb4CL+oqzQyqdaN4fcnoGZYWmnnm8aSMYR+F6gpO2AeOSLyKl6rzwys4Cd2A
	 DXD2R0XsbBpkHKubZ+mDwmcj8LBobjSUWkB0HEDXHLWEoOj1lN3r9ugN2hopamowUj
	 yTzeZmZFcO16QaXMKUGy3sP0Sw0l486oujhWAuo2agqTCUGD54Gp2mG35ZhLaEpZ1B
	 AWKzid+eQxnYg==
Message-ID: <sashiko-outbox-267452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] soc: qcom: apr: add a helper to publish the
 service callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213231937.8635-2-zy349931@163.com>
References: <20261213231937.8635-1-zy349931@163.com>
 <20261213231937.8635-2-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 23:31:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] soc: qcom: apr: spurious rxwq flush in gpr_set_callback() on
  NULL callback
--

commit 680467c43c93cb5b21673da7353d1ebfc9ae22cf
Author: Yong Zhang <zy349931@163.com>

soc: qcom: apr: add a helper to publish the service callback

This commit adds gpr_set_callback() so GPR drivers can publish their
service callback before probe returns, and updates apr_device_probe()
and apr_device_remove() to install or clear the callback and drain the
receive workqueue.

> diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
> index 028e57bfae1e3..d2b1dd791e353 100644
> --- a/drivers/soc/qcom/apr.c
> +++ b/drivers/soc/qcom/apr.c
> @@ -259,10 +259,33 @@ static int apr_do_rx_callback(struct packet_router =
*apr, struct apr_rx_buf *abuf
>  	return 0;
>  }
> =20
> +/**
> + * gpr_set_callback() - install or remove the service callback
> + * @gdev: the GPR device
> + * @cb: the callback, or NULL to remove it
> + *
> + * The callback is published with release semantics, so everything the
> + * driver set up before this call is visible to it.  Passing NULL also
> + * drains the receive workqueue, so no callback is in flight when the
> + * function returns.  It must not be called from the callback itself.
> + */
> +void gpr_set_callback(gpr_device_t *gdev, gpr_port_cb cb)
> +{
> +	struct packet_router *pr =3D dev_get_drvdata(gdev->dev.parent);
> +
> +	/* Pairs with the acquire load in gpr_do_rx_callback(). */
> +	smp_store_release(&gdev->svc.callback, cb);
> +
> +	if (!cb)
> +		flush_workqueue(pr->rxwq);
> +}
> +EXPORT_SYMBOL_GPL(gpr_set_callback);

[ ... ]

> @@ -345,8 +370,18 @@ static int apr_device_probe(struct device *dev)
>  	int ret;
> =20
>  	ret =3D adrv->probe(adev);
> -	if (!ret)
> -		adev->svc.callback =3D adrv->gpr_callback;
> +	if (ret) {
> +		/*
> +		 * The driver may have installed its callback before it failed.
> +		 * Remove it and drain the receive workqueue before devres
> +		 * frees the driver data.  The driver core clears the driver
> +		 * data after devres_release_all().
> +		 */
> +		gpr_set_callback(adev, NULL);
> +	} else if (!READ_ONCE(adev->svc.callback)) {
> +		/* Drivers that need replies while probing install it earlier. */
> +		gpr_set_callback(adev, adrv->gpr_callback);
> +	}
> =20
>  	return ret;
>  }

[Severity: Low]
Should gpr_set_callback() skip flush_workqueue(pr->rxwq) when
gdev->svc.callback was already NULL?

APR drivers such as q6core leave adrv->gpr_callback NULL, so every
successful APR probe hits the else-if branch in apr_device_probe() and
synchronously flushes pr->rxwq even though apr_do_rx_callback() never
uses svc->callback.

The same flush happens on every deferred probe that never installed a
callback, such as prm_probe() returning -EPROBE_DEFER while q6apm is
actively receiving replies on pr->rxwq.

Using xchg_release() in gpr_set_callback() and flushing only when
clearing a previously non-NULL callback would avoid these stalls on the
shared receive workqueue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213231937.8635=
-1-zy349931@163.com?part=3D1
