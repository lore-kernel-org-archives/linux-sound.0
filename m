Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667554;
	b=N7+8MInEmeKxYU7cp8Q1wuP/nnOLKy4+2q2H3LkCaJy8Z5K9b93r2GI9+KfYx1keLf0O
	 +6/FsEb7hOLvtdrgAAaHRcNOSfG8mzyhImiP2VePihjqNCzOQqktrLPZ0uMWdeuXAkZX5
	 1Ze6dYAecseU2j7RnXlBuuWuE6IQc2Ped/a61RPluTQGuLcvLbPSORTJ3gqspGmW5dZMX
	 kxtxn6bmx2/XqAJ+rLMkX0Ba2Ug2mJSVUgkiFjb0ZFPnT0+oXMJQgbt3xzy10IvyMRb0D
	 oYlyjLNuRrV1Nf7EHEqqjta3bjjl/ftZS2+6Mi3GUS9t1hiHXfJ4AKTHSdKlPwLtF2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667554;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Uv6Wc7zMW1+1x6WbVuedx16TMOtN2bwDt7+6Bt/Tl4A=;
	b=DfL5wu5kLzIlRendHS23hy12bM2uCoBwVPb+Dv7gnYW9nNNNsdJ0WClljTtm9o+8rvZM
	 bxP4MNYPh4FfB5lpoAI0cHMTKPNZsnNCYeMCDnLz9Tao4yNPg6JPQbf2FDYAIUmo4XlJ5
	 BY6nWwWksEqKzGxDtu/7zjf5rs+qmYYTcMvBOLpIQzp4vEccoGqMDlgY0yAuVp6o0P5P/
	 bleOcbusNoHY85LsZzV6l9XLdosH65713FnkIPxw6u5aaoLTvwQrSj9DmABlQhI/C15n7
	 +80Gy+CT6GEIlwNnoidoMZv0xa5yt23UDdjmkc+UMuHrD1qXeNbsXuPdn8EVetEvXCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RS9OFpQL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D664606A689;
	Mon,  7 Dec 2026 18:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RS9OFpQL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1A601F00936;
	Mon,  7 Dec 2026 18:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667554;
	bh=Uv6Wc7zMW1+1x6WbVuedx16TMOtN2bwDt7+6Bt/Tl4A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=RS9OFpQLDy2UbuHnqOra+1BvlvpAK4fGau1GlwsGSdLFztBo2q76fSH5omArXkhOp
	 LyemViR7cHwAG+7jtSAnILBkqMWYRbhKVg3vcA3BqlvaQ2+uJ7GfrfAWDS6qhz6GZU
	 n93SQNmWkbyPu6un0AEtOTCVoUz4Smv+8N9X+ygTgp8m1NrLyX1z+4QPunAoB3ezWg
	 BtqYHIIT9sXBVGk93GJoLxg3OBjBzAKyDrNTD6k1Lj8lDEt1Zd8FXuqiy8GtB7fhyO
	 Vmhm0bOMA2QvbA4pSTT99VLqgxbB9ir0m7kcovzT0HG7i4D2VdCfv+8aEN/Lr/Lsda
	 t56E9DOAT3Few==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: perex@perex.cz, tiwai@suse.com, ckeepax@opensource.cirrus.com, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261206014234.3413193-1-202300460064@mail.sdu.edu.cn>
References: <20261206014234.3413193-1-202300460064@mail.sdu.edu.cn>
Subject: Re: [PATCH] ASoC: wm_adsp: Fix potential host buffer region leak
Message-Id: <179665553721.222727.2317565218815832647.b4-ty@b4>
Date: Mon, 07 Dec 2026 14:58:57 +0000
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
 h=from:subject:message-id; bh=H8lD2WEiJekTZHj83IgHOX8PIkJeyJ/RNp8DAG2WlEg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFfsx/uc20lFWrJuL2ojc95qUPFm/2zP3tVHDuhnPX0
 2j1Q9OcOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR282MDC+17b50MMs2rhUW
 WCXImFXaMCnf5voRRY4jR5zjglOe1zEyHJpwNihII2p2ysfLrluPeXHNVL/j0jF7lXNS44u0+vp
 oBgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 06 Dec 2026 09:42:34 +0800, Tian Xuechen wrote:
> ASoC: wm_adsp: Fix potential host buffer region leak

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: wm_adsp: Fix potential host buffer region leak
      https://git.kernel.org/broonie/sound/c/f99d4523c9d7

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

