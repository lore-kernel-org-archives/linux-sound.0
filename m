Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591763;
	b=0vLpUeSWThbbuVaBz0SAn1XEA6N0BBJ/NonNGG0sR7zSLG0FtXzbg//Aj6AcaNWNk0Dr
	 hHd3B7yD99r1Y2zyESVYVQgu/Jt9A6yHyoMpPywPIbla8Sp0qrq8hWAlYbouq+teq57bz
	 shI+wCT93pr/g2g4z9xoaWmxePtp97l9aeSrBX/xweQoL/SMVfD+l7xxN6Lr8lpd1mkS8
	 KwGE17zUPKoZwyOhgBybtK3uity574Gzq2I0pNtecMhRNVU3eYhRrCGeLDIzu9mEa9KUY
	 fI5dYXWgmI4o7ajBbRrr3LdTXOLl7LkHY7GlmCNfDM0AQecIn90mwmvBZpLox4cZiaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591763;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=BMK5YcoNRif0CqBBKI9Eu2ROHpa/LzDpPCC5aB4BYV4=;
	b=EdUa99EqZWuyj6siSyhETp5CqpO7qRdmf+C6tFa1a4ehFpRS9vQXczIVWjrMwTAhDUNj
	 VJBObmY0kl8bASXSFaMqsnwKx6vdbvgivRLoqoN0iYe2RRtMbvFNaPmD/TDTvL81mgaX5
	 wYt0K8Tj2JS0rnV7BLrUvMbPwA/YIzhQqaxwJg+VZomXNCVzXCn/VOPlVDUP5wxUD1BtV
	 ayReE9J2Ms5mTbHhQr1fRwHfmDmoBvFP3881rUVuMxdsNOKsScIV6pSb5uT7mSUEcHy4d
	 eCAeZsd9snvO7CL8jGe0BcFTEv/8Y+VtoKrRC20X5EuRlwdMvsCWHXsshyEYaXqZNRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqOb2oJN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E569606A32D;
	Fri, 18 Dec 2026 11:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqOb2oJN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95AE71F000DA;
	Fri, 18 Dec 2026 11:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591762;
	bh=BMK5YcoNRif0CqBBKI9Eu2ROHpa/LzDpPCC5aB4BYV4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XqOb2oJNW92URosLY0BOwh7t553mWVZ4JAYfLQtr/m48rzfPNbPBLDY/OrQLAz6BR
	 +S2a+mrgimtk/LQPKIsBv1Ljz2H+QaTdyPOaFE+uAb4NowtlZqGRssThQJz7hHhK5b
	 xYbJqpz0/UqR/hDGUIH6fCwCT+ya8BANKdL0sJEpTpjHCJv5+Kx6IBoMTKZDW93eyZ
	 v/tB3umPCxhasLTS3fO+RmV+TS/hz27vl6yQINNVyUKARjrNu8Jmso5rXE/Y53owaK
	 9yzRS/uzUFS8etakUXNU4CM5855qrFyDUXlwEzPL3doPr1Sqx4SmhvX4nxDTmGXagk
	 zYboTa29aD4EQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id BB24738FFC82;
	Fri, 18 Dec 2026 11:02:35 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Ian Rogers <irogers@google.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Romain Perier <romain.perier@collabora.com>, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215224051.2181247-1-irogers@google.com>
References: <20261215224051.2181247-1-irogers@google.com>
Subject: Re: [PATCH] ASoC: rockchip: rk3288-hdmi-analog: Set .owner =
 THIS_MODULE in snd_soc_card
Message-Id: <179752753962.285774.12736892903736184188.b4-ty@b4>
Date: Thu, 17 Dec 2026 17:12:19 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1168; i=broonie@kernel.org;
 h=from:subject:message-id; bh=onu6ZIFJtk+CGPxj4Qsn68YYb3zOBNh/pQUxAH+e2kk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJVhU4f5Hu9/P7Do5NTl7Gxyv1r+yepft7D/GVa9sS52
 THFX9v7O0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRvIcM/7MvmN7P2L0v4+u0
 eQsvx0nbnvviJqD5NqDyvmuVdOPO+GcM/71ezqn/F5ey9vGkpXfvRCaKFjZu/2fbdf652XkH4TO
 f5rMCAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 15 Dec 2026 14:40:51 -0800, Ian Rogers wrote:
> ASoC: rockchip: rk3288-hdmi-analog: Set .owner = THIS_MODULE in snd_soc_card

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rockchip: rk3288-hdmi-analog: Set .owner = THIS_MODULE in snd_soc_card
      https://git.kernel.org/broonie/sound/c/2350cf6a1ebe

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

