Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757685;
	b=mrGxoTEOfMhjMEGEx/TKV81M1bNXSuCumm7HKKlPNvQqlmDeLIJFRAA1KZk++S6UO0cp
	 rkyoM1x7R7wt/Ld1TbXCYhiLRqg7Jx6z6hqHxR2Kis+lkPN8fbJtnSVgDCFCZoFH5Xrcg
	 zSJEaNK+qVHPN8lDuMdV0swwBdZyKTXYxupM/1z4Ad2xNL7F9+72eqzKLlmPXuosJqh3q
	 nBF8dkeqK3qK4mS+dRpxQXzIFVxLVw1pks1+HvKODyZ5HE/vMvgvnsJ+yjZ86XkQGsqDA
	 0PGnKS5PUzB5oP6EEtj9cLQK44fh2LR5i94YKkuh7qcrXUREr9sItrn9rQp2qIgAJyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757685;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=s69EcyEVp08aNmBLpaHFWq6SKNxMr2B6aahmvSpISEU=;
	b=3ikGIIUVzq/B2gkHOzvQmFUHctMcpiXm7kf4Rr1NEGRCYYD4n1gaq1EEwhKqbu/XNxKV
	 hRLRswfkMnrKqmxFnuJ9BSsEVF+o4apHOsfcT9AOHyKLZoZi0kHYDLC8bmVmPjSaA9qls
	 h3xbGjLmUxhtCx8uXOGP7na7XyVl/BpwY1H8PFFocKpdft3nGYXyGd3Kf9zMu9dgHfxJD
	 rmDg9GjCQw/bMP3tPy7vQFwqzL0j9R7IQHTJKgzk5Y08KZgTyXJ5pApw3x0nSdS9lQ45R
	 rTq2JFdji/eH9tBcCfxZR8qiGqwSz0cH5smnI57MrisfWBrjX7mNoHS4YeeM8HCxWuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nu2sMA7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E07F606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nu2sMA7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1BF1F00A12;
	Tue,  8 Dec 2026 19:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757684;
	bh=s69EcyEVp08aNmBLpaHFWq6SKNxMr2B6aahmvSpISEU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Nu2sMA7hrzeU4G/BXr+yBvNQE6lCwgqTkO99zStO6xm/2FCZZkwsNdJKgmhqsTnc3
	 WI8PUWRZ5WkU7pCWQkps21rBTWZgKnbusBJhQaU3V5ExacTa4rhVDNEDw3TJ0Drqp4
	 2EY5qa0+utmbBoCI/RQs6TIoLF2sA818YiMHF942q4aoP79019hWjJC209bKcNUaqu
	 gAFbEQvkj21eruacfhaKcHYRAnceE9LMxuYnJSZV3TkOr4an/k+jcA3tL7yAlFvgIg
	 QPy+qReXwvrHBWZPpZ4mosYonmIFnKbt6sQb8aKjNtcF8miQr0jgGiWPB4WVOTExfZ
	 N5YWdQHHvl21w==
From: Mark Brown <broonie@kernel.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, phucduc.bui@gmail.com, 
 Olivier Moysan <olivier.moysan@foss.st.com>
Cc: olivier moysan <olivier.moysan@st.com>, linux-sound@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com>
References: <20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com>
Subject: Re: [PATCH 0/2] ASoC: stm32: spdifrx: Fix control capture error
 handling
Message-Id: <179674529087.6344.16196162765000751820.b4-ty@b4>
Date: Tue, 08 Dec 2026 15:54:50 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1448; i=broonie@kernel.org;
 h=from:subject:message-id; bh=isbp/VVJ7oNzLE3bJzEW5BMfiY+6EGaP0mwav26IBcs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlIjac18lfuU/QSif7VsG6ZxqtrHFRUy03FVwsaLcJV
 K27Ed/SUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIm8eMTwi+nyPs4J+Z7cbELv
 6udunv3sZuac6piZDB9b3Nf/nd+QH8PI8GET+4FjzCd7wlw4outC2CW+eVk8kTnbsHRXxYWwSxw
 uvAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 08 Dec 2026 11:13:03 +0100, Olivier Moysan wrote:
> ASoC: stm32: spdifrx: Fix control capture error handling
> 
> This series fixes two error paths in STM32 SPDIFRX control capture.
> 
> The first patch stops the control DMA transfer when setup fails after
> it has been started.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: stm32: spdifrx: Stop control DMA on setup errors
      https://git.kernel.org/broonie/sound/c/02849f1501d3
[2/2] ASoC: stm32: spdifrx: Balance refcount on control sync failure
      https://git.kernel.org/broonie/sound/c/aed5b4f7be18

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

