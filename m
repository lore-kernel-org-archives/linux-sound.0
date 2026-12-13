Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202584;
	b=sgjR9pQoweSxhJK6Yb7hX3pWiKYdrwioxul09x3vhBEcIoBDwt5FYQZVMTBC4IB+4PxH
	 VI5/XMjpcVxlsHqiPtVG8X0zxYhF/ld4iJfIgfUX8gJB+6vwz7L9Rpy1mVNzJOc5qrq4V
	 XwunzOaOvxjTilbrDcViFH3R2omBMuXOLYqRQUBqARaR99HmEvLXjikHtPVYoMYx2IqZu
	 Svo87R8YUSe7SVQZikTTHlvPnFMi9bdcLmTDO8upbV5BB/v2sbtxfyfD//qMk0LnVizP0
	 TWNNVMod9PhtMyidaBlXWKUmj5xaEj5E0mAWhKHOO8iisuzCk8BMCpJQn95anCRwFAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202584;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5RxPEIulwvkG6wUDMH5w6YGFl12sS6h6cBZuQQteuQ8=;
	b=s8uDrMC2q67etYaLIGUQv5NE6JD16SYk+xGVoxUhksNVFSTs5omFHJdpWjaaYoxcqBMy
	 wupMyDQOsk2t7uLUKhC4gdhCrjf536v2Ojp94jT5dBn864ywHxjnyY2kLV/DsrVVtqu2C
	 +c3Ox3N2qhpL1TPydvSi6q4QP06Cao4KVlHXnkmrGl79XeOwHalueAmj2kxp5ezUELsI9
	 b27FFbvimF+3EDxDK5ICBGMxvor2xWAGZ6PUh5shQl1JK0YzK4YmQnyADe7U2GEVxgbbE
	 AGtyZmjBotAGdzYBnazi6Z764v0/i5LQKAgtDQYyjK+pESsD4BszeiJCFEYBCGdDOFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dD/JuDai";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0ED606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 22:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dD/JuDai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AFF81F01562;
	Sun, 13 Dec 2026 22:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202583;
	bh=5RxPEIulwvkG6wUDMH5w6YGFl12sS6h6cBZuQQteuQ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dD/JuDaiiljdJjPEUpfJLdxw+Gbpua4IPU0XYczqd85dqo+snqWQUsYlz8ovCQR77
	 L4qOm37Mjrq1uUPRy/U5MbvMDd0yQxkW8fATu39yNL2oslNHquH0a8DdYVxXbPFXFx
	 DgQrmNLEsDYqG9CDNvdd7WZxwgmdqDs7Z+fq45OD+9hPrMAnPSAqszvoBlYlTcJvXe
	 59GDW0PB/v3MxlGaMpL+dLnVrXZfPFjyGyC1132Eqn0AN6IJngg0wcXO/33omItBov
	 9/2h6f1GjW3fPo6jU6LWz4do+34FmWzDKwyzLs8VH1FqzhZakDx6JulZnSuXn0UR9j
	 ToOruEBJIpasw==
Message-ID: <sashiko-outbox-267387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] ASoC: qcom: q6apm: install the callback once the
 driver data is ready
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213224603.25387-3-zy349931@163.com>
References: <20261213224603.25387-1-zy349931@163.com>
 <20261213224603.25387-3-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 22:56:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: qcom: q6apm: duplicate and premature g_apm publication
  in apm_probe()
- [Low] ASoC: qcom: q6apm: missing Fixes trailer for commit 5477518b8a0e
--

commit 1c6c73890a9398e583e9a6d6f72c28f1573fbc9b
Author: Yong Zhang <zy349931@163.com>

> ASoC: qcom: q6apm: install the callback once the driver data is ready
>
> q6apm sends APM_CMD_GET_SPF_STATE from its probe and waits for the reply.
> Install the service callback right after publishing the driver data, so
> that the reply is handled instead of being dropped.
>
> The callback is published with release semantics through
> gpr_set_callback(), which pairs with the acquire load in the GPR receive
> path, so everything initialised before this point is visible to it.
>
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
This fixes a boot bug where apm_probe() sends APM_CMD_GET_SPF_STATE before
the GPR callback is installed and drops the reply.  Should this include:

  Fixes: 5477518b8a0e ("ASoC: qdsp6: audioreach: add q6apm support")

> diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
> index 4cb597d737b16..6eaedd797f6cc 100644
> --- a/sound/soc/qcom/qdsp6/q6apm.c
> +++ b/sound/soc/qcom/qdsp6/q6apm.c

[ ... ]

> @@ -906,6 +908,14 @@ static int apm_probe(gpr_device_t *gdev)
>  	dev_set_drvdata(dev, apm);
>  	g_apm =3D apm;
> =20
> +	/*
> +	 * Install the callback once the driver data is in place: the state
> +	 * query below is answered asynchronously and the reply is handled by
> +	 * apm_callback().
> +	 */
> +	gpr_set_callback(gdev, apm_callback);
> +	g_apm =3D apm;
> +
>  	q6apm_get_apm_state(apm);

[Severity: Medium]
Should the earlier g_apm =3D apm assignment before gpr_set_callback() be
removed?

Leaving it in place publishes g_apm before apm_callback is installed, so a
concurrent caller of q6apm_is_adsp_ready() can send a command whose reply
is dropped:

CPU0                              CPU1
apm_probe()
  g_apm =3D apm
                                  prm_probe()
                                    q6apm_is_adsp_ready()
                                      q6apm_get_apm_state(g_apm)
                                        ...
                                        send APM_CMD_GET_SPF_STATE
                                        <-- callback still NULL
  gpr_set_callback(...)
  g_apm =3D apm

If the DSP reply arrives before gpr_set_callback(), gpr_do_rx_callback()
drops it and q6apm_is_adsp_ready() stalls for the 5-second timeout while
holding apm->lock, blocking apm_probe()'s own state query and returning a
false not-ready result.

Even without the first store, g_apm =3D apm can reorder ahead of
gpr_set_callback() on weakly ordered CPUs, and q6apm_is_adsp_ready() reads
g_apm without acquire ordering.  Pairing smp_store_release() on g_apm with
smp_load_acquire() in q6apm_is_adsp_ready() (or a lock) would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213224603.2538=
7-1-zy349931@163.com?part=3D2
