Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126681;
	b=boRnItSgmuIw9oPO+V74AYWloaAxVET1YslnxS6vD67hXlE5yJedpnHlm+I6Zn2BNQcS
	 FfIRrKm3FWuenE/PZ2YvhDclbdGMox4Ncd9jBNKeekgXVoewYpfDKR7PPGa3SalmFFvEN
	 TNnsyRuPlhbuhGmuA1JUbpm5NzzrQA/0QfCyfMtjvFM7wa4eaTgrZQWO1Z13cfnFGZRGP
	 Ae/VLRqf+nEBENgTOCaPtEstH8CgRqLFj8cc/3Q78gRKwizTOM1w+Sw+xbx6KwlTxjIzh
	 +8yB3MA3RBUcBAbNvcnPzWQcdFQVskCZA0C0RW46B7mUWsHl/k97Gjya0IPaGvG77zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126681;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=75mC+ga9iPXHovzyKF4v5VhP4ItRSHoka3SWLRDrKeA=;
	b=X/67EqjjFEi/INlmUUT+CWdEO53q3bjE9/pg4jod/jnUVGb8W8xOJGPrucK5jDM9sN6B
	 I8EzftHazIcU6x4g3fzBqZQnBLy+Qja2cE9R9MDnQSpKlPvtCOlYf/ayllIJUWWcwyKf+
	 LmueZyduVJuttCzU4Kqp1Gb1yk4PGhgIa0u46g1WH8NH8D1GkA8H2MncL6t/Rwj0Hvq1B
	 BUEYdqUr2KT1h/dqjFJILgwSUZSsqnRVRWYHsUMHx5gMnjXFFNFvpDO1MlByf6tlxSkl/
	 s2L8b2mefUep/vBQP2hsLF+02Ln0CODNKKsdtyG06Qu8iFUnNcCyewsELRLKr6Q8irg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8B06OwU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA57606A31A;
	Tue,  1 Dec 2026 12:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8B06OwU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16331F000C1;
	Tue,  1 Dec 2026 12:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126681;
	bh=75mC+ga9iPXHovzyKF4v5VhP4ItRSHoka3SWLRDrKeA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=K8B06OwUm0o4/hKovRRmRnqkIGnknG+feBoWPoWlIdIaA5fD7JAtVLoajFOapDlEN
	 eggm8IH2KI4CcJtZieLVgbYl/Ch39YfNmuIrUO5UT4qYzlct+B+JunBUEr0b7Y7dRL
	 QxMByGfEbm1dLPAjd+/dZLWIy4TIP84ng4fpQQDuHxWqeoa71i/dzvWsmr160/JOzc
	 AjnMzToxvdt5fXlNtktTYlJXeIeDKemwAz9fSGI+qYoSDMkq6MjnnYm71547dCS71I
	 +ixuSgGPhRFb6T3Z5QuzvqlRlXzk1DdJ6+REOs5lAOl5qLf3nhcbIQMoHvzjEV7ntS
	 rvSsGiz18kXtg==
From: Mark Brown <broonie@kernel.org>
To: Jizhou Tong <fqwqf@fqwqf.xyz>
Cc: srini@kernel.org, lgirdwood@gmail.com, tiwai@suse.com, perex@perex.cz, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <010601a201ee018c-30715d0f-712e-4181-9dea-d1b82b234831-000000@ap-northeast-1.amazonses.com>
References: <010601a201ee018c-30715d0f-712e-4181-9dea-d1b82b234831-000000@ap-northeast-1.amazonses.com>
Subject: Re: [PATCH] ASoC: codecs: wcd-common: bound interrupt status
 retries
Message-Id: <179606258812.253439.11241640946377498344.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:16:28 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1129; i=broonie@kernel.org;
 h=from:subject:message-id; bh=xQN5CsV/8IHObk0rv5NqsaRwazeETk+6bIt5YEIBxgw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5tl87VqrBXdRs+/7FvGdn62/+l193zbB6a/SNO7c/q
 Pps3GSS3lHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJNPxk+O9x+E7z5F2r7p3d
 6xT1qXUef07NrryLmh1B8swSAYnl8wQY/run3Z2lECR4Ot0/6daG31J1qSFvbEzvZ+/nXsIm179
 BgBkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 22 Nov 2026 06:25:04 +0000, Jizhou Tong wrote:
> ASoC: codecs: wcd-common: bound interrupt status retries

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: wcd-common: bound interrupt status retries
      https://git.kernel.org/broonie/sound/c/eedf01508d86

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

