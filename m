Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065948;
	b=hWokdLZe2rI2UV1JJmqbbqTQ34nePPPz+RSG3XWmipAHz/303HLZDVrI6qyiR/C2y5wq
	 Xq/j0AuBg4v+h26HiTjE7rIb2VmmGXPMIBLuwWePuHNzPAxIts2uCzwyMGQw5Jws8mkUH
	 0yHP2gz9xx/0VKucacsHWYA4kqh/oLlrhQzXQvfsSsrUXDLDDOtHktTz3t363NBzLQi5i
	 ktLZDgIf4dGVQdr0CQ4Sua3RudphWg70K7q+vhC1+cqG5C9VqsXFgwvb38FZIGzAe95zk
	 OGK8/uqRKVyXrbJZ/TNeXkTY7sDlAD92Sga75EFi4ctCKw4jS3DXVW1Q2KXYKj2G8qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065948;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=atkjsh0QgMzM7gH4hyAk3fyrTXse7rdEuGKTawfJF0M=;
	b=ThNzp/1ezk+ymbFLmodE4qls33eMTaFP9rCI6JBjckut+VZnHDG9M95vYf3byL2Xx1uk
	 diOXNDTyNoNpd4gOa0h4HTNuqriITL6Bpp1/21fbL9IAtZTW/3voTdIBhLTJmNNnK+9sp
	 bnLgypEv0ciZoG3rKhlwEYt5jMII13Uu4TzFsxCqfd7MpiC+IHYbPrLzBlbVCq6Pk5pU/
	 7MsfYeNN75H/Iu3OZtn1yDCWUm65UpbJjmF8nXcBcEaT53y8UY2ZAKcQc9rwr3g9To5kO
	 GCLmFdOCkNI2Tcpm9Xtm3EWGd3FR2poTaW/VhXNb/Chxlw+JkMQpwpyNPMvpYVitkCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WHKMlv/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94663606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 22:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHKMlv/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD441F000D9;
	Wed, 23 Dec 2026 22:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798065948;
	bh=atkjsh0QgMzM7gH4hyAk3fyrTXse7rdEuGKTawfJF0M=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WHKMlv/56daJBuNpgrjb5XXq2lofIHwu2gZZFOnp53vM3DJM2BQ1ngrVsxJhDGofB
	 e9DgllMIMqH1qgiVV3qdpdkT40D9LQBBh2IfnMVBykTauqPXZ8BrgIUirJIK78D1lP
	 eiOgqB7Q5xzMQjVx9heFlfCRSd41CwFOxNJBcA7dFAhQ0YIo8dCemnMLseuieFsL+G
	 po5pgTL32uw5nRd3w1Ga7E6TxEIQR4iUli8vMnBaDk265yPGUQhbiWLOhnhQpWm2D0
	 Xm/eXdUwMwaUK7ubiLcEJJptvB7I7PEgpm13EYzydJoyrGmP8jwkKXDJkmUkRfZP94
	 57/nU3UjaF6EA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id E6CBB3C1C543;
	Wed, 23 Dec 2026 22:45:44 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Weidong Wang <weidongw@illinois.edu>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 linux-sound@vger.kernel.org
In-Reply-To: <20261216-kbug-l2648-v1-1-d7a15859801c@illinois.edu>
References: <20261216-kbug-l2648-v1-1-d7a15859801c@illinois.edu>
Subject: Re: [PATCH] ASoC: tas5720: Set the SSZ_DS bit for 88.2 and 96 kHz
Message-Id: <179805273124.962067.6582524568730645859.b4-ty@b4>
Date: Wed, 23 Dec 2026 19:05:31 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1124; i=broonie@kernel.org;
 h=from:subject:message-id; bh=6KiJ4PpfUdQKW1oFOcfpwpMRmNKaWu+GBWMw2qsPVuE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1/PlZNzsq/7sWwR32ge3f0Su346enO0XLfv476/Lp5
 sezW28UdJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAi9vaMDDftFr/8I7gvr4rN
 NftDkx1fx/qt+j/kWqbd3yd2ZrblqW6G/zVtrmITFnbH7JQVrtpzkMVMOL705MIpYqdPSwtd23T
 tMwcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 16 Dec 2026 18:54:42 -0600, Weidong Wang wrote:
> ASoC: tas5720: Set the SSZ_DS bit for 88.2 and 96 kHz

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: tas5720: Set the SSZ_DS bit for 88.2 and 96 kHz
      https://git.kernel.org/broonie/sound/c/037b7fa66631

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

