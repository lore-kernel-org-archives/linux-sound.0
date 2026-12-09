Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849953;
	b=C1BjdZfjm+CaOQ8lamzivKc8/wEA4w2eFt0eYqwp8UXKzM8BoY/QyaIT2JoaoHK8IE6j
	 uV8FQqLBA93INSuc6BZ7629HNx5LHjuDu6EDlsTOhhvijcVlGbOV4060XlmqdOfaZSk0z
	 8AUjcvpkuqwMRsgzm02RWshIxOU8OI7eA4HAxMFJlWWHgJZjynkNyHZAg6E0CAI+v5/bk
	 ERaEdBAuYpIguz6LVcfKMcYTnMSMet54+niKmrT2YmDvGofY0Ib3A+wvNIzgg6B0w0L81
	 sCQGUHlVymjvb949e6+bEW9wcgLQCWASCVR5FLEZueOVfD44nxpB36sLmHYzwy3UeOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849953;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FbUxL4zPOXJcgF2y/YvSdlctdRIk/RWU6cC7axC2GLk=;
	b=hLGcpRiwOtyvYL0DyfttIxVbA5mXrAdFd/K+ra12OdK5/4KT1mZUk1pAScbp3DhKdTxL
	 SsFqx72UpfUcvt4ol/26rpQ33wpGvvhJC1gqcNP2Sfm/8Ud+nhKhZFXaMRPcG+S/sATy0
	 TXtagFyhnjCcyty8RSqlnk7VEOWu6GZO97xR4jd1B8UfzkpiPqu6ZunarGUtKupnTP06B
	 ExGyjgcbVALi411107nRaEvpLtHJ2R02gFNGGsIbapYOk1cf/XZDCnIzirDeuM6y4wmza
	 ml3CK0GX4LvimSM2lJDlZzH303ZDdk8sweIgOBOLmAlfyut3PMxXYFNDkojT42bHyjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjnGsH2Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22407606A32A;
	Wed,  9 Dec 2026 20:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjnGsH2Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 659591F00A06;
	Wed,  9 Dec 2026 20:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849953;
	bh=FbUxL4zPOXJcgF2y/YvSdlctdRIk/RWU6cC7axC2GLk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SjnGsH2YOc9ZbvlNnSHoetaIgmWHOnCjjfJgW9ahcngyKKTrOwHu3ahnDxEE5dJKt
	 Z+9AwGg7sLYutRsgJfXWPuIxu8YcR7c2BRPC7zdCM0BItkuvnss1ddWm+d6/m7/P/o
	 bKDL8jlew2lrw5CrnRM35IVibej836XV2jTftuxCWMCn12Kow6dtx/4ES0L1VffA+E
	 tfMEAZh9yKt2LO1gbKo0W19ji1qMj/DfVZLFVnkpV4xTs6x1buhUubBk2yxoq6ZPVw
	 /H0MEj1LPoiGh03rxalOj+xsEZIe1GkKm7KLhrwrDS9RQENcvPACYK/kAUMzk4cEkI
	 LNyo22+7KgPKQ==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Devon Openheim <devopenm@proton.me>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Stephan Gerhold <stephan@gerhold.net>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-apq8016-sbc-clk-count-fix-v3-1-5bd10ef1b827@proton.me>
References: <20261209-apq8016-sbc-clk-count-fix-v3-1-5bd10ef1b827@proton.me>
Subject: Re: [PATCH v3] ASoC: qcom: apq8016_sbc: fix mi2s_clk_count leak on
 startup failure
Message-Id: <179683719621.65207.9225522552699048847.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:26:36 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1154; i=broonie@kernel.org;
 h=from:subject:message-id; bh=owMQsicTPxDoqs/PqZPtZue7Pm1Bv+KPEd1EIldUoNg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlD8reF2ur+mx6LcaAuebnOsnZV2LLJ7IoHvxQ8u/cs
 qJ4w7PbO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR0qsM/8uevtArrvqb73Nk
 2gRp+5tyZrtbfzac6Uue1FRw8nhv7W+G/5knn5qtmPDX7idrkvHvNbfMum9MZa6+V/xO7L47z37
 jMGYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 13:04:37 +0100, Devon Openheim wrote:
> ASoC: qcom: apq8016_sbc: fix mi2s_clk_count leak on startup failure

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: qcom: apq8016_sbc: fix mi2s_clk_count leak on startup failure
      https://git.kernel.org/broonie/sound/c/547ca2b714a5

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

