Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902603;
	b=FDUMLm4pANS0WTG49enwvUXfNjrtG83EEASOcxpv31ZjDJxqdgcbygCmiqaW5QAY3ARh
	 jJCF1tBuElnP5UFQ6mYEBUW+JmampYpIZO4+AQuzYzdRwCrP0Z9UGWQaXL3WRok1XSc6I
	 zBn1AEkIEOdYyl8NpQg4APk7U6vs8fg+ka2rsMkv8lrE7kHPbiIw6klart4ok7eTRxTJ2
	 OBSe926CdBVZGcbsc9UZkc6uZ6/XiczLwHyvIUCxLb40BaH5A8bSLrfhFghaUI1w5zcGb
	 2Nc5+423+AiuNg/FVqxCWiJpSSEMhNUyNaeT8qD03H9Iba0Ct8VRUxPnIAcv4i9gkag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902603;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SUExyWpgD8+aCnR2yrKhKHaeHDc61fLXRAb+0tu1vu8=;
	b=kS2RKY0ZdIyOe4XS8qw77HxSrFDPwD3tztyNETHnFJSECztHRqLFZQf3u+0GvINAlawN
	 xbaQhyYU6tPqpPYd7YV+i3OaqCHzB908bLEJzavratyhj8/H9zGXhX+VJZVMzaRooZ5US
	 dJoJv0Y/AnJv8U3vpwMl/spsIByJrikCOy5bMnke8JhtFZRC1tAmhs/dJlKxyi0ADUru6
	 3URk2+gnfMWyj80cksQXzD5hIFBPbq8p5Alf9nL6HU+rZ8ryOfko2GTVmdcJrrR57E+fG
	 ipxqqfC5j+yDL+6OeqEOUQIqsdIpEY8sqA40PRxgwmLY1ZLf6WmhVtaYvT5T2CGsZDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFL1+y7E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96AE606A33C;
	Thu, 10 Dec 2026 11:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFL1+y7E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 092351F00A07;
	Thu, 10 Dec 2026 11:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902602;
	bh=SUExyWpgD8+aCnR2yrKhKHaeHDc61fLXRAb+0tu1vu8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mFL1+y7E+hLZce1n8jWATcJxpoHXXrNSfDy6Px6C4Qep/8hU6RKU8BLFNhoUDHhnK
	 4xUfUAjVqzIxdCGaLvnBqDSaP5mRXuDmGlBpYX3tbY5sRdMsjj1MxckhZ6xZbHGszY
	 G7oyCP1fn5NTQPpjPfdPWCjFjs2bElW1+hN7pynqzwwzgQbTIq4Vwf+SNQ5p0LN0Ly
	 jW3mHPtUmRGz3PK2VxZAwzmUnEFzosd8L72lL2Jzqjf4TthY/gYFTLRDkGRY/MuCz2
	 SE1EWGdTHHdkoGmVcrg9pFu4fRhYLdL90fehkk7tT8eg4FxM13KnvT+p52F9hyVhX7
	 YTbJlxl1+tIKw==
From: Mark Brown <broonie@kernel.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 bcm-kernel-feedback-list@broadcom.com, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Ray Jui <rjui@broadcom.com>, 
 Scott Branden <sbranden@broadcom.com>, linux-sound@vger.kernel.org, 
 Kees Cook <kees+treewide@kernel.org>, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
In-Reply-To: <20261204031716.9685-1-phucduc.bui@gmail.com>
References: <20261204031716.9685-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 0/2] ASoC: bcm2835-i2s: Fix clock handling
Message-Id: <179685776523.65207.4786012802659504686.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:09:25 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1456; i=broonie@kernel.org;
 h=from:subject:message-id; bh=a4APEq+hukckQ6BCbSMq4hY/dYO81Wj5Bry55SO9ppM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl+o6tlvzUaHdw/frgBM6CEPdZlivW1RY+v/39c2Dk8
 uXTF7vu6ihlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEXpUz/Pd7f2BK62uGxbwb
 Qi4/7/1q9dZsK89KZ+Wb1Tr6zq9bylcy/DNPV3BnLJzwvOJ3uTqjiEPRtLsfvsy5HiRhvlC1Lrv
 5JBMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 04 Dec 2026 10:17:14 +0700, phucduc.bui@gmail.com wrote:
> ASoC: bcm2835-i2s: Fix clock handling
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> This series removes redundant clock operations from the trigger path
> and fixes error handling when enabling the clock.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
      https://git.kernel.org/broonie/sound/c/03c4a6c6defb
[2/2] ASoC: bcm2835-i2s: Check clock enable return value
      https://git.kernel.org/broonie/sound/c/1510e774741e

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

