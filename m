Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849962;
	b=kNUM5zl2bi1qt00tUtPPMXkVBnJ4+vPQCo3MaooSNjpi2j0INkZt5szXC6y4j5coQk5I
	 ct7aEv5Q1ztNgSo9f+zdkssE5b+3q1vcpuMmARcKwoi2h+ZKRDeqlQ1Id17QTFOrjodmV
	 6qqQp+OhRC0uXkX/3i9RDTJVnpq1bmUZ8sa9JjO4i9afOcf+aZgL1hmOJxITkjETvkEhG
	 8JVAtEeMIt9XODM0XVs9WbJnyXJw0AKTs2s7dEwgsHXPKyMMazuSnt50WVISvas1RzoHm
	 uhybxQstNQ4/hGoHIYBFrB6J8ZXGgW/NpOuwlUIjSS2zRRDJ0nO4JH+sy+9ESjBXBEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849962;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nltcxI2eSSlXX0VoT5qgSWLl8PzX2MZJ+HfZQas3OfI=;
	b=m2C3faeD0N3ivc//HGpg2NQoiZZlStMWed5+YLtNbBf0unV4RuLLPFh+tTHeABU5mL+N
	 v8kezmB9lWCHndXFEAs9CglL3d2cRXj3u1DVfzoOdA5BCcwjTURUjQVXsvhv44Z0a+GLY
	 0ueYVN2+BZXaivM+z2YOt+E/wkiR4O47VFL0UyxTclLzQWre9Kn3J89o/QpfMlhSEkOEe
	 r7ZPm/OTVzrLfmY4nntSOKxWwf/89YGsvUp2nC24qsmat95aUQuICsgswBxa9Tj9r28Ae
	 fmdbrA20Zd1v+aFNFOF3k8bX4mTA374A/tG9b4xqBXyy0Bw6l6HLzMq2v+XGzrUgFVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZo5aIwn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3921606A323
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 20:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZo5aIwn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2B461F0092B;
	Wed,  9 Dec 2026 20:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849961;
	bh=nltcxI2eSSlXX0VoT5qgSWLl8PzX2MZJ+HfZQas3OfI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WZo5aIwnJZW9ilnKH9GPng2P1z9Hhd2HWVa+cobPXveqbqz6hnsbjnR9dRCRExDsb
	 Cxsbvvvat4VQu6FMN2tcHmFXp6sQHNQPRXWiV1vAvC2pEV49YDv1APn/QFri66acsK
	 Jnf4dVkzGSRsfv+yciQ1eIB9Mgc3y6NHt60FZ/IYaIanw8UJ+x+wqbpCstDByiRGXC
	 FHZOUs9pQNvwrMu0/xfWt0lumG0Xg9TmauXsLU+iyshiQCv3wwo2r3vkmAY2onWrFg
	 3eWYV3L+jVOWX6c7y3ZGaj5HoINZRcv4b8DcNxAOyAcosc/IaENU8HX3/gJtdyUFNM
	 nrExWw7eFrUCw==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Devon Openheim <devopenm@proton.me>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209-soc-dapm-overwritten-warn-v1-1-964b9e4b0aca@proton.me>
References: <20261209-soc-dapm-overwritten-warn-v1-1-964b9e4b0aca@proton.me>
Subject: Re: [PATCH] ASoC: dapm: only warn on widget overwrite when falling
 back
Message-Id: <179683712444.65207.436121402403792465.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:25:24 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138; i=broonie@kernel.org;
 h=from:subject:message-id; bh=3vExid2saskHhiu9ne91ew/3l7xHGiwHWd3XP0wx+wE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlD6p3RaWePHVHK7vVrPLLyodNDwTY1nMrvngjc2NR5
 cUV0x4EdpSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAie1oZ/tlrfRFyyJthqNN7
 Luv0tLN65pJbXbf5ypq2GipV9TlN2s/I8PjJ1c3THJpMFdtYRf9rpZ0QnqL/q2X73f52ozlrtRl
 V2QE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 16:14:05 +0100, Devon Openheim wrote:
> ASoC: dapm: only warn on widget overwrite when falling back

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: dapm: only warn on widget overwrite when falling back
      https://git.kernel.org/broonie/sound/c/1f02b35013a0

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

