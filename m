Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328690;
	b=RU8RxBkm4krEYelsAF4hwNVOTUSuUFzcRc9PHHwcU92V+j+aFRze2170JNFc1RIir9/u
	 fOk1WOSyzGhTUtWOYGlzSYlmiNENpy7DUATnYIE3bzNWK/t/RU7tPs3Kwcgw9I9NrvzEO
	 GTkaoPsS9Xl44xJ37aXMAMhplEDYFJIWtFjO3Z/7RRdyvBd8n8wOFE5GtbsmgzcPhIel8
	 pQ4rJH2zIrH71AK2Oky1ZR2kJ+1+iKj84PNFVhw0NsbeMnPAueQqEvAPcVYTTXDTXM69O
	 2jRkSXAFImkzS5ngqvV+4rK0DPJPx8IGHtXo9Rg7wS5mmyQkHS5AGtPy1i1rBlTgebA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328690;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RP7x2ryUYUECDS7xwT5FG99imsk2IzVbfgiXJavg5Tg=;
	b=OZjBybF2+pm+FHxzDYPU8O/Nu+wt5k26SGNFRKgOjsOTlMkdJSLmKeAtRhQC2UvesR0Y
	 64Xs8sJB9wSxhhc8h9XZeo6vjWCnY82cIfuPRFgYv1UolUxjq1fKOuyJ4E629utvDCpf5
	 W8KaO10RZmGAyW1W8eKBHtnXKOV0xUwWLl4G5leSflSpbERExm/KHdw9349UeffsHReDk
	 Q2Kt5DIoHKULKyGaHpsduDxISSIIWCjVMZVtdG9DQyLaGaVX57z2yfhwCD+3KsQq2b5y5
	 ycPU8xiZq/xyDfqwA4mehjInz3O+/YPKLS5kMyxiCcEN2CZZdnjzh9GmvtfCv2KcLLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaOGaMNJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D127C606A32C;
	Thu,  3 Dec 2026 20:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaOGaMNJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E1481F0092C;
	Thu,  3 Dec 2026 20:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328690;
	bh=RP7x2ryUYUECDS7xwT5FG99imsk2IzVbfgiXJavg5Tg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OaOGaMNJx9lPA28pqgw8QXlCOxdkaSP71suqn8Fzh4GsHtc+H8n7QrBdJfiokaf2Q
	 hNr3M/ln9NlhQ6TwVi0pqi2wEiF/6M74dPzB69F9iMoZqo1ZOWGVyI/lFiz4aaSNpV
	 fRvc40S3FfQDTXykCTSOQOhr/JREFCGkXbLytjNLwmBkYbwa4EDhGSMTwKFfdACNH/
	 ayEXeGeWAwx7M+wQ/PakUI2ETlD/1TqNzZ20siwSoOkqlBi0R29eoar8uQSyz80SRO
	 DwJWA79UjLxa8C0az4YTMgRDu/AC8kxkgjdILuY4CRmTbcjSLBDGEyGO6idsYJBWr1
	 K7CJ8SEtQGkmw==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Harry Bit <idleassetsd@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Daniel Drake <drake@endlessm.com>, 
 Katsuhiro Suzuki <katsuhiro@katsuster.net>, 
 Matteo Martelli <matteomartelli3@gmail.com>, 
 Binbin Zhou <zhoubinbin@loongson.cn>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261128034210.746029-1-idleassetsd@gmail.com>
References: <20261128034210.746029-1-idleassetsd@gmail.com>
Subject: Re: [PATCH] ASoC: es8316: fix MCLK_DIV clearing and 20dB mic boost
 routing
Message-Id: <179631621246.72655.14397703520486825758.b4-ty@b4>
Date: Thu, 03 Dec 2026 16:43:32 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1139; i=broonie@kernel.org;
 h=from:subject:message-id; bh=iOyOze6OjkLSAEBTkpjmeKtAMoOM7wGmsykeP2AUQPg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFz7w58Case9+vRfuC15jGLih9UyD3fIqHOtMvO9Yc1
 /fJL5xudJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAi8jcY/qd6PH+wJUia/+Xm
 /bVadpZBOyu1fjHaqt49/OrfHqYQd1FGhluvGk2Pf5jzjOf/D7Xq/ry9U6bZnT9t+X4Sz5aDQpF
 3/dkB
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 28 Nov 2026 11:42:10 +0800, Harry Bit wrote:
> ASoC: es8316: fix MCLK_DIV clearing and 20dB mic boost routing

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: es8316: fix MCLK_DIV clearing and 20dB mic boost routing
      https://git.kernel.org/broonie/sound/c/e09a197917f5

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

