Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648014;
	b=an+rqgH7VdBF2C/y8nAgN/Iv3ueaI3YOOiXvFtXHMjD+iLphdqfn+iQYxoW7jjQHWN6D
	 aon6Y0zJF4im0JleRmqSzIke60Y7P14QQ8+rh7i717JAApQGUH6Iaet25PzqKrstXIcmF
	 2hCZuEat4wKO+0gm7jcjCyZJe/Y6zBONtTvLNVwmAa2zQ17P1w02Y4vuFwnUmoZ7fYjJY
	 Zklyi1rXnYojRC1Eqk9CUqIQITFRuWJpa3oliSrgKbNmlFmalCUJcG8C9wVwmKPIP2Mff
	 i7huBQZOKNujk/OZH9rdD8jGuvYAADzDNet6JxcmEGZNQDBh2O3LLJK3KxmvFf+eoGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648014;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oBBGoyj2qPKlQ6Q2Z1eja2rQMU550k/xqD4/7afMGb0=;
	b=K3SKzkuOHyzeP8NYf8nTydbJJfeMjVKRAMxPeCB3BdLw2aYCOoIH9xsg9q6dhqmUoOK/
	 8KLozQSAtrZtDHVpJF7FTHnh3wHJeMs8eM/cEtTIW1EP1Zd+C5MZmGzxTNQ5Y4YhqKLXK
	 DCW7u0zUb3gecj7gKAZHy76eZ7DUvtuH3X7CrwyfLBftHB4wuSWsF3xRlucOGPoIMI5KP
	 ytFe420Sq/r+rc0qitz1FN34MSZzm6ZNApEx5oUp5h6ZwVUpjSXeuhEXS19mW/RspNSOY
	 9K9VvyBLrc3rs0T2frPJd8JTY2kiBT2GtDCY3p4qmFnan5FbBR4kfcONBxGeo3wxUWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Kfbf/Cqw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B69606A326;
	Mon,  7 Dec 2026 12:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kfbf/Cqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F2CA1F00936;
	Mon,  7 Dec 2026 12:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648013;
	bh=oBBGoyj2qPKlQ6Q2Z1eja2rQMU550k/xqD4/7afMGb0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Kfbf/CqwFNJNt9IhTjTuSq2PpaNLXo+9HUsGlGMRMGYVh63LidTgedSacrGH1Sl3W
	 yPMcM/NkxCB0ggOxBotZFiN2uoUIf6aH6wMiKOa8yLx7qVSsFOuyHL9Fl9eYvZsUIs
	 ky4T/9ln1Y7I1JiyIkTJPjDQ1VaOhZg5JvrutXmmWn7DyXnwgfr7/pbl+RrHPLbXvc
	 z1ow4Y5NF6X6IYUaHIVcibHmK0+NatGM8llTSAe+ez4kHq6Hyty63wXMl8sbH5WPFL
	 XXzzxuAhaloIyDX0R2JUBahN9EGm4xBRXLBLOJEixWNrrt+i9Z7Uzr7L8amI7rthYn
	 osqZktgcy/Cag==
From: Mark Brown <broonie@kernel.org>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Zhang Yi <zhangyi@everest-semi.com>, Oder Chiou <oder_chiou@realtek.com>, 
 ChiYuan Huang <cy_huang@richtek.com>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-arm-msm@vger.kernel.org
In-Reply-To: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
References: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
Subject: Re: [PATCH 0/6] ASoC: codecs: Fix runtime PM handling on probe
 failure and unbind
Message-Id: <179640531785.164407.2393899935884406744.b4-ty@b4>
Date: Fri, 04 Dec 2026 17:28:37 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2503; i=broonie@kernel.org;
 h=from:subject:message-id; bh=hJiE59DthXHVhPDtHp4yuqHliIANQpweCd/A3FpmjcY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1niWJN+71zP99uJNvsunVMla/H6WV6J07rFu3TTf8
 OMOD86v7yhlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBETj5h+B9pxphmoX4+rbLa
 pjKo4nvCfMcQvgfrzs92e5ih/bz75m5GhkNPzc65ydoZsJVd1xJq3FN3hO/jLNvyosBXZp2Sp/e
 VsQIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 23:06:59 +0400, Arina Kharlamova wrote:
> ASoC: codecs: Fix runtime PM handling on probe failure and unbind
> 
> Six codec drivers leave runtime PM enabled, or keep a runtime PM
> reference, when probe fails or when the driver is unbound. In five of
> them a later probe then warns about an unbalanced pm_runtime_enable().
> 
> I found these with spec2patch. I model-checked the probe and remove
> paths of each driver with CBMC against formal specifications of the
> kernel APIs they call. The specifications are checked against the kernel
> source, and some of them are proved in Rocq against a transcription of
> the kernel code. I also checked lock usage separately. With the help of
> an AI coding assistant (Claude); I reviewed the analysis and the fix.
> Compile-tested only, not tested on hardware.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/6] ASoC: cs35l33: Disable runtime PM on component registration failure
      https://git.kernel.org/broonie/sound/c/cff0fa0bd6b0
[2/6] ASoC: cs35l34: Disable runtime PM on component registration failure
      https://git.kernel.org/broonie/sound/c/f33d1477a505
[3/6] ASoC: cs47l24: Disable runtime PM on probe failure
      https://git.kernel.org/broonie/sound/c/a34a18b95fb4
[4/6] ASoC: es9356: disable runtime PM in remove unconditionally
      https://git.kernel.org/broonie/sound/c/6fc71160c268
[5/6] ASoC: codecs: rtq9128: Drop runtime PM reference on probe errors
      https://git.kernel.org/broonie/sound/c/b87ee0ead069
[6/6] ASoC: codecs: wsa881x: Disable runtime PM on unbind
      https://git.kernel.org/broonie/sound/c/ed43c917eaae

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

