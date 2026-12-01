Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141374;
	b=5jAhSr+BKsfSvDY1H7sKqRYtrDBnUD41vRRR6sbAJ5he18OxN0SlKuK7lxKtUC35bwgk
	 lGGKktiblKGg1IZsITlgeAmFzArriMG1uz/VCQZSKIWr1ikua/BFFBhPBQTjhGOxKR4fP
	 KXcujzQAJw6388x6wGykyLjIFa9aUvh4bd8liDK4WzXrB1TcSlC4mePTmtzAm2I1h6yjJ
	 10ABOuiGF2kKWgOcfWVJp7MUAUWKBs13l4qGk/Oynx11gfTmaQBaHEE1JKz9gQWIR8Pdq
	 zT+FFeT8SNqDvNNCPc09A7qmmVzdwhafRyHQ3OEPqggVLmfUt/lEpUjXW0kQHU4HurQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141374;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=j5tBYJldCP4vSFjaz/yLSnDcdCp1HKxfJoI+8sFFXXs=;
	b=aqWv/osu/mSl5DbzGCNv0c4Ih8lNrt80lqCnS34rIjwuu4a0roJal0WZjWJ9kn/5GBer
	 y7mGUp7a2DjpMP2Thom9P9J3ELqGOS/wpDvbEwrjtzNqqEId42jzkCxwlMLuFLQIvjyXe
	 X5k1WhI7/NKJazMZxnhHI44jo0KGUasoMviqi8oGsAQCxAA+t/w0rOlJcu7dLi9GMx2Pz
	 /I+yjjlT6XFP31E72ZHIykYfa6eR79Op2Suq4ui7GXtQsDpLFM9WoNQQtTDZq6Y1UwUFf
	 lCKToqeNczRn/WyyGC9ppL3SOZxvEVnF4tzZ1jE9V0HpYGpEO3I6BGhAZcwu9mZmvXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YezsUL96;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D606D606A322;
	Tue,  1 Dec 2026 16:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YezsUL96
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A0711F00933;
	Tue,  1 Dec 2026 16:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141374;
	bh=j5tBYJldCP4vSFjaz/yLSnDcdCp1HKxfJoI+8sFFXXs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YezsUL96Xlf+eFUZ+JgkSGslNMZWrRIPTrttE5ggnxuyb3RKkxeuuPddvraVSAQA4
	 R8vmKft6ih2Imi9VCk8LlKZm9lNMgc6CvDl2cTiybk18sAZOhtQbkd1f3N6MILx6Uh
	 d6pjomSmQEhNZNxzIYq1YrNxsXk2lMWg+Pz3+KOQOqK2ipnSEAr72n8wMsatet6vlr
	 fV8mMjw1cOpQuMGt+JrqMjRUvogYD85W/X/UIboM4OD3itobSNAZbpeKZYsZdWxpzx
	 esIkghGqg8swXfnbQfwoZVXYJ2hB51y+wK1UTnoogB1AZHck4861pdQdoFu++RLG6w
	 ZMULvy0mm39Zw==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
Subject: Re: [PATCH v4 0/5] ASoC: qcom: Shikra machine driver and DT
 binding support
Message-Id: <179613546262.59486.546368047611910711.b4-ty@b4>
Date: Tue, 01 Dec 2026 14:31:02 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2099; i=broonie@kernel.org;
 h=from:subject:message-id; bh=jd2QSGkDHzCDdq56KZpGR5KK7N7RXPaHVcK/DRUU/xw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5Plo6N06TX7FVqEKGY4JM7Lcn59bx/vqla7p+6jwTs
 9gy9elSHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIWS1Ghn19MzefcmV5urBb
 UowjsvmZ0zuBjT/NuHnf/dl3Xfn1VV1GhrmffzfL/5e0SI/i9JjlfDDOPMiWz3OF3l+fXXWac3x
 LmAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 03:00:33 +0530, Mohammad Rafi Shaik wrote:
> ASoC: qcom: Shikra machine driver and DT binding support
> 
> This series adds Qualcomm Shikra sound-card variant support in DT
> bindings and in the sc8280xp machine driver.
> 
> Shikra EVK variants use different audio components and processing
> architectures:
> - CQM/CQS use an I2S-based path with WSA885x amplifiers and
>   PM4125 + Rouleur codec components.
> - CQS uses modem-DSP based audio processing.
> - IQS uses a third-party MAX98091 codec with modem-DSP support.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/5] ASoC: dt-bindings: qcom,sm8250: add Shikra sound card compatibles
      https://git.kernel.org/broonie/sound/c/1bed11068213
[2/5] ASoC: qcom: sc8280xp: add backend handling for Shikra sound cards
      https://git.kernel.org/broonie/sound/c/6d2524f0d360
[3/5] ASoC: qcom: sc8280xp: Add shikra-cqm-evk compatible support
      https://git.kernel.org/broonie/sound/c/37b79af6e915
[4/5] ASoC: qcom: sc8280xp: Add shikra-cqs-evk compatible support
      https://git.kernel.org/broonie/sound/c/16d980fa3d84
[5/5] ASoC: qcom: sc8280xp: Add shikra-iqs-evk compatible support
      https://git.kernel.org/broonie/sound/c/899f8d4437cf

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

