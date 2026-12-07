Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734008;
	b=0Bazqc8OEzLN1lUsK23A6j4WiGq8mRdtoKXS1Dw8T2nEYn/ge85/fcigLIXI8Fk1whQh
	 mEuvbbfVZfPOE7Y07FDSYsNS6KNtMzVtwxZ5uk57OrBr2Dnm8bx4A+DfCQYvmiXpaRYlp
	 PaxN6QnR3zAQZ+PILmGbzMnAwd7FaLuNey+yyn1eUwJfUkD9i+YTSBiewCBxM5eA7ZutK
	 qSQjnrNCi74Rrvt0EWrt8zSd/XZmM/AYgZG8ZTSJvf672HCrOVjFJYRIaRAL/v7blhtGF
	 8NZY5rENuermkCv0qtVe48yypFdiem/JzGHxPTcyCi5gc2Q9tFaDkQZ6C4pZ8m7mhWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734008;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yP2Zd1M27SVCcTHwSsNamfuto/zghxkaGNLlHBXcaMM=;
	b=ha9VuFhty4jqSYWG8fr9ZIdolSE5zj+brcpviVt0/Jd1S/hBRh8Bp+du9g3uaj7Jr1OC
	 JJzPBWMln/EamY3IukaqAmxco17xMwIV3DQVpDQYLeL0OM1F/Hg1J+59hU6v1pm3Ksm9P
	 dVlxX/rrggBA0ZcbalX1Di3xuHZoqA6vTC7w+saqwbrQtscLDupJ/ggjFHVygeSbhSFJD
	 eynPrPW+79EEMim0Q6dmuSApq5762xXDWBFaQVsMDX5gKLcmIwZ0YDndlx4CmmXbN1S9z
	 k0NBWNWW+qtJ9BW/55HBwd3+NSegGpy2ZVszj6FXGEbuqNrZbXpKcP/j1G2o+B9OHtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4+hpg2V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7301260A260B;
	Tue,  8 Dec 2026 12:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4+hpg2V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3CF1F0092B;
	Tue,  8 Dec 2026 12:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734008;
	bh=yP2Zd1M27SVCcTHwSsNamfuto/zghxkaGNLlHBXcaMM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=C4+hpg2VX6OTrYdoA67AdyxJCiSL/q2xafPBajDJnDToV/mjPtUYE5qLOrlTdAzP0
	 WDfZega88BW9FIIaYE4JdhqHB2HH9lcKwPmnwzvNKofS6o9YC5w9NQ60PPyaQWA/Q6
	 35zb5VuteXCvXguNO5ovWXTsiOWf8EekmTru4NAIEikX7Ue9gKqDhXbpZzvYCtnGCD
	 iEin5mkLO36jj98lTGMUOH/HVFgUHydKVxIwJwgDPIsoatLxJRrztczgfIg/QAL4M6
	 euXmbxbPyyavtcvZrsShUKa0ZbAKshK+r8TOzvlG/obb7U8ILpQgu1gZ1NiXiQczvf
	 k2mYo2FInO/1Q==
From: Mark Brown <broonie@kernel.org>
To: Haowen Tu <tuhaowen@uniontech.com>
Cc: shenghao-ding@ti.com, kevin-lu@ti.com, baojun.xu@ti.com, sen@ti.com, 
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <487FD383F47F371D+20261202024631.2659493-1-tuhaowen@uniontech.com>
References: <487FD383F47F371D+20261202024631.2659493-1-tuhaowen@uniontech.com>
Subject: Re: [PATCH] ASoC: pcm3168a: Require an exact SCKI ratio in
 provider mode
Message-Id: <179666624663.222727.11944016440923527421.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:57:26 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1135; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Z/UUJJ1R3wPCtszynnnJ96HOvwnw74+8A3udejLjfDc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF/5gIh/9J+3iqN+L5XmPR+hbpInPlMzpCTFt2VgX9D
 PQ8G+/UUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIl48jL8r3aYMzns7O1v1xtd
 P0XHH1mpaCGYMFE7zFXq3s/sF972bAz/7FS8PK4+F9hnffl1zr1gX/9tW+Is6nMuOt7esKHuS34
 3BwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 02 Dec 2026 10:46:31 +0800, Haowen Tu wrote:
> ASoC: pcm3168a: Require an exact SCKI ratio in provider mode

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: pcm3168a: Require an exact SCKI ratio in provider mode
      https://git.kernel.org/broonie/sound/c/0763c6b05e42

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

