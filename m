Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850769;
	b=QDNndAqffspUVMh9ObMcneQ0ij0QdLbKeFkigoCgWrjYonJcxU+997m2MtAVl4+m+djy
	 Wa1zbI2Kc4uI9X9VdvBD68xSBR2jkNX1SOiJ8Vtw8muNDGVRdq6cX41KX3yRQUxsn9yIG
	 wBI3dUiJvzntQOaJGBXGtOl3x1HYozwUO9RGg5nAid+ey2o1tVaoxk6JaMK+7v9EB2F5X
	 F4eg/W0LU0pBZSOVIWkcC069YZvEuC/K4q2R/XPVLDfDsXDn3sNcZYb7eIXqMba5jAcn+
	 GU9IDvsyxd+mgQ0lRm7xiLa1hxIqDJg3bQ9vNz4CfJS5yPbO7l+7m5GjnVG7SlW2Zvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850769;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fhzwgj49uoz7UCpEuLhltHZsBMr+lCsu5IIGYQGCmfY=;
	b=H6ODSWMhsMUdMjlWBIyQVZw6ttL01rO0NSJzriykW5d8cRhbfsNBu4DPrT6EcTZbANrx
	 /xGey0hMnlGWAnoLLSE1eSTcnr99I21p8oOZ5Zi8EXWO1bsUhKyHnVgf3JIYAsWn8ON0M
	 aR4+ZVu48IbgHsa9i6tq+cUcKIddbaF7XMs/T4aM2qlfz+eZ5Fcvne/azDLxu0RcG6gpa
	 8e0af3f4ktybXxFsVqwrCgBOS9FE/m6zGU1hMcwuWMjg+UtDoR3Yj3tO58qH/bnimyGAJ
	 dphLzUrundbxotWv10DkDqcSxQKJPnxhMckJARjFQ/dxtA07+l1Jw7LpFcq7yqrMXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAtX6s8a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35377606A31A
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 21:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAtX6s8a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4738B1F0092B;
	Wed,  9 Dec 2026 21:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850768;
	bh=fhzwgj49uoz7UCpEuLhltHZsBMr+lCsu5IIGYQGCmfY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NAtX6s8acUQn764WvWcVp5Z9S78TUvTFsoyeC6BYRHU+0uLrXFg3UVYWa07S5CrU3
	 6nonnjhFciVEDCTbu5jmY9jPffk/tjsLvKdxgYtPpCfdvNE2clGV3WoHqemUY7D+nx
	 TSqEUXiE+745uaWZa/dQOn5Y/Dl7YUlVArCpFUh0HHdYI1ubKZH5f5/fiQQ5Awaetn
	 Lg01r2Tc1TA6E94EgnDZG2sPygbmaQXiPhF3e/rSUj1rqnqVoUTjOGiBq5MSvPMaOz
	 qjYRwsskB4kfB1NHY/yNoBKZSnjAcGHc+T49KBLJzeb2FaONgINizYIBEOLqJjnjo6
	 LAD45B6HmFPvQ==
From: Mark Brown <broonie@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>
Cc: tiwai@suse.de, 13916275206@139.com, perex@perex.cz, lgirdwood@gmail.com, 
 linux-sound@vger.kernel.org, baojun.xu@ti.com, k-lu@ti.com
In-Reply-To: <20261209120843.810-1-shenghao-ding@ti.com>
References: <20261209120843.810-1-shenghao-ding@ti.com>
Subject: Re: [PATCH v1] ASoC: tas2781: Fix wrong config count used in fw
 header parsing
Message-Id: <179683760803.65207.10264940401916848548.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:33:28 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1145; i=broonie@kernel.org;
 h=from:subject:message-id; bh=SCjHc7HskX5T5q8zKmDZLGNsmddR7qsng68yOAEB0mg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlj/iWW0z5NyvtgN1SdoP27jnHTjx7Y2I84c+2I2ULv
 r9cIS64saOUhUGMi0FWTJElLov7ZX3J6zV8Bxe2wcxhZQIZwsDFKQATeSfJyPDGMCX8sWfgv9Qm
 ni2ykk+//oyu5Ao2/n/c8vUbX6GaTzmMDB2yHwXEFP/I6E88ExRpOe/RvEeVdsUsD03n1qj9yFH
 9xAwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 20:08:43 +0800, Shenghao Ding wrote:
> ASoC: tas2781: Fix wrong config count used in fw header parsing

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: tas2781: Fix wrong config count used in fw header parsing
      https://git.kernel.org/broonie/sound/c/3bb8ef711929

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

