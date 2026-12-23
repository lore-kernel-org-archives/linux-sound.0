Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072058;
	b=c/y7VbNLTnrZwJuGXRdRhgENhhlP6MWSWoseycIoUqN/pPHNK2VFYHX9+sl5XWn2zZ7Z
	 zwNEedqi1iqXfI4vQaxRugq22TK/7j2g55gy2D1D9/8N7dj8hF/09wPtahbfHVzE6BghG
	 McWcPR5lI+ky8oGy8/+TVi2VtmBXGRwxbWi4QC5Atz3Zr1YCojB3Lq5aZ++Nsbn+nZNqY
	 P+m97VVSeaVBuVUgl/fWn5KEtk8Vt/UU0qwg9oXSIbZpeyUQcX2GLbKrZ83BbRFGTOI8H
	 x7/oKRHn5LLCLqP+pmY/TvWBE34JFgwfkOpHXB0298q1cr21KntfvizRx5nYS58GECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072058;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=lPi3qblIIyIzz6ST8tzbatBX/uu6qqs9nCKxjfe4rdw=;
	b=nUbgScc3CAgiskCHmQZqpZs1X1efIWBbAci9YtylvbO6sCEGD2OFWgd8E1Ln1IzJN/YK
	 N26JW3IZiaD3eiferOmxFmnzj1qd3DpAbncJKpnQhTynx2MIPZkMe+Rzir5LBCbbeIcp8
	 J4BBk7TW7nWYu/E5dv65zBoQMVL+gpISXsUJ2UYZeLHsfooULytcIC0nCo5suUK5+lP3g
	 tinYD+B3NdwhaPKcgflwluKIuZ96FdPcHNs84579G1MtkotlaYOKw4Y3Wg5mzCoHH/KqZ
	 2D5NFbKJezxPwV4Kle+3j4yVI0tLdHYmMmdkat6/7PmjVYILw2L6KVzc1TabfkJdpPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=htraQ9iR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551C8606A31F;
	Thu, 24 Dec 2026 00:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=htraQ9iR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C96F51F000D9;
	Thu, 24 Dec 2026 00:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798072058;
	bh=lPi3qblIIyIzz6ST8tzbatBX/uu6qqs9nCKxjfe4rdw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=htraQ9iRzfnktc0HTo/SH3DOCPQCNOOe9cjidcpyFSmhAgAb2udJSfqqdrZk490ku
	 A6TYdD7oyAAMhM4eRVe/KlNLpGDCdZLrhFbY4a7Vl8uNHe1cJtbcYXnITpwILdXcN4
	 eIiYaAKnC5Lq7KsliYmhnkYBpAl4YrCclUxRreXqSjRN6iUwUvHgKWmj6nhw2ZCscz
	 8Az112BR+42v2AzDwbUrcla3bVo0OJM95sSaL7g/cjWRjAB447OMdmpRhihEWEEKtx
	 oxrhuxY+4Ke6SoEozFsi3bof4pWwB7yeSZ0j3NkZTq8vhspHlE6S/xjZYTy97tXYD9
	 BOAjxRRzgKjzQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id D80583C1C970;
	Thu, 24 Dec 2026 00:27:35 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Mehmet Fide <mehmet.fide@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 mehmet.fide@screeningeagle.com
In-Reply-To: <20261210132317.3605139-1-mehmet.fide@gmail.com>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
Subject: Re: [PATCH 0/3] ASoC: nau8810: PLL fixes on top of the MCLK series
Message-Id: <179805627275.962067.4389286799122502840.b4-ty@b4>
Date: Wed, 23 Dec 2026 20:04:32 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1814; i=broonie@kernel.org;
 h=from:subject:message-id; bh=A/hnNWlcnOAfYj4tf3gH5H2QgVeEQ0m/goGbgB3HoWE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ10r6buYX3t12cfmi+sw9/1yKl44dvnN93XC5tpn1Z8
 16u5+8UO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRKQ8Y/tefMcm+f6if+bKc
 est5pU3bFLomCgYs1+TcxFDzvvc4929Ghp0zspztdcvXFqV9FAzo3Vq7OfHLgS8hmi33+wTtdm3
 awg4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 10 Dec 2026 14:23:14 +0100, Mehmet Fide wrote:
> ASoC: nau8810: PLL fixes on top of the MCLK series
> 
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> I did not send v2 of the MCLK series in time, so v1 is now in for-7.5
> [1]. These patches bring the v2 changes on top of it. The PLL is now
> turned on when it is programmed and off when the system clock goes to
> zero, as in nau8822. This fixes the MCLK-to-PLL switch that Sashiko
> found in 7/7 [2]. The binding example gets the usual property order.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/3] ASoC: nau8810: Turn the PLL on when it is programmed
      https://git.kernel.org/broonie/sound/c/af084d8372fe
[2/3] ASoC: nau8810: Turn the PLL off when freq_out is zero
      https://git.kernel.org/broonie/sound/c/fcf8a69f53a8
[3/3] ASoC: dt-bindings: nau8810: List compatible and reg first in the example
      https://git.kernel.org/broonie/sound/c/2b41b6ca21d5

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

