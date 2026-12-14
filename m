Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248475;
	b=ub7Y6QOuJcbzbEoZR03utwv4ZWXtUrWpQLObDUrqH7lcT0O2IQJYwxaq/w2le+nkxyf4
	 VJfKNXsSMrfbY7UzcsZwoG76jiQD4+JO2+KgDwwdE9k5FKOKbzOz0ptv1f0isBQLmtJE6
	 zx1llGQzXo8YF0GcfaPLtBbFN8BzjkdUhJ/zpzlXGWX735i17he0cIUrspyeXtXMJ8rwl
	 PU/s2Bw8Xd1N22YSZnSlUDqzFhvPvTUFpSX5SAjZGOR62pqRWcr08vhyu389TPL7Vhums
	 pMrT0+ojRztzqTsZLSyb4xYL0UxVpW6T3N+8vGhZ5vqUsGzzDjZmCOTeMi5wbrAXtFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IlZdNqk8JwKGhAVNj8/M7bZj44ILCofIcWY3HaRXEjw=;
	b=mCrkT9mQtmLwaQK/JOnZU4vdvK8aOkOwzdnxlsG6kSzrZm9XwxfT7Hq4YSVfN/FP3ySx
	 deUdfJGfmUBFwOqYQ93DFv0CVai48nRk6horIeJmODPOvvFQivzpq3oZsZvJ4z1UYeBZA
	 0smd3zDsIwNUU2Sce8qHgSdUmtolAPrhbsHi3GJTCluwamq+uUW3cQE3t5RGstawaiutu
	 CbOfalpHd26DiVOIjXecIg7VMTMc+i3aLHfI+M9BhVMrDth2SVZiIeciKsgBZDpSDPScq
	 exmIa/b1RqdhCzWvuyIL37wSJtjMRKHSHzwxxpk5i8yvi2nIF5ECUAllF+H7zZpQflw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkoLsPwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B6A606A329
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkoLsPwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A3FE1F00936;
	Mon, 14 Dec 2026 11:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248475;
	bh=IlZdNqk8JwKGhAVNj8/M7bZj44ILCofIcWY3HaRXEjw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PkoLsPwvkgLgW4z7U3sm4nW6PYQCbTXnIELFQctA6VxKY2YPMct28Ufa1gtEQCwDz
	 nFLgU9OAJi2q5kl0D9VE2DEONngnhtIVbqj3ZcRs98BJeWAO7c9qL0X2fIjQ4fEcud
	 to1gsw45CryV/VOa7+CxjYTLaBDOvVEsZT9zFaZWoQBD117KH7M2JOTB3aepZGIbFZ
	 FUX8/axMYqBXO9IAWWjx19e7ou4QzNytoZIC8vuNLplE9C4t+dXU2jnNtqn/EiX76S
	 CC1/KcpQMmZsED1Zz1hqiZbVJY7VxujIRejUIGcI0FsSD16ox9Gh9mA+Pl89J/F8Xt
	 3QydpTkwZY6oA==
Message-ID: <sashiko-outbox-268459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ASoC: rockchip: rockchip_sai: Enable runtime PM
 earlier in probe
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214112640.532744-3-phucduc.bui@gmail.com>
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
 <20261214112640.532744-3-phucduc.bui@gmail.com>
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
Date: Mon, 14 Dec 2026 11:41:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rockchip: rockchip_sai_probe() drops
  pm_runtime_use_autosuspend()
--

commit 7b43002c6e87f70b77922de69b487966bc427837
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe

This commit enables runtime PM earlier in rockchip_sai_probe() and registers
a devm action to handle runtime suspend on probe error paths and unbind.

> diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockc=
hip_sai.c
> index d3f7ecb4ed92d..afe779036765a 100644
> --- a/sound/soc/rockchip/rockchip_sai.c
> +++ b/sound/soc/rockchip/rockchip_sai.c

[ ... ]

> @@ -1472,75 +1472,60 @@ static int rockchip_sai_probe(struct platform_dev=
ice *pdev)

[ ... ]

> -	ret =3D devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
> -	if (ret)
> -		goto err_runtime_suspend;
> +	pm_runtime_put_sync(&pdev->dev);
> =20
> -	ret =3D devm_snd_soc_register_component(&pdev->dev,
> -					      &rockchip_sai_component,
> -					      dai, 1);
> +	ret =3D devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
>  	if (ret)
> -		goto err_runtime_suspend;
> -
> -	pm_runtime_use_autosuspend(&pdev->dev);
> -	pm_runtime_put(&pdev->dev);

[Severity: Medium]
Was dropping pm_runtime_use_autosuspend(&pdev->dev) intentional?

Without it, dev->power.use_autosuspend stays false, so reads and writes to
power/autosuspend_delay_ms fail with -EIO.  Autosuspends from
snd_soc_pcm_component_pm_runtime_put() also suspend immediately on every PCM
close, incurring the 40us delay, clock teardown, and a full regcache_sync().

Since devm_pm_runtime_enable() already calls pm_runtime_dont_use_autosuspen=
d()
on teardown, keeping pm_runtime_use_autosuspend(&pdev->dev) before dropping
the probe reference needs no extra cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214112640.5327=
44-1-phucduc.bui@gmail.com?part=3D2
