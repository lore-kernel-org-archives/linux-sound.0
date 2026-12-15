Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418480;
	b=0kYyr5s0rourNR128bq1WNUjkibIkYCMWjUxO5l3sYnEEOQHSYxh/wEhBwogWkS1Ctmd
	 KLHTx+ThtUuKvvBt12RVk6Xa4KuRDLmxPh+Tg+yMSzHeJKbLaUgf7sKoImx4gzbn/K1lg
	 froggfyCnxWHczsNiuUkfuKZtFjg3oywmUil54r3nj2TTyYxJrKJoKuIgXa4l9CeuodjX
	 SwfJ04OwxXbxYWEwepzwaPmpsBW91f/X68icxSoKmaL4ANiM6/4cZnI9uEMEBEdsimZqW
	 tu+jyKg9O3vzNanDAYEK/EcUSORqmQqwnY3VUXaCWz2Rr3C4+KIl1JWxcya00paGpHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418480;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=qcIZRdz0TQS1lnjkdxl/1rwW3B2FBZIZvcf+RmIgwjY=;
	b=18gNg2l6lGHrhwdkcsbHZE/Oo275tQ/oULIUVJIhGHotnzRbru6739ODtoI4EpSKJLyH
	 e7kqmqpmk6Fy8+4xAPQqFRhEskexE1L5DipGkZOSZByJCYRkzIk3Jz79zczmEj2tPyoKt
	 yldjQMzxTzRLloB8U0a9FcxpoXHt7jnt8E6q2hHSR6X13MxNU6DqWzv51zlYNXcb48C3z
	 rGnnS2eU5BfDEmXpekWjR7fknhE3rR3/9xsFplmiXJiFCmQSKYwDFVmaeX+Pvu6/dpEsA
	 fLM1veaWEI9rOGvLIGrohlo70K9L2OU/GFInd0jvobk0vphcoEYcfWo0Rk7cccaINTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXJ8lNId;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016A8606A68F;
	Wed, 16 Dec 2026 10:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXJ8lNId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C52381F01562;
	Wed, 16 Dec 2026 10:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418479;
	bh=qcIZRdz0TQS1lnjkdxl/1rwW3B2FBZIZvcf+RmIgwjY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=cXJ8lNIdg8ZEVv+5KIN8EPFi2zXPFp3sbnWThVp5pEGNBU5v2B19kc9sQGNQ2Yk0G
	 N4BnKxsbgkbsEqEOO8lK+gUD7hSoHtgjtOkyh58o8qJexS56XijJkf4rzFacp2h+Xa
	 7KbfOY39iI2QnQenSUfKVmuV1p2q5+BooNaMk9aNooNnpWv8/RZStuEme4cJEY1MfT
	 dOeRPCx7dHHLaYUUKrp4DVPxB6cPGMTg05vCJK0jPV9mAwQzDTc66f1nKC/veN7tn3
	 ZlaIbpE4AlDgp1kQI3hlYphEIn8uRxhGSDHVSjBFwkrETwMR+Q6w387EtIvpNeIvpc
	 PXsRHvM1GeJ2Q==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Weiyi Hsieh <weiyi.hsieh@mediatek.com>, David Cemin <dcemin@nvidia.com>
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
Subject: Re: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
Message-Id: <179735671902.5619.17136034217708297842.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:45:19 +0000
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

On Fri, 11 Dec 2026 18:03:05 +0800, Trevor Wu wrote:
> ASoC: mediatek: add MT8901 audio support
> 
> This series adds audio support for the MediaTek MT8901 SoC. The audio
> front end (AFE) is described by ACPI and its memory interfaces are
> connected to SoundWire links, so the series adds the AFE platform
> driver, a SoundWire DAI, and a machine driver for boards whose codecs
> are attached through SoundWire without a DSP.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[01/15] ASoC: mediatek: common: add memif and IRQ parameters
        https://git.kernel.org/broonie/sound/c/e227ebf87160
[02/15] ASoC: mediatek: mt8188: drop channel number register write
        https://git.kernel.org/broonie/sound/c/aa6e997c1986
[03/15] ASoC: mediatek: mt8195: drop channel number register write
        https://git.kernel.org/broonie/sound/c/469f340fd66e
[04/15] ASoC: mediatek: mt8196: drop channel number register write
        https://git.kernel.org/broonie/sound/c/58d9c8520979
[05/15] ASoC: mediatek: mt8901: add register definitions
        https://git.kernel.org/broonie/sound/c/fb9a44996cd4
[06/15] ASoC: mediatek: mt8901: add channel merge support
        https://git.kernel.org/broonie/sound/c/eb7a4de7dda1
[07/15] ASoC: mediatek: mt8901: add memif and IRQ helpers
        https://git.kernel.org/broonie/sound/c/9df07cc3c75b
[08/15] ASoC: mediatek: mt8901: add front-end DAIs
        https://git.kernel.org/broonie/sound/c/d6c80bea1c05
[09/15] ASoC: mediatek: mt8901: add mixer controls, DAPM widgets and routes
        https://git.kernel.org/broonie/sound/c/ad954763bf54
[10/15] ASoC: mediatek: mt8901: add memif data, regmap and IRQ handling
        https://git.kernel.org/broonie/sound/c/3b92a5949359
[11/15] ASoC: mediatek: mt8901: add SoundWire DAI
        https://git.kernel.org/broonie/sound/c/615182d19bd7
[12/15] ASoC: mediatek: mt8901: add probe
        https://git.kernel.org/broonie/sound/c/7db4db145686
[13/15] ASoC: mediatek: mt8901: add SoundWire legacy machine driver
        https://git.kernel.org/broonie/sound/c/1113b44d452f
[14/15] ASoC: mediatek: mt8901: set the card SSID from the machine parameters
        https://git.kernel.org/broonie/sound/c/9547a1133460
[15/15] ASoC: mediatek: mt8901: add Kconfig and Makefile
        https://git.kernel.org/broonie/sound/c/14f6f99a6ece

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

