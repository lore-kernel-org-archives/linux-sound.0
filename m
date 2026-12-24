Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322986;
	b=Vju2XatCRZsFsxqYIjg673gQ0uRMMC78TOSnrLzoBWexy3vaTqRGyMIxjfj7ChrFzqoJ
	 4l4EeQqHc1HZ2BZ3zjx83+90Le0ioD/mcUmoFbnN00TxvS0XGMLpCFa32ChALUsoy4dKk
	 Y2nX6MslFJawc2zPllSjWvEaN09EMuqAGHAgpMQks4hlk2JBjiFO+C4iq9zqCKITlUiOT
	 HhiOW4I2P7u7RgqR0GskGdLU1iQAyVWrltKVw8v24tfytw3aicTJMTeP1Tew69EE9+jmo
	 DEkwvfhVgcUl9yIsC25k5GB/ksTYiJVeXn5e0ECbdfbHR2d9ueN0Y7uTM5guZu6dCnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322986;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=QVuGstWwJ4rB2q2+LTgYINSqBFsrm7xUptnaX8xjKgQ=;
	b=Vl4GvfbhZGfFDRgvLCJ+fi2NEJlTkmkk7gR9R2HJ6FW9/l6gvF2Fjeh68OYaarDbh5uB
	 KxYo75oXSNF31G4Wj7Byk3SVBFo7+YZQqBln/ExQS7XV3DtcXP1LGDDSAeeTFueb5zbzS
	 G/3iT7QnpRH8fvb0s9LJP3nTWwQWK2UYWZIfBfpa2oBrotSS31JAsmDWoahsvBE093LXd
	 zX+Q+0oHUVe62uEfCeOrWgYKFDcauxTRz4y8pmSF/E30IRHcvRLiOlbr22zQBUuq/AWaY
	 X5z0k4mrH/OdNokWvqIqqTXHCiMp+PDpQ07ciCZT59LVMoB3Fh7TczFoa6pvMOLgbfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGSfG1is;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27049606A323;
	Sat, 26 Dec 2026 22:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGSfG1is
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92F291F000DA;
	Sat, 26 Dec 2026 22:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798322985;
	bh=QVuGstWwJ4rB2q2+LTgYINSqBFsrm7xUptnaX8xjKgQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hGSfG1isa+mXvsj39+mLmILXJcPGGCQhCfjFxgTvlUyVJ7t823OPzZfOrY6oztB6A
	 nxq2rBDOspU8XWq0cMGGdpelw+nmfgyujRmJXVQQKOSkXP3nxtxKKNcNyiLWuHp9HZ
	 81whi/fuyuYMLOk8nOxfFq2QTT5e0QGKGbh5DXMbkuCL2+aNGx8MEeXy0MiRGnMUSR
	 /I2m9TCplBnf4/OljtSDkPQmO00XEomHeRPOebn/unqNXVVh4F7JdoYdkDxxGRBx5v
	 dtPs09zHl9ne24cP5mFXS2ZGCLzUZqpkmZ9SwGGCRQ3k4hEn/O8TN0CyXFDT5Y7evj
	 BoONn6+tz+ILg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id EAACF3EE0828;
	Sat, 26 Dec 2026 22:09:43 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Valerio Setti <vsetti@baylibre.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
In-Reply-To: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
References: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
Subject: Re: [PATCH v2 0/2] ASoC: meson: audin: extend register range to
 1KB
Message-Id: <179811679165.962067.100706986605086180.b4-ty@b4>
Date: Thu, 24 Dec 2026 12:53:11 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1567; i=broonie@kernel.org;
 h=from:subject:message-id; bh=TClfmYSoaug3qvN+3JDLDqfr7xy+lHbNUoalBxcrEdI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLINrNXXzvmZGtsa/+Xamsef1nT/n76qY+XznUl7XuVtl
 8y9zWXr3VHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJPPVn+F/7bsGZtQ+/7km5
 cH2dh/+8TZKtvT+ipyrbXMqcKBzdsXUpw/+0p80nivLzGPL2fTliPan96KIKG4M3nO/690Um2uR
 0ubEAAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 22 Dec 2026 18:05:03 +0100, Valerio Setti wrote:
> ASoC: meson: audin: extend register range to 1KB
> 
> Following an offline discussion with Amlogic engineers, it turned out that
> AUDIN actually takes the full 1KB range, not 0x148 as it was originally
> proposed when AUDIN driver was introduced [1].
> 
> This work has been tested on 'broonie/for-7.5' because [1] has already
> been merged there.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend register range to 1KB
      https://git.kernel.org/broonie/sound/c/eed70cce2084
[2/2] ASoC: meson: audin: extend regmap range to 1KB
      https://git.kernel.org/broonie/sound/c/bda89fcb3f25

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

