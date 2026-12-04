Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648110;
	b=0Ur8xloBekHbgAj/zk0Jw0bcISWFF3YExmkMf+hsjInRtc4/n/s1ZEmE0BwW3QtYkfQo
	 bwLRSCU4Eyr/+6uRiO9rPsubmruWD8gpF/sX9fR3FV2O+7uA+Nx2ZN8hZvbJq2epxe7O6
	 z6IGAZB2+Z58pIvEaZzTvDc7uzuWSUFUfn0VQ1chOQ6OFC4KyqiTrwfPskfbNuDQd6/TJ
	 nVAbhALvjAnOaVlnQDiL5n24egz+4Mme1ujDIqu+LnGMdgR72gyFv096whykpdRwSp4Wk
	 VzSNxJD7ltWntIBl+ZxwAeCRXvqudAK7SSBkr9sYIdD4dc3/64NvIhOoGvSRcyk1lXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648110;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IyB12E80hgQLIskagFc7HL2JWCExdpM0OC1fNSdLsZU=;
	b=ZbLF40gCWDYkBUYSffT2dOg79zotWjZ+EX1/HwRxoyu2R+bE95FzxxdB/Laoakeosmui
	 RXoUaXHniA4tdRUFXRQkKSsx/Kf1YA/AWzFw38aHwtE4MaRnyIxwm+1a2Zwh8VHICJCsN
	 fF6e9hGlSsqCiuj9ff12itNdP97dFI+16oAgvZBJ0PC4jHtc/NCI+M6RCTcLjh+cvTOoC
	 489phG6ErfLmnpYyNTZqMW1Uxtggi3Z87Pm6PqwP0CGFE+gn4DGX6YsXeLr7ty6lWRyVx
	 MnFltqknovijDu8HlcAZ1mCQzguv38aipj0+diJY7EM6MjY/3YuTajd5cZVQfI15/lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alFsodCW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3CD606A32F;
	Mon,  7 Dec 2026 12:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alFsodCW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B41391F00A14;
	Mon,  7 Dec 2026 12:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648110;
	bh=IyB12E80hgQLIskagFc7HL2JWCExdpM0OC1fNSdLsZU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=alFsodCW+TPhJaAxqHPQsbpieafTHddDiKJtI0KXp1ZnFpp/ItpkuAg41fk5lKBr3
	 81lw6hRbhDRlXcBsL7UBZfpIm3lEAzfUMN3DJ7NSpHfU2fhXVHr4wwyusCvxm2OP6t
	 IdSZQD3B7SJnTnNwI0Cb/XN5TY7q99FWIFtSvOWHij+7Ar/v+yP4oW4ZuOVEtd3qSv
	 sZgvFQx39Xjj4WHY+9NFez+sxonqoK/IMTE5Ua+VgcDmXiJrNXAGJH/EdElqXoG++k
	 y+fygYk74AImoFBXQfBZBzb90oqHh8mMl947yzt3ohpCFzTpBc8Idom2DgonJNp7Cq
	 HV8W/HEUxXR+g==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Harry Bit <idleassetsd@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 devicetree@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261128034219.746038-1-idleassetsd@gmail.com>
References: <20261128034219.746038-1-idleassetsd@gmail.com>
Subject: Re: [PATCH] ASoC: dt-bindings: everest,es8316: add everest,es8336
 compatible
Message-Id: <179641031715.164407.16969474082848276880.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:51:57 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1143; i=broonie@kernel.org;
 h=from:subject:message-id; bh=N8SkZcHezSP95O7us4ldZVI2M0B93GIe5q09w51Os+w=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1qwWtutatf7yWr5LHSfKd1Sq/PhwUFKh2WtVOd8D+
 3cba7ff7ihlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEvFYzMlwRLIk16ees3qQ/
 Q8DQ3fwlJ0+1r+MjgXpvbQn/RV8ZehkZXoQVPha3lY6ODtzdY62+hauR5/9Krjq/9Q9fGbrN3uP
 ACAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 28 Nov 2026 11:42:19 +0800, Harry Bit wrote:
> ASoC: dt-bindings: everest,es8316: add everest,es8336 compatible

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: dt-bindings: everest,es8316: add everest,es8336 compatible
      https://git.kernel.org/broonie/sound/c/d045c0046dae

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

