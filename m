Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127980;
	b=xxqHM/ngYJ245M+KgWVaxEIMKIbl156BWGNmDiXZLGUtcUNeHa/86vEUcBQOXfHdymjl
	 DL0KrTLYkIwtLIjnstq1GLcgvqzf4+qipIX7VnaVAtQ8kySbu55Ake7HQlwVjIV33nHtk
	 6NwGKxC+unjHsZtk47/yUR7fFqR6iR+PTeM99PAn6/Ntm9cImkbotGKvCsL+3WH0ElKJn
	 8yOu1lTfsEu21JkMFOEtt31SoZvPFll/FRcXuZj/3pstNSmwmOCm+quxIpEGwNe8sZsod
	 Pc0g1w5zSktNGArCe617J0+BTlBMQaK9do9Z/NxxqdNqYPeb2vl7MTGZIt3i6YO9vUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127980;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zFHjUXA7dznXZmjFF3JAr6S/j8fwQp4d5elV7Xhis9U=;
	b=tsuPGli2/Cd0QalNTPGNrJrZ85FB9gzKtKQwDf04uDn92t7H5wApZQkom9xUTXPBAHSD
	 LtELnn1KvpSGdFAc+Cqm1Wo0w5mMhOhdH1lFmLF0fPJcxEdnfYFO4ovpBC+CM1XhJLZ7v
	 f8yOoT+AcQ8q73zj8MWF9bPtqV96KLFNBVbheNSpo8SbHtyRQGpYwLNYQCljPBhQ+GzdB
	 QciinRxQy7ixHrtZKzZIJ6lY3wsfEvjUy0ktSGwbVwQjCWbU9ZbLlgn42Jc6mI67oe5xi
	 fOxft5YEfsQ9xJqGvwHhb4DDkq9sBNYIvu18/1waeGZWjtXn2G52XrHG3RUsv4c1mvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnIpItcz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB90606A31A;
	Tue,  1 Dec 2026 12:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnIpItcz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CE791F00893;
	Tue,  1 Dec 2026 12:26:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127979;
	bh=zFHjUXA7dznXZmjFF3JAr6S/j8fwQp4d5elV7Xhis9U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CnIpItczJwSFyzqNW1RdZJTlipn9nfOjs/+/TADx673NI5jxvVmNRxWcDdq6OhRGQ
	 ngi/B8/cpf+nAPgkffpnOcjQ9pYnjwulYNNS3kMxSJsEE1p+6ICn/O4HwQUU+4O0vu
	 WQ7TCSdCM8y3S0jQugRvJaxL0FJCEWPXXBAuoF55nnyVKR+Enf/PFdIsSZ/BFi57XR
	 R8yf0muyhZeemnEnH8rERAdTw26T8Ow/ThVT7ZHzxt3iMK04+gTvY8ypennaviox+s
	 TWoggWO3cIWJp5zPqnpZfJlhF9pAO05U4wuPFYg9/TG5F7XVSOZWuXLt0ozaoEQ2yX
	 7LjiuPMdAtcsQ==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Chancel Liu <chancel.liu@oss.nxp.com>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Chancel Liu <chancel.liu@nxp.com>
In-Reply-To: <20261130-for-next-v1-0-378732659693@nxp.com>
References: <20261130-for-next-v1-0-378732659693@nxp.com>
Subject: Re: [PATCH 0/2] ASoC: fsl_mqs: Minor driver cleanups
Message-Id: <179606600833.253439.2380207207535845917.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:13:28 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1402; i=broonie@kernel.org;
 h=from:subject:message-id; bh=rwzB2Y19zUjpazy11R2nTIBsT7gNvE9OkMFofNGtSPY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59jzXNVKRkp57Wtb9UUjFtM6MbQE71a94RVyV/rHj9
 Y/6oNKEjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzkxitGhuYGT2u5BSuvu7T1
 OdwSj5XMY9J7KLP+m+ODrzUCz+ZlXGL4Z7J08rVXV53DbvmfTysx4bugGvBI6MivdxVVCS3WayV
 TGQE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 10:54:43 +0900, Chancel Liu wrote:
> ASoC: fsl_mqs: Minor driver cleanups
> 
> Clean up minor issues in the fsl_mqs driver. Remove unnecessary
> semicolons after function definitions and disable runtime PM if
> component registration fails.
> 
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: fsl_mqs: Remove unnecessary semicolons
      https://git.kernel.org/broonie/sound/c/16ff7b03696f
[2/2] ASoC: fsl_mqs: Disable runtime PM on probe failure
      https://git.kernel.org/broonie/sound/c/4c09bd928bfa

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

