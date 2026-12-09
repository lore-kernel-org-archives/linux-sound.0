Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850970;
	b=VEt/0bWxL9UCPEAKzyOKSk9S9V48lbS/xpK7K4lpXfdb5dUC8YNx4bTn5ccvnfLSHZJ9
	 4IElBjofJ79bgXbVPWFq+sfHDM2W4v3mH0idxrI7qXcdRKW/g/08u745kYaUAan0fp7V1
	 Iq6WFhHqvPavDoi6wllA38dUIBdnCXpH79/wnNKXmKnqJ9/NfKFalRkgW9lXOlZff4KSw
	 3T4Hqr1NUatgrVsv88dVLFQ9dhtz2UF9zIhu+JQwwyzC/5EM35FzUpVr8ed/rhf+8Oyyf
	 roP5n7WBhoC7Vlo0xynOpEdUCxBaZeDN3kJziGwXeN8R/bPcXMH5Z75r3HjRjV7MzpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850970;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=H3dBQ2Cig5YF0Vhy1DxxI+C/gbAJrjYnSiftRG4xDkE=;
	b=3dmGVuxdsv78wJGu4HJKhX8G6Ed04jWsjIu1WQTIypbl3hFH/PGocKWeWvhxlrhiTaeH
	 cN77OSs6RHNCmaqnJh2cUW3eoNxfgKy/ra3enNMyd91RpLTR7OiGghCA+DJ5y83FDBnz4
	 4GsEWZIYzQA8VQFTCVncCtmNrCXqqkxD0rGeJVUsSOaLNn+VriMazTqVU5Ns6lHENxRHy
	 FYITiw+ek9p/t2hAfvEX1Bd3+DciCFQOiQGcKlfUJStO5SjVzr0UTPPhvYppiBxSTHx/8
	 64fPxhFTuU0BvaiDydNRTRtk9nZhjjtAp7+gmOS5BeRo70fuSWEOLgfWKJFXk7OkLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3iDNMmY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFBC606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 21:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3iDNMmY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D456A1F00936;
	Wed,  9 Dec 2026 21:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850970;
	bh=H3dBQ2Cig5YF0Vhy1DxxI+C/gbAJrjYnSiftRG4xDkE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=S3iDNMmYmu7SXij2+C1V6+IqCA/r6IVApEOG0M3eAi5ejZMu4gIQru/P7R6oWfmCg
	 bC/k9JNzRCXEQWL+Ozh/b3p4QhKTjqSWtHZk/YXzd17vIJdKJYcprwdJbu5ycPlzpS
	 RCqklI8qEvoP5o91GHpEZxFOlfVmTUz54V/iCsI1UkYuyWLN8k0LP3t7u65r7v4rYm
	 04Ghez0+xWlNRMeE7+zChNnIlRS9CK6ARCu0rkYNiU2aXgtlNbpySDp7TNoPoUSyGJ
	 VlJruDNFqGC26LbWC8l3mf1yhdu0SizZnb5jL//ZRLlsIeRv3NabhLhh7TS4E5LnGY
	 4RmRN60j24apA==
From: Mark Brown <broonie@kernel.org>
To: Cezary Rojewski <cezary.rojewski@intel.com>, 
 Liam Girdwood <liam.r.girdwood@linux.intel.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans de Goede <hansg@kernel.org>, Sungwoo Kim <iam@sung-woo.kim>
Cc: Dave Tian <daveti@purdue.edu>, linux-sound@vger.kernel.org
In-Reply-To: <20261208222517.2989727-2-iam@sung-woo.kim>
References: <20261208222517.2989727-2-iam@sung-woo.kim>
Subject: Re: [PATCH] ASoC: Intel: sof_es8336: Fix missing GPIO mapping
 terminator
Message-Id: <179683912257.65207.6288165425768860879.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:58:42 +0000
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
 h=from:subject:message-id; bh=ts7kYWIQAmUzlAp77y/EhLGjkR1pAqX8fbNcXJYBnQY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlj4rd1PxRxv+m6tBX3qaX9zbP/R6oW+b/0+nilps65
 3OfnpwU2FHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJaGQyMnx2ZMzVunSv7uqe
 DzInr7iJFyUp33dXVzhonXScbU/vLV1GhvZkX/XZH0vn6baqNPw3by+M9FK3SQg7L3f82jQrMeH
 PvAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 08 Dec 2026 17:25:17 -0500, Sungwoo Kim wrote:
> ASoC: Intel: sof_es8336: Fix missing GPIO mapping terminator

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: Intel: sof_es8336: Fix missing GPIO mapping terminator
      https://git.kernel.org/broonie/sound/c/74232ebbee5a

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

