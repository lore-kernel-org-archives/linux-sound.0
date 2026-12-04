Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648154;
	b=x3P+RZnA8QcQs+aUnR6E2xp7jT4zjTpxdSRqpfDWzBYY3IiEJTJFzNPGQnWNnoFVAWHX
	 YBEdhN5l98Uye2Tl6tvka9J+V+maAFNc+oFCQ3yD6b4epqVI0eBOo0bMS0m0gVK2bSxuw
	 hG4BqNi25P5AVhsWYYhf1CVEWWBgsGRogMeINuqdQZnJbuaWw6uA8qOElccLEZBYDrvKE
	 rb7rPyJYdDRCVdIvwpqOi5nk/zCbgTxga9prw03z9ZkKcslN6O7A+p7alXMkOfoa1RwDq
	 1ScNQcX4HgR0KEKdUqZTktGCu38IZxpJ06doDl0uUGSEPIJLGx+Lo7utxC8RzuadeQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648154;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pFaG5mee4svf/Oo0XvjeP0BkcICgcn5kqHYBeeIJgcc=;
	b=ETTFUO4J0StG5Hjq7ZDB/IpGRIf7n3Adqgx7UGO2v79cU/sNYkFxRy6TvRhJGZ1uaObp
	 sqWRwDxjPR47PN7yrPsckm+/9mtNCL2SlIvqLpau7b44Ss/lBOiDcFcjTfAbkmjxKRmeo
	 DIpeQk+Y5jf+WEM2G5dDm16zkjX4YpjLRrM/iI/jd8ZITQbUrBo8hFNFO3GBi5VDvqxkD
	 eDXMP8wfrwqM8lueZt52/G59PXEEv9MV02Fc/VG7xg6pq1MHJjY2WszWVpcReqRib0XUT
	 0A97XAC81zgoPkPyLDB5D0mNKBJ9nIKD1Z6gvG+E7izIrXXq5hTENWpfdsiX2vyNZEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBB8knNt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E97E606A322;
	Mon,  7 Dec 2026 12:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBB8knNt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00DF11F00A12;
	Mon,  7 Dec 2026 12:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648154;
	bh=pFaG5mee4svf/Oo0XvjeP0BkcICgcn5kqHYBeeIJgcc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YBB8knNtEO5KK5qzsXpk7RBF1KZVLqcc4CYXF/GULHMhBnvNIZ1B4MRoElCf6+IIg
	 xxTT4j3C78fs7x71RSUGmCt2CKoN5YDYw+zu/n124SjYNLtyAGZ+RYh+ENSoezokT2
	 1I8cg7KRCE6TmhW79nNFsorkVXNxnaqpU+q4spulZKkj7JLjDbwUTRk67nqOu5B4Y3
	 GtiHM4xzWD3HrqJy1p2gR9/xZs0/eUW/ZwDzdV5ktKn5E4QGIFVfNYo1whiaX9w+g4
	 f5hCSu9+jnjS6UUb7jkkrV2u9B4qIyn3dmhvqHakuni/RS7MfI0O+RYQbeJfJTRLD0
	 eirEiB7N/XsEA==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Riccardo Mereu <r.mereu@arduino.cc>, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org
In-Reply-To: <20261201131548.161908-1-r.mereu.kernel@arduino.cc>
References: <20261201131548.161908-1-r.mereu.kernel@arduino.cc>
Subject: Re: [PATCH] ASoC: qcom: q6afe: do not report the unvote response
 as unknown
Message-Id: <179640573420.164407.217385024315043079.b4-ty@b4>
Date: Fri, 04 Dec 2026 17:35:34 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1146; i=broonie@kernel.org;
 h=from:subject:message-id; bh=lKsGmKnzFfu54JwfZaH5Cjko7QP62+S9GXISvZm31TQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1lw3e/3zsmj58S0bn9Yc/ZbRp6XKXhFaPducUU7G/
 1PrMpFPHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIfCDDP7NjNunf17H8aXvV
 fqviSPuqR4YKx5+f806/qpFg+rPr7S+Gv0IzAzYaOE5Xz/RlXaMY7BnAdr7O59dEjclt/P68Cs9
 +8QMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 14:15:47 +0100, Riccardo Mereu wrote:
> ASoC: qcom: q6afe: do not report the unvote response as unknown

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: qcom: q6afe: do not report the unvote response as unknown
      https://git.kernel.org/broonie/sound/c/978f8f9b05d9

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

