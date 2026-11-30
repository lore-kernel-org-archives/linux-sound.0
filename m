Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126747;
	b=HavTUOiUzMj4XiHwok5u9zJPO/p8OWnndX1gekb/z9fyI3e+xryKjYyeXFkopW9iGWNe
	 rZyy4UIaXCwnFoPDjp1wD01VB2turXgrIsa7r+UZHRT9/f5mUrEThOGOMkcm2RIwbN5o/
	 jjc0n9x82RMRBDxwKUsWzQiUjjMIxOs8bwXZLbJIxyPr9FO0nTomEaS3W6oMKYS99xeRS
	 drUc0hnNsbPmi1URdO2YsS6J8RhB7DBHaWX6P2prrcE4NRyXTpnsFTx7K4rEJBAgxCpJp
	 YOnukxu1TY1z5iRiN9yjqphMshjQuCxXUSqc9Q8oE/ABSZwV1YjZ6StEXdjYme1Jd9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126747;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=i5e2mVHEgC+HBuzewk1FtbkRor9ivbv8OXxB5wCTo1w=;
	b=GM49N7mkGyQzoq5uv13sbnk/qd2vsZ9J2kOJf6wl+F8gxOvxFpptAE5Iq0oe02BSxPLD
	 eRVtgzzJIaNrcYAhX51qTQZFVJ1AWyI55Vp52qHuFw1+SF9JVFcOgy2GnkzrDT+sRbyNG
	 HwzmxH2w/e+T1zWeKGUkH6DJD2SKfU6zjV0qKzcIwYjzC/qVNPIrKFCKoKpPltwxmubMo
	 PQfto2Uz8aAaEwOx48faCcmeaiaq9w2imiug6XdDwxz7UYKqgyIHZlkbt0krtqqOdP5p+
	 K9P4E1U6qUZCcAR0JyBihXiLmyjFddpIq+RWY50VU+fhDWuhvTkCG9ynGQROb+HhfUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nj9tnu8h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664C9606A32A;
	Tue,  1 Dec 2026 12:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nj9tnu8h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC4C71F00893;
	Tue,  1 Dec 2026 12:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126746;
	bh=i5e2mVHEgC+HBuzewk1FtbkRor9ivbv8OXxB5wCTo1w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Nj9tnu8ha8nCxFzGhCs51wAoiEiZmXK8maHjqGeKuJpGy/sy5J7dU+Wd4n1i6M7h2
	 CVr1KD1Gl2jGisWfnl5k5y+Iu0hjGevfTwmKMNbRgvtDf2WToNBAGyhFKQnGalkK1p
	 EWqkU6QqrUzIBIN5lnRJMggNdLs1CDJZfjyrJTbAaNrIbsncbRnWCDgRbRuyTKJ7Ac
	 int2g/J+phmQX4PjDnroBmz7ajsElZdsTRNzF0KDqsn4uX6n5ceFloxmkNpMIsUh8m
	 E28bQdX84yR9Q2tvQFUZ71pSVc/U2DBYM6OAvlnCb3r8RNFG8Ad50rNaabndA2ZwuI
	 C+TcTmRYfBA5A==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Gianluca Boiano <morf3089@gmail.com>
Cc: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, "Wang, Sen" <sen@ti.com>, 
 Markus Elfring <Markus.Elfring@web.de>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261120004414.1686884-1-morf3089@gmail.com>
References: <20261120004414.1686884-1-morf3089@gmail.com>
Subject: Re: [PATCH v4 0/2] ASoC: codecs: add Texas Instruments TAS2557
 smart amplifier driver
Message-Id: <179606113376.253439.15552270669205486823.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:52:13 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1511; i=broonie@kernel.org;
 h=from:subject:message-id; bh=qvsL7XLPXRyyRMEAJOBt64VKBPVPM3JF+5I7Y2zOK28=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5doh12Nfm/XVUYr2/ILjIQvN6tZBJ4vnQEoVLzAf8A
 +tPTnLvKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwESeH2NkmH74Q19yo36C2kH7
 B/m7A3Svz2FcGMnIsLz+VTzPrr45hgz/dLZu8dU47FhzrKBCbnu542dvpqY3h1hvPvi5aqbHzzt
 veQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 20 Nov 2026 01:43:22 +0100, Gianluca Boiano wrote:
> ASoC: codecs: add Texas Instruments TAS2557 smart amplifier driver
> 
> The TAS2557 is a mono Class-D smart amplifier with an on-chip DSP for
> speaker protection, controlled over I2C, with audio over I2S/TDM. The
> DSP needs a firmware image tuned for the speaker; without it the chip
> passes no audio.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: dt-bindings: add Texas Instruments TAS2557
      https://git.kernel.org/broonie/sound/c/1e611c5e2343
[2/2] ASoC: codecs: add TAS2557 mono smart amplifier driver
      https://git.kernel.org/broonie/sound/c/0d15b67a1652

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

