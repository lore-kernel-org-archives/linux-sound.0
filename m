Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417288;
	b=jEPJ2cxQV7l70/8pgeA2oniYKTzCRaw/092xq7jNSMGsmgZ2dGcQcwdu+m95Ainb+oOn
	 rewdQOxU1iUUVY+20g72kGz2QiiCfWhZRJvsOC9UYvYDLKYqP8vr5nMw7O7Bk8L2YUYj0
	 yUeNawOXOt6JPKzKHMQ4jrbdYML5mzZDFhrkTTjQqZpXsf6kWNfDxwQp6Ayw2+TmXikVR
	 Br+5Nonk1RwSRi8vsNlKfOqYYDnc9NRUhVAWQFIeGlHpgy3iUPNfByEIr+gzdIo4tKC77
	 ytilBfERgZMucRoD93qRwhz34vWxSFGIgUHkSZd28X41USoz2ng/CKt+dhUu42LbBTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417288;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fZa5HMkag4l4sV9cVkZL+mzpXQ2gTJLcnU0VgAxB0JQ=;
	b=muwVElN8+B3pbsW570mTySIcTIj+ozNbs6DKA0IDHyPms0bgJ+0VdXlxGBWDLtmHRiXI
	 JPfO/qGyMfReIvfbRYXu5Fu/peQLDzoMisJ2Oo1iZIya7lPsH8YeyXaJccNK/aAMmn710
	 6Nq7K+VKisK8tPiVMdMrX4irfxqzqfXRCpPnUt3TUq062ti868BivbiOhuWi3xAZ8ak1x
	 Q1rlqWk/lOproqFZK56mXYXi+JgPbs+fjS9/3V85QLxWIwN3MPSNX2jAVu3BNI6fesEY4
	 mkNVxN61oUfczZEO8oBnfpyms63aWMQBg4nWr92h+U2UWf56cE9RS6EtYijgrxDLSwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIlQ48eZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECE8606A322
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 10:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIlQ48eZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB901F01566;
	Wed, 16 Dec 2026 10:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417287;
	bh=fZa5HMkag4l4sV9cVkZL+mzpXQ2gTJLcnU0VgAxB0JQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YIlQ48eZvMPX0HR07VerwDRaCZKXP7e4chm9ozJVdeoYLdV1TeXu0RSlmX+A9+JvY
	 bK/ZJ6tTLw4xNOFDr6YezjEiljMkqfpXjJg1pmY0sRbSf0n5tlzcPwOWXVbwpcWnIb
	 i6bUVCQkn5j8kMJFGX+wyGmA8SnZ/4P0evEUsmbP3Q8kcoYddsCJRAM1rvfm4RoSzP
	 BbvRjcwUIb1qOzg9P2VZQAGGQT6OPpi9iWgA/vY3mx3HK4uk63+020UB12PKrcN/7H
	 7ZlTQk3jk9jZ6QQ7NZdUr42b+256/hagu5furQj5naeyUAEuuOirb8XnXeYQ2ABZ8W
	 popaUY1xZbCtg==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Shengjiu Wang <shengjiu.wang@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Chancel Liu <chancel.liu@gmail.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261208111121.58855-1-phucduc.bui@gmail.com>
References: <20261208111121.58855-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 0/2] ASoC: fsl_mqs: Improve resource management and
 error handling
Message-Id: <179735516188.5619.14160799489425190759.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:19:21 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1493; i=broonie@kernel.org;
 h=from:subject:message-id; bh=kWg65iK9ffHYJfAu9OOppdDbpYIl+UxHaxrHhS6CvtY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMl3mmW3+OfmHzoys9d/5PNd6XPRJX9B3rkru4fQvZ
 0NPPHMN6ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEHvMxMqycKMfwMrtKOWU7
 I18w/86vZTtv/1T6NEHoBytboXCb73JGhsW2tixP3k94Jb3nPoP77gnBbefqrrqd2jZVUaGll+/
 OQl4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 08 Dec 2026 18:11:19 +0700, phucduc.bui@gmail.com wrote:
> ASoC: fsl_mqs: Improve resource management and error handling
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> Use dev_err_probe() for initialization errors and
> devm_pm_runtime_enable() to simplify error handling and
> runtime PM cleanup in the MQS driver.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: fsl_mqs: Use dev_err_probe() for initialization errors
      https://git.kernel.org/broonie/sound/c/c772ae418602
[2/2] ASoC: fsl_mqs: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/9311c874e368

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

