Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849957;
	b=5WO/VJDdlkj5+Y53pYZl3Zf7LaNTVdLb2MdNSj6IMP76ZclOcqJtYViqOmeZH5f6Gy3c
	 R1hr/JTqwljMIA88226kOQz5b4TNiRel0Y6TRU5+ZUtJCzJHTiRzGNcM7iIZNTcoRdUju
	 9f858Y7zklUnpSJb5bqebmxvzHy/hATZj0u2i2f0MOqleSgbsEwP3ruPB/byHxutILQqU
	 UyDtgHhac3ioB6J1w+i0HKNFMceW/Qe4pIKvDt0q3uWBDSWw1YV9nCadQNx6oxnIS2ljv
	 j9Hp4sFdll7RS6KaiSePxfuz6/uqc7LS4HgUgvqWOBJIXEbB3s1OiN2RG2MMGn0gXlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849957;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/WKN2kVp5FEqh78e1omjzWZEmbMJ0SpvKxrd+836kf8=;
	b=T29iIc6Fkogm5DDJIV2uJ5KkK4bIZKcK7V6q9HP1HQFgPG2sUo9JJjn4ZN45bluBw1cK
	 ZptcLX/Hm0izvjw8p80SpY/cYsmcXq2tr5naCE2TMUPXNUPLYtQI7ZCTu2cvnkX9InANk
	 5ceRqIeZaFquHUah4wZdN7qKYKWR/pOip6ScVIj6pMVYD3036ADlN6xWCMNiE4rgxEubK
	 nwex2yFeOhYL0bL95MW0kou9NZe0zWEwAXEU4JfFRIeMTj8keL1rSdVe0TbqqzL5iFvy5
	 qQC9eIVV2pOkDpMX9gvDuq58VetQdy1DIENo8jbwSFEtpKJUjpjKEBp96rTsoeaTGAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwzNnsC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC83606A331
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 20:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwzNnsC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C7891F00A04;
	Wed,  9 Dec 2026 20:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849957;
	bh=/WKN2kVp5FEqh78e1omjzWZEmbMJ0SpvKxrd+836kf8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lwzNnsC1DBtra4yG0tNKstl3bfGSupOnDsy40kJyNlplB1Y4tczugDkPWlp9lxkQJ
	 tIWRu2/GJiE3ZNNIwKKwXz0YMP5u7c+jEUKuoYkzacVSQcBx0B5y7mWKc4gY8wEqFa
	 Q0dScIYr3U64FfZoMzL62YVIY3kxpwZFSMc3JcAeyaLwl95KLOpxQe+TzhUdZlXDJr
	 rPmKkODW0gBIWQPmYUEuOwMvT94YGCoL0yaiZ4GjQvwUVrm3YTOlhy7NXaaXF9IuS9
	 7BnvJ4iinCuAXHOPADy7XKcvwa26Y6L+bD8e05pnZrfWg+4KkaG1bqVvHBp6ShC4E2
	 ORRHwRU260skw==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Cosmin-Gabriel Samoila <cosmin.samoila@nxp.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261209071854.2456609-1-shengjiu.wang@oss.nxp.com>
References: <20261209071854.2456609-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: retain and release the firmware image
Message-Id: <179683840503.65207.9354295864817620425.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:46:45 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1139; i=broonie@kernel.org;
 h=from:subject:message-id; bh=xGkBw20qB1LBDyfqS07kaXXa8I2kR/mN7UWsA1Vq2c0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlDyq+ur8hZGLYoYC3u7ZwMj39mqu9qm/Vto2W/WePh
 y6zEmZU7ChlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEjFYy/I+bXXdE+rv0th/P
 Vv/LexihcPJ5grxeqvj+Faf4jZ7ETFBlZJi7LS5rptDJa/2Bb3R9rzTweqZdnSbu3H/0+2sF4TR
 5bm4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 15:18:53 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_easrc: retain and release the firmware image

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_easrc: retain and release the firmware image
      https://git.kernel.org/broonie/sound/c/47a98dada1b7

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

