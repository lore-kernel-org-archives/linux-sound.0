Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367995;
	b=HxYTQiY6hb1BhUoV8rYv6a75YDwU8AeNozTzyjxHYXSsqQi2IH6g8s6XSgiKLi6CA7Xb
	 fFD8FhPimfpnDE1t+ksiIYRSIXuMU6B3YfBz8ZTs5B9MR0+DPSJaYXPs6D7guYMMOYzwf
	 iB5rGtKXfWwRQx+7VCZaLK5yrraAfHh1Mvg96cxRqQgZsg8OGJWLkrJXJ1RHH5nMxAT0A
	 80T9HZxGnAhxiBUZcv/ylauOnXkRVBreMMQXXQE11b734wYQ++mOSNrrhDenEC/i89KWA
	 Yuox9MJvz3CrhEAw9PRMDq63KOClcJdmy000lt5zTBKvzq/NRw89rQh6i448wFi+tNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367995;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5hF45aUtYI3ryKGErWOixRR0f8OTsfvCJNYtBBQOU4w=;
	b=3uxzOaKkJ1FWCZMKVKxB7YUxoZRv1LJz8r+M2Oy7tr34AkuXHL01aLKCFY5zI7Dxk2Cp
	 kpfR/mghAPqPSu6vBVP7ZRhCtu4OiGBsZp14oIMk1GEfh5b51TyvsupetqX+8P5/kKZRY
	 tkMqoy8xh6fXY1WjXT7RykUSnkSBESiGaIrQ1P0/qsNW6l01gidD5CxeOHHbD20UTxYTJ
	 5h1quhjVzfxagaKTHS8ld7CIi9TWG8GFfM9LEqxfVoRNEClpRV7cTI5uzx++pyPrvyKMK
	 s8HzxXEYZanFR0y3BY+jEy9CJfpyC9UkNuy38XGDlbbEBJFzlWTNXyXrUgoSyVUBaOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLOtXzRj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CCE606A33C;
	Tue, 15 Dec 2026 20:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLOtXzRj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5671F01565;
	Tue, 15 Dec 2026 20:53:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367995;
	bh=5hF45aUtYI3ryKGErWOixRR0f8OTsfvCJNYtBBQOU4w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TLOtXzRjQ/UC+QIatIv9Vu4Crwz8cnyhAkDOCgqArYuCMuWH3NO60O6/cBpR5yW38
	 R9yzdRUFLPkJwLlhBCSNIbPL0FutjL46CJ+HQqxGvzAjHFxy16neEHoaXttXgPManW
	 p0LzUzdbjsSkm6JYN4timsVWNYFeUHTLqFqihDVWrIJ1RP4/Nos12ozZndYXhpIizC
	 pjecHFr3dIFIlP/kboDRYk1xXNOgtoFSGqCHG7z28IEG10DVjkWe2YSdtW3MayGQsB
	 D07fn/pNFQAK1/Oe3L8c+Q4y6RAbb8G1RA5BLp2BHuTIpWvbO2YhI6WADhxhiNmkn2
	 CZP/sZdDXQeJw==
From: Mark Brown <broonie@kernel.org>
To: srini@kernel.org, Yong Zhang <zy349931@163.com>
Cc: lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261213214402.18351-1-zy349931@163.com>
References: <20261213214402.18351-1-zy349931@163.com>
Subject: Re: [PATCH] ASoC: qcom: q6apm/q6prm: publish driver data with
 release semantics
Message-Id: <179733581015.5619.11951419965177694771.b4-ty@b4>
Date: Tue, 15 Dec 2026 11:56:50 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1150; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Pj/Sc/PcdqCGQlOSt/vLYws7FrjmShbvc3UctZUF8ec=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVV2z/8S5r3Vb7iVGz2/WK2Dv5Es8s+H7qGbvn1KT7x
 w1ufjN06ChlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEOCUY/kdnnjx5xt161sbg
 PP/Eeq6DjQtqA5Xmr/x09+FZPvf7Nv0Mf7hqmF6WTJq72Oe6ePphyZ3zzq/X0QxgdlzVNuF529m
 5HBwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 14 Dec 2026 05:44:02 +0800, Yong Zhang wrote:
> ASoC: qcom: q6apm/q6prm: publish driver data with release semantics

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: qcom: q6apm/q6prm: publish driver data with release semantics
      https://git.kernel.org/broonie/sound/c/822f34b6506f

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

