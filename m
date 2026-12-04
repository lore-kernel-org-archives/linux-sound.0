Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648103;
	b=gsm5o0FkV5B5BiIQefLjJZECHunOTjYrasCZS76UhssEXNiU4U6ovsH9MLMyJGKHmUd6
	 DSTO5rA9piuaK+N60++Ql1TkVOXiQhI4yok3ed3f7hkHTZFIkGTUYvPatPtbAQq+aXWDS
	 iMkH0O6c41sol4dKwsCyO3i4f9FdrTOC9/dMj9mR029t7dUeNfSUi/iSoeURbN9AYObhu
	 mx5ocicRaVs11Vul+c8iviEVcW0OUxm/KTz8WmjtfdjktDMuyUODH9G4Uq3SHZ8TgANAY
	 dhsk86gKaK5z7eK68MSt78TPbPkTCXzAhPT87F2WedYsJ8ivys2hVGreduWdRDf7SlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648103;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6zFqtWUImgpFiigB95qvZyvgVoZ+uvXY+0vsiXenrS0=;
	b=tuwrVfxYioX5g8OYuR4ziXW3Kx3gKyHhH+IVfSZp96TYw6+s7XoRrYwEJ+sM2y5CG3E2
	 K5QHB4SnFzrZVj3pkmcOfklNErBqUnqADYEJwlwJxGt3CobVdWfOMQrrgvhEKxt6gja7C
	 cNCE7jIOswUaD0NTIEBKqYzjCzrXdsbgjTlbr4f4l2K1sbF1pXSol18AsJ1gbLZWTPo2K
	 wr4nO7vh/dBKBGhIHGJuxsAel9dqsvEfFK/RulcRAVa24nPhp/CrxbUH5CQfREup65Rzf
	 oCllvw3lMuFRfX4TzFB2XqPC3o4mhxaeGXaHxh8aVZ26RZtaShRdmZZD+PcGF5Pi2NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmEqddaQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C31606A31D;
	Mon,  7 Dec 2026 12:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmEqddaQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8989B1F00A1A;
	Mon,  7 Dec 2026 12:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648102;
	bh=6zFqtWUImgpFiigB95qvZyvgVoZ+uvXY+0vsiXenrS0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jmEqddaQcRdHQC+d2+hY7xEPRkBa5Ay6nR8d2tnAWCwnN9qvvtH3pCaBK7w25LVgQ
	 GaTZsOYja550MTNf/yyt23wJt2GPMS3luNu/03tLXauq6bvz2vWSZdX7n6wCc6LzfC
	 wqbT0kPk1YnMwdOe4sk2wG5sKAuiP5Z3oDDOEZ9Lw9o5nPTGyznHxMKrrY18zweT3H
	 Qmc9JSHragJqpX58HJ3QyT7EVPZH/+LygKp9JK48/6q7oIWsVntIqDZNPV5R2LOiHB
	 ymvBN3hdXH2jgcT1vljjV4Rr++uQUu+zmI8JzRKi2rQB8RxIYuMPhuO8GDP2ysC3BC
	 mVrNYP/ExOuwQ==
From: Mark Brown <broonie@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, linux-sound@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>
In-Reply-To: <20261201094343.26675-1-phucduc.bui@gmail.com>
References: <20261201094343.26675-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 0/2] ASoC: stm32: spdifrx: Fix resource handling and
 startup
Message-Id: <179640683479.164407.13426494504969365464.b4-ty@b4>
Date: Fri, 04 Dec 2026 17:53:54 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1529; i=broonie@kernel.org;
 h=from:subject:message-id; bh=i6FLM87OfUoFuKDHVzJWDknpq/yYJH+3rvAT8UxHRbs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1iwK1J+ryioesYZf2/lDfvOH4u9bOoV43n29N6mZ4
 0VOhsfMjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExEbTnDXymLuZ0/Xd/1LmQ4
 2FX85J1n+b2377/auFv3fXYM+9rfZMXI8NhBwmKbTcs7hcPnRB/ZSsVqyCx8u5cxP2rewU5r1n2
 cHAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 16:43:41 +0700, phucduc.bui@gmail.com wrote:
> ASoC: stm32: spdifrx: Fix resource handling and startup
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> This series improves resource management and error handling in the
> STM32 SPDIFRX driver.
> It also ensures the clock is enabled before setting the substream
> pointer.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: stm32: spdifrx: Use devm helpers and drop remove callback
      https://git.kernel.org/broonie/sound/c/ca50658417d5
[2/2] ASoC: stm32: spdifrx: Enable clock before setting substream
      https://git.kernel.org/broonie/sound/c/70659284d20e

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

