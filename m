Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068620;
	b=JODr1y1SAWhD24p3pbIUQ/9KH1sQ/bpWZe+srHIWktjhrOLSQjDZypI8jAwLXYPW8tnA
	 /yB34K3eDlUlO/EPsdNPmuab+ncamyvVVAfkI0w0NxlGj2EkSFO+lvQQLdqGr5Kb1JmL8
	 2u15GB/ELpRBnnM/qzm+IqKxrDAJQIbAIVw4Y8RtEtyG+TRcTcPEBQEaGhvE9Q7D1Buqb
	 66ETZi8gWfR9cxuyX1Qyo8xVzmngDL3yW6rObv33ilSyuLzqgpP9zcNhOs0beO9IoAUbv
	 StD5WPsEDcEf/Z5jgyGyr/gGQZe64W8o273HoMVDoFF9SPFqh/4TF3VkY+l+YVJTpxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MF86mjsyaSopbbte6WZbvh7arae5b2X808bQXkT6PCE=;
	b=hBG4oXLJkUnO86CQv1NrNv8XYwQ9bIBj0NBb4BUSKg/jJDKLvAVrRT3F7MN/UhvZWByC
	 e14XCGGmDxHG7ga5/6cwasZYeu8y1R5sXBrzRB5T8jfngql0w3yj46VAplfRQoctm446s
	 cU9uvbPRxa3DRuLA2wIaseCRjJnmvXrw2HsBE1/PeJ2QobV8PZTY95pRaEEQlMhPDllmn
	 WzDcc8CFKeJIWkAx6yk8ApoVrnVNOH7IRiHe4xIGLV7bq3jTNlpSwO3kZM+m8rT+MXa1b
	 /O5zyCoMC4y9xtDa6WXS/l2LXTt4RbJ/Fh994oHbsXMEEmTn+D/jfZxtbs7OsWnlzIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIoleImI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A86606A31D
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 09:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIoleImI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695381F00936;
	Sat, 12 Dec 2026 09:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068620;
	bh=MF86mjsyaSopbbte6WZbvh7arae5b2X808bQXkT6PCE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oIoleImIY4zjlIk2BI/z1RU351xfv82yz3vVGS79WLDiWM2YBkVpSPaJlzes1R7kJ
	 1LeT0h51duzkstKJolrJAE7bQajgyvqCtHwFJlZtwHdB1jhXIIPGhz2WzwIi9mJsXP
	 qImRpXmnoYE1qePLSkSDhSi6fcVj3Xik5JLGuQfeVS5NNcFsKDYK9PO+EdKEs/pVkL
	 IF7Z61aAbkxJ8ughnsTQXOaPhkXOX5siN+iUmwVbRqISzGi0mB0LXGGNxoKMdp7ygP
	 Scj28xxTdEKlfTmujuJEFDRB+AqY2+2/JdK06L+wWwhC6lJXgxBFfGJMzqwQt2Iett
	 v7gQV2lqk8Z4g==
Message-ID: <sashiko-outbox-265301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: uda1380: cancel the flush work on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261212092918.2753391-1-haojiang@stu.pku.edu.cn>
References: <20261212092918.2753391-1-haojiang@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 09:43:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: uda1380: double component unregister in
  uda1380_i2c_remove()
- [Medium] ASoC: uda1380: cancel uninitialized work in
  uda1380_i2c_remove()
--

commit 3e6ebc16ea7396a930e411f44d4858770d6b3f25
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

ASoC: uda1380: cancel the flush work on remove

This commit adds a .remove callback to the uda1380 I2C driver to unregister
the ASoC component and cancel uda1380->work synchronously before devres fre=
es
the driver private data.

> diff --git a/sound/soc/codecs/uda1380.c b/sound/soc/codecs/uda1380.c
> index d2a64740d5df5..0ab95626a3839 100644
> --- a/sound/soc/codecs/uda1380.c
> +++ b/sound/soc/codecs/uda1380.c
> @@ -811,6 +811,14 @@ static int uda1380_i2c_probe(struct i2c_client *i2c)
>  	return ret;
>  }
> =20
> +static void uda1380_i2c_remove(struct i2c_client *i2c)
> +{
> +	struct uda1380_priv *uda1380 =3D i2c_get_clientdata(i2c);
> +
> +	snd_soc_unregister_component(&i2c->dev);

[Severity: High]
Does this unregister the ASoC component twice on every device removal?

uda1380_i2c_probe() uses devm_snd_soc_register_component(), so devres calls
devm_component_release() right after uda1380_i2c_remove() returns.  The
second unregister then runs list_del() on a poisoned list_head, causing list
corruption or an oops.

Switching to snd_soc_register_component(), or keeping devm and cancelling
uda1380->work in soc_component_dev_uda1380.remove, would avoid the double
unregister.

> +	cancel_work_sync(&uda1380->work);

[Severity: Medium]
Can cancel_work_sync() run on an uninitialized uda1380->work here?

uda1380_i2c_probe() zero-allocates uda1380->work, while INIT_WORK() is only
called in the component probe callback uda1380_probe().  If the I2C device =
is
removed before any ASoC card binds, cancel_work_sync() reaches __flush_work=
()
with work->func =3D=3D NULL and triggers WARN_ON(!work->func).

Moving INIT_WORK() into uda1380_i2c_probe(), or cancelling the work in the
component .remove callback, would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212092918.2753=
391-1-haojiang@stu.pku.edu.cn?part=3D1
