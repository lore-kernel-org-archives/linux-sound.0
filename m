Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126693;
	b=4mLGRjrSpNJSzkRbdDO0XlUQloI5ptpW57u2HqQ2QDXX/fzWHUqP5wtAe8zkhS6D70Ot
	 HL9LZsQdLHtTiCJ97Lh2sC0Dey3YD007+CFZBa/8FGAAocuXW/019Lq1CdMdTItywFNfe
	 ZgFJej/7eFLv763yBi+O/l52mkVcqPivL2CqgqbfcvMfZsu12jatKXF6nWfqciYwUPOr9
	 UQWLoM6Xf+3ZNHz/NnIXpYb8NwP51JFB4Iu4pMGfvJWrX0KXyp4w1lbYayqokqKmFJyRU
	 U0pVXU6c6DtZrV1oULNrTX14jf5SGy25/7mCvj74Nwfvu79Wn7Hzs2tRfXirQAucTYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126693;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Cp/U6pXrAPrWmP+fQhEiAZKF2Ll72vFYqWartrQzvLI=;
	b=uabk5Lv9zAEi4ctKxz3RzQ/2lm2hDctqcn6WKOknMqYUSLxnme6zSrZJSlBILopOqqJH
	 mGgaD+dKCntELojayrOMeBxCVx6Lkp1pa+x2CKVQktI4sACDb2htBltPUbYnnolsYP+wY
	 Gx+1d56iVMyLjc1fZlxjabZrmP8sBuyph3PIgdusFdLYtansvw26UG5x0efxWsvFbtkqR
	 8y5OXfxyOcOZ2KzFi9VrKJaUKZD+6PhNrxYBn5QfpgwciuggGdaGjUqnGCro6+LuUdXKE
	 qzb6VtT6z/9Wt/mCkiupd+b+nbiHHNyf/mRnOBoAm8pQGb52VYth9wQ1aBb1DkuvbLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1gL+oVe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE73606A325;
	Tue,  1 Dec 2026 12:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1gL+oVe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E4D41F000C1;
	Tue,  1 Dec 2026 12:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126692;
	bh=Cp/U6pXrAPrWmP+fQhEiAZKF2Ll72vFYqWartrQzvLI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=h1gL+oVef0984TMkDGhLzKD0YLw79BQfI21qLK7xn4T+EZsezeruSZ1d2t5BMXD8U
	 aILzupIpgVOj6dwKVAYYAYuNDz88Puq1yrN7FheHau4p7O4nvv8gW8Vo9ssJt46qUa
	 X3/qRaTBHm7PKG+/bLgxCE7rUn+aVHvva0cTlb56aiGA1AtWz1i5rdqUAoXdcf+Bx/
	 3oiYOOHCUGyvsRcSvO2u8Ib2LrLohHRm2N+to5fyE1iSB5AsMxZjHU/wsnt8gCl3j3
	 qzQJGYuQdUyaRjOgLNFZ7NfgKPTIT5CAYM4TXP1nHLg1yLLt69m5JxWTBaChGhDtaz
	 8jjZ88scwBaKA==
From: Mark Brown <broonie@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, linux-sound@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>
In-Reply-To: <20261125104833.514491-1-phucduc.bui@gmail.com>
References: <20261125104833.514491-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH] ASoC: stm32: i2s: Use devm helpers and drop remove
 callback
Message-Id: <179605825137.253439.10261940209213058484.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:04:11 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1145; i=broonie@kernel.org;
 h=from:subject:message-id; bh=O1/gslj76/miNRNMSZrsZ6/85F9DxHDTHWhxF+RJb/4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5tj/QY/rEdNz43c6JYldjtJcrzyg23jpX6uufQ77b9
 rzQUsud01HKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJZMszMryTuB25fO3xJUx/
 N81aU+voz+jIsbyRVz0hKfK1XdDCW16MDNP+F03bcKo/Pd/N9/zKCKl0uZTar7P/eIb8ij3/w2D
 Pa34A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 25 Nov 2026 17:48:33 +0700, phucduc.bui@gmail.com wrote:
> ASoC: stm32: i2s: Use devm helpers and drop remove callback

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: stm32: i2s: Use devm helpers and drop remove callback
      https://git.kernel.org/broonie/sound/c/e6c245ad5524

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

