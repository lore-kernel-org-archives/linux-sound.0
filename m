Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202702;
	b=apZqLYDuFL6/m9ZEnKTcWA03tqwpBtU3KIPsBMhcBBtlFWvuMEGO1viZjzC1oFWY4LQN
	 f1HP0jUtwpLuPgdHWU+LThBXynK5zojFEXsxOxxIqRlLBzQvKwfUEHEAHurFntnXjvJ4O
	 mWeNSCpFpkZlriE+Wa9iIB25wgxqkSr+1ZlyeZ9guoZnlHiOgiwIXLX4dPkRJ0pPDCTE4
	 J7iWAdG1aL9XboyCeE++kWzUy9xjX01D9Vw59vCoudJbkLtn02i2L+0kjLgUiFGkv1xfX
	 NNLbr10inXhVN4r8mXi/4rpDJDkJBezFGgyUYvTojtPQMsTAdb3xvIpsBkalmpdPkoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6fuGteigHS2/qfoMIjDkVtyWmWmYzalDNgSjdUspRXs=;
	b=syJugxa1uRU4PZswwo0GALpO/i0XcnQkWULdLk9xlZkzDoxrlQd6sFm6sWH+dxpbuARC
	 bJ+lWyN1yY1EktP/ngrOmK5FPkQEzRPGYGVBwnz9HjD0WvsF3zQHlrI2Qa3WCtuIckW6h
	 wd77dEtICBZP0vewbiMRBNewgdVc0riqNLL9bOcoEDrBAm84phnIvHutZlWJtbqu7thQ1
	 wu3GGBymSfESw/T3e1Kb2HMP+s8xeUxTMa1rTqLR5Yur1wojFMJsB1KxNcNs+uuW4P1Dq
	 XH4J+9gusZXLTxHklUI6a8tbkQ+dwAkmdsi2w50aK98/wDJMkG6m0/G0EwNDDIQFKcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NACzmdkL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0A8606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 22:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NACzmdkL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CCDE1F01562;
	Sun, 13 Dec 2026 22:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202702;
	bh=6fuGteigHS2/qfoMIjDkVtyWmWmYzalDNgSjdUspRXs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NACzmdkLqS0FoVNIl8BZYv2Ss3j1wiAmN+NWEwp63N7SLWeqE65H/2xZ5DBnXY6qW
	 yU6884pwiDqOFPw8FvvAszKsgPgnT/SoKj8t8yTZ7UOVQprfXBFqFknqi6FUABbZav
	 fuF6Votz9XjWqO8xdIvOgNwzE768LyHg7ahV66nVE0kCknCU938WmXiaRrzBRe6xSp
	 baonl79ZcdylaOUro7yLJ6F4L3R3RcAZW0EvRplnlujScFj/1Kx1bQ1Nm/tYifWz7v
	 2VflmNfTCBDF3hWFNohv12VsNegqU2oxP5jauFM5GCOeDRwKhKyW79TsC5CEWhaJpL
	 4QWSLxalvKALw==
Message-ID: <sashiko-outbox-267392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] soc: qcom: apr: add a helper to publish the
 service callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213224603.25387-2-zy349931@163.com>
References: <20261213224603.25387-1-zy349931@163.com>
 <20261213224603.25387-2-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 22:58:21 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] soc: qcom: apr: premature dev_set_drvdata(dev, NULL) in
  apr_device_probe()
- [Medium] soc: qcom: apr: missing release ordering in
  apr_device_probe() fallback
- [Low] soc: qcom: apr: stale svc.callback after remove breaks re-probe
  check
- [Low] soc: qcom: apr: gpr_set_callback() NULL removal lacks rxwq sync
  and doc
--

commit 6d83a88485407683fb8e91e2d12ae103d9c7969c
Author: Yong Zhang <zy349931@163.com>

soc: qcom: apr: add a helper to publish the service callback

This commit adds gpr_set_callback() so GPR drivers can publish their
service callback with release semantics before probe() returns, pairs it
with an acquire load in gpr_do_rx_callback(), and tears down the callback
and driver data on probe failure.

> diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
> index 028e57bfae1e3..32f60eeb5faed 100644
> --- a/drivers/soc/qcom/apr.c
> +++ b/drivers/soc/qcom/apr.c

[ ... ]

