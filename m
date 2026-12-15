Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416815;
	b=acai6+9iniVHj76FlowJ6Z3F24l7EkHO+ohKakMl4IFp1sFsnyrUNX/WBjjIMlVqzzq0
	 rA9kTw90fBwebvsWOCbzwYwoPuIwME4pRwXXegrgPKM9PBMaqlBPNm+schatDXxNAIwEx
	 Khgsr70t2FmQGeCU3wDemWUb7Vqr/8FSnqJ9DjX8lOVJEIm+YWLClfSigcSerBuVmUMWm
	 eWm+pVDN/CQcW+HfcbBPLcEHDizKU9ordPsyqMfn68icEC3trR/d95egQYv3CxRIW8bm2
	 QGtDMH/bxxnqLmttQsgtrD1kQJya8e3gqTWwbAdcbgCLRE3+6QMlBFmV8itPlJ4ecHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416815;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rz7f+Kbkm4ZTob6qCwUL6+yeeMNkgLLl8kMaR/Bcj8Q=;
	b=kGqmnrh6mysiZrmqPnvwH/iMdhkSbVU269S38kqDv2UEnAV3DsrQVGTRhRroql88VWLF
	 3cz/CKdS2VoBlXkI1/6QaqaOAt1FNKb5yWqF5BJoodfAXNxYGSZ/hU14P9VLs2TdvAKus
	 XzHgNPNz4PsB3Q4X+JJMGwHBmXzKsYvaeaVubiTOjL5VDRm2ZCN3Kx27uWyyYzk3xHjn+
	 KvzOf80SCQ5GKMC03lYn9lEGSLW3mWwHXVvHjTn57gbPXta6neqiDczURBoWpWKAP87lq
	 TpsbcbqFx4SBdaF2uO2bVc2rju/31yQHaVxAsAP2KACJjZVXe4eDDCOKxJ4KwtAPfXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DugwpjTN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0E4606A32D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 10:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DugwpjTN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F40311F01566;
	Wed, 16 Dec 2026 10:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416815;
	bh=rz7f+Kbkm4ZTob6qCwUL6+yeeMNkgLLl8kMaR/Bcj8Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DugwpjTN8Qw1W5M0w5Ti5R/A/Tj8haBpEfkqsKRrpm5aRjsG/Xj33PpCI1LenJxLW
	 E9ZnHbIAtBk1He34Kv3FSIruWeYZs2GTV6b6i6hDZ7VXibHRLluk4MdIaSJvcBnsso
	 2DqU1d/LQ4C+fD0TjQwzo8oVnbHwQ0JvJ0EtGvNLcGzXVEiKRpsVuARbwVBLeWIb+G
	 wrJ8GtSEMHMZMoAgN92bsLUQdfedjSaaNTWpm5GJNWbTR6G0hzT6KSeHuoUowlStP3
	 8JIQ4/wiuSlGYn1W53sWoajANn+1bo4Z71jlYLtNNbSau6xmBbuiEGTRtskGWU95LL
	 YJwHsJpQRD/Mg==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, shengjiu.wang@gmail.com, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261215084609.3027340-1-shengjiu.wang@oss.nxp.com>
References: <20261215084609.3027340-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: ak4458: Balance shared reset on register sync
 failure
Message-Id: <179734964893.5619.17201508053893523171.b4-ty@b4>
Date: Tue, 15 Dec 2026 15:47:28 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=broonie@kernel.org;
 h=from:subject:message-id; bh=uH3j+b0/S2S70EIpS3UETgF4tLJ6D1iOj9wDxXsZG5Q=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKV0nMMHFlmCulH3twTJGlTem5B7mu2S83h60r5et755
 C7bt7Ono5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABM5F8/I8P5auP2kU8/vFjHv
 eSC8wqHH9+zKa9ozVilNLNAwTfu+8TAjQ+N1FoM7GyS4Ts3eKFo/W2vmvIB3e1Ui6jgLH1Y/qHL
 6zQ0A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 15 Dec 2026 16:46:09 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: ak4458: Balance shared reset on register sync failure

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: ak4458: Balance shared reset on register sync failure
      https://git.kernel.org/broonie/sound/c/06c4bc39d6c1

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

