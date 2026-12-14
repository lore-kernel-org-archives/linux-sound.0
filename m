Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336719;
	b=AtYeHD7iGgvHQMjvScVOXlHt6XV1U/Qg1DTRmrgOH4I1cwcokjJj8Sl/A5d0RLpF/aC0
	 lQsRNxjWJeGfE5VVTxRddjh71gwjDPJvYPgtbJt4WTUZi3NClNufCCA1p9l6YNbsJDZRJ
	 zzKIVsfJvjMU+upx5woFoRXAHsZu/E5+savDOhIdYOpH9KsymaSgIzuVhpnrBTR9xcOvF
	 QhcEaw2CHKA/osDiaSAuZo+XrO7+XKDP4DMzedT2eok0vnHy+nvwUQ34cS/L4wdsnADGd
	 8as/4dOgMqIPZyszwYPGFuX7SzsD7FjIxmpv8gBBj3dnFHJexcsPaDqNjbpyGB2ppKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336719;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PfiEbxElVFvfbLzwEeCkoZkFR41Chr92WKpeG1x0YtI=;
	b=DSPWyyiKg58iOAI6MIEkZ5T2UX6Bp7iFbJ2SZRZhkD65+jDFZxvCeBUAGa5+HZJAHTMx
	 WhfdaLSbSOmV4kOld2jpNywcgEKQMD+fLFXeEJ5gMj8gs1o+qbHD8AIzUcqhhziKh9IYz
	 b5gFddkDS8L5IaECzJKi/yDRB3/CWH6jE5ytfEA58O1WeTazhL6c7pyE8gCj1CwGtwlf1
	 c8W9vNlxlzXlnILIfO3GzR4XlXYfxDy/d0DbN2cSRVphSHUB5TSvW7eik/xMjORdmPExT
	 fWgTT3fNw/k3WYMCh1faJltxpH2NF5/HJzlK71pKMCxzaQ3kxFpg1gYa7g80Ngm47TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJuEkDyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2206606A31D;
	Tue, 15 Dec 2026 12:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJuEkDyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C60B1F00936;
	Tue, 15 Dec 2026 12:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336719;
	bh=PfiEbxElVFvfbLzwEeCkoZkFR41Chr92WKpeG1x0YtI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=eJuEkDyEQxWPIyypI81NL/qHCt2VDnQVGuPuxdTePiFiI7K05i6xiDLkUXkanr7d9
	 aIXooeBD1Xnuj40v1tGocbLe2+V4Cg/BxlYcDmhbTQMrra6gNYHMcTbx7izlXGD09S
	 1nOTVLGIljBQlHR3oA5BL30Ubby7rddA2OF7jCtsCqk6XQ5NnZUis2wMeQCzoudPZL
	 8t/xSwmoyq9/YSVJcTqOWTJRa/YY4M5ucCtnnY2NLvzA4o98oGZ7SJTJx7ysvg0C9H
	 iC9YdTLNfO+T0jFDKnQpIfDm7j63vpUEu2EvSrLSqYQ/At9oCAr+wKagdeUFXRC4hI
	 FWQWlVSuDZhRA==
From: Mark Brown <broonie@kernel.org>
To: srini@kernel.org, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 Parsa Jafari <hi@parsaj.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 prasad.kumpatla@oss.qualcomm.com, mohammad.rafi.shaik@oss.qualcomm.com
In-Reply-To: <20261213040125.1816733-1-hi@parsaj.dev>
References: <20261213040125.1816733-1-hi@parsaj.dev>
Subject: Re: [PATCH] ASoC: codecs: wcd937x: Use gpiod_set_value_cansleep()
 for the reset GPIO
Message-Id: <179727251953.34690.9401601990652673288.b4-ty@b4>
Date: Mon, 14 Dec 2026 18:21:59 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1162; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ub5SWpwJMrJdmPLwSL0Kd42/vXmO954ALOyC6yVgnIo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV9bqXTuBtdJq6kfuQ7lyHFXq3jWqCZzhutN6+40Hv2
 +U5SgW2HaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiIeCTDf+9PUo9+eGvsPlDA
 bSPc66sV/LP9F9/B97e3uzDuDZP59ICRYfkTBtfU769KJvNErOyuZWhkto6JPL/zE+95u7qQDXO
 zeQE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 12 Dec 2026 22:01:25 -0600, Parsa Jafari wrote:
> ASoC: codecs: wcd937x: Use gpiod_set_value_cansleep() for the reset GPIO

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: wcd937x: Use gpiod_set_value_cansleep() for the reset GPIO
      https://git.kernel.org/broonie/sound/c/4a2de344d2a1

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

