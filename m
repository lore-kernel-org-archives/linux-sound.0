Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988306;
	b=r5SsJ8rlN1AXFM8hGsr/ul4JsfHUC6tp+srbYw6L6s5NmJ4piXga2gY6Ei5x6eUCaGE/
	 xrJH1cIYp83O9GUueM52Haovp+jX24N/t6xzaqOFFTZvJyQWiTVssWx3NrLbUwHMlDHKA
	 05LZPk9qjVuWcoOHATbqXNdkce7XF1ahPY7bFpgBid+0WNWQKqKyzNxfjzHS6iQY6SyX4
	 aqqzMvRNvvo/vC6YV+/rz00DYGl1+BX5eTVEB8UKK9wCTiS4P89OWVbPRXln4FQ9GdUJj
	 5Y5O+x/GWGOgE8B+34piRL9iMt63tMZ9jWVuiUhS8JNlJgsSEX4CUXJBTMjAefURUsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988306;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OE3F2zPsOVE+YwAIhV1aeQZi6GuUqEsbTqreHCfLtFM=;
	b=no0zALfNWa/iMk+SD3EGhD0kl9oRnuHaCl8kwhXAIqKCQtgrHT/yZNWN45i1TjJsF1dB
	 +Sv21nymDgSwli0QiRNzhOWMwMVGiSGtxfcPlhNb/K2a27hF5J194DBX87/Frjfl99aw9
	 1HLsfDauxoQb2R6PYkjS3heijlZAOS0dWk5VXAsZ/wCyeX5pKOlgFWwgSA0p6RWNfjALD
	 cw5Oh1G/Ni8H8HOdG1EFLq5FTUi95F3tGKu2j0eplj3TYxrBHv939fvjKKWpKZyIOiPNs
	 DBod2LsAYx9M/DUbZloUh2Ix61gZ0leM3UJ1+C8dCZEQeKKqd45NRABmUNYLOa4qF1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZ1swv9K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A321E606A333
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 01:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZ1swv9K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F74B1F000DB;
	Wed, 23 Dec 2026 01:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988306;
	bh=OE3F2zPsOVE+YwAIhV1aeQZi6GuUqEsbTqreHCfLtFM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lZ1swv9KRxCT0Bh3n5byq9X8jR8uPx5k9siF6uREMKUXrteUaGyTuULPAYEmt9Ndn
	 R23wl+L73ezbnC03x2qci3x0d3NMVrjciSL6vUtRJ+X9OiQ9glggCNFEg2wwQ2IFEp
	 /XuYGISwPkMd+9AsWnH0R6ygOYwtunk1/RH7JW2+7fLLys3/LxvN/+smmfxm5loQiN
	 6N7sVjJ2H9vl9s8mZtzLoAaCTaUJuGCFjLcDSltU+bVi6HpXAI+wF10rCJ0Nl0fZfC
	 o28Tr6kaE93vA9ohZhzeg+l8oNI8jgQsdMSxuUWYKUH27/sN0/A7vH10NZGN7K6dL6
	 9+kk3783IpTvA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id A27243AC6337;
	Wed, 23 Dec 2026 01:11:44 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: krzk+dt@kernel.org, conor+dt@kernel.org, 
 Shenghao Ding <shenghao-ding@ti.com>
Cc: tiwai@suse.de, 13916275206@139.com, perex@perex.cz, lgirdwood@gmail.com, 
 linux-sound@vger.kernel.org, baojun.xu@ti.com, k-lu@ti.com
In-Reply-To: <20261217123233.2036-1-shenghao-ding@ti.com>
References: <20261217123233.2036-1-shenghao-ding@ti.com>
Subject: Re: [PATCH v1 1/2] ASoC: dt-bindings: ti,tas2781: Add TAS8501
 compatible
Message-Id: <179752967341.285774.4865463031528566653.b4-ty@b4>
Date: Thu, 17 Dec 2026 17:47:53 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1230; i=broonie@kernel.org;
 h=from:subject:message-id; bh=f28YE05Jn240oJUcP+y+VoLjQCYX+ajX6hSOLvwT2vk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK15S98/nL8wZFuVYuXE+efl2pwyLp3gEtVukv/3P8Zd
 XrBWx+t6yhlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEzK4zMmxQZkk1MJp+/ZHt
 qz75E1KiUvc1dbXdWi44vtrwwrgt2omRoSH91BGri3p7Lb1KCpW312kwtM7JZHTd4aMr8Fn5Vjo
 XEwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 17 Dec 2026 20:32:32 +0800, Shenghao Ding wrote:
> ASoC: dt-bindings: ti,tas2781: Add TAS8501 compatible

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: dt-bindings: ti,tas2781: Add TAS8501 compatible
      https://git.kernel.org/broonie/sound/c/b0f1bcbd3f3a
[2/2] ASoC: tas2781: Add support for TAS8501
      https://git.kernel.org/broonie/sound/c/db94b221c117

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

