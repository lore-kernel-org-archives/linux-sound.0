Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499151;
	b=NhPbyolQrPSnHVq9jm1bxm5jkigv6CDBQQ2+gAxRoMyaQ11x0OWCmIt4Tlu0O05hynGZ
	 /klQro9FQrzgzlEcCQu8SeNlW8/iDq3U6kIo6UHH/w/nZ2Fck6Lt1kcIwZmgHSnlArIXU
	 2uEbseo1MtnBCh272B22LNlyDq5pO2URLAFDKM5kDYVU/1zq0y3n+UsvetzbmQrO0ry0R
	 daogZ+YFh7XA5dxEemxM+4Cbc0vRXw7eqZVDtYbGAfH6Sep50Ui4xlly/YLeRE8aaGnJ6
	 VsIT8h+0IyQf7+ch9wE8Wh+fa5Am2Vmtl0UZm22Nn+OjDNoiCffg/Ey8pwLyOd04vHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499151;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OjCMYKP4IpQqkq1tkNSV40clWk0qcn+34Fr3j0Svnuc=;
	b=c6zUOo/y+HeC0a9iqjVB45g6aBwo5PkQSD2VxIg4TpoeIY1YDimHwLSGNavbogJpt4YU
	 O5Uk4vLD6fJxGTMPyNQC5J45zepgULKclDQ+n9BSMxQo5YbEEZ18HcvOXFVB2cg+dJHNd
	 /ixKnIEt5LlKtobSgG58TRMrPQ51zeXT0ppMnjhAupfQ0JtiItxMODJNcPPJNqrKuZZI1
	 GOKIS9Xoo99KvcV6kvJ0evYgi+cyfxX2oubEtPxrmvW0uXT27RloVknLK7tD/o81tUlqI
	 0MPdfD+tKKqnSIwC2B6iltrQEVBT1RAUq1NotefBxkJP/3YzGMmJpjp9/lEKVMLmT4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxRb6naW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594B1606A689
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 23:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxRb6naW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7A91F000DA;
	Mon, 28 Dec 2026 23:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499151;
	bh=OjCMYKP4IpQqkq1tkNSV40clWk0qcn+34Fr3j0Svnuc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KxRb6naWz3lnzs/pHkNFk39kIbVXCzx7cn0mODCUkp7Wi6t5J7YUDFF4XkJNckFKc
	 W2yMApAOHeb8qWUoQiZbObLW9bJSZq8btHIgadn4GRA7FYyUTGlVYXtX0FsZYrl4z/
	 jSNZ/kfXx+OButcMA7NvhHQUMpwCcK45py5g5xNeAL0VjdC8vG1AtPD43B5SNEXhTO
	 ini0B3gA2sAKgnYxtPmv4Ch3TuiI03Gd24TbE+Ht3lpF9aoEguP17YQ7fSxlH6QUIv
	 ERZrWCyoAeb0ceACXWw4crpnRk7iG+ryajfI/Vd5vSTOFUMsI3ZDTzucoBmaNf1Pbd
	 DXElyEyNxuPZA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 39C1A43636DF;
	Mon, 28 Dec 2026 23:05:49 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>
Cc: tiwai@suse.de, 13916275206@139.com, perex@perex.cz, lgirdwood@gmail.com, 
 linux-sound@vger.kernel.org, baojun.xu@ti.com, k-lu@ti.com
In-Reply-To: <20261227075928.2057-1-shenghao-ding@ti.com>
References: <20261227075928.2057-1-shenghao-ding@ti.com>
Subject: Re: [PATCH v1] ASoC: tas2781: add ACPI ID TXNW8501 for TAS8501
Message-Id: <179841363881.962067.9393362037765099285.b4-ty@b4>
Date: Sun, 27 Dec 2026 23:20:38 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1113; i=broonie@kernel.org;
 h=from:subject:message-id; bh=rE1ZxjTL2B8y470L06u+DOT90m+rhn07C94UW/79/OA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXvvaPeC7vdPh3E1tFvbKvgrG3fvOqAvrNAZbCz+11
 g9fWR7aUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgInMYGVkWPSB+Xv3Re3Ak7OV
 Mz50feXiywvVir3tuLhu/aRyX7vP3IwML2JV7J8vzagzOWqw1t5XS7Wqr+Voa7VHc2SuZFDlL3s
 WAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 27 Dec 2026 15:59:27 +0800, Shenghao Ding wrote:
> ASoC: tas2781: add ACPI ID TXNW8501 for TAS8501

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: tas2781: add ACPI ID TXNW8501 for TAS8501
      https://git.kernel.org/broonie/sound/c/0fcc51ec7065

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

