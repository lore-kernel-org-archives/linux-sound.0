Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989699;
	b=2I3uyplq/q1d9GqKS80BdabFl+St1Ruuh5ik8s6iVDgZk7yf9PC3kXsVJHfUU/0xEeU6
	 Bh4xJrLa0S7OyfisvNiAA1bJnMPk656sgX+vFbrqc5IcufgFeFHyPKhC+qtJsl3lREtXr
	 GbAbf//2FWmf+dZh5svuAK2wZYjS0xiCK+Mt9TtktZPdp8M1gGsYy1RaEkG8hS+B3bnun
	 2rDE7VTRL6r8bWS+9TNK1va6oAv7latdgUXxeXepQ9/K4DIUsyEncyJNL/qGUd0iVE3tO
	 lJ2fiGT9bWBV/Vs9gX+kuMymLeOn13dcU8f/jDPWp8x+Rdy7YZhcXRErleydtl6lfYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989699;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=wSflZYptNF86I3IPAJTq78Ek7TJ87mS6VkHZapLJ6ps=;
	b=afN5ia7zSYpCGwBqNS3+a9Iw+/gL3yI5WCfgQWM5M+1gLdrpKJSBYErt2xr5Jgxd9hrP
	 Pv/6WHMvmegXZl/5B/64BlfgUV9T+tYMMjWZ+ApZHmOEHotxQgCTVus5OvVM/caia47Ev
	 d5TI6zODVrw6yRR3g8z9aL+Y7cFYmQETo4EFyfEH4pK3lkC07eUsAyumU84FaB3tkgj0X
	 8NV6ynRLIjvBIZIVPagdq+NOUAdGOkCyZOjoOLrR/UWZLiqjdH5oJcOAZ0lp2bWNFtaiS
	 e0jfCvwpg2e2O7pOKTNOT42EQ2z7GxwebCAw67+3yVaCsSemFGBhZC3DmAZCCtEWDIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSoG6fFJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE29606A338
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 01:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSoG6fFJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DD531F000D9;
	Wed, 23 Dec 2026 01:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797989698;
	bh=wSflZYptNF86I3IPAJTq78Ek7TJ87mS6VkHZapLJ6ps=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KSoG6fFJ2bNn5XiSEZH34oQAh+T3R17BBRxuKY///0/fM3xgzaQGJGbj9BSME7lxD
	 HrDM0Jp2ip+v0nBWH0qwm9ZJMeEKsUcKFyQ3T3ucEThxqMx7KflEiQh9CfUrQCkcd5
	 0+U6zhEl1oib66jv4lgFoJ0S8g4erzX3DXlFNXqjaIzsURJVPMe4+CA2z7sdIkxFKR
	 I0dAK2yUXTlfWOGBoxC1PWUVj6RIwyMwqDyv2aIwBcFdY/YKTcCl+oFnh4Wpe7RqQj
	 6wBBlW4Peq0DtsfxbYFbRv24zCZeciwyl0B9Jyu2QgpnlBk/iYFdbiggwYzIam8KXa
	 wwSu7sPr5oFFA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id AEE2B3AE175D;
	Wed, 23 Dec 2026 01:34:56 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Devon Openheim <devopenm@proton.me>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com
In-Reply-To: <20261218-b4-cs35l35-static-rates-v1-1-ea7192ad91aa@proton.me>
References: <20261218-b4-cs35l35-static-rates-v1-1-ea7192ad91aa@proton.me>
Subject: Re: [PATCH] ASoC: cs35l35: Replace static rate constraint with
 SNDRV_PCM_RATE_* mask
Message-Id: <179795001434.962067.13098333539195412882.b4-ty@b4>
Date: Tue, 22 Dec 2026 14:33:34 +0000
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
 h=from:subject:message-id; bh=rTCX1+giOWBTyD3j5Cfr4As+MYmW0xw6OnGrg0hFbaE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK1VR22GBbbfJ36OSRvz9KAoNA5q/t82SZHVylMe5Nlf
 nGH0/4JHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhISQgjwwqH/6tKmZ1OSUa0
 t8z9OItxidGW/fNZJY5XHbufuJttwkJGhiP6Tdk9wvdfa262KK96yBvNZ/382caX5aKlfPPO18Z
 sYwAA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 18 Dec 2026 08:02:01 +0100, Devon Openheim wrote:
> ASoC: cs35l35: Replace static rate constraint with SNDRV_PCM_RATE_* mask

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: cs35l35: Replace static rate constraint with SNDRV_PCM_RATE_* mask
      https://git.kernel.org/broonie/sound/c/4cf81cb4bdef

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

