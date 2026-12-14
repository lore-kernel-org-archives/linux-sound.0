Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336714;
	b=Td7WeGsV7knLToA/BCMdYiy38BPRqKpPT9ivs7NgQIu3orFfA/JjpW8424nf9bKP8TuS
	 l8N0Ry8OcRyhl+iJ84nRTMZNL4BD48AcxnrXRKJLDeARObzN9rYkxNkKNKqqxw11lyMWN
	 YnR43MBPj9k4yqTpX2Pqa9YxkVXQnrTkODyEmATKCVkXFREO+PKtLiAkz7/i6xFWN46up
	 EwqKwqj+Z+WlgMXJLFtmO+dc5UGTGetqo3dfGVVVLIf8nseIiKent8mMH4Xk0fOulp1Ua
	 QL65L+kgfMO5uhbV5emOYhLk8BbBn9ZRm9Y0bCBvbFqXph2+ZNt9SBhWdSFypXcLJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336714;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=t4OA6//fgDh0yQSxwx57V69RB+XW3dt88uij1cqO3DU=;
	b=wbEAiEcPi4jgtxwerurgmJxzFPrug5jpZYTRFQ1U7V7OqsV6op+9AI/pit59LXpxWtj8
	 FUV009syr6SX4FU7+hqLfw00DNdD2IE1EBKbf5eLl/f6FQIUELQk/89U3KX2lTLg3mnJr
	 dT9QNae4h1VNdg9NC3VopIhHHsATbsuUUYT6zrFshvliJiPXFm6IWrISnPyxgInQe9MD8
	 yHOY7/yfyO1uxSh9EWuz1SaHIKAhf54H70but9dzIMCfee6GRIJBYVHZoF0Ir94Oa+nTo
	 0hj87Cr23ZGPXa7aUGugKcXUZ7JYm5f9xObdeh/XXl6XEtQE4OLKMB66z7VAoXWYokg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4BkknM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CE8606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4BkknM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E214C1F01567;
	Tue, 15 Dec 2026 12:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336713;
	bh=t4OA6//fgDh0yQSxwx57V69RB+XW3dt88uij1cqO3DU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=B4BkknM9y9AiPtbCsOQSODwKb6EOP51zaN1hoEYdIPbEoX3C84K+qgf27xcrZCCPj
	 igoDsHaPKa4BXWudk3LGbJ2NCERjqomMakrNiMbqljdwfPSu5z8rscUcEQTszRJ/+Q
	 1dYlJeq8GyFbLyUUfo1bI5RoyrTP/sQ0gFliTEqCjMX+fL/9hxA8peYLmy+7lhnKqb
	 ARkwKkoW/PYaxHpkNU8ABnuzwjiuuyzhVP1iuiUw5WhFjzSmgvHBRQ1PklG2Tho1My
	 HIT/ThLUgc3A+Et02xggbVsBPd5+lQlBQSw0rXc51RONItJ2eeXCYcvYWKhWcPvP2x
	 bRYtXG2UR4PFg==
From: Mark Brown <broonie@kernel.org>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com
In-Reply-To: <20261207-work-cs35l41-pll-v2-v2-0-da06f19d6e5c@dawidwrobel.com>
References: <20261207-work-cs35l41-pll-v2-v2-0-da06f19d6e5c@dawidwrobel.com>
Subject: Re: [PATCH v2 0/3] ASoC: cs35l41: Program PLL from DAI set_sysclk
 op
Message-Id: <179727493097.34690.18156305076929320675.b4-ty@b4>
Date: Mon, 14 Dec 2026 19:02:10 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1725; i=broonie@kernel.org;
 h=from:subject:message-id; bh=/mYYczZL4q/lv9+quKvPr3Zsr5TWdUZDj6EI3F9gXjY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV9dp+7EkvuB2598HmYyEBb/jmHPNRPMNfrnW9IejBq
 pSIh5WnOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjAR7gKG/963eO/dFLHw+bPW
 av5hUTWbfwy3p0n+Tlt66YjAqgoBoRmMDHOU8+XVzz8/ETB97veNulm1vC+7RPnfHViQ1/fgV23
 IFy4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 07 Dec 2026 01:33:59 +0100, Dawid Wróbel wrote:
> ASoC: cs35l41: Program PLL from DAI set_sysclk op
> 
> The cs35l41 ASoC driver programs its PLL only from the component
> set_sysclk op, whereas the DAI set_sysclk op leaves the PLL untouched
> and configures only the FS monitor. As a result, a machine driver that
> calls only snd_soc_dai_set_sysclk() on the codec DAI leaves the PLL at
> its 32.768 kHz reset default, and the amplifier never finishes
> powering up.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/3] ASoC: cs35l41: Factor out PLL setup
      https://git.kernel.org/broonie/sound/c/0a1a2401759d
[2/3] ASoC: cs35l41: Program PLL from DAI set_sysclk op
      https://git.kernel.org/broonie/sound/c/919a800f1844
[3/3] ASoC: cs35l41: Skip PLL setup when PLL already runs
      https://git.kernel.org/broonie/sound/c/91b4a0991b5e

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

