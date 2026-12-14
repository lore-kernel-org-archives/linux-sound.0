Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270322;
	b=grJqdMKXtelLAmAr0QSWGlyn7oF+lSYZyKyG7Uto/C9PBay3RxUGjo1Ipxs3V7mKV29K
	 9nK9WC7hIp0ExXJ3h5NmDV+PftBrpPn9aTmV2PqvYimQ2b/n+U7MEc3HMMklxLcOlcZRD
	 2OlKSwgfFGhHocglIhFL/pYNUHqrJSypzLiGNupR06oPnEoSGJpZeF6ngGtxK+kPpQlSe
	 JbB9r99qyv9AshJhRdX0//Bv7LkCDZgckE6kxRgMkxP96zBq160M5K3PYI+DFZ4J0iAO9
	 9o2PylYJ3osMNITqHi/mwkaJYovhT1c4VAdEQqf0jC0te2SPVHsUz19bENxEqzd1ckA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270322;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ghy9l3WN9neIqqEBV476Nvxec0aCFuVlWh0T1lbNNYs=;
	b=5KWDica8t5gX6SxJBo1ieE758vYgBqs+jh91jtmI5tt5/GYtTo2CvfrC6G32bH/dEik0
	 1GNorqU27hFxqrLqAJXrD9tXMWL7bi9rUVaS7m9f2a3QEB0aKRCsaUtf3U3E9IbYIqwwS
	 t1iAJ9AsqzDEGOFQMkQAeyl0Pw+pwcxsQfB7RyXB1bB4B9GlxdmGPCNNhonf+3Y215ft9
	 Yq03glEN4JX9+J38TGPlAzkzkQK4w2lDU5ddQy8dFx8gJ/EAvMGRg7x8nqiORknov4rDD
	 QoOfZticwdNvz3s69rXXNDoQpOAYagp/MuhexILYb5w3rjRkUWVLhTzkABPB26AQoYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIkSttRS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFBB606A339;
	Mon, 14 Dec 2026 17:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIkSttRS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A85A1F01564;
	Mon, 14 Dec 2026 17:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270321;
	bh=Ghy9l3WN9neIqqEBV476Nvxec0aCFuVlWh0T1lbNNYs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jIkSttRSyDUItuy9xgCc3AjhBtp2OzTfZhQfsZgQCN3HzlgzjCPGwo/lwWFysFVY3
	 9sghgGWIg5pOLfEYnS/wBE9m4ofINyHGSBWJxQjP0JxdnZ3Cvkm4M4++wzLJSOg3EX
	 7kkVREW2Dh/eXZnJhOdIE0izd8EbkdOE68XACI11D3Dz1WsQgZeP7ftXSWKhSVpLGl
	 g8OwvqtuqIo8M+aCLKFPnQTqUHIu1l1CGHa/OPdDyEX9iIclahJ0OXc0N/Z5F7bOGP
	 PF1I1Q38gsCrIhlJsqd3FV1o3eMHv6bHUsS0ikGPDkFspHqoidKB/lK8zO5rD7+Bva
	 3ghE7iaszd60A==
From: Mark Brown <broonie@kernel.org>
To: Kiseok Jo <kiseok.jo@irondevice.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261213141618.3543611-1-haojiang@stu.pku.edu.cn>
References: <20261213141618.3543611-1-haojiang@stu.pku.edu.cn>
Subject: Re: [PATCH v2] ASoC: sma1307: unregister component in i2c remove
Message-Id: <179726464430.34690.6401485126745694765.b4-ty@b4>
Date: Mon, 14 Dec 2026 16:10:44 +0000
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
 h=from:subject:message-id; bh=OXkJSgG/5s2zzCZtl22SBi96W0uHM7M6TIxY3QXv0vc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVtPW+50xgeSghtUX+wUVu1h3Kc/rf3NvPsuGG2RTby
 RMmc6Xrd5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAil0wY/hn6ahecnH3q44MX
 Ik5+505maW2fei/SdSpDt+yEqga/8CZGhtVJafqOy7t/XH6jKfyw6wlHf2n4C7eFdROzd59MOxf
 NwwwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 13 Dec 2026 22:16:18 +0800, Hao Jiang wrote:
> ASoC: sma1307: unregister component in i2c remove

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: sma1307: unregister component in i2c remove
      https://git.kernel.org/broonie/sound/c/839e7cf9738a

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

