Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667541;
	b=fTldp/XtxCGIASHCa50C1neCIoJ5KuI5y83NMgrO3IcI8yxKE1KIF0QmZKlJxnI9Fmcf
	 27gVl87q1WNCy26J7vZE1luyOgpS8C/n/xXS3NzYnT6ZUit9qslMjVxqSjetChBcm+SeF
	 O9E9HPJ7bKYrz4oHDIY1A/CVod0M1eINmX+OYz8R6166zvQCnehvyC8PscwdCmp5hCFqr
	 7y0UPHu1MK4Nappiyhv24X3KhFNactpCzPUgyn56qztTvvrv3EIMjEVx9L24s/c/H/KVF
	 b8b9kgFcX7vLFhO13src3lSoA7aU5N2hA703No4o+DK+kbJ2ol35L+78rHUAl2BKBew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667541;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xP8gedGsQP1FrtoppJ2vn0LY2maOukjlbz5qZWkb4dQ=;
	b=q1aY1B/A0XazSbKGRssZW3+FLMdsl2UlLSKfySu0cy5KQmcjpHbLyJ8K1Ba8rMBxHlGT
	 /YyQCL2m8YhrBel4hNxSwcGvBLlZM+hfKe8MQPvisOcwvyIlOzw/KbmPn5hwf67Ns3+tb
	 601dab5jNUjbmOidgrZFhb7wcvjQHYUGDHJoJfaRF/ndChopbMC7xax4GPZmLrFaxNqzS
	 bTzslX6UxHpJJ3LSV6xsYVCRUj7Zfv00nT2KX+fxEaO+etXB09BV7nhqmuiBJHaPHBYR0
	 7aV5SlOe5k5ZGU65o0Ts3eQGrLNyPbC/TWorS7XehiuIFCOmJAgJSZ93TLOXWHdI7Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lS3hR98x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4AF606A695;
	Mon,  7 Dec 2026 18:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lS3hR98x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD2A1F0093B;
	Mon,  7 Dec 2026 18:18:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667541;
	bh=xP8gedGsQP1FrtoppJ2vn0LY2maOukjlbz5qZWkb4dQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lS3hR98xytvCM8hMDmIJNisAVL+r2FcmPmH1OPGCz34K9Vpq6iPSd4VpN0ga3fvnA
	 ZzvL3pgfbQlXHggyJhHNqks5lqlM4qF4jVoBosJiaBNPJsMvJfOnDe/xg1mtF8KAp0
	 r4BtQ8tq6v0ecb93sOPNyBZQl8Mbftv7DPhLDiS5388DBnMLBRXxBGzQW5PlM7rvJw
	 Vw7ze46hdfLgnHDGE54DfNAj54lk+AkyjuC/QtLjfoC6bb9A+mXTH/SlB1h4/O6K8G
	 A3zH1TEf9tYe3e43hw57JRthAJelX/tEwjNTuHMJgme/qK0y9OrfVhx0l3Fllphfex
	 wijqf/2OXn1/w==
From: Mark Brown <broonie@kernel.org>
To: Oder Chiou <oder_chiou@realtek.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Yaohan Li <shunsheng1218@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130132808.2078478-1-shunsheng1218@gmail.com>
References: <20261130132808.2078478-1-shunsheng1218@gmail.com>
Subject: Re: [PATCH] ASoC: rt5645: stop timer and delayed works on probe
 error
Message-Id: <179665268307.222727.6335081073759983095.b4-ty@b4>
Date: Mon, 07 Dec 2026 14:11:23 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1129; i=broonie@kernel.org;
 h=from:subject:message-id; bh=UGtclbn/lQnVON80jGY1iWRW/rufhgWlHh4G9Dz/Nao=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFfkzi2tNS35D+f4VXJVNw/VKpK1aPmyoPXXeeknlc8
 fvzVQcsOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjARriCG/4UJW36Elpxd3Hpd
 qFhVR5f3jPjq2YVPfI1l7D3cXh+PcmFkOL7zcO1R4Z6HN45eCX4bpt3C1HuFfcr0+lLely9Vymu
 UeAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 21:28:08 +0800, Yaohan Li wrote:
> ASoC: rt5645: stop timer and delayed works on probe error

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rt5645: stop timer and delayed works on probe error
      https://git.kernel.org/broonie/sound/c/6bb48248051b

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

