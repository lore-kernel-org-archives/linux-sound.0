Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199041;
	b=D2qg8iIxfUKU3OoHkaAJOIDSeDmSz151zyCI78gYV7FMp39JgDHqdDRD3FfeewVt3qnH
	 U+MncRH3KzgQ6VMCfYs54vonaTA9qRDBlhoNA4ZGTzPY0HLOtfuPYHrS2sQoM213G6kjl
	 1yj6MdFB+M5egfFUoNu9ZnDF3GjlqOzHXLzA9XmlUWE3iDUSMRVZe0FIl/Y/2aVehtIrY
	 3QXMAHcNlpKrJNF5UU5JTpN9YgOR+DjCA540x70X7G+C5kf3HDLuTqeqCjGltTqCPvH7L
	 rE6jpoxgZrULvt7Ge3HtNtFY/JYrWYKhJuPOn+iu9YZ2939urn+DJMpn+kYOLEBHwmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199041;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QaKvNZ8C1HMkI967phIRLhoBDJBDdwkpxGmvMO0eXP8=;
	b=JC6qdeNSGDIAdaK4txEoTnVTxVY8EjcHmuLpAW2WsOIPJCXSyrnsw8PAJnMVJwV5Dg9u
	 hLygF3FwKkCqhTbhpiyQAh681wFIrozlvzteQ3WlaJSi9exI6QhL4UBStTaK0vveYvBcR
	 +thN5kP8kLktWpnAIdCzoSqd6SjZiwROdBB/QHn+dDx2KErf46aJIimaUiu6x9yf5VjjB
	 VlbaWmyhArpw++yHyUvWa3z7c+mq57MFj7bzpMHclF606Rhcafd4/XOf+M2bIbAhXJLhO
	 YYhSQPeW/1EEfcSKuEeKKd58DmT0uQ1KtQnl4UCfx/XN8uT/Zd1V/o7anPhe1wVzZRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKEAKtQG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B84606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 21:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKEAKtQG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEA851F00936;
	Sun, 13 Dec 2026 21:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797199040;
	bh=QaKvNZ8C1HMkI967phIRLhoBDJBDdwkpxGmvMO0eXP8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iKEAKtQG0FixgPQnk8s5mzwYjsb7wqVOB29s0WUY1Fq+gPKZZFAvxOkrx4xtwsr3A
	 4il44Q/FobL5QYVYp1/7Fb2lLvrib2Wmx/cDCLo8ype2dzLHZqvY4FzOkcmmk0Df4I
	 Mt+2dk6uP4OtTQ8yGHtQN1sfUGIWtWExOmmLTACrXSsQMexRycz4AiLSJ9Kuh+U9Ke
	 KJ52YWxQJvS28Kzw7/hE9EOuHRGvWuTW1nxUrYcr4OgH05dtKCP6MAXW+8jAaxtN2I
	 TBsHWVOkuTGnCZNLfWkKVGQ1KNQgNX8EnPaPb0mA0sHWuG7ybW10Rm29wfF7xYiZcj
	 Cx0CXqg2Ts76g==
Message-ID: <sashiko-outbox-267332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: qcom: q6apm/q6prm: publish driver data with
 release semantics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213214402.18351-1-zy349931@163.com>
References: <20261213214402.18351-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 21:57:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: qcom: commit message and comment contradict
  apr_device_probe()
- [Low] ASoC: qcom: direct struct device.driver_data access bypasses
  drvdata API
- [Low] ASoC: qcom: q6apm/q6prm: missing Fixes trailer for commit
  ef7062864c05
--

commit 28cee5bdfb0ba23a3a79178e1fed7a22f6733a8f
Author: Yong Zhang <zy349931@163.com>

> ASoC: qcom: q6apm/q6prm: publish driver data with release semantics
>
> The GPR callback can run as soon as the service is registered, and the
> APR core now installs it before the driver's probe runs so that a reply
> to a command sent from probe is not dropped.  The callback reads the
> driver data with dev_get_drvdata(), while probe stores it with
> dev_set_drvdata() after initialising the structures it points to; both
> are plain accesses, so on weakly ordered CPUs the store can become
> visible before the initialisation.
>
> Publish the driver data with smp_store_release() and load it with
> smp_load_acquire() in the callback of both drivers.
>
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
This fixes the missing memory ordering on the driver-data publication
introduced by commit ef7062864c05 ("ASoC: qcom: q6apm: Guard callbacks
until probe data is ready").  Should this include:

  Fixes: ef7062864c05 ("ASoC: qcom: q6apm: Guard callbacks until probe data=
 is ready")

> diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
> index 4cb597d737b16..bf95796aa5ee1 100644
> --- a/sound/soc/qcom/qdsp6/q6apm.c
> +++ b/sound/soc/qcom/qdsp6/q6apm.c
> @@ -903,7 +903,12 @@ static int apm_probe(gpr_device_t *gdev)
> =20
>  	idr_init(&apm->modules_idr);
> =20
> -	dev_set_drvdata(dev, apm);
> +	/*
> +	 * Publish the driver data before the state query below can be
> +	 * answered; the callback pairs with this through
> +	 * smp_load_acquire().
> +	 */

[Severity: Medium]
Are the commit message and this comment accurate about when the APR core
installs the GPR callback?

In this tree, apr_device_probe() still installs gpr_callback only after
probe succeeds:

drivers/soc/qcom/apr.c:apr_device_probe() {
    ...
	ret =3D adrv->probe(adev);
	if (!ret)
		adev->svc.callback =3D adrv->gpr_callback;
    ...
}

Because svc->callback remains NULL during apm_probe(),
gpr_do_rx_callback() drops the reply to q6apm_get_apm_state() and
audioreach_send_cmd_sync() times out after 5 * HZ.  It looks like this
patch assumes an APR core change that is not in the tree.

> +	smp_store_release(&dev->driver_data, apm);
>  	g_apm =3D apm;
> =20
>  	q6apm_get_apm_state(apm);

[Severity: Low]
Should q6apm and q6prm access dev->driver_data directly here (and in
apm_callback(), prm_probe(), and prm_callback()) instead of using
dev_set_drvdata() and dev_get_drvdata()?

struct device documents driver_data as an internal field to be accessed
through those helpers.  Using it as a lockless publication channel for
asynchronous callbacks also conflicts with driver-core teardown.

On probe failure (such as -EPROBE_DEFER in prm_probe()) or unbind,
device_unbind_cleanup() frees the devm allocation before clearing
driver_data with a plain dev_set_drvdata(dev, NULL), leaving a
concurrent callback racing with freed memory if callbacks run in probe.

Synchronizing callback activation and ordering in the APR/GPR bus layer
would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213214402.1835=
1-1-zy349931@163.com?part=3D1
