Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797054791;
	b=L1FFTZy3zZlupTq6rjRdD5zHuwhofFvg/XUYHL9V7zAwSwqtzUG9ZQWyx2xXI/39DRi+
	 LRUs1KuxVjq4EvzF2C2HgOt1+OH0KOQZafm4gWKbblkcBcWzAXNMz3l3iXocb0o9+Agid
	 ig6oiobqgHcMt3my8wBsRZnFjibD/ADBC3GILJ4vy3iH5wmHuvhJl2DnHewWumBkYXLh6
	 xmJwlcb/TDuUkkoBqJ3P8zuJaM+W/TE3BmpatAkiuPPaYO3P4mE9jSnX7fWhFudBLYfAY
	 kJG1q3Nk0JWVw0yUmKbr9X0N6zjSdKPDj2qGXjGyZNKQvBF1dYxFgApCmLRo181dVCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797054791;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kRDyb6ufb/Z3Itwz0m4s/w69oQywAauKmNgx6Vsh9UM=;
	b=lsT9Wa+0YcpUADUm/js5KRbKkFfhPjw+OK+t6rm48fqfetdglQFAh5mkPvLauvU5tOrb
	 FrI9faDqGAhQ+XyVQL8DmgELLOatsMjNPASfQEB2ocKsEMJWPebRxclnTBjLx5GMLLjaU
	 SRmYJfUv9aew60NAK7t6RA/ht3S1fOZeJW1F7QAqgrDtwfFpDvJ3J5r9BaLFuZoGW1Dh+
	 5REyQfFftDgwmqoy1jXZiixya9sC1uor1xBvTTy7xLh8ZKo520aoouz7FmlkVF5Cf9ojb
	 TOB98tQXfBLi7chEsp0ObqU4TUbVo4lOwItpHU0M4WiBY6bF2xAeWSxmAseNEVMv1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AerOFC2m;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836D3606A31A;
	Sat, 12 Dec 2026 05:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 836D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AerOFC2m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:Content-Type:
	MIME-Version; bh=kRDyb6ufb/Z3Itwz0m4s/w69oQywAauKmNgx6Vsh9UM=;
	b=AerOFC2mtuAvw/Y5Qd3pakMEnxLlUm23I6zLAyD5axkQ/mET0cVGNYRbXSI0RD
	arxntG0AjPUVUdLjDuL1w5qeuHtnte20RLg6Ckp9dBHy0bllBXHun1hTIa04XXOD
	dMfXipu+Sypj0I7kS2R5RFPaCAXK4S2jsUAbBEhGtZUOc=
Received: from arm-ubuntu2604-20260523.apptest.webapptest.oraclevcn.com (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3jyb_4Bxrv_x_OQ--.61141S2;
	Sat, 12 Dec 2026 13:52:03 +0800 (CST)
From: Yan Junzhe <yan_kernel@163.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Jizhou Tong <fqwqf@fqwqf.xyz>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd-common: skip the IRQ status read
 without a regmap
Date: Sat, 12 Dec 2026 13:51:58 +0800
Message-Id: <179705471883.218501.173821693514611031@163.com>
In-Reply-To: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
References: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3jyb_4Bxrv_x_OQ--.61141S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUTiiSUUUUU
X-CM-SenderInfo: 51dqsyphuqvzi6rwjhhfrp/xtbC-ARbfWsc4QQRyQAA3U

Hi,

Please disregard this patch.  The RX interrupt path is not reachable on
the hardware I have, so I cannot provide a reproducer or test it, and
this version also skips the RX status recheck loop.

I will follow up with a corrected version if I can get access to a
WCD938x board with a headset jack.

Sorry for the noise.

Thanks,
Yan

