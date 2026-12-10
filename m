Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924047;
	b=BeAmlyBaoCK/KgeT1CQUkx2ET6BVUvUgGMl3Ng2Yy78Z0FDQeL5LWGQBSucJueQ7O4jG
	 xyMpFCjVi2GqHW/TM0yKTebpFIDTAzXO+/SDNi88sK3HO0eK84DdjSiE3scK9CTLoPpwv
	 uq7zjKPJ8WdD+uxN4Qvx5Rt1fyKytpzB0LnOqTNnaPZ4g0BKU0Ygk/sHqrZOvaPyBVlg1
	 +OzuhN4Zao1pgdk5VLsGUXQ1mO0w5xLIhc5IdWnOUQgYbcbEN03LYI7FfkF2MaUqXV/fW
	 3ZgEWj9uHoHR0LA4+JNFTesvyTCWHFpeJacArUbhdbZdMnmkOU2wXyK2vSwi4+Biq6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924047;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=C28VsdGuaHINOF74FOGBYrfIRMiuJaakq5E1qEnETfs=;
	b=ioSkW4TXLJsCHTsq3qrUaFeIcGTE8MWn6bpwn8mB8z/EhebzReTvBukS2l04ceJdiEWR
	 tr4Y6gUg7c1MAzXiNh5vU675BggUqHHKxsOLXl067uqpbDJ/G0AzebSma4YcrVGgAMIMc
	 +EPSvlCXrpvsZHj0yybPn9+NYgY6S+DLybKyXmTTW50N0D5vqOvM6DPB8BXX6f4WZQ0S3
	 1yGIPDJELV3jg3T77O7nxZ3CT2oOIUv71sxiZFPBtMwNyomZxlCJ3t6MoR9AYPsngW9CL
	 qIu+C/NgAPQCpqmCVlHQfLgBVXQmDOsDDLYlAYInISpGI2zN2+buvVizO+qr5RkbJAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nskRA2IW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C81606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 17:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nskRA2IW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5581F0092B;
	Thu, 10 Dec 2026 17:34:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924047;
	bh=C28VsdGuaHINOF74FOGBYrfIRMiuJaakq5E1qEnETfs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=nskRA2IWucdSA/AR7IjTdbuJNLgQaJQgoPwysBsBsazMRRMQjg7LnNxRkB7wVbqe6
	 /B6BEpuNfYE098Qkm8PT8dtRvO9zorwFaYjYzIyO3EwlK53ZtaK2TDfqQ4BWL+n1/u
	 S9vyD9IBdb7ovQ1rr9u6DlxM6KHekhRMFEGfir2HXaHAhc6VFBCvuH/J2ArESEFuhx
	 mZ1dfj2Hnv7YYABPvcK9FPvM543QY9wD0t2dF42U6+ui/4NZfqBJiLiwkqXeKqNhMz
	 prYczyjsmt7Xi/Hf0KJNWy5xKvdo8FHpXHCYr1kdAzEa3mdJtH8si/77D8BXQABZOJ
	 kcYuZb0pvHFlA==
From: Mark Brown <broonie@kernel.org>
To: tiwai@suse.de, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: linux-sound@vger.kernel.org, bard.liao@intel.com, 
 peter.ujfalusi@linux.intel.com
In-Reply-To: <20261210055324.3908422-1-yung-chuan.liao@linux.intel.com>
References: <20261210055324.3908422-1-yung-chuan.liao@linux.intel.com>
Subject: Re: [PATCH] ASoC: Intel: sof_sdw: Add quirk for HP OMEN 16 board
 8A4D
Message-Id: <179691434458.176092.3711724951786634990.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:52:24 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1129; i=broonie@kernel.org;
 h=from:subject:message-id; bh=6oLGGzRqdzeesNoLBBd000U5SA6yNOlV5plhYQDQFJE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlHvWUJp88e+CU/rX0lHBJyQOvVrx8cF+j5Wi1WlkG6
 /8b5dONO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjARv3cM/3Tez2nymS7H/V5n
 auvs1XpfatsMLO6v4c3d9K7NU2jZ4lqGP/yLHix7fEn2g6+cr4/7nOWSrrrL1H2D+f5/cS/UmDj
 ViAcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 10 Dec 2026 13:53:24 +0800, Bard Liao wrote:
> ASoC: Intel: sof_sdw: Add quirk for HP OMEN 16 board 8A4D

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: Intel: sof_sdw: Add quirk for HP OMEN 16 board 8A4D
      https://git.kernel.org/broonie/sound/c/2a1196d87f69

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

