Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309955;
	b=1oXQkA38iGjrLG/RRuOMm2tzdGnaFa1pQQ5nWvWoK6LLxcsrttLZekqIjwtnNXP4DUQH
	 WH3BRhNptwMOz5zIvBgixhY6ItOLbbPEB6fo8lWPaA2WMf3ZRipv2eGwjeiG4+lNzAEMp
	 2gNMesSfK0nB0PGu85k7WLxhvD+pubPWjFUQMd0fB6VDv97KT9T6JzxF2/azUfOL6cdES
	 zrJFmAllrJp0bhwHTk29ximM/WQxQ3wHjshDLLuxwPJnnqmb8cK4MzVtNex2PdIB0MC+e
	 2szpNjHaa45Tz1LhdAz/nMlz6dj/awD+8qyn6mE43V3IhSjU/Q8+m2+TEt8HgfSymIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309955;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=S8/M6RoJn29qs5OUVt7dQQZr3ORwc8Au8dw19mHWGj8=;
	b=zMmcbQkIdQsvRKIfL5hqKpno+4V1z04d2zmRL8Vj45PJDJoS0B1c5MQ+B0h7+akL76VB
	 A6BCPkHul3nqH10xWfg/itfgzFyNlo1MtPZ6MDHOik6Fap1Mpymfor/U6hVGRph2+aZtq
	 bNrhJ8q/5S5wZHX5LHOlBr9+I7OYvuX4Dn31DSRwDUpw5SZzivfjCONbupunqYOw4a7B0
	 P2fYamKiZWCDMkYga5C75KTSeTaB92fTomdkteFxjbCAlhw4utooZYCYUMye8OkOWYAHu
	 0SxpPNqSoDM3CjebfQAoPmOzGcLjaJ+8OgRK9XsMsqv0CwJbRoXK97sKagcpVwUaw7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfdJERfl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDED606A691
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 14:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfdJERfl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FA711F0092B;
	Thu,  3 Dec 2026 14:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309955;
	bh=S8/M6RoJn29qs5OUVt7dQQZr3ORwc8Au8dw19mHWGj8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=RfdJERflx2+/wV7VCNDRBdfuThBEE5tm28YRDYihWBSaMWPlcYymbsnFG0nV8W69f
	 XuaBuiONz1OnNh0kVnb021CoGaqtLAT8O3AMOUKMM3A2wlHsqSM2DgOxdd3Bc6J+I3
	 NxPD5d2YgWkODmntanIz8oEVPZUAX5iuNFtmBqnslfAaNcGH1XWBJ11d408/ZfV4tq
	 CjS4PRlLj5dusdQXyYxBqj+Y8bnb4JOBO35ylLa88QRoDsmifANmt1o6xYY83jvsqw
	 qI8PvMpzY2/x3fjbqXeO0ofypFr6LihZjZuYbCJBQnYnJvq4l8Hexejl3Rz5tP4CLZ
	 B2mk43ITCZ8dA==
From: Mark Brown <broonie@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>
Cc: tiwai@suse.de, 13916275206@139.com, perex@perex.cz, lgirdwood@gmail.com, 
 linux-sound@vger.kernel.org, baojun.xu@ti.com, k-lu@ti.com
In-Reply-To: <20261130060944.760-1-shenghao-ding@ti.com>
References: <20261130060944.760-1-shenghao-ding@ti.com>
Subject: Re: [PATCH v2] ASoC: tas2781: read TAS2573 status registers by
 entry length
Message-Id: <179630550049.72655.13375907777480579688.b4-ty@b4>
Date: Thu, 03 Dec 2026 13:45:00 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1139; i=broonie@kernel.org;
 h=from:subject:message-id; bh=vQuj/Y15zj7w86P5Fyfkeurb3VZxbQRwrOoUZb6s4JM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFm/fbLYr5Zlr3Zt3jp10XYkOU9gX1uq1UNJu5ZmO4l
 sr3uQt8O0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjAR65kM/8xs571YeNY7hHNe
 YfYp9/dvJpzi7XPd8FB1ZtztDf8C5rAxMkz5GvNoXT+vyA8X7f/NZny1S/W/yTYWu8zpZpmr0nB
 uMg8A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 14:09:44 +0800, Shenghao Ding wrote:
> ASoC: tas2781: read TAS2573 status registers by entry length

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: tas2781: read TAS2573 status registers by entry length
      https://git.kernel.org/broonie/sound/c/693643ea8035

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

