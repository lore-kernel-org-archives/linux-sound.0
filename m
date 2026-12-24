Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322983;
	b=IYI8qlVIcj3taxQi1ZJvSsK+kEZeSAkFEebUBMUzb3Y11HbdgPbK0NuDhuWcIEP/noaP
	 u7UrLCfVmfl9TaEim2RQUaEumtgqr1uGpT0rpobYX29jszISIIlrGhIbX+jIf5wOtXFq2
	 Dk9IPaHQj44ne66ClDkVGW8Z2GsTRchmQ3NOUpFhwFQk2V7m6YJAe0tlBHTtt3ke0/Kwn
	 AUjf2Z3zwCoO1oWAtiazbJZWOVJwqDmzjuliojbDlkDiZfuYMQyIlMczfg9ox9Dnu26Rc
	 eDHb8uJnAZARdWJtUCQ2vNefpTdrB1B6YAYEssQamSRD0z3sePtmgwGBe1gLgp3A8Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322983;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OIed/Yw9rVNxJW8gjqKLjx11YUR4LGaVfGc1AdTxGo4=;
	b=G2qjDioaWJpxof+gShL65nua1WSlwHJrgU+WIm2NEakgKNjufUhaZZOI1vY2osHpt+TM
	 5FAFXLivD3bY4fL56Q8P9OlVDkp5I6qcSINt57lme6sm5ue6vzkXGpTLu/+7Bf+H/koBw
	 mkmR3NrrOyqOzZkfT9KvAdDEsyH7N+Zd6JMiZGjpCcCRRwYuYrBNH7uXgT/K1GLDlfGUT
	 4TuXBXLdA8rGqyJFQ/tV/AdK5IFkCOwG8cxD47WL4vTWCliEgI2RKZvuDHwFwghJRG3aO
	 N0uobwKXEQwey0efT1ea61hrnijSlAH6BzZ/GKIEZhIhtwVq6didQtiUrTy6L801CSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yqnx26V8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9518E606A32A;
	Sat, 26 Dec 2026 22:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yqnx26V8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1170D1F000D9;
	Sat, 26 Dec 2026 22:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798322983;
	bh=OIed/Yw9rVNxJW8gjqKLjx11YUR4LGaVfGc1AdTxGo4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Yqnx26V8M97WZhMzh4oqKmw7p+IMRNyeEc9w1eSbSbi/jgbWKc5BqqRdGW5m7gtfd
	 r+3SkoXR/dLapWvZcwyPFiEdiLWj9mJV1+jHTHCk4zHZQYFOtKODOJsXO0TVatGLwS
	 6+zs8NaCxIk8I/K9T8Q9Zscnhikbo2koh3hvK3zpaCapbp5iSSKtTirEo2jqpyM5qC
	 Z0BE/gZQaBn9pvPlhCmQ8orYDa3m1QsaLIPWfZLkdd6g1Oy2tOA0CjqGmsAejt82TP
	 +gOqk9lFWAdpCdVS6T4y+ryU4zZhq7+F2CCjgX6JFwfrqetzhApasYzFDHcxQJxu00
	 P4Jkc2JTA1nRw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 282663EE0800;
	Sat, 26 Dec 2026 22:09:41 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Yan Junzhe <yan_kernel@163.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, 
 Jizhou Tong <fqwqf@fqwqf.xyz>, linux-kernel@vger.kernel.org
In-Reply-To: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
References: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
Subject: Re: [PATCH] ASoC: codecs: wcd-common: skip the IRQ status read
 without a regmap
Message-Id: <179812626539.962067.7455501718550164356.b4-ty@b4>
Date: Thu, 24 Dec 2026 15:31:05 +0000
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
 h=from:subject:message-id; bh=QL0ewMRgEW4kdN1rjwWzHss3sXCn1jO2TJk8rp0+Ac0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLINrFWZHlhMNVLcZev9pfPP4+Xekw2TdVP6UyVLLbYuj
 P8QOrezo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABP5fp3hr7iI3sILfKa73TYn
 PXwb9+jk0cbrRUrrNp66qi+1We4GxxmGv4Ju/6Q3nvtQu+vBDCXJkm6dxjfPZuxIXXuj/9SPe5J
 ey5kB
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 12 Dec 2026 12:44:59 +0800, Yan Junzhe wrote:
> ASoC: codecs: wcd-common: skip the IRQ status read without a regmap

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: wcd-common: skip the IRQ status read without a regmap
      https://git.kernel.org/broonie/sound/c/f5feef456695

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

