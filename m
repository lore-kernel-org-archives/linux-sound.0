Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126698;
	b=jwh+N4A7eghrOpceKtoC+LqHAq9V949hFafj6ok9xvJcjHzpILTmf3I7S2RENgFaYW+g
	 s/ySf+B9QpcblN29B6UdZJiUtupRdIw5iUYPSimfCxkSrfzESAmLTHadkckgPb8GG2Flg
	 caEUUkmrabF+NRAh2Pwo4/b8io+XK827FWj/yRD7k8FxQTLQEI4RuZo8ZjtaZCgn5pUXU
	 50k2gWy0riLiE2UTbo7j2tlKpawM28F6Rjy2IwpFxE9FLDAnBGrIRT7GtoCXGoW4H8JmH
	 rTQRq1SKAmYibIUwKinYbXkFYEU/y8Nvl1UmFp7X1+XPTBG7BHrDmQlKRGDEva5W2Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126698;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=btY4iYmjl3bRF8O9jai6Rv2Cj1t3tpi74Ou+Bs+LjQ4=;
	b=EBLj9y8nDIZ2cwhl4VuRrKf0JB9ongcn6flZROd9ea3KjPJxLGwhMpoRibpS7o1jIjEW
	 HzeegQaSyfHWAl6IZ2mnbHs+Agw3s8E+SmfQkis7l9UWUCKH0cKt9EgBwYlElXRcDxg9f
	 sbdXTgS7aWEGnnXjifha0KOVocOaatzoZcq8gam84wPaESzjoU81ndWFhqEAPlUFNx49Q
	 TWeA1r8GH2IXzx0vQpxHx83SBut+3ULvzZSeE5RTnTQn7mDP09rrnl9O91EwMncB4n75D
	 64vWQKcmkUiIT4rSEN2/Qya8bZzFj/NptvqYS/kJ0yDLcCrOJvdjGLdxJ2pIutsoQ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clDowLpD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3298606A325;
	Tue,  1 Dec 2026 12:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clDowLpD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00CFA1F00927;
	Tue,  1 Dec 2026 12:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126697;
	bh=btY4iYmjl3bRF8O9jai6Rv2Cj1t3tpi74Ou+Bs+LjQ4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=clDowLpD+k1BFFnM1W8s9FXnX/JfWNNyHLCteFQk/fZuQ9D6FzMf1Ur1bbefDYYEr
	 I5VdPxFccl6FD+D58B4yy1lUcgC5WTD8rxSz/W56GlqM4ZMr+qae9rm/lo/Tyysum/
	 sq8bBX6+6BZD5biSWR9snKl6w89Kym8CijU7wZv7vTGf3CvSaZnO3L4UIdCigip7CX
	 JPUxGfMnyCQ86LeRZKRgq+I4dYZNjZ07au2xmheN84DPPHE4/gnbWy14OIki2VcK2j
	 87HInQ9u9htP58yZW+qGx2vasxQgzOU655eRvv4IgYsHRSYrxPqA+ArFllBaFh7KdX
	 imtliZiBYJHag==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Demeter Barna <me@fromdisposition.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261127-sm8350-sndcard-v1-1-50cbf3db3cb0@fromdisposition.org>
References: <20261127-sm8350-sndcard-v1-1-50cbf3db3cb0@fromdisposition.org>
Subject: Re: [PATCH] ASoC: qcom: sm8250: Add SM8350 sound card
Message-Id: <179605940404.253439.5406907415425657369.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:23:24 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1101; i=broonie@kernel.org;
 h=from:subject:message-id; bh=i0XNcNa2KYGmEK3BIa3x2XnjFBS1zrnPAh13d3L9Psw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5tj+r8Bbofbw1ZNtx/9Sf1nObDppMfbg2Z/HrjZnMo
 ml/5p9b1VHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJbA9l+M26UeBUQ0/P58/2
 y9QYyuoctpkwqTDYeD6Rv1Ae3jr1hCQjw7tV/2NVzOKNi2ZImjJP+T573sz6cJ//Wsdi/bYd3mb
 /jQMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 27 Nov 2026 00:49:41 +0000, Demeter Barna wrote:
> ASoC: qcom: sm8250: Add SM8350 sound card

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: qcom: sm8250: Add SM8350 sound card
      https://git.kernel.org/broonie/sound/c/376530c27556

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

