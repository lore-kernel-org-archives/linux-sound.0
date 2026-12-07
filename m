Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732919;
	b=vYEIKehH/mV1pPilvfvO/4Hi8wJ5itDkg9T8LGab0EttkBsVkJaBEUNpcBX9IVbfWaE8
	 oC+6XLNL1bsCUIrnHelAGTC5Bod5wHBbZmRppn+54m4V4aqzT03a/umxmewLwIeM60TPE
	 ziwt0UwVhApQOXGaQI4azF1WApxMJ/Diqwene7oxjHS9l+W7nehZq54SS2Vrw83KesnUu
	 PNued4bYVDbfmndMaEt3GdjxNmriu2/LjVK7ANtf7Q6Jux0lf/U/umyNx/+7vELv3Sylw
	 e9XdutOancI+oo9zZPIg2IXQ+6BlgVeedhSp8Q0jCCmwuNc8W//+0e/wTIeXk2m1VXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732919;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hYe0BKHXVV5dH5tj5zUKDL32sddQ6BK6niUEWA3DIUU=;
	b=XV4OXXi2DIdV9XaWFvpJDsOYbIcc832JarM9vBeRGADhYDZCC1FTlfmxEbxiMA5QcLO/
	 h0P/9oP95JzamcfIL0p5KV1ELWT2LXnsrVHow/QQ+BfTF/rlHCBftSDW5uStvJd4ASq17
	 7WMjXv+9wC1cnIGyUC/k30ULFC3VjkOoCXy06roKGUApBa66wNJHloMuthYhyM10GS1W9
	 aR9sR3okYUHXOda203NKGs5QcJSjZ24cvNpi1/3i9l42ZhtyhiwRq/N5QpR/6ibb+84Xy
	 qyTf9ew8YjiTYSTDeEBxeRfUCBnZCvx/VewgSopLiLEKTUte3QqIu/HDmNg1d2tiiDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hADVoeVa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C2B606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 12:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hADVoeVa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 307E81F00936;
	Tue,  8 Dec 2026 12:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732919;
	bh=hYe0BKHXVV5dH5tj5zUKDL32sddQ6BK6niUEWA3DIUU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hADVoeVatGY3skzPfL7TxIyKugFG+HUGka0o+txqUb8571g7lw7dA2W18I2+C3NuG
	 c9MaFV7jk1qhg9q9HvaPDhTZNmwZdX8J/48WZ2Lqq3/x/j4fdkD7vEMe4+KnmTpaFA
	 zu7S3XLfKPs60YtYfoFJwwGkzAW8fbx6owscvQj2ZlrNmlOb4un3Ddwo3xMhVD5r3g
	 90wo+kY39g50uYrQTIAblOsE6um4Qo9729VZg0uBPOIGg/+g17AaVMUL+cJjnU1nsT
	 /ziPDVGZntiLw0eaINFLBJZrMQuijCISUFH2VBGpZB4t8eVdaVGfgq9+U9Fiq36Os0
	 GvMCLKIT/z9UA==
From: Mark Brown <broonie@kernel.org>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 "Binye Qi (weearc)" <qby19981121@gmail.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org
In-Reply-To: <179658004571.33712.7775028229985749120.mechrevo-wujie-audio-v1-0@gmail.com>
References: <179658004571.33712.7775028229985749120.mechrevo-wujie-audio-v1-0@gmail.com>
Subject: Re: [PATCH 0/3] ASoC: Add audio support for MECHREVO WUJIE 14SAG
Message-Id: <179666496834.222727.355682446570533504.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:36:08 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1579; i=broonie@kernel.org;
 h=from:subject:message-id; bh=3KKH9Sw7ufc/kEMjRovW1fCGkIXxccIBMuiNlc3S7nU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFv39Ze2RJu/3Tqx9C3jquPrdKYyH3cYEpqqceXs3Z9
 3a39IUNcztKWRjEuBhkxRRZ4rK4X9aXvF7Dd3BhG8wcViaQIQxcnAIwkdUTGP5wn39Rax6yoOvX
 x4rWS0pMW4W1ucpZLwaVrD0U7v7QQMKckeFE8MoLv8VmnE06Lnr7vHvErBs/HinsEvpe6biQeaq
 +LhMfAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 07 Dec 2026 02:00:45 +0800, Binye Qi (weearc) wrote:
> ASoC: Add audio support for MECHREVO WUJIE 14SAG
> 
> This series adds audio support for the MECHREVO WUJIE 14SAG
> (U4GPLNAV), equipped with an AMD ACP 7.1 controller and an
> Everest ES9356 SoundWire codec.
> 
> The series addresses three issues:
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/3] ASoC: amd: Add ACP ACPI flag override for MECHREVO WUJIE
      https://git.kernel.org/broonie/sound/c/8f1bba281f24
[2/3] ASoC: amd: Add ES9356 SoundWire support for ACP70
      https://git.kernel.org/broonie/sound/c/139d63d72dda
[3/3] ASoC: es9356: Fix jack detection on MECHREVO WUJIE
      https://git.kernel.org/broonie/sound/c/afbec6a234f0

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

