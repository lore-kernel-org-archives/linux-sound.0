Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029534;
	b=yq9/8C5CBpBxpD7Xgo6R8xEJcTWMXKT0jB7oUegFN55xZ09l3eEidB3fGFGCsxxa6lM3
	 0yAOBYUO+lUXKuzC74ryxuF7b/LWOSzInb8wPPf3HsoCDiq45b04WfJPeeJTECIKIK/oQ
	 ZZBA8REPGtBItNHlg1m+5NFmHhziISpzVFsTmfOGIFV9llmGMu9+5T5DOXcuwKZQB4rfN
	 exZ5GgaZ4FXVmsiInuAzNlS7CdS6vhpf7TBO8ccHWinNbckh8ZLo7UJLP9b7mI3BiIQv7
	 3lhBFdnM1Vmm6tlFan4+sK/iJOwQPsLwlH5YYe2KQ75n1sV3h/YhsBiPiFSTyLUKyxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029534;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=um1MCAzSWFt48S1W3uEcvQ/cXJYVu1nYmLbi8grLtwk=;
	b=g/vfzKxpec6VpQpbmg1mKln/oaT1iRIYLjKevdkv1iQ8+suRNu4ub95PaYneShcOvxLk
	 68LaZdVhoh/SjOjwrygbGIe9LYD4NRxynSnkrUPTmxzIIHWujQZQJXtX1arvGUWVqzWCu
	 usqfYPOLXp6/vQvi1+SYyBuiJXUY1GqUwKCHPdbALh4c4th/OCgtIDQwUkz8kxCBGHa/r
	 rrMvrGD9sUZsr7UUJExWhFkm/p+esOHUQxlzx0kAEqdyLiqgOlA+zIeAby2cDledUZ8BT
	 Q9cjlsk9jrvZZHFGVPEkYcFgQ/xev1T8dKBcGu2hUWJtzS2677YzO2kdX3L4yY4b4YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzKaLpuV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1012606A31D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 22:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzKaLpuV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3883D1F01563;
	Fri, 11 Dec 2026 22:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029534;
	bh=um1MCAzSWFt48S1W3uEcvQ/cXJYVu1nYmLbi8grLtwk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MzKaLpuVeONhuf2luvtDHPWeCgHemFiVdyws5LDApWF8fGVyff7SgxmOS26293sRe
	 E+WKuL0nbQTQlS4E7akig8JzgtGjLRu7MeYFHOQwj6FAE1DzPZmC/c5BSvtNgNiNo3
	 E0LKOQ59GaIV3bnUaJE+h20724UN4TgfyRugVtqRLcV1mIEzUGfvVnVej+9OEW0VMa
	 PDbvrBV8m1SgiHYSuKYvVjmACbfojcM+QtTlRucP/d+tyFtWUSfeH6z0Y03dsaGGsg
	 xxr97oL+pL2KwpURDmRCyJIY3GH2wki5LnuPB2HzfCsn91WfoG9GEe9dwZ9kCBWaiZ
	 kDZWS4M0Ceseg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 3D0DE369EBD9;
	Fri, 11 Dec 2026 22:52:09 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, Zhang Yi <zhangyi@everest-semi.com>
Cc: tiwai@suse.com
In-Reply-To: <20261209071036.11897-1-zhangyi@everest-semi.com>
References: <20261209071036.11897-1-zhangyi@everest-semi.com>
Subject: Re: [PATCH v2] ASoC: codecs: ES8389: Fix CSM_JUMP write condition
Message-Id: <179701197491.1909172.18212164112283168655.b4-ty@b4>
Date: Fri, 11 Dec 2026 17:59:34 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1114; i=broonie@kernel.org;
 h=from:subject:message-id; bh=b4jL1EGEo7VaEw9o++lYuKDFnxLjkWfcjQTb2ndOes4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJl6qqEFcxWcPkfELpe9NNc67GawcGOrDCdpNNN3xaf6
 G943NvdUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgImkrGD4K8GpJm8e3Ltn6Z0F
 lX4M1QqWxau/PsxTEzrxR2ytmdq/HIb/hRsSXx+0nPUnJF+5IqXzvyOTE9/KWZcaIp1brMM2W9x
 nBwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 15:10:36 +0800, Zhang Yi wrote:
> ASoC: codecs: ES8389: Fix CSM_JUMP write condition

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: ES8389: Fix CSM_JUMP write condition
      https://git.kernel.org/broonie/sound/c/1d63dd3b7845

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

