Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648146;
	b=f9HfuAM8jAfoaUzg+98SGFEj6RCLtpHgF21wnJeCGZJleV5jdmedxw6VVkgxHvWsEqM8
	 cjYE/HxL+gv8IEwk11EpRbxezF/2KQZNF0eETI+h242ZCmbk7Nz44E/Qqq2iFmM0q6qXm
	 D27WsflnpRjIAEH5oH3Rp3PRhq51Si1xsEzG0j4RGMD8h4krTEmXXtBaH4W7GlNLauiF+
	 SS8ZCal5XjlfPN6PluaBc0fNZKRljXSe7SbmJs9WYDIABeDGxOW/xvOeYPzstGk8aqrpw
	 wIUeePYdNg5wz5HB2aK4Ue2EpEFXEWbYrWqSYxo56rtCfW+JxxqH8i2mScyv0ruXDKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648146;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cS7nE5khPgBWpOEMOvb4CKGWX5TIR5W21REj6hWcDio=;
	b=ufTEABtnuRyUrN4rRUm3M00qxL5UwC5cfe/BjjuoK+myxJnmA7UPmuuoX5AS2s3b9Tnj
	 TiCGEDSz+z9SY1D3mmdbyTWTouu1Bll1NcT4lf0OGUyNbhoiYq64UVZ+M3L3eEa6g4jON
	 HY4+Dk4IV2HGxGM5QBGtFHny0IpKTLZO46pz7GEFt08D3j7slb1IIRcSliuQR6wk3Zq5i
	 /Z87f/w7L68B6SbYYohX5CE+bZB9FZ2X2852jK+i+5UPQ2BcE+aYJaYVdFd3c5T7rG8E7
	 P4F7PStI83gmKqj1DaClXfDCYr0chUppC5J2C60/T8JyeIpvUo8kzr6pdS3Qoj9Q/4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSq3hDmn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB11606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSq3hDmn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C081F00936;
	Mon,  7 Dec 2026 12:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648145;
	bh=cS7nE5khPgBWpOEMOvb4CKGWX5TIR5W21REj6hWcDio=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SSq3hDmn8xwA0kuIMP+kaLfaoCgn1UKER+o8FavRcDZyvu31wweQ9flqZJr038U1y
	 xidpAigYYgnyaoh7bCs8mCVNR3/i092sAAExzISc3rxRPXZsMHoNxXlZlYix/OZza1
	 7G0qmQfa7lXxEeiFhsIm3RtFY8ajSkvV9rmhkh+lsfhDa8M9/fRFCRpJlxhtIlO802
	 yeWSwqQSqCF5PAOqwY3AKx/w6OdGV2r6ajzm/lNdF6lqIJnCNscd+fgZN63R7oOGEU
	 GioIQa4irDtlK2hCLDmPpRILLJB6JnsiYmk0Cv+ZH50P40Tyctn17JNV2dDu93/n3F
	 mjs4PZ0gf3mWg==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Cosmin-Gabriel Samoila <cosmin.samoila@nxp.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261201021633.1869880-1-shengjiu.wang@oss.nxp.com>
References: <20261201021633.1869880-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: reset prefilter exponent adjustments
Message-Id: <179640852749.164407.10398535910643805186.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:22:07 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1137; i=broonie@kernel.org;
 h=from:subject:message-id; bh=w+UuXysmq2SLpdGrREymhbW5nGtE9KglrjGaPyngk5o=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1pw7/bKpVFFGsTQ/kP+UzNKSM/xfKh/8X7vo4xKfz
 CVuL1UUOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRTFNGhpchVsVHWe7f3CKy
 6fmPhK/TDh3Yx99Zo6rclRwY9nhRVhHDf3fZjxLn3FxfHi9aaC+09KjL9uID0T/utS11y/n7OSD
 ZnwsA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 10:16:32 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_easrc: reset prefilter exponent adjustments

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_easrc: reset prefilter exponent adjustments
      https://git.kernel.org/broonie/sound/c/419ba4ac1315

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

