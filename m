Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269164;
	b=dC666t7RtwacyA4P4IbB5uMYl0xtWxlwWbc8ZqQCfJQWbtnD6s2oL/Z1y1UJSUUAeiUg
	 /pIgT14rlXdvv+TTcKlDLgfb/uleRJOnoNEyPoD2WMb2isAYBbRK9zN3fit1cAjyEwwbY
	 f6i725VGHl1a4BrnAnqtcZ8DN6MkgHlPzNcjS6ltbqn3t4os0Iay0HJa/BrgecujLCqZA
	 aEkZdM+TmEEEk0QXgxnj0kT9EZjv37v8h0MoTAqhR+pH6t5e7j6eBb4k7zNMLRjt5SclI
	 j8IqLCRlb50smQJmJjfC8yUsu6kJGBooGjbBuoZFcmU/jCWjxutQwQ7JBAFeF255FQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269164;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=syp8CB3IA6bf7xBzBMyyw2D8EN13b1GuFRcSJijU5I0=;
	b=2gBVsYGH8PofWhMCTnGRqM38R7HkvzHeP5w7qKuO+fZ1uFTJWc+NkTqvgpDV4uDnQmag
	 YNAtFYa42CgyT9eL3Ec0P2RLTqFHj/oAF8nRBg94dFmUZQDctUanNCpYyCzwxRINXG6zv
	 uZ2s8ETlv4RKx0PGJ/wHHqRmGB1ZIWEg3HRLGoO/kgFmEG0H8tZcZzW7cY6rKd2qyNj0P
	 i/RI56vvaTwN7x2dIF2GCTYVcQ8r+k+TpOSUoCdNdlBHmQ5aSX8beAY90c8OKZGeQ5sOU
	 +LzkNaRLKL2oQ5WoUZ8fU21tM+orzrdbCEGK0SMTabmNEZuYbCpKjiiw7zHQjYh0W+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a36Oy98e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F612606A32E;
	Mon, 14 Dec 2026 17:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a36Oy98e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224E51F01564;
	Mon, 14 Dec 2026 17:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269164;
	bh=syp8CB3IA6bf7xBzBMyyw2D8EN13b1GuFRcSJijU5I0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=a36Oy98eA0K4kgdLBN6HCrk+rdnL49gyFX8JHM9ibZiKS6vw2QKxxsnDi3oGguf9f
	 OCdHvbRgnoaO9nmsvT9BxprzDUUI7ue4Q7/PuEwJDHF80NHQ5o/ex+rIJe0ablWkHS
	 7rwVgZtc1s3Q7ee50QR0SH9LN6UY5EfI/lZwXpHcuh3PXj1JF1F/TAmBxNUOVJs0tK
	 A3XI97BSrMwBwLUnW5+KQ3pdon+OTnS7WId7AkgYigTy1Nf1/dLYZYo1qW0qgek8k7
	 S4uRv8FapMwwvfykuzlYIO70dKNGecPHauaGDADGWdufuS1q+NEi0TpF0YhbSeu4zu
	 uHLUzu/K08Owg==
From: Mark Brown <broonie@kernel.org>
To: rafael@riseup.net, Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: lgirdwood@gmail.com, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
In-Reply-To: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
References: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
Subject: Re: [PATCH] ASoC: wm8731: Power blocks before ACTIVE and OUTPD
Message-Id: <179725844634.34690.16732836913049756560.b4-ty@b4>
Date: Mon, 14 Dec 2026 14:27:26 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1120; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Wr68MktMv9WenZsxPx+q80BUUTuKXI8Hkx93JZzDFYM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV1FbaXyn6XPeW48vlR6bvPU8WZU2fW5chZLq7r6eAh
 fMee7t9RykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACaiIsjwv+K7f3ftVNWd4XUP
 dB+dm/xua0fLi5ZlJ6JfzbK/vWDnlTOMDFvuhPlsZ5xmNYt3isqqJ5a+S+e4Fh/6XZzddeuBcoj
 qcV4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 11:21:27 +0000, Charles Keepax wrote:
> ASoC: wm8731: Power blocks before ACTIVE and OUTPD

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: wm8731: Power blocks before ACTIVE and OUTPD
      https://git.kernel.org/broonie/sound/c/69104a0c5c1b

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

