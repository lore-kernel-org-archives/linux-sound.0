Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499149;
	b=ha2ZpydVnOFsxjbGjAlW7cPiO9uNVbmDit9HrlXzZ3iwFOsj4ye/VuIiJaX05FZELEN7
	 rd5E1QnlINSPKosHKjgHNN5y56CMTKZKsLl+362No2Hmff7Y3s87KB85KfGMyUY6o6foP
	 jmNHiqlxJvaF+PbhJkhE5JlBrGcjkLttjsp1HQrlBVCF6UFO4VNytytQM84bQJkyIqY7G
	 3Tsl2ntKFkLggrCPPevNRoRtUieU0V6+uQqvrD0Z5OQEZqSVzohZooWDA8EkKEtscEHYw
	 B7G7vxVWebjn5wDXbMgzN3Pn8FXxs1tzmyKyfF1scPa/v9NQy3g90rPpzg4vByrGzNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499149;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=aXXPAFfzvm3LNrkiZkRXtdKTTeekx64V1f+OaSPqXps=;
	b=EaK8/hlAMG5q5wJIpp73SjeLjL8ak8Xbyn0cQ1nnV/ZK4fURVuuenhXhBp8E4mFbbTpS
	 H85Ta+JscvAGLKEYUh3vB24fdKzLAAPzkoLaSSfaL3MpdywrhN5oeUP4qV32Wf/oXi3Xs
	 Hb/S3P11R+OHg7dwC3eJTrpoKH1CGhJa53ZF1FFg2fNSP3BtPLaSWAqkhIPCfp7G+iYIQ
	 pukCTuovS+SYAbvamCngVuyus9YftWeHyvtMPGEOnu2hobiyjz5GJBYfvYjZ0GjAE58Pc
	 0IaqOVC1ovLIarcYPzvDK7MORigFy0A+hZFiNTTsNUPYlkpuTbc4qKEK5jdrfz7JwKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mjy7k11z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134E4606A684;
	Mon, 28 Dec 2026 23:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mjy7k11z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A778C1F000DE;
	Mon, 28 Dec 2026 23:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499148;
	bh=aXXPAFfzvm3LNrkiZkRXtdKTTeekx64V1f+OaSPqXps=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Mjy7k11zByO9NIocshPP+0BSBdqZyYlI/puDjbFVci4zx13Fg2hPxhqvb7QxqJKMT
	 4xsBBKq4mrv1A2Eh12zaFHF911ODY5qhAIQ4HiF9Rqd7VKUuGCryEeBOJxIH2R19uy
	 dUcHFfioNT3EUkKOJlyFiQd95yD4CDsyj+XitQRI4G5SEpiuua/P4Vl2k5SSW1OnAZ
	 R1+c7tx9IwXvqB+T+Av1rlD+sQu6uzBy0NTXin90NErIy/qg1pdF79GbcNfEcRA+Eo
	 laopz6CSGXlYXwDLXlrAl+vXYJRRKL5rIcADeJPNi7VymG6kZ4tJiUDvwmdbJ+gDGn
	 gHXMQ2s+H3fGw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id DD7CB43636A3;
	Mon, 28 Dec 2026 23:05:46 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Yun Wang <arsenova@a7snv.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Parsa Jafari <hi@parsaj.dev>
In-Reply-To: <20261224185637.4131275-1-arsenova@a7snv.com>
References: <20261224185637.4131275-1-arsenova@a7snv.com>
Subject: Re: [PATCH] ASoC: codecs: wcd939x: Use gpiod_set_value_cansleep()
 for the reset GPIO
Message-Id: <179833241511.962067.11295007666995037111.b4-ty@b4>
Date: Sun, 27 Dec 2026 00:46:55 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1158; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EnMGCqOPbpW0aNFFAJq4Ae7Bgz1tjO4Yw8Ekex1UjRI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXns1KD8pn8h2+H2D+p+6a/M2WWhkPTizcvKzpOPqu
 37tMw317ChlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBELLcz/M/4cPGEVtZ78YNF
 mxwqDMTr3T+tOLFVJu6m9M1lD/69bbrMyLCDscFqZ0xQcLqZxAO2c/2Bcxb+8vjXfqzvR+f6m2/
 DT7IDAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 24 Dec 2026 18:56:43 +0000, Yun Wang wrote:
> ASoC: codecs: wcd939x: Use gpiod_set_value_cansleep() for the reset GPIO

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: wcd939x: Use gpiod_set_value_cansleep() for the reset GPIO
      https://git.kernel.org/broonie/sound/c/fe9b5bad5c7f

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

