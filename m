Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941063;
	b=cgwoUTMpnzuOdjYlI3o/4XKh85W2R7r0kWg0yJ6eVwzvX4K6lT1kiI9p8DyW+QBJApXO
	 ActH1Z9KU1q+VOKAsK+JdU03Pg/ixyoFH2E0m0TrgYIE77V2OGinn/Jr1MbOLKfrPeQQD
	 uBwX7z3LgwAoorlRJVj2zzemx/bpIK2aAEct0vwS1mxziiDYqirzETrTI63fNruNRHk43
	 8gTstALfcAON4TSmrfqC61Raxd6Hzi8jkkVsCHzS6ndo80w1xTF3VdzW1c+m5zY+joVdS
	 nODhvvHJmxUnPBo7u0qu+RaTf9aJ63axMhX2ZlCcqtDxHodt/VHdLPJiC1LhZFFQq1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941063;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wKh6j6mxNZCQkmEkURgGA+Jax2LyMDmW/ByR7dbjTVY=;
	b=TtIEWIO0ANlONdBpvCe4rRgwrxM3dpn4E4WuU3vNa/poZBpFFMaQ4fbAdiCXfIE6UCJO
	 hfsZfpqBz0ldK7xLRDZCJ+UXxPcpWeNTrmzlXsbDumW3e5YljyJrDnydap9Zn7FOnDkNb
	 3rL3BCeyASQjwqVyM/J7LDsaCthPa5u4HwKsB06s0ZDYA8WTIjlS0Qpi7P0GrqYHYoHgY
	 rStmbXGJlA8IbuSPLQD5b4sc8qVBX1GD+/iK0pjeQDlr1EeYIItG78w4egGUjFW7D6nzi
	 ZSjmKFHbqNyDoeLuu3p98d4fnrx0WFIzxKLftNJdJk3pCflbK/OrNaMxWRj4PRdxZ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mgoz1Med;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86462606A31A;
	Thu, 10 Dec 2026 22:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mgoz1Med
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6F861F00936;
	Thu, 10 Dec 2026 22:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941063;
	bh=wKh6j6mxNZCQkmEkURgGA+Jax2LyMDmW/ByR7dbjTVY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Mgoz1Medf3oELAhagnKCYWD4+OPWc60L3fYzmIOLY0x4KQ66Zm2MD9n5wiTcbElgd
	 s1qsLRlCoHOhxPJW+gDhXE2MVhI26XtHUCBWV3ndmS2512h+x05FfXJ3jRkwOKg/ke
	 Vnuqn69CQKmv4tuoG/s037l2awjoYcetTmdKi31UPgt8+pPE4iMa+gcCrro25nRXTy
	 tx0vzufJCqHvqsgqO9Wa8T+VcYb0YO9zc67pxBw/A5UHLRSUtYgyi8Qp4+UxqTx80K
	 IL6AvVbKxQS0uadS4SGd3fSUmLosdfqtcN4zyiRiyfBuOx8Yh1dipmCcMeN7DvZmD8
	 LfZj+jdlss05w==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, Suyuan Wang <shyckless@gmail.com>
Cc: liam.r.girdwood@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 hansg@kernel.org, linux-kernel@vger.kernel.org, cezary.rojewski@intel.com, 
 tiwai@suse.com, pierre-louis.bossart@linux.dev, 
 kai.vehmanen@linux.intel.com, linux-sound@vger.kernel.org, 
 oder_chiou@realtek.com, perex@perex.cz, peter.ujfalusi@linux.intel.com
In-Reply-To: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
References: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
Subject: Re: [PATCH v2 0/5] ASoC: Intel: Disable jack detection on exit in
 BYT/CHT boards
Message-Id: <179690898266.176092.11429821429166800436.b4-ty@b4>
Date: Thu, 10 Dec 2026 13:23:02 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2120; i=broonie@kernel.org;
 h=from:subject:message-id; bh=28Xr4q8278v6x9BURcoHn6k5x3INnPpJhrkdTKPNYBg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlVZk8c/grK/Q0bH01KgXuHvDZw/v66YZEQdcNvjbaR
 xuWLPnTUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIk81GJkWPc7U8yLQ5nb/nlU
 zba9Jiap0Tb8PlH1W97dvLX2vrKANiPDNP+Z8w/c45xdeqqvtVJA/YD6x5yjbg+WTFOLzSm7HnC
 XCQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 12:38:59 +0000, Suyuan Wang wrote:
> ASoC: Intel: Disable jack detection on exit in BYT/CHT boards
> 
> These machine drivers enable jack detection with
> snd_soc_component_set_jack() in their dai_link init callback, but never
> clear the jack on teardown. bytcht_es8316, bytcr_rt5640 and
> bytcr_rt5651 only clear it on suspend. The ASoC core did this for them
> until commit 7db53c21b1c3 ("ASoC: core: Remove invalid
> snd_soc_component_set_jack call"). Since then the codec can keep
> reporting jack events to a jack that was freed with the card.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/5] ASoC: Intel: bytcht_cx2072x: Disable jack detection on exit
      https://git.kernel.org/broonie/sound/c/64a6afeec31e
[2/5] ASoC: Intel: bytcht_es8316: Disable jack detection on exit
      https://git.kernel.org/broonie/sound/c/2a0b69241f53
[3/5] ASoC: Intel: bytcr_rt5640: Disable jack detection on exit
      https://git.kernel.org/broonie/sound/c/1420621cf66a
[4/5] ASoC: rt5651: Don't disable the IRQ twice when disabling jack detection
      https://git.kernel.org/broonie/sound/c/f5f05cbbcda0
[5/5] ASoC: Intel: bytcr_rt5651: Disable jack detection on exit
      https://git.kernel.org/broonie/sound/c/0d62b30c4be8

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

