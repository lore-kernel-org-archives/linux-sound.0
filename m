Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641851;
	b=5mPArcKIakgYyXb0ecfNaVxe/l0skV64O6+XJ3ng18Zb/LBNPGgjvhxUeVwUkIbVWMTA
	 wJd/ALsN6O1UYtBB1f8/pTQsHfpvMQH3SK6ZsYtgtQ7StEUlfeL8Ho4W96k7qqkC/voH5
	 WDdQy3fl/fg80i2hD5CvBwoqL8sB392z6sAVxJccRb2x9Dyys/7kDPLgrDyKjqz58RyhX
	 W7V269hYklkqhRxdaM8IZNh3P85UnMEo+YHUroRsE4w3adFheXB+XLI5AqcG8hU77+GUd
	 eb28pKcf07J8WWi9Xh/aEp4blyZusaXr3nY934yuzW2XzlxVGrfFTEp/47Ld7dSFmVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641851;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6v8X9Rrv2eD60V3bDnlHvpDG+07I9jqbpl3p1ttr89U=;
	b=qbolTBJC243byGhRCOvL8u303B4QT6fCwxOjA/2opdDNEi7oOnpmbPxKGmLWdvfPEC9O
	 DONH5szoNhg+EqDelBCO1/3GPEJ7PmmmlgPEHRDR31Y5WlslUvrO6fxFYTcCNTkZlD2p7
	 dDIIUooi36y8sbM2qvGIjuWr6Q82q8OPtR4NxGsnwhHy5YRziZktTf71wIt2F5tsN7JU5
	 Ga9NtuFIL79QrugNnatjVc6DQMfduVpvrqdghxJUyJhhgSlmPd7aj/neOYBrQLvu7O6yU
	 KBMK61fAJfTYoWMEtsUmw48cQEHKyP1kPDGW1sh7OzPy+aDpAyUrkLXPcx1wmSWHR6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hoi85M1s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C24D606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hoi85M1s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02D0A1F00A07;
	Mon,  7 Dec 2026 11:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641850;
	bh=6v8X9Rrv2eD60V3bDnlHvpDG+07I9jqbpl3p1ttr89U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Hoi85M1sWhQKcM4YhnwuDQn9iWuXdyQOhc81aVRUaHNzfsOQoSt0pliBUyjMa/HZ0
	 iLqFQSzaVO4LEQ3lOtiv8aMfouuDcBQrW9gByR/mCnoPYoHHgumMlcUODAhVyvXkAp
	 GDq/eMy3hJO/CFm7/oKml/3cZgu0Kjy5kopNfkd2SRl126nHrmbAP+b/hnj25gJv8A
	 D39DN8xyBjOsIbDa84DgI6JQNrkw8kbHzGkexiaMPot1fuURE91QqcsZ4wZvIQtskG
	 hG0+WxIidSYLjUcpayR9roaK76tW5KgQN2SOStfFTNo1OzMgsnvliVAPCu6UCAm2Rh
	 4WiHZOUInhRYw==
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, Zhang Yi <zhangyi@everest-semi.com>
Cc: tiwai@suse.com
In-Reply-To: <20261204082056.4430-1-zhangyi@everest-semi.com>
References: <20261204082056.4430-1-zhangyi@everest-semi.com>
Subject: Re: [PATCH] ASoC: codecs: ES8389: Modify the startup configuration
Message-Id: <179639794617.164407.13292014298175149995.b4-ty@b4>
Date: Fri, 04 Dec 2026 15:25:46 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1122; i=broonie@kernel.org;
 h=from:subject:message-id; bh=yYqxndXjl3K8OwhLc4odouOInZMrHXrmVGgI2y2q8lc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFpljsy6+y4zr0SVYlcI7m5geq6w93/BTO5N6YeqnS6
 2PGErbGjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEykSp6RoaUkNubYlzur/n+b
 sm9ixQHJ1dZ2TQf+LDrxe72GfaTZgw5Ghq325Tc39C95oHqk7IXF5vQ9/zcJ+S6/fvFg+aZfjxI
 X2jIDAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 04 Dec 2026 16:20:56 +0800, Zhang Yi wrote:
> ASoC: codecs: ES8389: Modify the startup configuration

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: ES8389: Modify the startup configuration
      https://git.kernel.org/broonie/sound/c/e41691f44469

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

