Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126768;
	b=G6vqfqORoQ1bCcVfXr3qASu0PXvXqnXFS/rW1jXrje6/Drhnr+qeWQ+CZXV+BewthiBa
	 LwE8uYEBdst1bF2Wq0Vqnb4wWJhjwwsOyRJ2RdxGJAFORcM1ruuHfaLoJ0JyxqDmKm4+6
	 yGOiYO/DyZf3raqIb5eDx8P9YQ0axjKUqfIVWPnbvfXV1t3PBtHgT4xKx7WjP7h77bUcX
	 n0Xm1Lsw7VYxeqZi80RthIOsW4UP+rwI5J/+dlNpkHSDn7HJkVgNVytTYaUN+Nrbhl7IP
	 yglNFNVH/6lM8C56zote9m3bHj+xaRHuvor3WUE7neNNRoEgQGqwghPu4kLFkWyl9Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126768;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KzsFNGCAAOjz4oCGW5LXJQU3563EQS15JgWxp+P3BII=;
	b=Z5L8yg1wBIIfzg5B5M9ZR+7Bs8/DoxHlABKTXQNSWA5xwBOUk+1kp0/QPQJt47YDCguk
	 SH26/d2VX53kaNs5UlxuKx5+PeI7Y8u6OPZuFv6gl72Zzgi2wiCNEL/xkrwLWVJV5evG7
	 QRlCkXYTJYziFeVaJFf4FMosX8gzYd0qWLfYwehFhRVbD7bRjW3i/ndHHcy1/JswPihY6
	 zEZ7gH4w7FBMudFQXC+3clTypo4NiEesJgyUFuGoIbR7Ck4ZRcjHAnCkWLAVpg28WwlBG
	 efO/EUC344hTIU9A5XK2btlH8O6IbAD1Q4zJ47bBhsuR0wcwvWZIXh6U8yIWk9Hwc0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfMYg6fX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D6D606A320;
	Tue,  1 Dec 2026 12:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfMYg6fX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADD731F00930;
	Tue,  1 Dec 2026 12:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126768;
	bh=KzsFNGCAAOjz4oCGW5LXJQU3563EQS15JgWxp+P3BII=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OfMYg6fX1Xm30PsKp8iF4xy73qi0wNd2AcQa0KIW5xqKAsefQmLhVeE7KGdE94S9t
	 0yJpuySlF75mrCc0RErHCRga9a3lxAP1GNevRHNcgM/Cdmwim792NZCBItvOdVrUJ0
	 NHi5gv3uIE+g6rMyqQ0EXHGa7YF5NNlRGaULxmE7JpaorL91ijOVC/CB53rnmMi9yL
	 FIA52hS2dOp1gHJk1SWQ9bfImEDYeHjTnzDR7YxmpkN/IGaeJWpsaDG1wVB6CWzZ52
	 E/pi/d57+GgXIGrJE+BgcEyO/B1rROA+Clzb5sCxyCUTeDVpbzOCeldh6YTvNMWYcP
	 GohZi08CWzSJA==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 shengchao.guo@oss.qualcomm.com, mohammad.rafi.shaik@oss.qualcomm.com, 
 bartosz.golaszewski@oss.qualcomm.com, 
 Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>, 
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130100228.3121617-1-zhangfei.gao@oss.qualcomm.com>
References: <20261130100228.3121617-1-zhangfei.gao@oss.qualcomm.com>
Subject: Re: [PATCH v6] ASoC: qcom: audioreach: support multichannel PCM
 formats
Message-Id: <179606506248.253439.14113232661609744836.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:57:42 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1130; i=broonie@kernel.org;
 h=from:subject:message-id; bh=nx0DfBxQOffpOh7ap1TD2b0/4r6ST3uDqFEpM7pP//4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5dqhNi3C9/eU5h3bEw9Qlx2sVuydVFZ6ubp/61Jk5Z
 KPs3aKzHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiIiy7Df4e0qYobT7pndqz+
 NDtN8pHDxLc1MjHnD9pVVf/wm9rc8pXhf/X3TqOO03WPix+G1LzdoxU0sYONn4EtVcDlyyqVQ08
 esAIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 18:02:28 +0800, Zhangfei Gao wrote:
> ASoC: qcom: audioreach: support multichannel PCM formats

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: qcom: audioreach: support multichannel PCM formats
      https://git.kernel.org/broonie/sound/c/c3409cbf70ac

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

