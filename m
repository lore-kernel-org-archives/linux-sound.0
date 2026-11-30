Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126789;
	b=SveEOM6JgbqXXuQAgYYs5TmBSSVpLDJuCCv1eaXPzUFbuWN7Crhdh5dDBe5BykFKHxiM
	 BdVhetkrNb6GieteMJXXsL1DLDhIm8PIRl7zDMprDURBitYn9SNDXHIDkct9crV8ZMuDg
	 Uvoq2uKkpiGWwBg1uB11yv+eBO4AKnM6IHRw6vn032IZU0uZGqkQG/ZR2kOXjxh0QHjj+
	 cNa1itKWeBdPbzAS60oFl9WbOc7JXmwx6hBNzZeG4/KyqPhb9U6FspzLNzvVSTPlfTpwz
	 Y1rNWwJY95Sl2FNjHroTs0vT62UqXUYz+eW1iX3VdbfxI2CmgXlsqD2LoLfyKywczZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126789;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kiWZgEREjDy50pbBRExzLlePM+2v0WznTDWczM491Nw=;
	b=TnKTUZDMK/T8Q3l7mTrq8HWKBk9B041MahLtuGVUXUk1v9h0u9clwgEvfbMKgF3Zubh+
	 U/2yCTC61sRS9gqeLItxhrUqjqmysT+iSzauCPLC/PbG6W1IJGzJAkdSzuJyZ8VpmXPIG
	 p2HKhrduVwjCEb3OKA+1T3zXbVMjCe9KJ57eppOKRB+DYYWYTTeVYc2OOCWxeSRxNTCWJ
	 YJPP+zkfX+tO9Nt68UMhVDT36CyFAUMkfLjD2bNNDLEXU9Sd2vr7bJiyYbqBkItqQA0+D
	 mc3RSvRG7j54irtsSNpHTRN8FiCn5awjAnaiXLQI3rafFJKRYcjL8+u+CxuKkpyZ5fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a7/DbRjH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6883606A31A;
	Tue,  1 Dec 2026 12:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7/DbRjH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39B611F000C1;
	Tue,  1 Dec 2026 12:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126789;
	bh=kiWZgEREjDy50pbBRExzLlePM+2v0WznTDWczM491Nw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=a7/DbRjHCuk+kwJyyawRl8N0J4Dr/MNqRdzxQIBBtlne4Umoo4xjwAWcpe/eFzu4y
	 HR0Kz0EwPFKKVzaGXd2pr0yCVT4imKtFs/cQ0wJdilFEuMSU01MKmtVJG1C2w/8quK
	 Y8ORVvvqI7z6Bdm5RI72FtCoNoeqiEC5s+cc5aBgIB0IfXFcgW8/Ok0AT9f7bMApNv
	 kx4i2Xg/ivyOFQXnN3e5TX99t2MMPZFHIxl/Yj3Stldwh6+zR9ycGE0cO06MZESRYV
	 Tu9aQtA/klR8ejf3sICj3qgFCQHmHFsbaCxZ0QybT2Mcg8yzT6LKX1fBiub2rp8qtr
	 kZDzFV2eMLXZg==
From: Mark Brown <broonie@kernel.org>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Andrei Simion <andrei.simion@microchip.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Codrin Ciubotariu <codrin.ciubotariu@microchip.com>, 
 linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120104630.10240-1-phucduc.bui@gmail.com>
References: <20261120104630.10240-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 0/2] ASoC: atmel: Mark interrupt registers as
 volatile
Message-Id: <179605855425.253439.10845120619059824510.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:09:14 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1479; i=broonie@kernel.org;
 h=from:subject:message-id; bh=/5l3r6pru9lbNEn3d4jnEpJSHB617L6n06U49MRS8Jk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5djim1+2SkKgV6jjjbb2Z+/nl4OuHA3q4vbeUrFz0Y
 aEmu2JpRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACbySoHhn9U2Bp9MttULNP5c
 FS21/TxH2tt6/dFARwVrs9gnsgqVQgz/I5q2Non3f58wXYF5n9zB7e9X1mhs0/S5cDHB4VNLS3Y
 rOwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 20 Nov 2026 17:46:28 +0700, phucduc.bui@gmail.com wrote:
> ASoC: atmel: Mark interrupt registers as volatile
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> This series marks the interrupt mask and status registers as volatile
> in the PDMC and SPDIFTX drivers to ensure they are read from hardware.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: atmel: mchp-pdmc: Mark IMR as volatile
      https://git.kernel.org/broonie/sound/c/ecbaa9735c69
[2/2] ASoC: atmel: mchp-spdiftx: Mark interrupt registers as volatile
      https://git.kernel.org/broonie/sound/c/fe9d304ebb68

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

