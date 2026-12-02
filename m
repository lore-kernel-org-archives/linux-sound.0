Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300202;
	b=Ea4wDMn9RUZnl0pJEDelgMzzchSl6JZVyvBWjHZmio3fbw2Sz/DqHeN4GOGSNxTx7/on
	 rS6QDg8dJQsOKYxTO+kytofgrd/3wKpawK/t0JMLZGaTGDpmEPvZGbjOMb0rDYS14nzW0
	 anaBmP4qqe4Ri7aDvTw9IPBqh9HAUH2bIFwJkZmN4bjzgnsZplWG3/JQ7UO2PL9HRPfTe
	 tFTGchdfaNvDjPet4oL5LjJPJDzP/zn3I5fwhjUTJpExHBbxquRRloHDKQI06W5rO8xCM
	 LwJjEFA24Bpbl6KeW8M8ghSxDwNRHqWmFJRLOgmfpP1P3dQsN9D9JjcHrsGOQUkM1hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300202;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=kiR4jxHEAaT3ZZFIdMN+PN5lHjF6c8NMiHQNwUC/aH8=;
	b=oAPEEH5Us3YS54M7yzfoGDBQpbLGFtGRsfFc8vo5A1H3+YR1WaSVFlOqkMNMoieyyn+8
	 9NoNnlZkwENKCDcLwGIXaU+SCKNwNuMu4HJAwx1rI86Can4/dDfLfFU/sUiJHaveeQ+1t
	 FTqCgRjBo+8Y1Up+IR7u9tcBQlpQfmF1h3YHUesXlH5FtbNHjhurB4hx70ABa+4GzGQ6n
	 KXowxYYISkIhwTydJsQg9H6xiJpwMlhetc8szWbI71e0F1ouLBfO+/M/CwWrZeaG60gbR
	 cqajyS4XeDIymhhRm0W4D9tAO9Y7asYFvijL1dacI4fE7onsVAUvhBKoAnCJgGSWjNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQUhloHZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA30B606A33A
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQUhloHZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB4B1F00919;
	Thu,  3 Dec 2026 12:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300202;
	bh=kiR4jxHEAaT3ZZFIdMN+PN5lHjF6c8NMiHQNwUC/aH8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GQUhloHZERf1kVOT0NRXKC2FaQVmj5rY5Q7bd266mbHdpXxX//s2iimOrsKh1Boxv
	 DVZHImp5eYIpXGV5ziK+ps/YiUiaqu4ncOvYvJ2RSTSx0wlgATnyTbY8ZpTKh64q61
	 mLHgBYybv6BgAaBZM9NCzhUzyumGpq59xP3joDKR+rXO/5RPHjgUlyAShBvsw6iM43
	 4OlHV95AeTj9PKiJ2EKmewUnylsFdNvVzKRgsj60fW+bmxTcInYlsnkZjqokrEBKEH
	 jIh6nh1CHTX73HjC53cwoELXoAkXDUHqAVmmtbqxoqfF2CgMPiJXho4cZ0dsmPh0nl
	 HeT0allKsXwSg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 863C935AFB83;
	Thu, 03 Dec 2026 12:16:40 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Peter Rosin <peda@lysator.liu.se>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Shenghao Ding <shenghao-ding@ti.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com
In-Reply-To: <20261201-s2p-lpr-asoc-v1-0-bd21e3a7a9ae@mbzuai.ac.ae>
References: <20261201-s2p-lpr-asoc-v1-0-bd21e3a7a9ae@mbzuai.ac.ae>
Subject: Re: [PATCH 0/2] ASoC: fix devm use in pcm512x and wm8994
Message-Id: <179623211059.888730.14309001839140259418.b4-ty@b4>
Date: Wed, 02 Dec 2026 17:21:50 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1949; i=broonie@kernel.org;
 h=from:subject:message-id; bh=+Z12P+Ai0DTFETKuiSKMk4GAfMcCq7a0RRcwBcimGLQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFY1dEzdVaOoHpyaXZuycxak3yPW625l/RKZbty9Q1X
 8rV1xkldpSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAid8UYGZoljnH9sFUJKLyl
 +bu73FlI+K+kfsOO66vmXfp66sDVWYoM/13YuTQW/UmvKjxZkGO754B1l8BUvwPLGz/qKokXf9J
 WZQUA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 23:25:48 +0400, Arina Kharlamova wrote:
> ASoC: fix devm use in pcm512x and wm8994
> 
> pcm512x allocates with devm on every stream open. wm8994 gets its
> MCLK clocks with devm on the parent MFD device but keeps them in its
> own private data, which is freed first on unbind.
> 
> I found this with spec2patch. I model-checked the probe and remove paths
> of the driver with CBMC against formal specifications of the kernel APIs
> it calls. The specifications are checked against the kernel source, and
> some of them are proved in Rocq against a transcription of the kernel
> code. I also checked lock usage separately. With the help of an AI
> coding assistant (Claude); I reviewed the analysis and the fix.
> Compile-tested only, not tested on hardware.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: pcm512x: Keep the no-PLL constraint in the private data
      https://git.kernel.org/broonie/sound/c/863a41aa079f
[2/2] ASoC: wm8994: Put the MCLK clocks when the codec is unbound
      https://git.kernel.org/broonie/sound/c/eac5de226775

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

