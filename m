Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550940;
	b=FBx3DY2m0Lpall9tt7i8mWDUxdQf8X0wZgNVVej/sg+qu4/rDjjxlDG+jL05apVsUnFi
	 ZUJtrmcNUhZpJ5A1E3qafpHp5ufCpHJYjIQJLasOoZvHokhSP15fgLYeVlV2lcHSg8GtY
	 SjGMG/y8kY1YxOJKaWBlsXwJ1dY0gb2WRBz1TjmhiOUJbrIFYpymc4d5p0wVA2441fBLU
	 hsbPKSnHIHb1gI60+LL2ggKGcSCiJ2A0zE8rzRTyvY3t5Sp2ZukTvk8anQiR/uPLtRihH
	 HiN5f088q7jSqFcAwqfpoEEx88WuKRIunreZH9DdWR07JsBBLi8PtKzknTrgeFF/Bhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550940;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tp7RKg+qS6t85sKejx/+28ONIQ2ZFZEaXqc9QJZgPvE=;
	b=4/prLawAh82olADhK/ttqdzOJ/H5oTafb67CsoiKI3LVOmYdlp7/6OzG/7aoT+WyQ5WU
	 x7earecQxkQAqxxKXWJD1gR5pL4SUtnjOT+qmHvZGFGbEmS08v1QJX7ez6Qd8RDkMdgQD
	 QeXAJuMN85FL/Dsxs3S9WtBB5o+Nt3xXsvu7jhBd6ruGDatuzrRMu519sEd22x7DPcpHJ
	 cm47j1b5/K1HJkWfUkP36mHdYR7x1TMem2STJ6qVCG3XOiPLngfJJ6DKVXnMKcV0lDI2R
	 YagICZTJLPrxYklgDnLRr0Wx6PlgrSGeDw6VpjFdFsCHSKkHG69MTRfjC8SFz9ouEpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3LLSLpE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7DF606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 23:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3LLSLpE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EDA91F000D9;
	Thu, 17 Dec 2026 23:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550940;
	bh=tp7RKg+qS6t85sKejx/+28ONIQ2ZFZEaXqc9QJZgPvE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=c3LLSLpEzpcr/Dx0Z7RdgCbks+TWp+rtiH5oa/4+RAlsq4JgC+kWVK5KQwq/qejdl
	 vmZ3KTG15TWpwceSjyGDD4JdVd7ASK/BjXSTddcay+4yIUPJGZyq+XqHlGPVIC/2y2
	 19fWnw6Zm/MLSevVI8z5qjusNfAQFsBiD4Bcjw2iVkawYe+w9+XiQtIDBuL59Lfnaz
	 n+A48ch3oByi4t75lL01qImmQfvmFTYmfTMnt/GbR8GxyUqZeY0cTRLLpvXpoEelOF
	 6k9Q1ku1CrnLhnQsrqjBihbQC4jZtZl8McDQ905b3ySUFf9NGBk26tKcsUM8QFy6xo
	 oNW7QjQMvNBBA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 665F038FD468;
	Thu, 17 Dec 2026 23:42:17 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Valery Teslenko <teslenko.70@mail.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211-for-next-v1-1-17a958c7598f@mail.ru>
References: <20261211-for-next-v1-1-17a958c7598f@mail.ru>
Subject: Re: [PATCH] ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk
 for Huawei BOM-WXX9
Message-Id: <179707368368.1909172.10603547571043476029.b4-ty@b4>
Date: Sat, 12 Dec 2026 11:08:03 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1167; i=broonie@kernel.org;
 h=from:subject:message-id; bh=3YNqZ3LT7I5klauDTPOW9wyn3eGrRakanBAx0DG4UZI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJVigM7G9+lhgU/DGKd8eNrxWKrRdJNjSsEV+asO7Lgh
 duU117HOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjARuVuMDHOUfHeuaX8l9O1n
 e4xIK8eaawt3x/RuXFI783Elq9gMnhxGhqk6PQ6+8ts/7pdm67N327Ss2nfl2UULk4+6fNd9L/Z
 vDRMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 11 Dec 2026 21:33:43 +0400, Valery Teslenko wrote:
> ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk for Huawei BOM-WXX9

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk for Huawei BOM-WXX9
      https://git.kernel.org/broonie/sound/c/be5c4810e92e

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