> @@ -342,11 +345,24 @@ static int apr_device_probe(struct device *dev)
>  {
>  	struct apr_device *adev =3D to_apr_device(dev);
>  	struct apr_driver *adrv =3D to_apr_driver(dev->driver);
> +	struct packet_router *apr =3D dev_get_drvdata(dev->parent);
>  	int ret;
> =20
>  	ret =3D adrv->probe(adev);
> -	if (!ret)
> -		adev->svc.callback =3D adrv->gpr_callback;
> +	if (ret) {
> +		/*
> +		 * The driver may have installed its callback before it failed.
> +		 * Drop it and drain the receive workqueue before devres frees
> +		 * the driver data, and make sure the stale driver data cannot
> +		 * be observed on a re-probe.
> +		 */
> +		WRITE_ONCE(adev->svc.callback, NULL);
> +		flush_workqueue(apr->rxwq);
> +		dev_set_drvdata(dev, NULL);

[Severity: Medium]
Can clearing dev_set_drvdata(dev, NULL) here cause NULL pointer dereferences
before really_probe() finishes cleanup?

device_unbind_cleanup() already calls dev_set_drvdata(dev, NULL) on probe
failure, after devres_release_all(dev) and device_set_driver(dev, NULL).

For PR_TYPE_APR devices, apr_do_rx_callback() ignores svc->callback and
invokes adrv->callback() while adev->dev.driver is still set, so callbacks
such as q6adm_callback() dereference NULL drvdata.

devres_release_all(dev) can also tear down children from
devm_of_platform_populate() and invoke parent helpers such as
q6prm_release_lpass_clock() after drvdata is already NULL.  Dropping this
call lets the driver core clear drvdata at the right point.

> +	} else if (!READ_ONCE(adev->svc.callback)) {

[Severity: Low]
Will a stale adev->svc.callback left behind by apr_device_remove() cause
this check to skip installing adrv->gpr_callback on re-probe?

apr_device_remove() never resets adev->svc.callback to NULL, so after an
unbind and re-probe (for example via sysfs unbind/bind or
CONFIG_DEBUG_TEST_DRIVER_REMOVE), adev->svc.callback still holds the
previous driver's pointer.

apr_device_remove() currently also removes adev->svc.id from svcs_idr and
probe does not re-insert it, so gpr_do_rx_callback() cannot reach the stale
pointer today.  Clearing adev->svc.callback in apr_device_remove() keeps
the state consistent.

> +		/* Drivers that need replies while probing install it earlier. */
> +		WRITE_ONCE(adev->svc.callback, adrv->gpr_callback);
> +	}

[Severity: Medium]
Should this fallback store use gpr_set_callback() instead of WRITE_ONCE()?

gpr_do_rx_callback() loads svc->callback with smp_load_acquire().  On
weakly-ordered architectures such as ARM64, a plain WRITE_ONCE() here lets
the callback store become visible to apr->rxwq before probe initialization
stores such as dev_set_drvdata() and init_waitqueue_head() in prm_probe().

A concurrent reply can then observe NULL drvdata or uninitialized waitqueue
state.

> diff --git a/include/linux/soc/qcom/apr.h b/include/linux/soc/qcom/apr.h
> index 2e4231092088e..ebafab24218bb 100644
> --- a/include/linux/soc/qcom/apr.h
> +++ b/include/linux/soc/qcom/apr.h
> @@ -149,6 +149,20 @@ struct apr_device {
> =20
>  typedef struct apr_device gpr_device_t;
> =20
> +/**
> + * gpr_set_callback() - install the service callback
> + * @gdev: the GPR device
> + * @cb: the callback, or NULL to remove it
> + *
> + * Publishers use release semantics, so everything the driver set up
> + * before this call is visible to the callback.
> + */
> +static inline void gpr_set_callback(gpr_device_t *gdev, gpr_port_cb cb)
> +{
> +	/* Pairs with the acquire load in gpr_do_rx_callback(). */
> +	smp_store_release(&gdev->svc.callback, cb);
> +}

[Severity: Low]
Is it safe to advertise passing NULL to gpr_set_callback() to remove the
callback when it does not synchronize with apr->rxwq?

Storing NULL does not wait for an in-flight gpr_do_rx_callback() on
apr->rxwq to finish.  Because struct packet_router is opaque to drivers,
callers cannot flush rxwq themselves before freeing non-devres state,
risking a use-after-free.

In addition, calling gpr_set_callback(gdev, NULL) before returning 0 from
probe() is silently undone when apr_device_probe() sees
!READ_ONCE(adev->svc.callback) and reinstalls adrv->gpr_callback.

Either gpr_set_callback() should flush rxwq out-of-line when cb is NULL, or
the kernel-doc should not advertise NULL removal without documenting these
constraints.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213224603.2538=
7-1-zy349931@163.com?part=3D1
