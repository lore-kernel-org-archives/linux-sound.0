Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126755;
	b=KxUJxb6vEAofwhhXz762z6zgn+NzhX8I5D78AiMBA6+Fg04tqYgATtYPsL4Gg2VjLcPy
	 p6NAOWJOPC2bHg8T0XYWOPsSVeN6mWfJw44col4Wjuawdh3/iJICVV86B4UwVhUx5be1P
	 bQWtXLSD9cgTAshg5zUDZsEfs7r/6/B5tKtNetyTleXccmSf1KogonvtdDdwiBDxSH0vE
	 o2ZD8EdDbt3u7brVaf8zWXees/XtQe0ou8Jg3RD7/8XBYlck9mwG/EKJ0uOCiTNMjDwF/
	 GZKVjNB9PwlQSo+dogD2WUn2ZsH3EjdN2zCqF/N57pfMwO9dPYA1/JbzddbCi1I2JCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126755;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Kh1AzM9C/BftIDPMC0H7tkk10b0udwLnRDFALEcViHo=;
	b=I1om17wG6oi+HGHtpc4ZiA+F7+6J7ZabOZ4k4SBz20TARor16ASfWzs7P3A5kg+94hcj
	 36ytmCBCAEdutxCiApim+PRaF7wQfovuzuHOqiDjoWzyyBuqQryHQqqSMmm5Ph8ms72ed
	 O6iOLuKtvGrVX/bHm1mFbqx/EbWR2lMtq6EmRrVKh0DmP4TOLB8NaPNwWyv05r1Adaicm
	 sRlvqGRJyQQvED6L4Y02TFZ+eBI9s8OJySUrZ0fLPNGEPOJbdz7xL+MC70XfysTrDpdWU
	 a/v6KzWmZGb4+dlssRqNyunq0+aH3eGB4HnaSModJJFvdnemiB5WZILbBjz+X/GbmRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyPH3LS+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93578606A31A;
	Tue,  1 Dec 2026 12:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyPH3LS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD8D51F00898;
	Tue,  1 Dec 2026 12:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126755;
	bh=Kh1AzM9C/BftIDPMC0H7tkk10b0udwLnRDFALEcViHo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FyPH3LS+Skt8aHM551QlTbQP+AfZcSgRoSrOCr71pX5wKtbhx3CvfCJgCOnFZynu3
	 8rGCxeOeKGbsVmmnC9GuWRqbdPes6hs9h2+s7yMax4XpddG6ukIrzD2xuMnYr74PU0
	 6unCqI/q1Y1RcDpJTzDPVN1pM8s8iLnKDxOSuyEryneh/lAAgIqpz+XlmWsVYsFjfR
	 FYxYHW7G4QWohhD8Esong6tP5T3cyuO/YYDIa7T3qtHiJem8ufF7AosB7xox+G5gxy
	 GL+RGw3MWP3A2zSalNz8NzjCdbk6LTn79moCWofEn70t+O6pSmzUzoRgTXaeFL0/fp
	 9L6c52pXH6m2w==
From: Mark Brown <broonie@kernel.org>
To: Hyunuk Son <hyunuk.son@irondevice.com>
Cc: lgirdwood@gmail.com, kiseok.jo@irondevice.com, robh@kernel.org, 
 krzk+dt@kernel.org, krzysztof.kozlowski@oss.qualcomm.com, 
 conor+dt@kernel.org, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261127090707.389362-1-hyunuk.son@irondevice.com>
References: <20261127090707.389362-1-hyunuk.son@irondevice.com>
Subject: Re: [PATCH v3 0/2] ASoC: Add support for Iron Device MA5311
Message-Id: <179605970699.253439.11128307099760867351.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:28:26 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1432; i=broonie@kernel.org;
 h=from:subject:message-id; bh=E32R8nG24BJPpqiXBJf1FjDSDMmJd5yM/kce5Up2V80=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5dsjfu3Tmy0P9t4tKDmuULmDhk77vlb9x+uYNzJ1Sp
 drV7u9YOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRymcMv9nLmETMlt6P2n31
 ZnCykwfjjp1TvO3S9z99HP3sBiPXjU+MDNvCGWqYVnw5dG3S9+DK9Yf39mmpu666cuy72pPXMUk
 3XbkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 27 Nov 2026 18:07:05 +0900, Hyunuk Son wrote:
> ASoC: Add support for Iron Device MA5311
> 
> This patch series adds ASoC support for the Iron Device MA5311
> audio codec.
> 
> The MA5311 integrates digital speaker amplification,
> analog-to-digital conversion, and audio DSP functionality.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: dt-bindings: Add Iron Device MA5311
      https://git.kernel.org/broonie/sound/c/314917853456
[2/2] ASoC: codecs: Add driver for Iron Device MA5311
      https://git.kernel.org/broonie/sound/c/3fcfb6c8a602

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

