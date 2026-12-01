Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146164;
	b=jE6mLLg+dqx88RbUFytH4iOJ9WqMudhHCDKcAjPVdHHMSYdwXgBySZ9+EJAvphGMsOgt
	 jkuDt+MiJ/NuTnC0f9HelVTpvYJVN0tnQLvfeiMOPT3RQuCYHg6MXkkVmPlYwRrXdAAyt
	 rWxf13kcE+Ke4Lp0eCdtmLO65y5Nj8UKHM/tIVQQk7k9aJS6BDZAO74B+dKSWYH4sdZvf
	 HG9KiuzKHkm0K5hcK5xJ1OCBlJaPcosOgXV4WYiwzkmOtbrCU4GIvbaneNrpv8H7MwgGC
	 P+muAahqMnOktegSsQrRT2TEojPo9HShblkhFZVTi8gabUdsjUbjdG1LPltcD77476g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146164;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ikyFtKl+vrPnsjpbdtruJaZjgAnP72q5/0CiZRlSpqA=;
	b=0GIsBtXt81+/7aG5ywejglxoK9Nep8JtqxwdE4bRbRym1x4hfsyoEwzkJB5muoKPlkx/
	 +P5lXlzMyS4DEIqzRzE4of889V3x0ESbx0kS6tbX5jbCMWyWudHFqm9bucw8SyYoCo0Q9
	 jwxKfwWGuRShvkHSedhAYxY2lVdHmgEnhJWDAxkPttgStVK+U1DnGQMJtPi0K9AqF9pon
	 Qr2pzv8fjjM84K4CKmmBAQ6Bn0YUUVtiwFZrSPsU66o7i2WsThGKj3pgWVFTy6i1MCW8D
	 l3Nav5z22kYMO9NVT9yIsdzkBza2Oii3fjLkp0HM0/OwBimIbapfKjnoD4rijcfMNdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih8n0imM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DA0606A31A;
	Tue,  1 Dec 2026 17:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih8n0imM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02E7D1F000C1;
	Tue,  1 Dec 2026 17:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796146163;
	bh=ikyFtKl+vrPnsjpbdtruJaZjgAnP72q5/0CiZRlSpqA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ih8n0imMCN3bW+KeLJlYgL9bfZCrFKY3E3qeqwTdeQKkee5eYofEx+G1MqT4d1iM5
	 xUyZ3yrv/N9Hr1iVVjgi3UYakD2+0zDDYAhm69/wtwWv5i/g4J6zGOYwt+7Nexqnj9
	 Zbu1/A0GtQrHjHAA6hH/WC2eiPHi8cz87WinVSZa35af3OTwUw1ElhG7iuwaqb3wA1
	 fnxPc8GEWybxjOCzm/LUxVKioq7qOqKu87Bfx/WXXmv3Ozooyv55E5MF3qh22wd3vg
	 IYMJRzTSVIZLSVAZdF8Wr5ojNcNZgMbcXwyzVoRxrgaHezVRl/NYS6XxAFwjAYKVXj
	 X2B5J0v24GivQ==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Manuel Ebner <manuelebnerli@mailbox.org>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130184125.1824415-1-manuelebnerli@mailbox.org>
References: <20261130184125.1824415-1-manuelebnerli@mailbox.org>
Subject: Re: [PATCH] ASoC: fsl_aud2htx: Fix kernel-doc
Message-Id: <179613907585.59486.16374742681988639491.b4-ty@b4>
Date: Tue, 01 Dec 2026 15:31:15 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1084; i=broonie@kernel.org;
 h=from:subject:message-id; bh=V339YS8Deq6gv+0Nh85P8tc84DGN/GnCc5++35gDT5A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5mT+4nitOi1Q50b9H+lLLgtC/s+Y8j1z92E5y67JNx
 7L01l+a2FHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJhNQxMuxReqL5+3dEUdam
 uV/SglTN5853e8k1W8paUzL/GdvCBeEM/9Nzbv/6Pm9nokVy+LxnC8NLMqJkXm6o/eGyfarCYqO
 tFgwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 19:41:24 +0100, Manuel Ebner wrote:
> ASoC: fsl_aud2htx: Fix kernel-doc

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_aud2htx: Fix kernel-doc
      https://git.kernel.org/broonie/sound/c/1c25e5d16a8a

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

