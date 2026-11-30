Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126799;
	b=eigs0lcKmKqWcaAroteryqtMkWUJlYgCltEYFAiR38Nh4uUsN22EpoNLoyCbOVdVjzgt
	 Q1IajyNUHS65TzGYZBWqZ+gGF662Y8gLGLgewMMPbde5UtENYJ3yxYjQ55Ba3BZsXS8vD
	 ogif8FgNZ1BfPbuSRiM7Tk5qH8Ikqck0fsZppgdJhsMBq7aDWCNYX8vxSinrVObGDFfFw
	 /idyiDsHUQQjXPAN4xFy/ph+Q3GHk1OtgeKFSfe3grnAm1fEhg6BFg2vaTeHt1EsgiPYN
	 rrwpkjEkVLIo9TbWrUZvdNiTCzO93Rk+3vr90ZKSTTyZ6gTWgiTpsl7UyMSoSRmPqNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126799;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Bgz2yv6viPJ42J38OXDkcpImcx+LlpbRkIFRFVq7Wlg=;
	b=U8hWNWVRaujWcv/952xJRjX8bHEDwhQCngYTs/ceqieFy6jd7cL+kQZYWqjzvam1r2gI
	 6LEvifzZcYUbfAD/pGSjc3ZWxExlXkkd9OtSEmCOq8/ud5IeKGJBV/zgUQnbxatG/mf2z
	 s66taOJ80VygRK7uNn98K/YiFR7STT8BJGWwB2MO3Z1dbOzbu/D6GmpkFrFyeFHb1vBd2
	 eXG/sJgDlgMrshSaBK+3S/akWRwgkb5WFVQbV+g/Cunfa3ZEO3VG93W7/HcvUV7GF+zQG
	 J5xPgXTRQJwLhEfSml+WiKy/mGaFDHNoFUGBS6cAWD7+SklNzPAlqBIv/gH2ApcdeBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtSEliFZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7804E606A680;
	Tue,  1 Dec 2026 12:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtSEliFZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44E5D1F00925;
	Tue,  1 Dec 2026 12:06:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126799;
	bh=Bgz2yv6viPJ42J38OXDkcpImcx+LlpbRkIFRFVq7Wlg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AtSEliFZhHPQ4uQMtZzc6bGQQaTf/P0hIXLASuR6osx15rN5DxTDZKtJ/uVE9tSyW
	 EOfTk1eiSX1V0UZXMGUorGqvYbMQpyZplJiMUaCj7KjPCgzbMz2BzVO30nvpc+JWoj
	 IX0VrGstt3kIF4WYgBKaPxZ9bMsBjAq4uKb1gEsLbKfPHNqJXrjsqRamHk5EPwXvtw
	 sUod5VsfmdPcva9Fq/ZL21sSc3amywtsf2zfWWWJGH8ln15pjWmuZOT5/pk9YNj+aT
	 9j6h6UFTBjKV9yxpE2FYq3zV4FSzI3SzS3cNbezoy6Y9Cwi9AciUKdmc2Oo0L9sIOY
	 uekt230z2p0ng==
From: Mark Brown <broonie@kernel.org>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Andrei Simion <andrei.simion@microchip.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261120094354.6814-1-phucduc.bui@gmail.com>
References: <20261120094354.6814-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH 0/3] ASoC: atmel: mchp-spdiftx: Improve probe and PM
 handling
Message-Id: <179606136223.253439.8176552535849064996.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:56:02 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1649; i=broonie@kernel.org;
 h=from:subject:message-id; bh=2nw5HtLW3b3dP6F1gvf2ngvz3hqw8JsG/+kgKie4bOo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5dnh//RXbOF9VYudzyc8FFhHGT9KP2JTu//9P6OHNo
 PWu2pw7O0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR82UM/2y+sYkKTLfZd2XV
 9k+OB19Nsl3dkzJ17XrvC16yTz96mzxgZJik+33n9Gv8j+aoKdbKhq1nmsaeOOejV2PN/TvHA7i
 aWPgB
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 20 Nov 2026 16:43:51 +0700, phucduc.bui@gmail.com wrote:
> ASoC: atmel: mchp-spdiftx: Improve probe and PM handling
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> This series improves probe error handling and simplifies runtime PM
> management in the mchp-spdiftx driver. It also moves IRQ registration
> after runtime PM setup.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/3] ASoC: atmel: mchp-spdiftx: Improve probe error handling
      https://git.kernel.org/broonie/sound/c/9d4bfe077aea
[2/3] ASoC: atmel: mchp-spdiftx: Use devm helpers for runtime PM
      https://git.kernel.org/broonie/sound/c/582d2686d230
[3/3] ASoC: atmel: mchp-spdiftx: Move IRQ request after runtime PM setup
      https://git.kernel.org/broonie/sound/c/fdec9546b1d3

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

