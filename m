Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126710;
	b=aRZEiTDGf9T+DjPNgLcsz7EfeLrMr8h1L7MlNR/Dm0Z6PyWoioc2m21imXcMKQ+Gh3y3
	 YXXF+yNIuenswZipEFHB/Bxm1xqcIzbh+Pbdf1AY3XTn2er9w8OjxdGep0Mrz7xwfzfBq
	 kEC+tW+UypKj4DJzc63KQw335gKq1MKTf93L+mfGoa8ncC1ZAVqSrVrQANvkHx3Fn/Xy4
	 8f+VAVscwLDhppjxY/QyQO/y/Cdbxh8P45XvJtqVvs9SzZoMBURt8jbkNfiO4Qrkxa6pZ
	 2DZ9gwUuDKoEuthJbbbLaiODswEOhnwmjR77MhUqYDY8k7CNYMqR6a3BN9U+HampjnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126710;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YRPQb5LYVRalusMY7fnKGzEdo4YVrWtXH/TsHyGme4Y=;
	b=olS2275MsiDl9H+C7i2MiHCvS09JRIRYqdZn84dehAK+R4m8dnSoaKyR3SwiJWBG8KAY
	 0xU6kzRWSuNJn9g2JMBp3ZxPEZoNYSCxxLIzHvVT9BCZV7OPGoNDQK8/z5r0bCV7pV44x
	 bAbwQQKXLfcMmLRC9+etqHzeE8dK/fPjy7Ab+H0+4wHtZk9pQ6HUTGNGtMTlNtFtgdASI
	 MsDqvPlWWa1Btp/uMdOtmRdKGtcBn8IaK2RUzeHhUG4S2Xx6MPSZrcyugATXaDb3LgX9L
	 3N00DQvgZwvikhbJ1C1r4na+ecxd4U0tQ8cY4QfCB6rjvp1dLeZVVvIuJwq9wfJVMwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKzZoaKv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC5E606A327
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKzZoaKv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D22E1F00893;
	Tue,  1 Dec 2026 12:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126710;
	bh=YRPQb5LYVRalusMY7fnKGzEdo4YVrWtXH/TsHyGme4Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lKzZoaKvXYhkLU6VcnXDXOEO84v9Zo5DjajGb6vo4elofyhd/PGsWBvRnS6PoQZ8N
	 bZxVxxZh4KkciHL84Npk6QLV/u2pxyPLWn2KM9zQv9PaOhj7Oxay3ysZzGCkfn5LAg
	 Ro3CSRBKv9TRtHZdds4cvNPKyTsGjMvQQ/B7iZZLwag2AqkkZO+WZh1VKowM0CeprL
	 0sau2oepcCHd43a0YvCjkbXW/T7i1Bysk81KaD7+nK2gJ5KwfUytpzqj4XtCd4SBlJ
	 a/ODtsigVFJDSclumZQBbXnJjC2QKfJK15z+YjpcziJuRvBAd011t0HAhGaf1h+5Kv
	 Qtq0MysNTzNkw==
From: Mark Brown <broonie@kernel.org>
To: Cezary Rojewski <cezary.rojewski@intel.com>, 
 Liam Girdwood <liam.r.girdwood@linux.intel.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Michael Sit Wei Hong <michael.wei.hong.sit@intel.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261129-s2p-v01-v1-1-a9ca22014892@mbzuai.ac.ae>
References: <20261129-s2p-v01-v1-1-a9ca22014892@mbzuai.ac.ae>
Subject: Re: [PATCH] ASoC: Intel: KMB: Unregister the dmaengine PCM on
 unbind
Message-Id: <179605533760.253439.9528432655706917696.b4-ty@b4>
Date: Mon, 30 Nov 2026 16:15:37 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1134; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ca78q/W0v+V/5o9Q5h5Vh093WUuY8YwE6Jj/tCKHlZY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5tn9yqtL5dYBfxvnrgfLJIQtTGjnr/+3Q6Kju6vtXG
 /v0xnStjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzk3yyG/8kc+uVRW5S0ej96
 FMW6H9D4wbG+ovnW2YyL+/XOPpadOI3hf7mp7FSztuX5gU3L//2YufXi2psyYZvTDQWPtRknmtx
 YwwcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 11:29:05 +0400, Arina Kharlamova wrote:
> ASoC: Intel: KMB: Unregister the dmaengine PCM on unbind

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: Intel: KMB: Unregister the dmaengine PCM on unbind
      https://git.kernel.org/broonie/sound/c/9711cbb13f92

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

