Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811738;
	b=MRMF+lmQWBKQFgnmKeq8wK68vT0hu4RTC3dW1nmRawdjwsT0HG80MT80RQiPIClSi+Dv
	 9dsOGmoIHc2JVDTzbsS9iO+FcnMSstOn5yaLwnL2vgVRbyu9DWH0aOwRHtw/mOCoJvbKM
	 7VzXQ44IxCMOmYCROVDlnRPqK0S7fyP4ufMF3isFzQO47Oypq/EShWL0w9MyBYbAqiHpy
	 Ku/c0zyA3the/hxrkEjUWQcbuawhu1LzyL7LX5X/xe6v3bis+6ZhIoMG+vv+EusUQAs8O
	 njSbyB5cyOKLCZSkg4q8dt3U3bdXjpJ1z08zA8TCzMpUiGK+VOYB2Lb5Ryr/nQUwUqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811738;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EIL/TRQk8saSu6PeZLDN6eRCLX1/CdnIKC/KBlTm4jc=;
	b=M75OCgCPivP2cXLG4wQ4MEpYYWRcZ/7SAGcuJ83kEWGwcfjlchs1k3ZtgRb/2Wi/jIpq
	 MH+hes0PtcmIDkJtzuKabNkmm96LsG38vPu3eshlQFZ9QeToakTIIRik2UeCHtLDAG/79
	 zyIRJdAXfpEScDT7tpzAsPizzBdvbnr5USvFxiPaglwsrqosq1EDfgs0+TDxdabRW+YsN
	 TgXEDFpPnld1cVGRPD431oVajzMCqmDueQ/25OcJCFhhFIWYNbiDDkrywuUn/MBaT6EPA
	 SZFKrLL+oNCarj2SFzQBvPJNFSl8KuYslQWNvG5utRMn44vzrAAq2d0AWr3v9gO9l1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jON62hOD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2A9606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 10:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jON62hOD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EEE31F00936;
	Wed,  9 Dec 2026 10:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811738;
	bh=EIL/TRQk8saSu6PeZLDN6eRCLX1/CdnIKC/KBlTm4jc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jON62hODsKIDC8xCygc/NRhDnOcN1J4gORGL4m+zydJGaAsxJf2XERnfZZMJYv763
	 C/TKwnae+f8K2Whga/Z+To6gz4xs7ER4FOLQ73OdDhI2sjB2CLcME/xgJzFKTzx6/I
	 S2pKuyNjvcwxrjo3PeUf0Bp+tFR9PnWLPxys+bVCLCxOvz2NMbVHakn5JVkwCMGBNb
	 I5eslIBbeIGqZb26gFj+EFruTjsbdtokMiihQN/zbuc/bQDztywdlDI8h7w+1FaNF/
	 AemhkPGh2SP1VKAIC7vtiDIuzfG4/Q5yJMGuDXAtED8qK+ppq9WqrrvaASc4oAvdJ5
	 mQ4WSQjXwXXWg==
Message-ID: <sashiko-outbox-258499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: rockchip: pdm: Use devm_clk_get_enabled() in
 rockchip_pdm_probe()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Markus Elfring" <Markus.Elfring@web.de>, linux-sound@vger.kernel.org
In-Reply-To: <e4b16967-b59b-46de-8984-b54c00311596@web.de>
References: <e4b16967-b59b-46de-8984-b54c00311596@web.de>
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
Date: Wed, 09 Dec 2026 10:22:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: rockchip: pdm: unused variable pdm in
  rockchip_pdm_remove()
--

commit c9d3932984fc2ae182606c759edaa5f901af05e0
Author: Markus Elfring <elfring@users.sourceforge.net>

ASoC: rockchip: pdm: Use devm_clk_get_enabled() in rockchip_pdm_probe()

This commit switches pdm->hclk in rockchip_pdm_probe() from
devm_clk_get() and clk_prepare_enable() to devm_clk_get_enabled(), and
drops the matching clk_disable_unprepare() calls from the probe error
path and rockchip_pdm_remove().

> diff --git a/sound/soc/rockchip/rockchip_pdm.c b/sound/soc/rockchip/rockc=
hip_pdm.c
> index cc057b47b4d01..35bc2cb9ef87c 100644
> --- a/sound/soc/rockchip/rockchip_pdm.c
> +++ b/sound/soc/rockchip/rockchip_pdm.c

[ ... ]

> @@ -669,8 +662,6 @@ static void rockchip_pdm_remove(struct platform_devic=
e *pdev)
>  	pm_runtime_disable(&pdev->dev);
>  	if (!pm_runtime_status_suspended(&pdev->dev))
>  		rockchip_pdm_runtime_suspend(&pdev->dev);
> -
> -	clk_disable_unprepare(pdm->hclk);
>  }

[Severity: High]
Does removing clk_disable_unprepare(pdm->hclk) leave the local variable
pdm unused in rockchip_pdm_remove()?

That was the only use of pdm in this function, so leaving the
dev_get_drvdata() initialization in place triggers a -Wunused-variable
warning and fails the build when CONFIG_WERROR=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e4b16967-b59b-46de-=
8984-b54c00311596@web.de?part=3D1
