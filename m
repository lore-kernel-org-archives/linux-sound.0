Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322984;
	b=w/uuo4AwGJZfJ2ucZy4pWVgtxiWLqaHNvIZLmEKdmS+FcSB1O2fBweffOg8nQew37xI9
	 WAzI7iTN7v/d6n6DlcYQCI1uXZaUhCifn2bEPq8jGGsst2g2FI0k2rFtR1oxwhyNpZRjS
	 uIDvI9J4tAK78acz7ywJeYOBv8flNafuPmr6w6VsVbsvPHEQ9qthVOBsU533yvZ6gmlb6
	 JC4PYk02laoPBxgOZdd7vaao7njWa3hloZpfKkt4Uf9RyYBCdgezTD7EsrPsi5IwC6jS8
	 0H4+o1UItOBwcFTKTdemZ9YRBe39WMKfo8Z9EGnv3ftcHNZNkIVyy9FFBsgdhh4OwsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322984;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=7uCte9aZrcNV94f5PohFj+v1qxQzCNccgHNex9eJNnE=;
	b=ijH5HSpyrnP7Zird3euFb/izoB/BtMrzIGM2TwiE1l5g+WgqW36OIcS4UaTGldSAOYkL
	 PTu/ZD9yL0DGPMIlgma21CuyJm9pNrVJ2QnMd2eG2S4OpjSM8/Db4vhj3fmQbaJSVGSqX
	 +quWBn0y+BzkGPA/YZ6Atn5wQod+9yRMCJxZPE7EAGZDWD2510bHC8oR+uUJzzGwYJ4+Z
	 GX2kSdiiRxz7WrroC9KupYHH3mjoz+JVcoF3I6qdHgkcNmszsdRRUbv3Sece5fladH+HQ
	 wd3ggQvBDvHmmp00CgGVopKV5qi3X17kR6ziz7tFioQZA/l9AzPaBUubmWbyOJq86Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn93BwlV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBF1606A683
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 22:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn93BwlV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52E741F000DD;
	Sat, 26 Dec 2026 22:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798322984;
	bh=7uCte9aZrcNV94f5PohFj+v1qxQzCNccgHNex9eJNnE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Cn93BwlV33h7ytToSz7ZC//Ze+KSv7+Q2t4ynXW7MSaPIMw4QvXotFfbVOwJNShgU
	 d01hSw96JWiFv1xTQuVdfdcS0TrkUyqeZ6jmtEARCoZAZOFNAQjOoM/ZIvuHUNJRgl
	 ruAOhMO7Ew0EvqKreLZJhiLloOK6+7ceIzKTLY2AC6E1WFK9ZW+Hr+dXfMNgkRIglm
	 L3KmU4gXO5joXpJ14xOnW3erYI1CJZpA2vLpOQkf0XbX9cxKGG8Y0L5+EwHTzNMFOh
	 DJjG2OSrHkCOwrIEsniJ4ojy+6TKnTzBs2siGxYbk7OXSN6ckH5NxIA+ra+y733G0o
	 Po7oPGazlNb1Q==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id B6C043EE081C;
	Sat, 26 Dec 2026 22:09:42 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Weidong Wang <weidongw@illinois.edu>
Cc: Oder Chiou <oder_chiou@realtek.com>, 
 Derek Fang <derek.fang@realtek.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261215-kbug-l2500-v1-0-462996521f68@illinois.edu>
References: <20261215-kbug-l2500-v1-0-462996521f68@illinois.edu>
Subject: Re: [PATCH 0/3] ASoC: rt5682s, rt5682, rt5668: Fix the I2S1 data
 length for 8-bit
Message-Id: <179812831396.962067.14533371747717679623.b4-ty@b4>
Date: Thu, 24 Dec 2026 16:05:13 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1704; i=broonie@kernel.org;
 h=from:subject:message-id; bh=8oKXkOF+Yv034sRaQr7hvqFN8cojkhmkmQIbM6kFKkc=;
 b=kA0DAAoWL+9zsLPQOIkByyZiAGswOyahUUiUDAPX2XEcMR7RvYgQ7GvbTqCa5dANZlanE4x+v
 4h1BAAWCgAdFiEEXmoL6X9066wOwaGGL+9zsLPQOIkFAmswOyYACgkQL+9zsLPQOInfxAD/Qric
 iNJyifXW9bYY5Eh1i5FIt6ynzLGgP1iJNj60HMIA/1TBQDJ9wkeiizS2eWmOexORYafQZvJB2hq
 bxn5wN/IL
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 15 Dec 2026 17:53:19 -0600, Weidong Wang wrote:
> ASoC: rt5682s, rt5682, rt5668: Fix the I2S1 data length for 8-bit
> 
> The hw_params() callbacks of rt5682s, rt5682 and rt5668 set the I2S1
> data length field for 8-bit samples with the I2S2 constant, which has a
> different encoding. An S8 stream on AIF1 is then configured as 16-bit
> (rt5682s) or 32-bit (rt5682, rt5668). One patch per driver.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/3] ASoC: rt5682s: Use the I2S1 data length value for 8-bit on AIF1
      https://git.kernel.org/broonie/sound/c/de8d51d60ab0
[2/3] ASoC: rt5682: Use the I2S1 data length value for 8-bit on AIF1
      https://git.kernel.org/broonie/sound/c/689ee4adecd1
[3/3] ASoC: rt5668: Use the I2S1 data length value for 8-bit on AIF1
      https://git.kernel.org/broonie/sound/c/0e0b63160d77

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

