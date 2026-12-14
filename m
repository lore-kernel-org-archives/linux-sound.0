Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336729;
	b=0zQdbrk/8VCxm7UeVEd46t/Qi6640I5LAWhOwXg9e6I9v+UpIrqJ8fgFjj3AcXj1Ht2e
	 j84Ri98DMYo8OECrfHj4/X4CckZdcB37XIZCQmhI2uNLuqPcJFTVRr9xyhWEBYbqIn4AU
	 iRlkY0JtWrQt8w8moM2V3nvZHA84eUt+1qDWN50ghcJjMnfbU6HGZCuLm1v5JnXDRWLGc
	 s4lnVuCH1ZHJEq8RCZ7VsGf8IwapT7qlv3f8asLLQf48IracPpnKWOA0hgz24o6Ye0i+j
	 8Vl80eMpOTuVGe0DemPO9weFAjv/ugipCAXUid2snEgPkrVmaOJEuT6Lti9yS2o/YLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336729;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6wjAFFOct/f3y6J3g6tDAWCjU+41fyqx7LTotXf83Bo=;
	b=vcvjvxwv/GktjndHYuC+O7Q2sC0+OpMNbbrbfn2wHcul2SnYnwdsLvouWrg6XZ/0Oif+
	 LieW8TKm6N58Gfg+ubdJiWxWMX/BhZidZRL7Dx4MjuLX2EkOsuizEO6Zq6MVauTlkDOf7
	 cf+BKpO7NgTMlljgXrj+bksbS67lp/WJs5ArdjwLWHYc5ztkPM897lOjfz20gciq9btCx
	 2rqrauGBLax+mnkf+KEmC6tTkH+WuWZF3YtxucKTbTlfULPoOYFKVbbKkBZycvrE3Nawk
	 vnV79omq19kgWTuiITKMlCERTAcLMQ/JhjuNnjuKdCnR2vDmKsHkXyzW5bXhxdiaceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fz8IGCG/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B94606A31D;
	Tue, 15 Dec 2026 12:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fz8IGCG/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 483321F01564;
	Tue, 15 Dec 2026 12:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336728;
	bh=6wjAFFOct/f3y6J3g6tDAWCjU+41fyqx7LTotXf83Bo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Fz8IGCG/K1/TIMDXD1VTz3ACU/t/Idqhvff2VXSWlGexzNyYSLwKacJf6f7GY5Mq6
	 H2bxbOi9A0JBGJL0PUsz04Ih6xoCx3v3VxIuAQqwY5lkoiGNvHhI/aemoLtptKiyCn
	 4gp9KnI8PdWAbAmoZldfHbQB3Phs5mGsxxpQZWeJuDwEikOFvL7UB1Bj8b+ooNPE8V
	 nAoMiEbT+rV+VwxkIAS5kpdUHh8d7mlAv4rp4RXBmPN6pGWd//nGCiXSAzp1STCQAn
	 9OPljxPA8z9lqvgIBHeoMPFAgqmbZAop9ofBuXFSclxXSPuzdamTOW/mSGzFBNIWQp
	 e8NCBxv9hCvSg==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, HyeongJun An <sammiee5311@gmail.com>
Cc: ckeepax@opensource.cirrus.com, mstrozek@opensource.cirrus.com, 
 perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261213061300.41505-1-sammiee5311@gmail.com>
References: <20261213061300.41505-1-sammiee5311@gmail.com>
Subject: Re: [PATCH] ASoC: ops-test: Test snd_soc_limit_volume()
Message-Id: <179727171277.34690.14258855526986182274.b4-ty@b4>
Date: Mon, 14 Dec 2026 18:08:32 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1104; i=broonie@kernel.org;
 h=from:subject:message-id; bh=d4j7ZqGfas7Dd+Ajr2zxPFdtGyvt+2ubQM9v/V+cZR4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV9aYKCmTeby7erPtv2XWxEy+k/2+M4dF5qhJspOZ2V
 MnYUutXRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZyIZWRYT5D+RWT7ddeK2f2
 ffq8ld9VwC7njumdCzGa63mPfdudL8DIsHSm+54bMyaKHC9V6H5R/uRc+qEDbu379ixa87lnboK
 UAjcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 13 Dec 2026 15:13:00 +0900, HyeongJun An wrote:
> ASoC: ops-test: Test snd_soc_limit_volume()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: ops-test: Test snd_soc_limit_volume()
      https://git.kernel.org/broonie/sound/c/27702ec9baef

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

