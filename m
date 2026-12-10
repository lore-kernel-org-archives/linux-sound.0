Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942389;
	b=HvsfopmoXk1L9Ksh5zOfyYzJk1uzCbfBdifwH/NnEj0EPUKJouwlf8ankykE2+2sREoh
	 fD+OcAhauMh6kZec0GG5AICQPSFQuT6x/N5qiq758kN0ylsk4TpynCEW1BHmI7ET5LGFo
	 KIFguMEFFZ2VCSRmynrqjwdnzSQc1eNNHf+jZUCYfgc7L1vuotGCPJjUqk5U61T7mmTby
	 Wl1GCdwM+QtLJm/iFM/qMUDT50df0s4ty0EJLVaFHROup1fu5iuTsLnwuRJKwZTPa3MCV
	 VObHY9i28FsMJa6WuFHMmGUV9YF19jRW3tYNwUQojyxwnnLYPkfs41tnwjJPhSNmEfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942389;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=oOSS4VtudLe1BL/csyVGqGRf6PPP4g7t8NYZO4HJlaE=;
	b=bT7zXS+L43/ayn1QcURjHBGbsN8wnoYTwR9NKxtxammZOuItnao68wgONcSOKEeX3qbn
	 e+9aeqoqdLMgq5FBsND/g0j9THkpWAzFY1Kg7F9kuSlnJn6qEU4RdiMtGKflvLWLPGvrY
	 C3t9EKrYDo7OK0qQydrU6V8SWd6E5pQb+sUoDwK+9EGxEItg9B/kvFsoFL2u4d8ge4ifI
	 QEJA0TQ5IY8OJLl0yaxUeyYmh2y64ik1QcAWbSVYWecMW/f1cKXg8h8fQxAX9ng3K3YLj
	 5YqWh8Gln/EUbfliq19+UrQXJtAQrvI9qwfFCfBQY5lp9Enr4yLkayzazRa+xB/jgtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fj2wI5yK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3AB606A329
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 22:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fj2wI5yK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2458A1F00A07;
	Thu, 10 Dec 2026 22:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942389;
	bh=oOSS4VtudLe1BL/csyVGqGRf6PPP4g7t8NYZO4HJlaE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Fj2wI5yKLvsfTBZTFlCNJ9KVSbfzSD2NfVoW8/zDLy4t+ei8cTT4FKQw61btKQDaB
	 W1ZOpPJZlV7uHAWpQjbe4Fjg7t9iHcv4FTpCPhqbt44IgfuWG5cLpQ27GD2jjuR4VM
	 6J4AahyZxWNm6C4a7XmQZkTOhm4GHLD9cpAYlAIYpzd8/vhMEaQ/Z85Oypb7Sivz28
	 lR9htXqPkxT9MWUKxl7b9iKON5Qbp5hiiOXJuZRqQynZVOXc9/BRmhTY8pHiYe2u3N
	 IgLwfvH8jdJ4ku1kkYoBAD3hFz6f5YTCoRW6GlnvwpwDxqlab6Y26bR7upoV2pgMhP
	 SEioSGQvR7TyQ==
From: Mark Brown <broonie@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>
Cc: tiwai@suse.de, 13916275206@139.com, perex@perex.cz, lgirdwood@gmail.com, 
 linux-sound@vger.kernel.org, baojun.xu@ti.com, k-lu@ti.com
In-Reply-To: <20261210140805.988-1-shenghao-ding@ti.com>
References: <20261210140805.988-1-shenghao-ding@ti.com>
Subject: Re: [PATCH v1] ASoC: tas2781: fix wrong page address of TAS2573
 realtime registers
Message-Id: <179692879739.176092.9632904258154210511.b4-ty@b4>
Date: Thu, 10 Dec 2026 18:53:17 +0000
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

On Thu, 10 Dec 2026 22:08:05 +0800, Shenghao Ding wrote:
> ASoC: tas2781: fix wrong page address of TAS2573 realtime registers

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: tas2781: fix wrong page address of TAS2573 realtime registers
      https://git.kernel.org/broonie/sound/c/71090be293c4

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

