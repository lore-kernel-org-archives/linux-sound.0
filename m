Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061058;
	b=YaVArPQoIZ3fjFncMj5lA5QKmF7Rnz9+8mMSz3eAmXEnzM7XI3Mu55PSOhZMclPVCCsz
	 Eo9MzEcvljxwUlL56W2b+TQCPy2bSzdtcBlvNiuY/GbJNd8P0RDanxWuUvbtw5QsmYWSX
	 u0PkQd8w71a3DR99j05HgTJ3YE2UY1Okq9aItC9Ggj8++Jd1xpoQRq38YlyDoiF+CznWf
	 jlUi3AOJTGF922duUE7yZ89qSwX5ApiSFmihysmtrHy0YxzU8eqj8KUUoXkzYuIY2eCzI
	 2aAE3GID3IflgHUlE3B2f6VROZQ8flNKCRS3ctT3W27tXMbVBiyCm7nWr5B4Ji207DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061058;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=myZJ1rrr1mjB4ItXqatGwZKE2t+Iy5dFstFnxlXtY+o=;
	b=zcGB7undlnl+aZUsohYJbg6uLzhxMNMbh7vHploVzvZaX4tVRCYojIx7ocS01JxhWgPf
	 lpnX4OAz53hFbXMHQDcLtmdxkTSOcP7G2NBxJEIrLhIR+ivTl6XMNI4iUz7Mn2h95TW/f
	 slpYOmywV90VZGY2KIOPgv0gZDpFlkc1vOX7v33ZQ2W/wq/d1c0i07eifQgErvUrX5L8H
	 OFOgIdE63Ox9xfe1K1wDqYs6vLpP+P2jbLj9KoQDmjBZDipZVcHydf5lUY1eSN5/CSNeA
	 zz/cEBLuFW5cc8i820A1kJdm6ix7LzmJhoqiJiYW73L8QYDDaHvDbYDPyw18RqRA41A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOxtF84h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC57606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 21:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOxtF84h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37ABC1F000D9;
	Wed, 23 Dec 2026 21:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798061058;
	bh=myZJ1rrr1mjB4ItXqatGwZKE2t+Iy5dFstFnxlXtY+o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dOxtF84hhU2DMIuq8dypvq+gTGwaNAt7N2ZCjbR/y70Fj9j6WPMvEuCEN1GSAwKUW
	 v/jxWKfbLhA26Wqs2FED8Y4hJEAe2JrhVLLV3mA9T8bH0ereiPlio4F5izOvBszRZ/
	 WIgWaIBzXKwRw3gCPBGwifjtG9PJTgtHl+sL7sFzO00iyVWT/8YUFFZo7/lrbYGV7U
	 wT9cfaco+sUGj1ym6jsXWu1N/u0Nw8USwzsECaAk+YW7tEUvES1u2gbhLE3wjAs2Gn
	 BWGv1cSdeAj004VNKniZ7ge9lu/qPZcW+0po9uordUm8tstIjQnu/GRnOU61+V2Nxm
	 qw4/eH5IuU9eg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 6876B3C1C21F;
	Wed, 23 Dec 2026 21:24:16 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Rayen Elafrit <rayenelafrit2004@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261220-ux3480ka-link0-v1-1-bdfd0b2bf78c@gmail.com>
References: <20261220-ux3480ka-link0-v1-1-bdfd0b2bf78c@gmail.com>
Subject: Re: [PATCH] ASoC: amd: acp: add ACP70 SoundWire machine entry for
 ASUS UX3480KA
Message-Id: <179805190787.962067.5967719536823711488.b4-ty@b4>
Date: Wed, 23 Dec 2026 18:51:47 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1153; i=broonie@kernel.org;
 h=from:subject:message-id; bh=eaRh7AcFU4k1J83ksNU7PBLzr5+yO2iCMAajqe2rl5I=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1bBiOx9hqXv9raBgwc8+74Ce9S79cum+p8Tivw0z5o
 FF8tpZxRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACaS2MDIMOf67nMb3To2LZ21
 e7L28x3yu+ewqD1Kf/NuyTqlV5+1J9Uw/FM/9N/xi7zE9jMxqw0+yR9Z3Mr+wbZYLGyfmZTfrWX
 n7rEBAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 20 Dec 2026 22:18:44 +0100, Rayen Elafrit wrote:
> ASoC: amd: acp: add ACP70 SoundWire machine entry for ASUS UX3480KA

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: amd: acp: add ACP70 SoundWire machine entry for ASUS UX3480KA
      https://git.kernel.org/broonie/sound/c/914359942afe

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

