Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072061;
	b=QrNCN43Uj3losX8jod6nOBsa5KU0GqBiBHn6jamb4kZ7plvsCJxp5zFADjXIqxUobWA/
	 nZb9x1lIpq9GtLU+2GRjNCEDJ+grUJa7yQUEp5/rvekJ1OpcYJLonWFXhpOpdiADGKW1d
	 yhJDh+Evl/WB6h9TCb4KfkpE37UmFyxzpwfkTbP/x+9j+OZgCNlY+z7q/41XGbh+dM3rP
	 q4ECPMOUSfzk8vxrAfNxXErWfe92/t/QukEpSxtoT6+X/vFMqtTzyk0cn4ZmlELvNeMfh
	 2gCUmI7MGJVa01VWrAYSFFLfo07q2A3clrIvnEZ8K7iAEfa/spOMPalKoyehc4vD4PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072061;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tXZUReTEaf90WIovg+NlLYfnHY6wFjUyegLcYv9tgFs=;
	b=IrmvcE03s/s9JxLSJDxRepQnVqLU7S0UP37As6w1zdT6KQt2nwX7c0aBLKuuTL5ULQxQ
	 BWFiF3FL9+YYpWIFjGgbMauV+hFuStqz8vHlBvNl2yVp7N/r9ef4xGP+rr9Ze8jHZXftt
	 DwkjKyoIkJ/CssfBL7VGzOTMNJTWtcNwEzMn0FS9gV/w9oCdGGS0lKI3kLhPnSECSSwBU
	 8rqIuS0X/VfAqse6meRod5y2PPVYx95ocu2xQr8jcGbpucXyBCEBedAX3uGVZ0Cfo4Ai2
	 lW6SzmXI/GDMasgc7r2NEMKwEBPvVLZc/CZU3FlK1m+Uy/M0DlgxH+HrvFd486MgAWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwvU6KUp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D31B606A6A0
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 00:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwvU6KUp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C21CE1F000D9;
	Thu, 24 Dec 2026 00:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798072061;
	bh=tXZUReTEaf90WIovg+NlLYfnHY6wFjUyegLcYv9tgFs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lwvU6KUpZfnxr70VbtEOCNl3cfvXSLY6+fLNde2PTqUOGffxRCP7v3ow7Wd/bV9Hj
	 oCwMyAT9rh0ZY3OqDhWtSo+7pGpeR9Z50nJW4OiiAbS8BbWQolo6p+F/hY76pj+CGE
	 NTmIuV6MwmFA7xl7YPSlZ2RNSnV1irD7wFj6L7xG/vGW931uniVjO5kP8zAYqMNq76
	 zlW4cwfhROBjwyfu2gH+x1GOMKaNycaSnDGDsT3c8063hM3og8pNm/pcL4DV6XTCRO
	 /hG/xy9nPbmsFrgRiIUc2hTmBpnl1j1h4oDD/Evz30TSHEUj8oLhaZQ5ChA15UYLxD
	 Bsx4iqYF6ZgfQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id ACCD03C1C99C;
	Thu, 24 Dec 2026 00:27:38 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Vijendar.Mukunda@amd.com, Freny Kansagra <frenypatel2007@gmail.com>
Cc: venkataprasad.potturu@amd.com, lgirdwood@gmail.com, perex@perex.cz, 
 tiwai@suse.com, linux-sound@vger.kernel.org
In-Reply-To: <20261223111240.88171-1-frenypatel2007@gmail.com>
References: <20261223111240.88171-1-frenypatel2007@gmail.com>
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx
Message-Id: <179805967275.962067.18179233989454857338.b4-ty@b4>
Date: Wed, 23 Dec 2026 21:01:12 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1124; i=broonie@kernel.org;
 h=from:subject:message-id; bh=vNubComyO30DiObN6WXigA2ff9trURiuyJAhjQ1qXGI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ10n7NdvVhfPjKduqN2tLiH/+C3L4ma+atYU34z8y7r
 m5m+ZbVHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiI9V6G/17M/4oipuy8PEOQ
 07fpdD8P+zXLdWGT12YkXHBamzKXv5yR4aiwju0J+0k/AnbuWfhg8Yo739NWCXzz6Lghcv+8nHf
 GawYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 23 Dec 2026 16:42:40 +0530, Freny Kansagra wrote:
> ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx
      https://git.kernel.org/broonie/sound/c/c3b376ca7fea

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

