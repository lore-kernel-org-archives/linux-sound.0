Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662285;
	b=TZGDpWkA4i9jrkmCUupQSN2BWiNzFofmti0QifRQhoQ/6vwP7nNl7EXPafbWYZL0b1BX
	 wuBnseV+m9Jg3N6MwLWw+sFu53AB4btpO2/IdKZ+pruHod9eBfqJ3eFBnPxIgle8okA2W
	 qBFrB/63xRPDHLDKdS7uEd5u10RpvWpDuS2khXM7t/9KmMpKMthVTQbBdQ7f3e+X7JZQ1
	 k+0KC+7yrjH5LjZtKt53L2JKpC07fTKS6TMD+Q2pQ9U4UTVgMnab8OhM+cq858WXRynh7
	 JiejDRUZVP4pNnRTg2Irig1Om2TDdV2iVc5YmSN7MHfcbb+bnSUBmZlpd3KxdXYASiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662285;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dzTKDLhMbMpesDZnOE8mV6Ui+ZJqWKEQf8e3xRyYvBk=;
	b=sEgJekUO5HVBdGIiHB42oJjxSTxd9YaNiy71rq8hwOGF3o58rwOkt+d6KE+eOqlFO5uR
	 Q7+usi9/8lp3+2ZVmA0mCDuQmluzIoUONMt36ByvLNyiwB9bXrMH9aallvFNrBniiaNGy
	 HzdFOmh9E45LKkeVlj5xVSFCq+EraFOrvi0NOzSdfPxDoxMgh5XcCNp1NZ4b/qPrOQTxl
	 QedZok4/RDQn1XF3Mg+Obx48aYhjhLPmuGTqPemmurgH9XTqoIG+elu0dAMoZi4z0XFoJ
	 eJBbfLw/Y3/3vrXgYzLq4v4+YZsYN+CaQfbpeDDTenHJ+ut+IdAXHhKER3yX4ThkJFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yrp6U6E/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49817606A31D;
	Mon,  7 Dec 2026 16:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrp6U6E/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7A1F1F00936;
	Mon,  7 Dec 2026 16:51:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662285;
	bh=dzTKDLhMbMpesDZnOE8mV6Ui+ZJqWKEQf8e3xRyYvBk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Yrp6U6E/+r3iGyCgPc+DJok/6PxfVbrWOCqwz04A2Z3IkUmHm7BEAu8eR6j5uIBrP
	 nFa0LR4nZZ4JSwpqEKDfoLvZ0dlk4JC8euPk9wVzAVKbCZEmsAHp9UFBYUlDXkbIsC
	 bVk81WqxJrT6zb/R89iAJOqzg000/m3M2n7a/Mar7wAdvgxo0q0CTJz72IkfeI8OeP
	 bvGsY9SwiY//ruEZqVjYpPOcoyymH7l550A2UEG+ZU5vy/qafNnluYwicq1c0tA+6G
	 tbqxkwqq7E6LkrfzVLacOnPPbKzzRw9sxANOSkr3IrVsNVpDZoqZRX/U9SsyAuK2AH
	 yOQhY0N+pYCwQ==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com>
References: <20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com>
Subject: Re: [PATCH] ASoC: qcom: audioreach: Fix payload_size in
 audioreach_shmem_set_media_format()
Message-Id: <179665521978.222727.288000597620839454.b4-ty@b4>
Date: Mon, 07 Dec 2026 14:53:39 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1181; i=broonie@kernel.org;
 h=from:subject:message-id; bh=zLy5DI5K3ckm3jRboxj3kqfz9YNhY43EA/IvLat/GMY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFnnC2bqvaPeEdz5nCBjsmmT9115v4P/fGLLvveVFr6
 67Jn85P6ChlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBE0sMZfjImVbSe2i64+MGB
 vbFuW0VXP3UL4nw8863q5pRrSoFCskKMDK1tMvcmdR65x73EqHvCtO9rV6ukvvgU+vtsD0+OjL2
 jJSsA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 06 Dec 2026 19:52:50 +0100, Lorenzo Golluscio wrote:
> ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()
      https://git.kernel.org/broonie/sound/c/394e1d6c5ede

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

