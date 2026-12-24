Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322987;
	b=HZQZEL/ZNZ0Xaz7WoSD4xMUvIQpvKwv4Yjxtf5Hw/Xg/PFdCctuA+Jssn3CGGPeeSQky
	 n7h7S4d1VzdDrqwjrbTo1+N2+szemyTVRCzEEwKw3Z8tPUMuTnmWDuXQ3N6em1uZ1ZHyb
	 6iNjRltR2XNFRnkuIfWBbV7xa/Sr222eo5jMTBGvl/tI/wFV2WI92tus0GydK8w02fqg5
	 6wgndKY9bFFGBIyTJI8C0cXOYKMElQXdx48dffaIco7SbP59DiiHk1hmtvovWDyEse8Mp
	 9uJFg3SUOJv9ay7cDz3LXZA+1JqmoU/NT+dFAog5TLNY4lih3X36gOVRuOu0eFqRt9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322987;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=u04QWwWHBTUNLYDWmX7eN9hxp8WKSYfEqCrseGvlzik=;
	b=gfA4laUZI3d94JaV0pLtbyRUkX6idvRL7Wvzch9nQOHIsY6i/EpvslCoI7l+nt/tD+8t
	 cXIAlkCWs7mGJkXD62KYsPwCT1Dzpd0fDy5xTHpg79CdUjPZCOof5DqL2Yx0CgE6s8CUm
	 Davyzmh4/3c/IGqrDQ/5QVZdMQNBrVzMjtaNS1khyyxjrkiTrs5ptEg4YPH5mu6C+AcFx
	 /Z4tkFTeGBgdJjLrgKHcUaG94fnYdmzPgjE/HCO0FaFVF54cU2cyO4/7gWX+PBgMKZBpp
	 ac53XgzI3AM1pIiPjOaClJtPQWJ92KuQH7r/QycBmnEFbC3Y9a7maS9Jl2rWnz/gOFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtGn58wd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5E9606A331;
	Sat, 26 Dec 2026 22:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtGn58wd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D1E31F000E4;
	Sat, 26 Dec 2026 22:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798322987;
	bh=u04QWwWHBTUNLYDWmX7eN9hxp8WKSYfEqCrseGvlzik=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WtGn58wdYtv+S526v/fNqsQHIRVmXLuimQNicte18B88jT9FQPQ9TRhd4GFuIOAk4
	 NwEsrTnghtNLIt0fddaqACpYMQaf6z+ZJZvpb/1AqvbmJlq53lbofU13uHMKCzIFs8
	 ZN/3A8MOoOluHPp9kZFnwi4yj4w/CuYoW9DblAn0s8BGzibwTj2iUgm6+t/+BjZvd+
	 gFLsTAgGn+eS84773ZnOZUBU096Us3jQ/tKXatSUjhKJCphC+xieclqdU+lwickzOL
	 NmLsIv+P3aKYp6YV+6T9136xg5RW1enysJoTegU4T/UM7A8LC8ow9hpNAZTlc16OB1
	 lAULEtZkI5AEQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id E803A3EE0848;
	Sat, 26 Dec 2026 22:09:45 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
References: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] ASoC: qcom: Add Seca sound card support
Message-Id: <179811715190.962067.7436944065280956998.b4-ty@b4>
Date: Thu, 24 Dec 2026 12:59:11 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1553; i=broonie@kernel.org;
 h=from:subject:message-id; bh=6Zm2CFAAA6XENC99JY9yQLNvkm7zHw0YwnG9ur8dlvU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLINrDVtNy7ldZk/d4+zzvJA3SNee9LzWhpntTx2dpGTd
 /q8btOHjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExESpnhv2fEo3Bh0U08pte/
 KneyvDRSiIg6L/K6dt1B3dnr/kxXYGFkaJcVWfdg666cWTt5ujgnP3y3SOzT39DLh6XWqqz6JPj
 HlBMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 24 Dec 2026 12:32:04 +0530, Ravi Hothi wrote:
> ASoC: qcom: Add Seca sound card support
> 
> Seca is a derivative of the Nord board and carries the same audio
> configuration, so the sound card support closely follows Nord.
> 
> This series only adds the device tree binding and the machine driver
> support. The device tree enablement will be sent separately, once the
> binding has been reviewed.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: dt-bindings: qcom,sm8250: Add Seca sound card
      https://git.kernel.org/broonie/sound/c/26af74491dd0
[2/2] ASoC: qcom: sc8280xp: Add Seca sound card support
      https://git.kernel.org/broonie/sound/c/41c3f1ca951c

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

