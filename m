Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743972;
	b=l0Ubu2FqD3i6BuO1gC8f2lOtnkVUPqkYrLfgUpDlX7kxaK8m9YOZ0yGubvl2x6IlEnre
	 2/sExzSlKJfj/A6fkA3R467j+sR+pxlZdrSPCHExELAyrZvuGUuF6Eirjy40ddABHbnI/
	 8TReL/TXjI5UivcSZGRheH2fcEn46rvPbS53eVENcJpvEvy/SQ80llaE7G7oM/WHKiOAD
	 41UJu/6UCeIcqdaUVdxto/Qbi3AwLuMytc3w3HuDdSVL4bq/i5F9qcwtr2j2cGIFG8Nmq
	 8WjMSAsV8W+BThkYlDfjgR53ymKIk9SZaVlfg4JykiKi3Cdx+zZhS9vm+Seb6kRHD7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743972;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vlNzRfXVO86TJa8TuUGFOVeHTIgXnEeicbh6+AzrjY0=;
	b=v66Yxe7ItB9l/x/vKYrcjfEIfqwxyTUjSYABwyM1RWr/oEBtoFz53fY2CoQEYlzxMAiD
	 /xRdIqO2LgonlkH7FYeDqQNKeYLy2RbkCS+yZwZqEboS/godnJgPLzPmKG0w2ueZZ/Edb
	 RoqMOBsKUck2jxy/0O8tes41XZy/uN5gTZy6vorkru5wORwEFtx6wu16HrxNaylQJxekt
	 uqpgI1CEzAezcIGTkyM/ne9aR8UUMWOJPTGEIQ4oRKuHa4R1X8oyH33O3sCM/E21QU67/
	 C0LxAzUaX0TAykWKazGZDApQIViuiuFVwE5naJbZitwdgnp6EEhClxCVpBT8Fxket0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9gawVCJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16913606A333;
	Tue,  8 Dec 2026 15:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9gawVCJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDED51F00A13;
	Tue,  8 Dec 2026 15:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743971;
	bh=vlNzRfXVO86TJa8TuUGFOVeHTIgXnEeicbh6+AzrjY0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=n9gawVCJApQDevIoTxLTTb/+R9quzXSd143eEBLlvgGi7YiUuBCBJvDADul6l1XmT
	 Oy2r+rgxjK6uOahZXFZd2IGtHK88zoqVFS8MSR/nCRzl/P2RBnNiMZPbHRoL1TXWzH
	 ilctJD5ldQ2kKKjb+zDLymwd1W6nGHtx3vOFFSczso3aQom7HDR0vthpBGAL2o08gE
	 5vaJrVe65mM1Yi8EkAp4d5ibxk01awkQ3KuXlY2mCQZKGVIfrqywuQRI7ALKiQMaDc
	 B2pP0uaOqVr4YzzGvBKbpViHuIQkxdMeX0NW9lURAxXt66CBM9E3wmeGGTgxS7EpBq
	 c35CQH0ONLYfg==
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
Subject: Re: [PATCH 1/2] ASoC: codecs: inno_rk3036: Use
 devm_clk_get_enabled()
From: Mark Brown <broonie@kernel.org>
To: phucduc.bui@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261208111514.59108-2-phucduc.bui@gmail.com>
References: <20261208111514.59108-1-phucduc.bui@gmail.com>
 <20261208111514.59108-2-phucduc.bui@gmail.com>
Date: Tue, 08 Dec 2026 15:32:47 +0000
Message-Id: <179674396734.6344.16525904046712316523.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=466; i=broonie@kernel.org;
 h=from:subject:message-id; bh=7ylQ7LksD4lmKhNrJGkkR9swLRQTG+axMshW3nYZRWI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIllBUuv3wm6qjTzZyYdF0263q5Fpslj2BOtp74j6PnG
 7PVQ+U6SlkYxLgYZMUUWeKyuF/Wl7xew3dwYRvMHFYmkCEMXJwCMJGVeYwM13xu655h4Xrtdeqx
 2d/k4+qdmqcLdW/c4vpfc63l/NTfSxn+xxxNdnjxYv3sg0wnnNVf+B2vSX1hkvBV4Zm994RbyyZ
 O5wcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The clock is only enabled once during probe and remains
> enabled until the device is removed. Use devm_clk_get_enabled()
> to simplify clock management and remove the remove callback.

> +	priv->pclk = devm_clk_get_enabled(&pdev->dev, "acodec_pclk");

>  	dev_set_drvdata(&pdev->dev, priv);

We don't need to store the clock any more, and that's the only thing in
the driver data so we could get rid of that too.

-- 
Mark Brown <broonie@kernel.org>
