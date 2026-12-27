Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499148;
	b=CO2L6SA2/1e7p1IFzwYmFI899zq8sAsln8DSDapUK6GmoJqvYGtaPGb9NzwqpwU8F82L
	 sIIdljjSK2BZX1c8rfY3NB8BXRtZK34LA0G3YZPO1bKKvob2GEP/xmoRo2qz80Ie3AmtF
	 YSiQ8AAM+fD4tezmtHGR6EAfVVu0ZlDsyP0KJi1ga+9TzYzKs+rk95XdIODj0FQ6UltHn
	 Z+5c4Khebiwp+uDJiAkDZe7WZiOJMCc+YGsEWMjXzo+VejvBbRqX4oFVbUFlut3piQ1dd
	 WDqqhyVprL5LJTypCBaXLASqnLu/4gtaebzkVJl8yRKKn86AfJxdBja4qb1puFXmveg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499148;
	h=Received:DKIM-Signature:Received:From:To:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=zF84TwrZ7a3YOn2lRYvyGOBFN4lv2vNP4y7qD5DdxVk=;
	b=c0ELFBi83C9rQwhxGcOFzRiohgh7UCCGuelR+5CnZHdeqf1Lkp18k7vhcrC1SCWfBEHW
	 MgWlbbVjIcp4gvan2vjOCqIPHqm4QfOB6WV1jICCt+a+fMFYOlqN/oskTxAPUpz59ek42
	 y+eD7+7H0mi4XaongAqWazctlOh2V9jFkgcCbUXSIttbn1j+3g7zBE/wij2XlNyCGwTY+
	 x3/stQ60dL+G7RNO++1RwUOqxByEXk9J8XtkxvAFvkQqHEi6SPbKbypqoXkPzQKM9K/a8
	 C/PP9pwjp6xJnXVTZBRxqf51vG9KWFaiXiel3i4Qyt8VagTmtRDK9gtu6NooxGxqmYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rlu0SHtH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74C6606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 23:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rlu0SHtH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1FF1F000D9;
	Mon, 28 Dec 2026 23:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499148;
	bh=zF84TwrZ7a3YOn2lRYvyGOBFN4lv2vNP4y7qD5DdxVk=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=Rlu0SHtH6nbTpKD1nIz4jraFJbqavpoeZdP6OhheBygfqD4ug9NtHXXjHGDB6iCAL
	 bkCVw2w505/piJp0nzyoTCjEURTi0x4JEB80GZ6u9ybM14/Uas+CT+Wnwpdko3YZVI
	 1CIA4nFJ50tJWDjT2uIpfow/28ZJw7rQL1741rxA04ytgHQgmlVGA88X84GL1Iz6m8
	 t5jy9AZK1756wFT23ykNzXXW8k/bdOJ8iOOtnjZEs6+PYVR3mKqkVeLdZIGKMCHbTc
	 PWd1HFVfFz8N6SzgUayhNHmy7AI3QlY5LiixtD+e0WOlSzpbq/Ca1SmBtaKfGBOkub
	 AY2fvHwkKh80A==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 6A3BF4363697;
	Mon, 28 Dec 2026 23:05:46 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Junichi Wakasugi <wakasugi.jb@om.asahi-kasei.co.jp>, 
 Shengjiu Wang <shengjiu.wang@nxp.com>, 
 Andy Shevchenko <andy.shevchenko@gmail.com>, 
 Mihai Serban <mihai.serban@nxp.com>, linux-sound@vger.kernel.org, 
 shengjiu.wang@oss.nxp.com
In-Reply-To: <20261224093932.4189704-1-shengjiu.wang@oss.nxp.com>
References: <20261224093932.4189704-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: ak4458: Wait for register access after PDN
 release
Message-Id: <179833325172.962067.5491822665002265615.b4-ty@b4>
Date: Sun, 27 Dec 2026 01:00:51 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1143; i=broonie@kernel.org;
 h=from:subject:message-id; bh=mBznoNJ7OLvsXhafDueCuKbxljm/MhONRQ4W3GiP3ZU=;
 b=kA0DAAoWL+9zsLPQOIkByyZiAGsy60rI7fJZRYofWpgQXaJorUoe5uKD9K9R2JegYleph/k96
 4h1BAAWCgAdFiEEXmoL6X9066wOwaGGL+9zsLPQOIkFAmsy60oACgkQL+9zsLPQOIlrJAEAw06T
 IdbaVNoRFt3/xJzAdQFYd3pShSOlo8febgZ+wBAA/0JhPCt/dkDsBt5sgUxGp0VEouTnw7/UyuJ
 pBcTbv3gH
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 24 Dec 2026 17:39:32 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: ak4458: Wait for register access after PDN release

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: ak4458: Wait for register access after PDN release
      https://git.kernel.org/broonie/sound/c/ec92a4f1439d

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

