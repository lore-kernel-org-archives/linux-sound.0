Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989709;
	b=1pOx/VMIbayFohPDOldBGQ36M7iCeXI0SdT6sCMNDb6eAs1RfCS8GkdB+8UqXmkGul2x
	 VQ19Czol8ddTh31T5Gfn+QvJ3VqLVO++EEwXtyLs7x9QOVJUa9iwfAJSVzzog7ZijbQio
	 dL9Xb93ZxjZO8Q718dYePswAjVfd9fwd5yiCMz2tXngcHVJOmQ7hzkKSJ39xADvYpfFDD
	 umMxNRa28QP1JEKMO8Qh6nljvrBUyRSevjNM8GZ4/JrKqeuP1pAitQPrKwVEinhx7199S
	 iMPPuyAgFKFXwxHUgdxQhBx1WeFwpwkiAXzBg26A6atopP59Tw169a4E+yxdLrtyKzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989709;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=CBjKZQk/CAPOeEJ9+ywlcKAyxdYHq+KnIuVUk0WRi44=;
	b=QVTOhMrM0bmBCz1PLnERCEeI/Zfm/ZtV3K639s+PrFudMOTKSuJ/sYi65xv7ztOvoKYC
	 eH9APs9roxTX68cjioclebidM9ZA1sBOAogWhNjVJxifo1LbyorAowYM7AYQ3H1rahoBF
	 sSivsWK0VGm8+O8tOJyTXVe6eDHVKNirEDFDEr8+iahwmFQ73Lv8TOYpxJ+M40SOVq6gg
	 aU3ZL/2mjqyc+NoTFqm7oqzyNz/VImDfLFaXAXgRAHW/ACTZTfBivFGjQch4t0vsEgk2x
	 1luS7amzRttfeZWtpkiWUDkxCfKMH0lIb9q9nilkJ6kl8kcO0Vele0XEDh1AxEsvowQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avyuknct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC33606A31A;
	Wed, 23 Dec 2026 01:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avyuknct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 916E21F000DA;
	Wed, 23 Dec 2026 01:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797989709;
	bh=CBjKZQk/CAPOeEJ9+ywlcKAyxdYHq+KnIuVUk0WRi44=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=avyuknctyPBFwWSxpUNkM9PJv/hzIhhooM1UY9U4b82DS0tC12AgpScr3Kt6nXJQz
	 B0ppKxz0A6ebuFR0AXL4AZaOKURmwqTR2qBPM/geuOSylsGP6X1f5qKt842rgMfq3/
	 sLwSZ+GCZQc2qDTG3ri4FG6cn+erI0yyyIsBu2KUooWJzGpHuxyOWpNA9g6l/7Uvkm
	 YUnc2oJZRo+fg8EWER0SFt70DHTiEtDG/rImnmWQMksxeSewgyyKFLbs0nwGAnOxJG
	 zEpUn4BfMosCeuMWRVz1I2rLx7sRiV36RSCfgFskqL3VdxicRG7Hf0F31YvPfEkWrD
	 EOSXVGaYHPAkA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id C4E9F3AE177E;
	Wed, 23 Dec 2026 01:35:07 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: kuninori.morimoto.gx@renesas.com, 
 Richard Fitzgerald <rf@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 patches@opensource.cirrus.com
In-Reply-To: <20261217163525.2581664-1-rf@opensource.cirrus.com>
References: <20261217163525.2581664-1-rf@opensource.cirrus.com>
Subject: Re: [PATCH v2] ASoC: simple-card-utils: Fix use-after-free of
 c2c_params on re-bind
Message-Id: <179795010012.962067.10823379515989970103.b4-ty@b4>
Date: Tue, 22 Dec 2026 14:35:00 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1160; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Cu67ABXpdLxHbCHHm4vcw8a1RyeIhjCVI1XZPvciesg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK1Vb1lk0PF+WyvHvPLfpu+nG3v3VlOx2edke34f3Xyr
 +/TMl8pdZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiJuEM/z2Soszv3bLlOOiS
 9FWuadq0nZOtnrk3rfuReKFU/P7uv6cYfjHl1G3b0pK8ILFlptdLwaSnO6+dWZ3b3bcj7vfjPL0
 ZJxgB
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 17 Dec 2026 16:35:25 +0000, Richard Fitzgerald wrote:
> ASoC: simple-card-utils: Fix use-after-free of c2c_params on re-bind

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: simple-card-utils: Fix use-after-free of c2c_params on re-bind
      https://git.kernel.org/broonie/sound/c/2aa613269511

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

