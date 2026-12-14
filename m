Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269154;
	b=C+294WKhV9dCYigcfB++HHVC7ZL0WGvwVnIRuUvuILpk4F9yDLWCtahCFDxM50VqK8xA
	 m/uChSXxxdr2pYDrmPQRnc+H98AjJathzqUHEaT+BcTP9bWERYHuD1INeqQRNmeTLCR+k
	 N2XweW9+u8/0kNS0+IWsb5FpSEcgQp2kdsr/+PDxqvkRNRYBCTBQL3l0XyKopEXO/9o9E
	 BcoSUw8t13qDgT/Xrf8F3BM1VZYTcuC+xc2YH0arxyVzed165PitOUraK8JMs806srdhM
	 E/m/XS+ZhpoxdLwU8GT8uw9LIv7+EFfQxXlpIakcKvhQItZQcjWgfZZZTmSA3AbgBWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269154;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WagV+VPYoer4sJSkTS2DTiMo70/i46saKR3uP/LDRCU=;
	b=DPH+gJbMtQIucycp3myc/BrkSx4i+znXDMbefvPlnAen5scZDhNb08gDzAcfSbY9UKI5
	 J8TXOxzlq08gUjnEgdraEP7zzDW9CjFFGU6l7UL/DgIHwr15nxM8ukbdjsLyC/wjeXnQi
	 5f/CL904lN4D/roDWELBzURvkuEOvf+uSLSPxQRScDdWhMX3tZvIzov5AoE3Z/Qnx2uA7
	 uRsvY7B7AecCJyDgY0EMoC8lqab47erfMFTL2+Ln+2/4ISLQvHxge+k69kKA9wm/4S3fM
	 vUtEE+x1dAlSqJhEGsRBOzn9wWLyr7itN8qQF9Is9S/vYjsle4Q646svOGJX3P4lL8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cg6cHHJJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F0F606A334;
	Mon, 14 Dec 2026 17:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cg6cHHJJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 988AD1F0156B;
	Mon, 14 Dec 2026 17:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269154;
	bh=WagV+VPYoer4sJSkTS2DTiMo70/i46saKR3uP/LDRCU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Cg6cHHJJj2otTf4wWJ56+jjEj8ORmmFLnHjnvEIfBcqegfDSSPia4xhpic874D2bz
	 UxPuVi1wU4FEjH0EFefiohEReMA9yYFJmREC8XFWRJi35Jz70p9BF9L01c2ii1QG1/
	 hU3oV59iqRJnrTOgnSMDeww7r8kc4gv/G0eLUDuBCxamMEx2vC7q0CF47FtxxnX+6r
	 sLDd7wwW8ifmprfm13tXezpuP3Brh+vCfVHvlOwtAKKiujDUetdUHHRnYkHHwB7Pwa
	 XmVcposXnmcYx9LUB1KPmEOPDB9tYwXcDu7SHxIIll47bFLGc/4IqlUvyfvlcwmKZj
	 WFa1yqDML5q0w==
From: Mark Brown <broonie@kernel.org>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-aux-ngate-v1-0-ac1447f70f7e@opensource.cirrus.com>
References: <20261209-aux-ngate-v1-0-ac1447f70f7e@opensource.cirrus.com>
Subject: Re: [PATCH 0/2] ASoC: cs35l45: Adds support for Auxiliary Noise
 Gate
Message-Id: <179725671139.34690.722227876203231339.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:58:31 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1629; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ilm6si2o0SGbT7iz+cJt1qcrVKtqPWS0i+o3pHE6sRU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV1OamiO/x3eQ/NXt5bMJh5t53jdz2OZb76/bWSvP9U
 3Pe6qffUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIlI/2Rk+CEc33PtSX7L6uza
 dtffBaHX9mr81qwKeHQtaga7dv/ySoZ/Zjkqq+KOuWWe/lAnordx/uGrAs0ceUHC2dIXYl7m73F
 jAAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 15:50:58 -0600, Ricardo Rivera-Matos wrote:
> ASoC: cs35l45: Adds support for Auxiliary Noise Gate
> 
> The CS35L45 has a two-channel noise gate circuit that can issue an
> interrupt to the DSP to enter a low power mode when engaged. The
> auxiliary noise gate monitors the signals routed to its two input
> channels. If both of the reference signals fall below their
> respective configured threshold for a configured hold time, the
> noise gate engages.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: dt-bindings: cs35l45: Adds Aux noise gate properties
      https://git.kernel.org/broonie/sound/c/e9d2aefe4987
[2/2] ASoC: cs35l45: Adds support for Aux NGATE feature
      https://git.kernel.org/broonie/sound/c/94be8456a298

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

