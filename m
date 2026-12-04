Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648093;
	b=ROhxONMjsYn+I99IZ+RZN/3V8UuOMQ0hJDXTjv5bxE87e+JXPE0JPsnNbHQWy6BwWjGz
	 q5li1Mhyv57YeR3YyrAbqgJeiFwuap7FMzhNsa/qJnY/nU/OnSI77P6yL9z4KzQfa28fd
	 Hb+F8H5SueleXbf5sx1HoBYfyWP/3SaeytdDtjk5SaYaLdq1ixuhwrxfwVUnZyfyHozuD
	 +vasQu0b+/FqEds9E7t+zAKFLJEeH9lh6nw8VEFvsoqavSuvg6gQurWI/dp3mJNUUipgE
	 HKLo1iuC/XFJ8rFJmGIfFQ+6CHyxOibmpSfCPd85Mt82l6+BUu/3e9AnCBga7UwbpoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648093;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RnoQVY70JNLxR+vh7hyEXO340fyXY8EsQJ1mmfTkSvk=;
	b=SmTajZXku3j3xZPJWDSw6kYZSFMMn6KKXQ9lD13/nqwPki/ieMopKTsJfqSfcEtW8dfq
	 WycGo+Q7B6I5saDvenxJSnEJ8dus/8lqR5hlrQVUjpZvO/9ttgFef6B8x4QZHHw+Q+/xK
	 YUw3Rf1VcpmBSVjRJ+Y0ZkMZou/KNAS7D8HnExG3O/M4p2CtMEGZYnKsWRXgiTP7sEHmJ
	 HIUL2n6BMb51UZzCe4LKGW2SQpCrF202aPEGMMKC53FXvlyR4q9UgW2vzQbmSzG9WFfHF
	 QnBqPtKIoEgAtSH4DSGqrb1sfQ4h5Xxh/fDdM9EpNsufoLdHIrDkP94R+daKS4UdeGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3wVXPIv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6145E606A321;
	Mon,  7 Dec 2026 12:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3wVXPIv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E24A01F00A10;
	Mon,  7 Dec 2026 12:54:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648093;
	bh=RnoQVY70JNLxR+vh7hyEXO340fyXY8EsQJ1mmfTkSvk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=f3wVXPIvI5Lo/HG66ZuP7ovkn7yjgJc42wMHkIaK3IsffvKQgp0PUsFRB0AWLs8WL
	 pGv+8yCVTxvE+4w1LCNMCuXFsg+qBXhyk8WcAVCEHE5TKNPFQ5kG0MlFL9Rl6/KtJG
	 7vh1KqV026mgjd5IJaFIIgeqpAnpFPF0wkJNoSiKp2nGzQBXuS1fletiq1lpmZKag8
	 9DX0IhoRtswzhnZm9UIUV6/vos35PWJyf8NpzGJfdgLeDgj9QMNlHRlE9vCxU9etOS
	 Ize1Z81JS0EOcSy/9UltOhZyfhlIMtDktvntZEem2ppTQ7aqzJHGphDnaDtncUgeuJ
	 Tjjhc8uNS09RQ==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Lin Tzu Yang <rongh7426@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130034800.824934-1-rongh7426@gmail.com>
References: <20261130034800.824934-1-rongh7426@gmail.com>
Subject: Re: [PATCH v2 0/2] ASoC: hdmi-codec: ELD fixes for unplug and
 hotplug races
Message-Id: <179640906200.164407.1518392703654641529.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:31:02 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1572; i=broonie@kernel.org;
 h=from:subject:message-id; bh=AjJqX1bFfoA63S8eOXi8REm/qU9yHVg2T9glgh//jbY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1syaXConbyXxNkntpPq6np0PeO4/FDvb/1LlxzPuF
 /IMyZ7NHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIoDLD/+IneZUThB8FT0lb
 5936tC3zVkbZ3s/TNl6zPaS3/FOH8lRGhks+S4SE95zbtXzdhktSkppfPZh3fGFzOHDjuaETT/o
 Ka14A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 11:47:58 +0800, Lin Tzu Yang wrote:
> ASoC: hdmi-codec: ELD fixes for unplug and hotplug races
> 
> Two fixes for how hdmi-codec handles the ELD across hotplug.
> 
> Patch 1 is v2 of "ASoC: hdmi-codec: Clear the parsed ELD on unplug".
> Patch 2 was sent separately as "ASoC: hdmi-codec: Hold the lock while
> the ELD is updated or read" and depends on patch 1, so they are now
> sent together.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: hdmi-codec: Clear the parsed ELD on unplug
      https://git.kernel.org/broonie/sound/c/6c397da8ecfe
[2/2] ASoC: hdmi-codec: Hold the lock while the ELD is updated or read
      https://git.kernel.org/broonie/sound/c/4fdb26508399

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

