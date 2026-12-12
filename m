Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069066;
	b=pZSz/3axVFMIJMNarTiPrBQ7fvzvTIosnf7E3jTu7H1UmlJWuNr+RWAxeHTh7tOJOkeo
	 trKXxZotNxMBpcZubKp0UzlilW9SJJOZ6J7MAnsk5hnKvrStctolu2+QteRq0/4+y7TX+
	 Rnd+nboB0m0LaPIB8A/EjZ4ZP+WeWZVAKxyIi2DSXnfXB3MkGNMO3TU5c9BRotPzSA3Cw
	 v7NMGnSQfedH+5hbCKscclNuNqsRjIQqY/scbuAOJuIX7u1hhmI26EQtczG8iF/TE16Vj
	 5xRRwRuB4UtPrvrnamEKadeN/VPHk2ryuhbTf97RXBBAiyS1Y6SV5CCawkv7xPDcNJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9HcvIk87A3bEkFBIGeLYJb3RnwiPK33WWRPSw7Je70k=;
	b=zbNHaO7kv5RMo4OAifje9sLX5pCpZF2sOrOJa75Zp1L/ds02n+mm8yTdYRUANkv9WDXA
	 beHkiTJBkvh34u8AGb0v/BAtOjoFlZXuVN5M0Q2LDR5+5X6dnJQl3vsbhz/1XOJuBS5F2
	 dSaH50rzsJueEiu+ASZGcraCvaGRh4r8GOdn+Is2ikXiVzKkiBUaGiotUvgYdgz0/nAQE
	 K94ccdwxItFXSdQJKHt1KZy+vFK8BpKZ3xent54tdyNDXx9XPxl5oI4MQwOQyr0fTzpLH
	 gaqvoKA5eU997OjixQtbC5310MWMZtM+/hzLLItnKkyHSGJTYAhrnT9iaUAcS2ZMGvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TR48gcUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAB4606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 09:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TR48gcUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2CA1F00936;
	Sat, 12 Dec 2026 09:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069065;
	bh=9HcvIk87A3bEkFBIGeLYJb3RnwiPK33WWRPSw7Je70k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TR48gcUQW7PvZXp8Bo1eh2Hj0Y9xcMA4yzQimjcNfSOU1S+1/7w0fkF38cJRo6p2O
	 qCjQ+IyssMVggcl/MX07uM0+EdANFPY2fqIozJfQxkUZ9Rwe9Nrmfa+8aJGafTRZPc
	 5W+xvavkzWS9ej9ZDJQac8KvixdpLw/w1bQCVv/sKGEHZa02wg4zA0Zgv54OhZSxsU
	 DurGakUt382P5YCLWwAhEHU9D0YxmYdPu3czd73QEzN5PvDtekDq8Xga2nY2K+gW0w
	 xohJalZ9q/PaW4k6TGnQU74BVRi1XYFHSowgAK0DBn978yRPdxDnZ59vtIk7Fm220g
	 u7CQaq8UT4F5Q==
Message-ID: <sashiko-outbox-265322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: q6routing: unregister component before kfree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261212093012.2753865-1-haojiang@stu.pku.edu.cn>
References: <20261212093012.2753865-1-haojiang@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 09:51:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: q6routing: asymmetric devm and manual component teardown
  in remove()
--

commit b6a9a454f273ce887bf8db59360b79a4d36837a8
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

ASoC: q6routing: unregister component before kfree

This commit calls snd_soc_unregister_component() in
q6pcm_routing_remove() before freeing routing_data to avoid a
use-after-free in routing_hw_params().

> diff --git a/sound/soc/qcom/qdsp6/q6routing.c b/sound/soc/qcom/qdsp6/q6ro=
uting.c
> index ea511200c8d72..372d0b9d83232 100644
> --- a/sound/soc/qcom/qdsp6/q6routing.c
> +++ b/sound/soc/qcom/qdsp6/q6routing.c
> @@ -1235,6 +1235,7 @@ static int q6pcm_routing_probe(struct platform_devi=
ce *pdev)
> =20
>  static void q6pcm_routing_remove(struct platform_device *pdev)
>  {
> +	snd_soc_unregister_component(&pdev->dev);
>  	kfree(routing_data);
>  	routing_data =3D NULL;
>  }

[Severity: Low]
Does calling snd_soc_unregister_component() here leave an asymmetric mix
of devm registration and manual teardown?

q6pcm_routing_probe() allocates routing_data with unmanaged kzalloc_obj()
and ends with devm_snd_soc_register_component(), so the devres release
action stays registered and still runs as a no-op during
devres_release_all().

Using devm_kzalloc_obj() and devm_add_action_or_reset() before
devm_snd_soc_register_component() (dropping q6pcm_routing_remove()), or
using non-devm snd_soc_register_component() in probe, would keep
registration and teardown symmetric like the sibling qdsp6 drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212093012.2753=
865-1-haojiang@stu.pku.edu.cn?part=3D1
