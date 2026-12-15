Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342315;
	b=ZBDuF6u03fN7OMGyk9OnWdSGGQEQTRkayfMH8zrh25P5ydaiJ9UaQL1D9I5f8OSdrEh1
	 mYW9P10/T2x2PHq/HnGUm3vFI92PHihQs462Gk8piFOaEjhjihGQhFnIY9HrexfOaFUCx
	 W7k58wsGgxQDG8fBQJZqJQnt+renYInilhFbf2IMaz7jz6EHMk3RQDFWCxjWjkVCJxrHG
	 CEnAKAcTSOmic40fhpbmhqkHgtTb6WAfswLIXT1WlSWsYKqj8yFCBYBlwsV/av7iyLgCa
	 aVbSUrp2Vsy/5PZCa7ig6Qn7XB5pJuP8jt5cccNxyhRljk4P5q5npsyDt8YzOLgU0Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342315;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nh3nsE5UxpWjp2sjzTA9qmAAXtgq8hls4vwW5RGKCrA=;
	b=VpuDB55Wb5DsVV7mo1WZHgYY+gJVsSmALQsdMSe1JZL+cHhExTRnkGxwJSJeAZk20RkG
	 xEe7lF6l/58MB/nFBi7c6NG7jyrpU04Lb2omG+E0xwnkssWgmCcu4c9p0G1AzsBnbhKpI
	 aROK/NqenY9TbZK66GQA6C1UsyOe+pMaRiv4V45LqVS4KdvtiMjihAZi8hkpF4jsjTitc
	 8N8MoWlIqVqHZ4UB3rYkiXcGk4sAjH8jMdq++Nhwwd7EheJ6O0Xh7yd8kXgVRBsEYaqr3
	 hS0ubWqzFaECexc/cYHDTAiN1men/jmgO4b20Ca/lIH9IMFSbt60xEpuDNlSSrmBmow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKQAaHhF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11DB606A321;
	Tue, 15 Dec 2026 13:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKQAaHhF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE31F1F00936;
	Tue, 15 Dec 2026 13:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342315;
	bh=nh3nsE5UxpWjp2sjzTA9qmAAXtgq8hls4vwW5RGKCrA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=VKQAaHhFN/ldz2FSykr99Yz02A12qtKq1G/TfEqk+lLT3tNhr53IG2gU72umHwlpZ
	 8vZeMIEGQaHBS+OL2omzH2k2dUIOUPjLjaHVlLHRx4jZKqip0pnp/oVV9IXwF0xmLv
	 F9uMHYWXQ4zPZ10y/Wgi/INMbKqX5fuMSsnbNn/lIvaZXkXBmBfyhqoXKLDCbbne5p
	 QraofdYPeD/+GIKbh1E3lvuQrPMl9gcJ5Vyke6HvpaDg/uYsTxFweYZ7WhH3aPf5/z
	 sU/L6AQWfk/Rkvlva1S5xBITfpL3XniIBEoW8povZ5RvrTzSTeazBK2Bg6EPep201u
	 ULAMp8CwsBwpw==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
From: Mark Brown <broonie@kernel.org>
To: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shengjiu Wang <shengjiu.wang@gmail.com>, 
 Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 Nicolin Chen <nicoleotsuka@gmail.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261215105811.704-3-laurentiumihalcea111@gmail.com>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
 <20261215105811.704-3-laurentiumihalcea111@gmail.com>
Date: Tue, 15 Dec 2026 13:45:10 +0000
Message-Id: <179734231025.5619.2118020483690926953.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=748; i=broonie@kernel.org;
 h=from:subject:message-id; bh=7l7eXJaL7fbsj7pHCQMi7T3eflCyMaYTLj8pgR2XX4Y=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVXdJmSTv97vXukPDT1pjwSC3lrNof2Q+OX5Uv7V7E7
 B49S2RDRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZyS4eRYfHFTTr9XGWJ75UE
 t4s6iU+6sItZaPW/FxcFthl7neI5oMrIcIv9WMx7jizWkiSWfTsmZlzOVomdLHPv46RDy0+mvBF
 4yQ4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> As opposed to other NXP WM8962-based boards, the WM8962 codec on the
> MR-NAVQ95 board has an external XTAL tied to the XTI/MCLK pin. As such,
> the PLL ID should be that of the XTAL and not the MCLK.

> +static const struct fsl_asoc_card_pdata fsl_asoc_navq95_wm8962_pdata = {
> +	.codec_dai_name      = "wm8962",
> +	.dai_fmt             = DAI_FMT_BASE | SND_SOC_DAIFMT_CBP_CFP,
> +	.codec_mclk_id       = WM8962_SYSCLK_MCLK,
> +	.has_pll             = true,
> +	.codec_fll_id        = WM8962_SYSCLK_FLL,
> +	.codec_pll_id        = WM8962_FLL_OSC,

The sashiko reports suggest a probably accurate bug in WM8962_FLL_OSC
over system suspend, that should be fixed in the wm8962 driver though.

-- 
Mark Brown <broonie@kernel.org>
