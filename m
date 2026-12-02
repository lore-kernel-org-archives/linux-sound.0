Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219351;
	b=4os3nBnkbohP4/d5xXXxdTMzbobY6VCjRixstEN4EoqUg65Nav4qzwm8lZMyiH/Mu813
	 MO0mQebwi7qcXRPP4i9Xtnc75q9XZo1FaxPctzDvtPaqtTeRBdIL3fuk3dNNEQetY3YF9
	 MbhlSxDExCA+i64MmWh93uhqTWH02Skvixuqc0StpKCZXwkL91ogHclwrzO3AXi2Xd4tn
	 2VnCARDXVlY8KtKJg/d97wqHtqIA/G4CP2LCVPK0zFSjf8plMOGH6EqMhyMxxB7vKA3p2
	 CB5+GuIBmTieUdEHgjZj/QIdIMVQtRhUCbujOguAukSMLeahTIY0GzlZ71FsXMIM5zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219351;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mCUKxq4oaUsgVe0IaxGw+OAGWsbjn6HVLOSYakzExl8=;
	b=sptrEU5GQDjVWsQuiigLdBF/P8SWW9Mu8/4FnKqQoxucPjFuzkVh4U3x3Wt7w56cOHeH
	 tumqnTWeOSt8I1keXmFwMB2S9Uc0/AuOPEhftrXemoOZZWyieDSChH4qjMnzmuffG6cxi
	 pxN8PXzxIGvg0mxbvGGyInb3nHkI5sgx3dJSIjHC1CxpUj8f6fj9h5YUG5DRfUC3q+vVI
	 0Lg8efhoqxKtvc7teasUAJGqA1AhqpJdI2RF7DGAcBOMNybtHhXKBB703BhnhwE63m95A
	 n1jEfsKk5v5PAyqGKh48+kD3Qz0JsJv47JDquL76gagIiaRszC2K73JozGuXJIWU0hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czyDBLFB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706C3606A338;
	Wed,  2 Dec 2026 13:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czyDBLFB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428481F00926;
	Wed,  2 Dec 2026 13:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219350;
	bh=mCUKxq4oaUsgVe0IaxGw+OAGWsbjn6HVLOSYakzExl8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=czyDBLFBTg0J4VlVHtPbKchzge3U/ZqaNXRfBckH304xMoHOdI/OzciaSj+SPmH/3
	 08LOfSTh7I1qfXMRfDC1Wfkwin73EqvgUUG9vNtaUWQ3btOGSHHN6ofkkp8+fqaI6+
	 XUpQJvDTfYZXe/KlnTpRicmTDK94529QAvX0+EMUW/x6A9smJwn5HHKacddTi92CjU
	 KwUcR0pqwBc3SPsVj3ZFbv5bbguAhVxGRjcvu6R3Zpqw68mVT7y3Cho2vDcWanOc/v
	 V7QoCJTtgECk4068tDCahevgDEnYGnzstPpSiq3iWFB+rtSwTYzcHpA8M6pDXsWqq5
	 QCliYFz8cul+A==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Igor Velkov <iav@iav.lv>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Chris Morgan <macromorgan@hotmail.com>, Lee Jones <lee@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-sound@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261128-rk817-keep-parent-regmap-v1-1-de515c2899ed@iav.lv>
References: <20261128-rk817-keep-parent-regmap-v1-1-de515c2899ed@iav.lv>
Subject: Re: [PATCH] ASoC: rk817: Do not free the regmap of the parent PMIC
Message-Id: <179621667494.5852.3470588914050911885.b4-ty@b4>
Date: Wed, 02 Dec 2026 13:04:34 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125; i=broonie@kernel.org;
 h=from:subject:message-id; bh=6XZw4TD+z5dr6X4mme7BuwT9l/8Q+raxlcyf+f/lZ58=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFFC/Jf1LcUybAIDdP+f9LKYZKr4bzzybcOPA3PYvDz
 uR6hcLjjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEyEwYzhf9LXi+dsCv05K36o
 JrDtMl3uapxYwMZ3a+cR3zOi/24s82VkuHmxosrmaQpfmZTFvaxrM7li689MmKnXcVPivsGkxJd
 pzAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 28 Nov 2026 03:06:46 +0200, Igor Velkov wrote:
> ASoC: rk817: Do not free the regmap of the parent PMIC

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rk817: Do not free the regmap of the parent PMIC
      https://git.kernel.org/broonie/sound/c/db0e79a82f02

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

