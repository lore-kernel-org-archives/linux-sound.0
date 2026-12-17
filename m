Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591769;
	b=vUSePuUQgB83Fr8cT87Gvg+55B3HiVUwtipw5+k31kvC3bAJX/MhSwDfLmDw7q7llHxP
	 8N+LswP7Ttp0OV4avkBexzedAx/AktRmPGRAJhT8MW/vFpKQXbgA3Jwq0EH92ylMtvnjO
	 4XMiGpRsn3gr7dkTLWxkn9qlasjZH+gyxsmd69r61ZF+Ra0hiLzcIAhqZvWouccnS73oq
	 lGU9mo1fXU2H3oSYGPCyGz1o0DFD9o1GA3VLRe7PZ0gkG1A7azQ0uttHWpPsc35ha7mdf
	 FZl7lDY+t5gsoQxqktlEnEfqWXG3c37SpkVPVod/bnKwk86sR4MJ1BrpLW/s/K3yYgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591769;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=5uQ2+Bvns5fMqQqDN44YWUxJM9IAJiGuRWitA53XfJg=;
	b=ADoI9+6qpKlD5sSSDXIiNl1FrhDiyza2kTZCv+JUVgckVNirm6A30DcXxEaAZwzkkCkJ
	 pN599IUOs/d1vzGbZwFW+Pg7ixgt5Xs3jhClm9e5Nc/pDgLdQl/HJH1ycNVyZmgOSSzCS
	 GuXmAOy/jjqCo7Sk0AlTIxePrbZUwD7/4Aj4CuFQ92tJ31PHRREGgl5b/A+NIMgi/uMWh
	 slgpNbe/+pnWEd1jHVFSiFrYWp10HSIXd4dGbG5T+nKIVQ01ibxOFLQp30FrW7na5JtwG
	 TS7PveAVBD3r4umC1/Mdh6VQJwCQeFfNCjnHsTfeWrawSWxCMmCY4Nyxyd3m+G6r/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C174wmgv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428EF606A32F;
	Fri, 18 Dec 2026 11:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C174wmgv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4911F000D9;
	Fri, 18 Dec 2026 11:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591768;
	bh=5uQ2+Bvns5fMqQqDN44YWUxJM9IAJiGuRWitA53XfJg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=C174wmgvwvaRpvvFCJuja68MdXTQTCQef4qPSGg0WaCBo0hgWH5sV/JqwH/rsK2XS
	 XRMfkQt4HbfTb3/IVVOqQCTfXNZQtqt/qJX89fELJP0rbY8u4d/RWJPw/Hb7I9pxhB
	 B0MKyhj/OYdYuSQed/FGaez+Iv2I3Svq7qzTjMJ5r2SYJU5gZjlL2f4QCdB66aO0eB
	 5y4WkmUDwncDs3cnQTSVqvhtheXh+tt3jDar/U+JSczH4bV/jWJIjdqSmCeL9vDt4V
	 enez/1Zg/Gh1P+Z4Ki39AFpUWOk6DzdmqLNLjPNFtUoquzG+g1njdlQROgrditOgRG
	 M+hLL5/FpePJA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 5C7B438FFC8D;
	Fri, 18 Dec 2026 11:02:37 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, Niranjan H Y <niranjan.hy@ti.com>
Cc: linux-kernel@vger.kernel.org, ckeepax@opensource.cirrus.com, 
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 cezary.rojewski@intel.com, peter.ujfalusi@linux.intel.com, 
 yung-chuan.liao@linux.intel.com, kai.vehmanen@linux.intel.com, 
 pierre-louis.bossart@linux.dev, baojun.xu@ti.com, shenghao-ding@ti.com, 
 sandeepk@ti.com, v-hampiholi@ti.com
In-Reply-To: <20261217064758.6933-1-niranjan.hy@ti.com>
References: <20261217064758.6933-1-niranjan.hy@ti.com>
Subject: Re: [PATCH v3] ASoC: sdca: enforce platform_max in
 sdca_asoc_q78_put_volsw
Message-Id: <179752744280.285774.17251441290658828687.b4-ty@b4>
Date: Thu, 17 Dec 2026 17:10:42 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1136; i=broonie@kernel.org;
 h=from:subject:message-id; bh=XemGQl2Ft/CaouesVtZ6wYsQDuiOOG3Fj7NGu+lyTKs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJVhc6qFCUJZ4vstxJNXnpowvzUn/yyopZuHyuPSzY1B
 dpXHUrpKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwET+8DIyHDKRNPIx2FC77PEC
 fob+P+/5erTPbfZ9yqksaPiCp+EcD8P/vFSjRfc9fv1MNlNsymE9dd9efnFqqVw169O76w5YPF7
 JAAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 17 Dec 2026 12:17:58 +0530, Niranjan H Y wrote:
> ASoC: sdca: enforce platform_max in sdca_asoc_q78_put_volsw

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: sdca: enforce platform_max in sdca_asoc_q78_put_volsw
      https://git.kernel.org/broonie/sound/c/88c5e29a2a2e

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

