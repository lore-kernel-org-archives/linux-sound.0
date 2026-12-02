Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227904;
	b=DYyJBVHCvgVqZ8GBfW9lg3FfKAgJ9qxMyFBhZVL3WWtHtDs/v954RcI13tsLvVw9aGKV
	 +cxl6Ol8yFdTwf4spSYCmL2CELMVTDvyRsCcR5GvtKrdaf7rgyx79+m9NBf1dvbBF5qlf
	 K1hKQYclcoAsCHnmAFbD/C5h/hbRS0AC7SNFnQWiF2hwIHckEftZHmEyHweFghLlREOkP
	 VqRbbWTb547c2HOd+PAnGjou2f4X6EEL21tsnj4TonqsxYgaXT0UbhkiNeUhcW1sKb7AU
	 atSZo+5ylCQeOQ7HLsutELmypS6p4XPDygvl0KD8C3PEsp5DgNJAQo3JN/Kop+5gZuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227904;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=X72GreRrWgxVsdeJBwG/yEWR+8D8Z9QuJpRsbjOcF8I=;
	b=vZTkyHUCzTl7JQVWvL5K++nJvUXHbOgUWS8RfMnCU7oldusnhxgVxM+VWqErmEufGxUl
	 ycVROQ/L71iUALcuzDNUdrCl2dp+k9P7sQpQco/I8MbfgkJbHZ4DEVeDe5v1q4mzxu8q4
	 uS+hPcLal6LRY7dEHqADnO7HmI1MYNgVMeTfSj+zqxFjRqaYCPlDjAsDZ54GXEKIWcaYM
	 1ToO8jf8cl1lM35VwQ9iFfg4kVTH74kFpm/P9kFFgz5mrPBysccI6X3u+2h3opswsrOtN
	 RXod23+JAWaE9aIw1aaSlFst7i5uJzxIQnFSzpGk92gcKrEqfqH3LHO+brr5V9qyq+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbSeB+bk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34993606A325
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 16:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbSeB+bk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF4F51F00893;
	Wed,  2 Dec 2026 16:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227904;
	bh=X72GreRrWgxVsdeJBwG/yEWR+8D8Z9QuJpRsbjOcF8I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HbSeB+bkOoVBxryZ2MookGW9PZEQuHNQaTBUuBrYeRSwWZOBXqFEUt+xWCYaHLGQL
	 m1a8+TBf9bGf6A3/sNsvlRotHJRUYrC8HJqXzTgLpXxfFf+VGoq8bTpSleGqiSxlIc
	 0dhut8BLBvOhVz1stlbYfR6BuNxm8hw5e8Y+FTOK/+UEgh1IKxESR/OXlLKfk9OmpO
	 fA7K9RljY9Uew1+2EXtwuWu8fz7s2gcvBEGpfAcOH/X/mpyUV1YfF04ycvAJOGUqLX
	 q3ihqF+LhxWHtZNdwpsdBnYyvMrfMPDuZpkJAszCsPRgjZQN6O+gtc0G3w02r4Z+qU
	 3osAsgQNg8/8A==
From: Mark Brown <broonie@kernel.org>
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
 Pei Xiao <xiaopei01@kylinos.cn>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-rockchip@lists.infradead.org, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae>
References: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae>
Subject: Re: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM
 handling in probe
Message-Id: <179621918241.5852.16027822932387618036.b4-ty@b4>
Date: Wed, 02 Dec 2026 13:46:22 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1164; i=broonie@kernel.org;
 h=from:subject:message-id; bh=LdbrNMjowFuFrnL1+yvsRXnhcL6cbyXvt+tMX6azi9Y=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFnK1t8zdIznmwKKPi4rG4cjbRPzoW6Q9dnghbvRFMX
 3xPM9yvo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABO5nMLwP+7Y1uD6J4uf1HL8
 8f7/advVa66/QorMWJQVdPdEhq5/ocLI8PTQ5pBtk6+I+Z+IqtnIVsJlWm+2t11oR3rS/fDvpxe
 fZgQA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 02:56:00 +0400, Arina Kharlamova wrote:
> ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM handling in probe

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM handling in probe
      https://git.kernel.org/broonie/sound/c/c187d0ead70a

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

