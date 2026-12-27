Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370004;
	b=1j4rIxcy5yHyRfPFdJbLkG9Tcumc9HvovRYkemg+29C4l0/Nwyqt9XS0bNIOppPupzuY
	 hoYs0l8PlLlBVGA/VgnfBAPeleTfeEz5XQ4CWOig74zVFSW4be5Zo3DqwUDmtXG34cufX
	 HfdiFQ+KecYkxEw+TqWazVhII9EZBvzEWTlC58q9J4deJwbi54c8dMkkyM//GD5c36n9a
	 cUpsOYBOjtPuuzRFy1GUwoBEaUDKZ3xZF8wGTXnZrP7jyTfwEAdaqESWUdAnPYj6/a4vA
	 qgf185dTpJN7s1V6AQT6hXvylBWYWOqCDG7MJylu5eZ7q9OOCMwGXzOfucb4G7XXasw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yyQLrNbcETlTa81GyTJnQbwor+0eizlzvc3TGJ3SF2k=;
	b=J0ZKcaYWPdRNtsPio7lTvE1DYRLNuLv8/rv29/g77NsRzEgChMXr3mxfxba/WN/HhSG8
	 A+CBY5H74oXXEcx2kRtgvWBydamH9hirOGp/OGD+wwmA9tosj9Mav3nU9DGHvxhwLw6rj
	 KePWrCRqmiQlZf5vmj6CtoN1ER+Wag4xbbIEv8gq7lMVN8ciNp194OuLFmDo1S0PZFKCv
	 q3qoeQhshmK7+RlLNI5uS8o16PphIb7GxP7yFWEsWX3j6UmnJaF8LgdrBgLDwC+OlB0s2
	 fQcERYEIyfmMJe7q48Idso9tWhNZuzOuEwMFR1DtRNpFoto4vMmFEt8brR/qtWBwDCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qErpmz0V;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9434A606A31A;
	Sun, 27 Dec 2026 11:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9434A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qErpmz0V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=yyQLrNbcETlTa81GyTJnQbwor+0eizlzvc3TGJ3SF2k=;
	b=qErpmz0VoNCV5GzRPRqKKrZTfYGcGhJeuhra1OhtlnMJvPE7RyhnLPYJceO4MK
	gFvj9HuSobwIteWop/1C0am23dkMm0x7mLgawMEf0iF2gYwATCGz4dGr0OQgUQxv
	I6LvRKyB6tGZbjfFLHE14Cxz43RmwSmi7r0poclGyKvLs=
Received: from arm-ubuntu2604-20260523.apptest.webapptest.oraclevcn.com (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD396ed8jBrZuN6RQ--.7903S2;
	Sun, 27 Dec 2026 19:12:34 +0800 (CST)
From: Yan Junzhe <yan_kernel@163.com>
To: Mark Brown <broonie@kernel.org>
Cc: Xin Liu <xin.liu@oss.qualcomm.com>, Liam Girdwood <lgirdwood@gmail.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Jizhou Tong <fqwqf@fqwqf.xyz>, linux-sound@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd-common: skip the IRQ status read
 without a regmap
Date: Sun, 27 Dec 2026 19:12:28 +0800
Message-ID: <179836994899.783807.13682305128230187343@163.com>
In-Reply-To: <179812626539.962067.7455501718550164356.b4-ty@b4>
References: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
 <sashiko-outbox-265045@kernel.org>
 <179705471883.218501.173821693514611031@163.com>
 <20261224023902.952642-1-xin.liu@oss.qualcomm.com>
 <179808695436.154218.10228006734580096223@163.com>
 <179812626539.962067.7455501718550164356.b4-ty@b4>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD396ed8jBrZuN6RQ--.7903S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUa89KUUUUU
X-CM-SenderInfo: 51dqsyphuqvzi6rwjhhfrp/xtbC-ALL7Wsw8qLzRgAA3m

Hi Mark,

Thanks for applying this.  Please treat it as a temporary fix; Xin Liu
(cc) has a CI reproducer for the RX crash and will take over the follow-up
fix.

Thanks,
Yan

