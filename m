Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734012;
	b=DGhcx8/p9Fzbjso8wIN8mB201FLU7ApZTw1agIvIOKMCvbo6zWUK5WjiGFzHoXwKuqF+
	 IYUTaW/J6kQDfefhHMfVF0fo4w3LcLIbVwOUxFStwpMGj82e5OEodsRAFi9+Uz2cwDMTn
	 L+ygdZfhRoqBiX7LgtRcmnxcFP54ptIF0+cwl8VrNBweV+O/6uJnvwu/scKeoIkxTF3k6
	 547v1B1Ew0j5FBRJxhP0b6Mx5Zy50hItmchMdIh2FbqzlNw9rLBM9SME+TUpj5IGwH5ia
	 fXiH5d7w2JF09LHRkdFOxGkHnNpYUUCfiDJdgO89wyq7YdOJ0AlTPA5fd/baPmcO/Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734012;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=feh7F5oNcRa32n0VLrPnhUQM2NTxMk+Luy+QDI1lhyw=;
	b=ZB2YUwR8dnAmyzjxFOm/1aEVtXXf7Aco9yJ4drpyJ/cOCtJeP6V2n8hIUEDIHx/UnoQs
	 SjQF0AtP9Lj6GMrJvla5ItjEMx1UCvC1desVAejgL2ix1zChB4vXRxG/v87+FN3FyYZRg
	 2OqPj7h9MXC8DXx/kD5V2Vr4+YFpW5qHhQ6poFyn3cDiqHKxWiC7w2xRUNSZqBnQGicxn
	 tUBNhwsjko0gqb2OgwqLy9LHAlNgN33cKX1inoJ1JLYMXL83H9i+ce9npT1DwEKC8wRf/
	 fljiHkSKHO1V3eG9MHBcpSv0sxkasSc20GUe5roy5fpmkqsIVPUWU9GlYlAJM6SKiAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCuA6KCi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6F4606A31D;
	Tue,  8 Dec 2026 12:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCuA6KCi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD2DE1F00A07;
	Tue,  8 Dec 2026 12:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734012;
	bh=feh7F5oNcRa32n0VLrPnhUQM2NTxMk+Luy+QDI1lhyw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=eCuA6KCizsKPsiTUR7im9BQ1bNPged8CbA7QAlWgLuPjECxD2ugjonHA4oSufvog/
	 J89qDmaD5oDG/TMNECLO8pCsjjP0xO3Qje/KFZrpgEtfCJF3IVtJCvgvzV72xUJgbs
	 t2R1umpZNg00CJuZcSJRRtpceu4lb8wDM04W8kHFgbw4YDfkJxEl+AxZsr809P3VOM
	 wCV61F+aWw5PWouP/QkdZuv18PMlG3iEazL4neiD37EBIPQ5mFw+9/FPBQ1RZVVrcC
	 nxlod3CwVfsi1aM2du9SbIybPG5FOdl/LSwYHYNse1cOY3ZuUxEsGLI5hUP8AK0sio
	 1NsawF0V7Z0bA==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
In-Reply-To: <20261207-audioreach-shmem-payload-size-v2-1-41cf1f5f6fd8@gmail.com>
References: <20261207-audioreach-shmem-payload-size-v2-1-41cf1f5f6fd8@gmail.com>
Subject: Re: [PATCH v2] ASoC: qcom: audioreach: Use the exact PCM
 media-format payload size
Message-Id: <179666404711.222727.11891343391400436893.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:20:47 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1157; i=broonie@kernel.org;
 h=from:subject:message-id; bh=hvPgnQFwGVXhljx7y7EFYwRnpqtzBOx70gjE4WR8RYc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF/1jskWC5ctq2aYZOwawjEpu3+qfFt90SlXfyeP8su
 THk/jX3jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExkOyfDP4Mlh9t6y8TuHU9w
 LhUOmRDnOJcv26j1oYJ4U2jUZIbbtxgZFqYHrj2op2AwYVXtPi675KSnM5afvTRhx3Zuxw/vjlv
 EsQAA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 07 Dec 2026 17:22:09 +0100, Lorenzo Golluscio wrote:
> ASoC: qcom: audioreach: Use the exact PCM media-format payload size

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: qcom: audioreach: Use the exact PCM media-format payload size
      https://git.kernel.org/broonie/sound/c/f278b3c5c601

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

