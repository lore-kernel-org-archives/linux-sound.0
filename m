Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648098;
	b=ee7aeAflnA0wAnmYu4vWpc0kJuA8iP2xuRrJ8LUkLzwWqsYyK6QFxS5fwDPVc3X1clAs
	 0XbuJbLEK31OR3p5KQuSdei0bsXn2O1bv0MDsITHJ0AHUNYcS3Wtbd9pKXOkpySW4Rmj9
	 65m1Ez0s/2hq46tl8lY6XH9CN4hNP/QFhxRXh8Fsp5q3Itx74oXiXJN0t1vECDPUThPp7
	 KwcfpE3QJiN9Cqhhbn3QfnQz5679cfeMw5Mg7MvxNf6KEMkSeAqnhAExrX4YjzR60i0kC
	 4zF3midASghqS4+IjckyWUUtssOqiLutGUva/S2HbGDHJtr35QLBsB54yKcYxTIQ6mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648098;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZRswfuI7SqA6Qfz/8CmyNaVEqlX7iD6F0aQkGJBXowo=;
	b=FgQ4Pk4VlJ+nRiZdOdmJL++Wi8pjHxil+T2gSsoImMdtnpV77SXmsgYbhQ6aCGIlNuLA
	 r6BXuJ9EXE028hQ5rMbP95LwtBCKRKtfdkm93zOXB546PCLK9gY3Q/3io58dexugxitck
	 uGy8vNvZzTK0kSc2V5qYmxHndmHNpq0BK9/G6kQxjqln5cgSMIXbgqSDyDr+Ab6ar/VAQ
	 qkjtUV+uTGqK72mcFeC15SbkniyjVxrurFBRx5TrSG3O3X0yhEvrBOkPczEC7wh7iI/6+
	 Jlv00P6Kay2oSM2isnwCteJrJN9yORHzWR7uwuNDcqLlScPKR5S7XfAF/3KuFmw+5+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwSvEAc0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD3A606A31D;
	Mon,  7 Dec 2026 12:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwSvEAc0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4CDF1F00936;
	Mon,  7 Dec 2026 12:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648097;
	bh=ZRswfuI7SqA6Qfz/8CmyNaVEqlX7iD6F0aQkGJBXowo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=EwSvEAc0UGq/ZghhNhc8CFqUQ4kGZukXkG+sTLpEOEbTaMTDQPf8TOsdBrGMfjb41
	 8twNZbK/vl1Uv+DWHrnNFaFB5gth+wRCfJn1HaIGaLhO5XDwIwht0sNeEAmfXT/HH0
	 L7w7l1JHk0dDM1WEPcwJoaQLzONA2Z+U9OFdJElpOheqcOS4+4PEW4yHtVyGfWjmGC
	 ZrPbACHzEBmgL4za92SuyPXRHjSJcRSa1av3zDo7B//5WfktDJZ/rGKECH0pogAnmt
	 RpgUl/x6HHFHEffUj9qky7SHZ6I8jskoFxgr8wmVKkjFiNdCXvIV3VZ/qyOXBYZXTD
	 4uicKaQSwtb4Q==
From: Mark Brown <broonie@kernel.org>
To: Yang Siyuan <hsyysy@163.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, 
 Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
 linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261127153024.2348805-1-hsyysy@163.com>
References: <20261127153024.2348805-1-hsyysy@163.com>
Subject: Re: [PATCH] ASoC: rockchip: i2s-tdm: add I2S_XFER to register
 defaults
Message-Id: <179641086940.164407.13443811624907943907.b4-ty@b4>
Date: Fri, 04 Dec 2026 19:01:09 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1133; i=broonie@kernel.org;
 h=from:subject:message-id; bh=oSwuN4dPbGUgR9iKTUEXyYWrPaqEEHz6BkRgiNl3iyg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1syzWsuW4Omctyer7F39u6yeD9/P5b+LPDpFaP46k
 WNnMqYd6yhlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEuPYw/JW3692zZNMvhz0H
 l7sd2fPcrtg0+O2+4NPPGQ5OtWiQ22HHyHAw2VOD7enu/SJ6/I4VfnOnv+y7qH9zJl/kS5sOnrc
 B71kA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 27 Nov 2026 23:30:24 +0800, Yang Siyuan wrote:
> ASoC: rockchip: i2s-tdm: add I2S_XFER to register defaults

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rockchip: i2s-tdm: add I2S_XFER to register defaults
      https://git.kernel.org/broonie/sound/c/56d213a97606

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

