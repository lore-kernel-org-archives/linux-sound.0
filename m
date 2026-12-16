Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430195;
	b=IuNkC7NT3ZTS+LCz7YtzyUS6ab4eP0T+nCEGTZIEmRz71EW6+nyzz8vyG7+Iret03bK0
	 NqnOXED36EgJmQFzSFnQCyU9upcNvORd5sBBcYz+/kteAjStBztlbZeuQQWtyTfGdKqGP
	 wzB47wjE5rYevaxnpt4zgOH1O3GUTDxgzEnNb4bMSpfH+OCqWIglpMCHOhuL83uRQ3x0R
	 FHrN1qjCnCfRFE7dD1rGc1LYBO1VsJIHZlcmB6XRcHl0zRYxDAaqKN4jZK8O1rZDlymlW
	 5/d7BIdnRwCok4M8yB8IhOTsBJTAgfpc4j1moCd3XdxFuSDu9/T0RQ+N4dX/hbDRqsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430195;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IzYhyqtZ6rChfhMk8WBgwjPaZzd9S5w3HKXXfUMZyzc=;
	b=UkBZ3odieEcTCqiLPbo5k41IH8VTCx+lhcRaZdJrEHCNGawLqVnbYL27qhR24xlyASmT
	 U5LEH5N2Qyoa/TgiOI1fcLuNe/EtK+tX7J9AoJMpjfOS3ZWzWzcxaOcUmZ5Xo8tE+8yV3
	 XEYXOHbxuOoyj8qTv3QYu8426BvMX4cS+cw3wIhQkxNvQZatZNb00sF/Ezbgz8DkCNAd9
	 72fWSVt8BD+3KLmhwnamlWYbiLldG9hKl0J5/B5YUGiiksFVCg11deY5QzjtzRNsBismm
	 VmvbVbvjYyP765xhAhcPnjvQBSclIIYg3HShVI4RpJ5ej8787ajaQZqubrCeHPpYIZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1m3Tsj1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04661606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1m3Tsj1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0C3F1F00936;
	Wed, 16 Dec 2026 14:09:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430194;
	bh=IzYhyqtZ6rChfhMk8WBgwjPaZzd9S5w3HKXXfUMZyzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S1m3Tsj1jGd18dCv/C6ceSUZbtYkTY4rTAaPsgJQqrCSnaBhIoAbMl+xWMLqxAHoR
	 oTVaHZNO6cmoq0xN31zuPEGG1u3Xj6Ttd5Vh8ff+fuGhwKDYJ5mRRTRVc6HnW5uRZa
	 oVUHzFb56URT2RRmj3p3NSFs1UXQLzoVt5uoezg3LyKbc8B+Okt3zmfkcnIriKnVCd
	 X8C9L6WJ+7Q/aeWlSiJatcse0FFVgGu2upy+gkwhEJUUbh0ebt6rvAXvXKJLoP8ZF5
	 9HulyfS5AIvcv5cfcfjmQw5GY3cfU8778+cPchTA8Dn00TFjI7pZK0vkhmH1Phyr++
	 xPeWMigdD/L/g==
Message-ID: <sashiko-outbox-273165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: Intel: cht_bsw_max98090_ti: Disable MCLK on card
 registration failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>
In-Reply-To: <jdmrsOjLvpn3f6qtRogczuseMg-d4tr1Fn-5svTUSF3WNXWY7JtFydSm6sZ4mhesf_bSkmiUBRzqUny13lvq8tae8dcEIwoHkGZb22Wx1ss=@proton.me>
References: <jdmrsOjLvpn3f6qtRogczuseMg-d4tr1Fn-5svTUSF3WNXWY7JtFydSm6sZ4mhesf_bSkmiUBRzqUny13lvq8tae8dcEIwoHkGZb22Wx1ss=@proton.me>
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
Date: Wed, 16 Dec 2026 14:09:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: Intel: use devm_clk_get_enabled() instead of manual MCLK
  cleanup
--

commit 48b7525a874b315fa0196e793721cbb58bfe2b5d
Author: Minwoo Choi <binast.c@proton.me>

ASoC: Intel: cht_bsw_max98090_ti: Disable MCLK on card registration failure

This patch disables and unprepares drv->mclk in snd_cht_mc_probe() when
devm_snd_soc_register_card() fails on boards with QUIRK_PMC_PLT_CLK_0.

> diff --git a/sound/soc/intel/boards/cht_bsw_max98090_ti.c b/sound/soc/int=
el/boards/cht_bsw_max98090_ti.c
> index 0a4d3e3c5e90e..6efd566b0f641 100644
> --- a/sound/soc/intel/boards/cht_bsw_max98090_ti.c
> +++ b/sound/soc/intel/boards/cht_bsw_max98090_ti.c
> @@ -612,6 +612,8 @@ static int snd_cht_mc_probe(struct platform_device *p=
dev)
>  	if (ret_val) {
>  		dev_err(dev,
>  			"snd_soc_register_card failed %d\n", ret_val);
> +		if (drv->quirks & QUIRK_PMC_PLT_CLK_0)
> +			clk_disable_unprepare(drv->mclk);
>  		return ret_val;
>  	}
>  	platform_set_drvdata(pdev, &snd_soc_card_cht);

[Severity: Low]
Could snd_cht_mc_probe() use devm_clk_get_enabled() for
QUIRK_PMC_PLT_CLK_0 instead of manual clk_prepare_enable() and
clk_disable_unprepare() calls?

Using devm_clk_get_enabled() handles both probe failure and unbind
automatically, allowing snd_cht_mc_remove() to be dropped.  It also
fixes the teardown order on unbind: snd_cht_mc_remove() currently
disables drv->mclk before devres runs snd_soc_unregister_card().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/jdmrsOjLvpn3f6qtRog=
czuseMg-d4tr1Fn-5svTUSF3WNXWY7JtFydSm6sZ4mhesf_bSkmiUBRzqUny13lvq8tae8dcEIw=
oHkGZb22Wx1ss=3D@proton.me?part=3D1
