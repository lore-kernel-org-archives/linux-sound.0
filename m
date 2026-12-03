Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314353;
	b=COQ2UI6aU4sIySSq66cg0g2s9EooRw4ikOkF5wjT3R0YsEEiq2ISiCyETR721OB5pPhS
	 SHgnjGQMZ1g0gN3eeMTeDYX9e4ygVDLS43rt69Pf9bgyCJPwK6N5/TAa2k8aOZQ8ACId4
	 5CQ6gfCo8tW7EdWUwU5pExxYC7feqXYVOSdyB/M5edo8qNffe+CAgABTzUG4cOTyCyWoI
	 UXwyaLUO1dAzN30fzUxdqCqYZKiG6X6+IYibxTipf4uXIHTP9EKq6Xy++4HTk85YG8DZr
	 LU3Of6W/lmJpMG1ntbf/X32RoyRo7CQJYv26dBu2KWOgY/1WUBGuBF0GyIbngZsl+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314353;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LxcOEmU4YSTZvZoLbdU/w6zP4xy8O897t9ClmuNrrLQ=;
	b=OPMwS4DvKdLZNUWsBpr8pSRYYIerYZCLMiMDcYwagNZ2ntBS8CfY6oVES13x97bH2Xta
	 GnzqHPQ9Wk6jXSZpbHhhO0dKmhUNOk1UKgHdolDk8l4VImFiyf0d2s+69JETBJTWu3uD2
	 LGhgOt6iyoJtObAklMTALApFd2OMZb7BH3TqCc3ESNCPenHDw9GcJlersOXTnsQGTJnOi
	 G0RpmsEAHOZgbDK8Y/ujdUTTgU87WKescYmbE7v2r1TjDJIHnE4NlQg63diTkD78zpafS
	 cgu1IyvhGMJmkjRFoCmnH53B7kB1dsNhGL8/Y3K/qd4j/f8737+5rdWo2QyQAPcn6bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QByEqE01;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D7A606A332;
	Thu,  3 Dec 2026 16:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QByEqE01
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33FE51F00893;
	Thu,  3 Dec 2026 16:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314353;
	bh=LxcOEmU4YSTZvZoLbdU/w6zP4xy8O897t9ClmuNrrLQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QByEqE01mHr/H/dXN3so95rXcujybvyjmhUGaFUzP/+2ARm3iCUoB6I2q3kPQ/5OF
	 hYWNHqPr4hKeGm3QjjmP6aYEy/qtQnA94ayvUEDsf6g1wK/wnI9faY28G8qnIKotxv
	 iV2x9nA3/rrtrnwCQEDnI/Sr0YKTkp30b+qisGnoHKeEwBl9fal7JC1T+5Lte3DN9C
	 XFvyf95LZinUfbnX1t+8MQreWn2DMBOUQbSPhcwWP6SLRPkTAiMnY+rzvyeJXTWDWC
	 3cUSW01aLFq1m002elTLzneSC2+zRMNPSEY5b01n+1BiAbLyI3fnrjG/Qhjea2ukz4
	 Mab2Ubt8v0gQg==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261126181038.99595-1-gianfranco.mariotti94@gmail.com>
References: <20261126181038.99595-1-gianfranco.mariotti94@gmail.com>
Subject: Re: [PATCH v2 0/4] ASoC: tlv320aic32x4: Complete analog routing,
 Mixer Amp bypass, and volume controls
Message-Id: <179630647840.72655.11596947811019619998.b4-ty@b4>
Date: Thu, 03 Dec 2026 14:01:18 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2029; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EnO3D+6IaXAuuzknzOT9e5OfbfjHGmO78S6UYSnqljw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFp7y9+PORo1GHykPpyvceUd+/eV6wVMmvypx06ajET
 JPsSbMFO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCReb8YGf7scGLi+787aXf2
 n7etTB0h0ULrnCMr/3v0MLAzT/4cvpuR4aPkt/0Wxy8/0l3nUbr/i8W+KYcLFvBURlxIl57a89v
 JhQcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 26 Nov 2026 19:10:34 +0100, Gianfranco Mariotti wrote:
> ASoC: tlv320aic32x4: Complete analog routing, Mixer Amp bypass, and volume controls
> 
> The TLV320AIC32x4 driver currently exposes only a subset of the codec's
> analog input/output routing switches and omits support for its Left and
> Right Mixer Amplifiers (MAL/MAR) and analog bypass volume attenuators.
> 
> This series completes the analog DAPM topology and mixer controls per
> the TI TLV320AIC3204/3254 (SLAA557 / SLAA408) and TLV320AIC3206/3256
> (SLAA463 / SLAU306) Application Reference Guides:
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/4] ASoC: tlv320aic32x4: Add missing DAC and driver output mixer routes
      https://git.kernel.org/broonie/sound/c/6e32ddd4201f
[2/4] ASoC: tlv320aic32x4: Add Left and Right Mixer Amplifier DAPM support
      https://git.kernel.org/broonie/sound/c/8422bf6cbaa0
[3/4] ASoC: tlv320aic32x4: Add IN1 and Mixer Amp analog bypass volume controls
      https://git.kernel.org/broonie/sound/c/b04cbc99c7cd
[4/4] ASoC: tlv320aic32x4: Add CM2_L and CM2_R negative MicPGA input routing
      https://git.kernel.org/broonie/sound/c/a355ef72a14f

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

