Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942386;
	b=eMqSWCH0rRGJn3fk1uZO6mu3hueZ14lbnJ6A9WI3Z4TW+P50EOW2wURxz8tjOVQTt4sX
	 8UWwU52akBUk44ANb+rUW20vgQ31YB0U620O8FZaz2pblLaxuoICWsMzVgBFvFNMvMNdI
	 3151OekneL8WzssTBCogqactV5YtmRui0R3zbxBL0eLPUnT7zkQ+Pyfo2kvRghqFdjCcB
	 khuv6GhlBqtVQ6O7n/YmtyWd4B7LKeVINgAbJxIjUjbl0/Rg5KtHNwjBfZc8Hei5qhrJc
	 MsedVAF2ifE9yYpLopLDC/stQWALjOA6mBRYyVhUCMk2DvC5AOKcnC0Amz05qUwoJJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942386;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=tUwgUIJQJmP4Lqk7XOX2NoVXr/KFpwSeOtobLXnwvVw=;
	b=UvvrhnJEtPPHSO3sdq6VCsmp5pP3AkxHvakf8NcWpA93u3e9f093RXtKeXJYGCjqGss1
	 DL+u9Kbzp3lCv7zCWiGuT14jKrM+xhVH1ayNw7LnoRhoTJu/iniRx8Ij9iQ+uDkSBUQ79
	 zHfwPB9IulUlHTsZYOAhNho0MJm0ouOwUGtNjqO3NMFPvFrf4bKogZ+5xYENdwTQrmRcg
	 ggEYkLalbT+VA4b/FCX9El3JLvjw+KlVBBkh24S5r3DBVG3h66HO5UHl6HbHwXHJZkFNR
	 i92qC0xCNU0DvFLVfrsVT2h1nhMaZ/CWM65ZTJWahdihmxRdxgbweazvfJUdR7gjVJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xvlym7dr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF75606A31D;
	Thu, 10 Dec 2026 22:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xvlym7dr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A411E1F00A04;
	Thu, 10 Dec 2026 22:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942385;
	bh=tUwgUIJQJmP4Lqk7XOX2NoVXr/KFpwSeOtobLXnwvVw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Xvlym7drgxc2CR+gMFPeq9fZ4Psz8P1H6bnhWal00oWXyN+5+UPktTy3BW2p8O/HA
	 hZZxOpoIWku3uK5LYaGGyoR2p8V6Ev5Q5rv2XRg8AZu104Ltc/iOioRoADn6NWtDKa
	 jcb2ZODRCz7DABESNUnZ830UG7bJF1tODSwuSw0HUrYrs6heTPhUdzVdVLM98oYaSW
	 by9WsCfqnLopLo0+pV1pKjxu/3pWuRGlBWWjxRbSRvRyM3OW3+yScF3lhf0B8xfqwc
	 7n9k+L7vZLAQ29sxljKGuWlG1JzyVaPVdIpWmu98RQSeYJSwaZEU6EGRT+l/QOh1SI
	 7xOjxCVHPPHQw==
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, Niranjan H Y <niranjan.hy@ti.com>
Cc: linux-kernel@vger.kernel.org, ckeepax@opensource.cirrus.com, 
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 cezary.rojewski@intel.com, peter.ujfalusi@linux.intel.com, 
 yung-chuan.liao@linux.intel.com, kai.vehmanen@linux.intel.com, 
 pierre-louis.bossart@linux.dev, baojun.xu@ti.com, shenghao-ding@ti.com, 
 sandeepk@ti.com, v-hampiholi@ti.com
In-Reply-To: <20261210073311.3628-1-niranjan.hy@ti.com>
References: <20261210073311.3628-1-niranjan.hy@ti.com>
Subject: Re: [PATCH v1] ASoC: sdw_utils: limit tac5xx2 speaker volume to 0
 dBFS
Message-Id: <179692951392.176092.15671188594628110955.b4-ty@b4>
Date: Thu, 10 Dec 2026 19:05:13 +0000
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

On Thu, 10 Dec 2026 13:03:11 +0530, Niranjan H Y wrote:
> ASoC: sdw_utils: limit tac5xx2 speaker volume to 0 dBFS

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: sdw_utils: limit tac5xx2 speaker volume to 0 dBFS
      https://git.kernel.org/broonie/sound/c/f8c76399a515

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

