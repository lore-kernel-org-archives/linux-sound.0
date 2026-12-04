Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648115;
	b=jWvHyIsgQKpzMuFojo5E43XKGmlNiLp0ULCj0XjpvLo+83qb2LuQV1JfGuEX6bsaoQ4h
	 RTBSZ3O8rBQi/rV2OjdrVyKPtCyoqdlNoklYjqHzIe5p5AB/6RLun/RU9w/uJMOLx4+qI
	 EXwxkk6MqHwk7U2I3yyfZe0zJLJatHWoTrAsEhNA31uglTBFor5p8V9gKhUNWS57Di01N
	 UnNpbtpu87Lq92HD23kPkf5hWmyzQ69s3m0dEKhiOI20hpcjMZ15+ImSvRc5Uhxn+Wzb8
	 PPFyeWiCBMV0yBcYUAukNSwxe1UgTEknlIu/jE6wEKrt+hWPxeimlkXH5CfruNIB0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648115;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=w22Nnhzt4RYcI8Az6HXH5WwxAy4+Nyt9XJZOrQYYL5s=;
	b=rRH+kCQGiuJMbn9W37MVXVZCbuyJxFWNKlYsiLZLqkCjez4qqrJvhdnw2y//2VnosmBc
	 CLb2w0I6bThxUBGv8xyn8avsa7Ej7cd+tExvyX1XqseJ4nUGqlAVkSmtKWiSGtzQocUPh
	 s7ljy0DyzNQCk49FMdoZvCyAiLvBHWuBp+eOQQcMuqgRAwOvEl49B6w/4ksHWnijmeoSd
	 XDFIw+uv3r+fgblAuG+xcMEa4NwHMmKTM9arDzEeLn5AADVVTljE5bo63EKbs+JDSyoQE
	 1lM+3S3IBQkgLUIU26KFiw5GyAeFuW6WHzqFnRwJ2rWGwB8GncUF74AuqMg19zdXPrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZJGosWK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7AF606A326;
	Mon,  7 Dec 2026 12:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZJGosWK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39B751F00A14;
	Mon,  7 Dec 2026 12:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648115;
	bh=w22Nnhzt4RYcI8Az6HXH5WwxAy4+Nyt9XJZOrQYYL5s=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OZJGosWKXKmEtvoNC4UFYfW6Y/cjgOyDDxmeUSEnLf3UWDiqT6hC06NeiGvoCWfMy
	 mZXhLv5VoB4xIyrNTJbAOw/T6mv5HVsNNwcsqg6fNw5nTecmvlFpb0/96pHGvRFVtz
	 88icLpukq/K1PpDhgjQan6WKiXO1Fv+MvMJVGoelMcppfpH6rPIsV6ugQmX1yzC07s
	 Su6ehOt00JO1jQgWEeCHt73mu4v7IHIFI59V5SzK8Jkb52tn7U6yOVeViNrCB14A+I
	 1QmBfHQ4b2mWqpKcGQYbGoyLKb2QEWc+AFDeY1UFKWMgyhUwZiBjy3eIJuFSa0esRK
	 EOE0vwiXtVp4g==
From: Mark Brown <broonie@kernel.org>
To: Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
 Arun Iyengar <aiyengar1990@gmail.com>
Cc: linux-rockchip@lists.infradead.org, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261129-i2s-tdm-rpm-v1-1-d81d9818be1c@gmail.com>
References: <20261129-i2s-tdm-rpm-v1-1-d81d9818be1c@gmail.com>
Subject: Re: [PATCH] ASoC: rockchip: i2s-tdm: Mark the device active before
 enabling runtime PM
Message-Id: <179641005737.164407.4973463250856589939.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:47:37 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1166; i=broonie@kernel.org;
 h=from:subject:message-id; bh=QLYK/dh9CVdYaTupLoPTu8N+rtPncbibcHinTpBnE9s=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1qyPX26Z9vCOzb8FJR/5ucWfxbG/vebatukbk4qjs
 af9T0b2jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEyE3ZCRYdLpz/9WTGPPlKks
 5Fe41VOQmHT2eOqM6xUlCb0l4WuunGX4X6GrNb/Hw8PKfXn28SenXzP/XH//RebvVSeeHvJ6OS1
 3LxMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 18:58:22 +0000, Arun Iyengar wrote:
> ASoC: rockchip: i2s-tdm: Mark the device active before enabling runtime PM

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rockchip: i2s-tdm: Mark the device active before enabling runtime PM
      https://git.kernel.org/broonie/sound/c/b8b4b5b0bf11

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

