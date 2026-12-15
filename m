Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417297;
	b=0VicZG5wpzu/1zhFEhQSBqDKk3Jhyr+6T60fWaGrzp5Twhz/FpR+nL7LLYo+mKnjYQ2Z
	 Xo++lyjPjwbCU5qdTF29xjkNFDGpi4k/6vZDbLDKoNyrmiprzuTNCZotxhbggsZZ+Knmq
	 Ie97S6k9Dfijf/yma9+NL9NTGuIs1WJspfcYaMDHoNGCd+myv7bVJXecnyGXokaI02OLH
	 A0PnDx11542IUt7H0yfITNHYs93n7mdlKwYG9TkaMyS3k6SqLf473H5lGirBMyeRMsIul
	 MchJWSf6AKVHT0yMOA2msge80NPDBwVNfE1Qtf1oBk7PqM50m5sewPWiGycat8Sm9fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417297;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=78i6G2762Q2kCzNAYXprwqidNauq6Z5OW6QrQLwu+W0=;
	b=2zqOzNnpgWqFSu2xL31U8SPoz6MM0D3+toaHyp9Llfjazl65Neh3ihlq8j2nagXMvpgC
	 iSewWDObmtSwjmDlReyLzNtBFE0R19QMWYh74kjB0DgULPoqs2Cf/uHDVBTPbK+4B8QFM
	 xMK6fcP32mCYfrU92TLzsGSpbU048GGs3yPp4QqQSTZjte4j6wML7QM6AEFgoa094KFMI
	 sZieGzLLZdPS+ysOA5MaKYzmg/8OUXl2EOAB7hsKcY+6WwHzyMuFKAQldcF1JC9qCXSRT
	 N3fK/hScvrbdd0Q2MjAsTbeV0En6BAjMkamx2UKBOytO+TItBVNITyXQUk7S1YSd8ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3oYjsmp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78242606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 10:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3oYjsmp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DD411F00936;
	Wed, 16 Dec 2026 10:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417297;
	bh=78i6G2762Q2kCzNAYXprwqidNauq6Z5OW6QrQLwu+W0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=L3oYjsmpTOQ/q6wtPTvGdJmSOeQl+yyQqYXK+N5QfGpZgfWchqZ9vvs3t4B/TVS2V
	 +NuqymQ7/EpWR+5F2awiJvrRezNyv0Ufw+Y+hJ2pquFhTfeDvbhpIihyf4F6JINWmS
	 aKNvbWUGmnOySqZu1+E3XGP7fbTbKi/H3LZIosjRLn7fHrQhnmYHKQbDo+pz1GD3p8
	 IdaV0EyJCxKiQlMAfS7QRwhwPg7cuThZez8aF9IoRRTFuTL/urO1zCDFhXBeOdiYhp
	 a50C5t1IwvR5JEVArUf5ZITlnZi2iMJRIZyeIS6NDXmmjsszsc0h3p0PRcIOg5SKPs
	 N+UpOoHuWSRyg==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Shengjiu Wang <shengjiu.wang@gmail.com>, 
 Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 Nicolin Chen <nicoleotsuka@gmail.com>, 
 Chancel Liu <chancel.liu@oss.nxp.com>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chancel Liu <chancel.liu@nxp.com>
In-Reply-To: <20261210-for-next-v1-1-b084a86ce982@nxp.com>
References: <20261210-for-next-v1-1-b084a86ce982@nxp.com>
Subject: Re: [PATCH] ASoC: fsl_rpmsg: Add sample rate constraints
Message-Id: <179735201698.5619.543535482082422003.b4-ty@b4>
Date: Tue, 15 Dec 2026 16:26:56 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1105; i=broonie@kernel.org;
 h=from:subject:message-id; bh=2ivWO+w+Zs8R7F1lBlEW0bpJNJuIc8fnjtnqSYTskq8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMn1nOYfPqji43UQ8IJFJ6jPfJ5+9h2z3/zeeXObWy
 vXcSnhORykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACbygZ2RYWmOrvuzLDXR8O+M
 zL/jRWe+Wly34dBBsfwALuG7PXbncxj+e9R/ma0dG5SsJ7ZlikGN3/WpHeEmvO8ju/SOpxscs5/
 JCQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 10 Dec 2026 15:07:28 +0900, Chancel Liu wrote:
> ASoC: fsl_rpmsg: Add sample rate constraints

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_rpmsg: Add sample rate constraints
      https://git.kernel.org/broonie/sound/c/d417d36dc929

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

