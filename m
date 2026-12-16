Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430631;
	b=DRFngVPO7nClB4NlABGVwuwE+MUl7VAUKi31fQfDTyvxtWyKYMUn8PvmEqogRivrNwur
	 5ZYoOHkl+V7xuCVb3svPzHRV9xA+emE9cbOCYxUhHoh8zPE0UPehVx+ILZpEbKuTO0i93
	 0eZF4mj9cGfdtEUTpjFFxJ/rvETNeaNrWWWxO6GTHmf9ARu7TM8Y9L/LwpQUgOAuiDvwb
	 gr1KpsdWauNAlqy0MyODCa8dP4r+do85+0EFGhi/9OCJIrmhD7F+XWM8Tp7TwQX3jGqRq
	 VO7vRqD1RX/ur80JttlDKOYpKsKIACgqVAhbKbwiydz+lwto0VaB/YOafBfIeyM45dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430631;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ovquiysfL911VAtGS19O9AU9bq0z349J1//Dtko2lZ0=;
	b=EkhDM9vTt9eBwyeshC8KWnsPfVfJI6uNt1ZAkUTBg7WHdFDit8EfxZMET+avj41Yr0Jl
	 MYM0AFwUseA25hRaPEINyc5eHCioX8On+D5cwaOtPYCDdXKcKT2oeog4n+AgYADpW3RHN
	 qds6xw0WsQALB+dZo0jxHjf8B1fhKHNSdA2N3Y2La1M0AuEYnbCZ4Nce1tvh1aibhMm3H
	 eyFMQr+UZYcnojXQ/xpFuL2peWe2FCc4/ZvqSsbL7K8epU/p3IpiNghGRyJu125TrXvZS
	 92tKSE/r2NgSA05WJ6HEQQScZmJxygwF0JyHSYCxIpM3+DfqgDKb3Bq0kdJb1qbvbPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qc7A6X+x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FE4606A31D;
	Wed, 16 Dec 2026 14:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qc7A6X+x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DAC01F01565;
	Wed, 16 Dec 2026 14:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430630;
	bh=ovquiysfL911VAtGS19O9AU9bq0z349J1//Dtko2lZ0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Qc7A6X+xngOjzGNIaDWfDwQMmaZXuS/+7tRr7u9vTdkV3bRahkgFYujHEuMAiW2tG
	 DMP+fHYvqWFnlNl4bqjx01fVMqYmo0kN99iAhM0ePVL/RvxjFl0obda9J2Oal1BrYi
	 iAKj/p7fzBB+4rnCn83tN9mXKnkskM046z0dM2pmHxOpksJZFqId08aJm8CnaEW7S1
	 mOpYRTLIVPiDt+kR3VkOGgWBFxT9FORe9OAKMDucYkoKY77Ij4DnS977026ci9YkTg
	 6ofIUIQp3sQJC24JOtj1z0vBGPpBWrD2uYb9ubNuSlvVY0zqEJtcPoPVXhBvRfFBTn
	 gRnX4DHsNEkUg==
From: Mark Brown <broonie@kernel.org>
To: Neo Chang <YLCHANG2@nuvoton.com>
Cc: lgirdwood@gmail.com, perex@perex.cz, robh@kernel.org, 
 krzk+dt@kernel.org, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 alsa-devel@alsa-project.org, neo.chang70@gmail.com, kchsu0@nuvoton.com, 
 sjlin0@nuvoton.com
In-Reply-To: <20261215012157.3453280-1-YLCHANG2@nuvoton.com>
References: <20261215012157.3453280-1-YLCHANG2@nuvoton.com>
Subject: Re: [PATCH 0/2] ASoC: nau8310: Propagate clock config error and
 support NAU83G10VGT
Message-Id: <179742522775.5654.4311434451719668803.b4-ty@b4>
Date: Wed, 16 Dec 2026 12:47:07 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1556; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Cqn+IeYkYxKMnc4N+HGY+Ou3VfKCqLIprOLaZpxBlFg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKV5iY9XF7MYeP2e95ahuWOB+S0eN/zStuHsc1U27Vh5
 1fjm29ud5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAij34w/BXclP7iZL+vTZna
 BKV8x9eKjYeXHF34gY3Xp7qcZ8n9PasY/gpwP8pfePG/hY3UxjeH7WONtNVvl/8qUtrIeiA59+r
 6PWwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 15 Dec 2026 09:21:55 +0800, Neo Chang wrote:
> ASoC: nau8310: Propagate clock config error and support NAU83G10VGT
> 
> This series addresses a minor error-handling issue and adds support for
> the NAU83G10VGT silicon revision in the NAU8310 codec driver:
> 
> - Patch 1 returns the error code from nau8310_clock_config() directly in
>   nau8310_hw_params() instead of overwriting it with -EINVAL.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: nau8310: Propagate error code from nau8310_clock_config()
      https://git.kernel.org/broonie/sound/c/bc5d89e8c20e
[2/2] ASoC: nau8310: Add support for NAU83G10VGT
      https://git.kernel.org/broonie/sound/c/c79f125919b5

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

