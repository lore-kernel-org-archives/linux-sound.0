Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798381113;
	b=lfhlai+XolzcvKRiQ4E86ub/PXqLnsHm0O5oQ38tnKgvQgBQWs4vJR+vifYiP3opsgK4
	 KLo0xrJjN5qpY79dP+dEiIGCIQSJIW9lB5HtzO4xFXi6he/dhZ3Nbt8fZQbhKx12imC4h
	 m0OhfoYLfUbnX2aTxFHFWEceztO6/n0AiZFT0QW3PjD0zD1clJOtIgcImCzbQoVHW+5V+
	 tE4HgiNzpliChD5cRfcWlCGgN3EjLN+rHJhSVmknmH7lxz0PDPOixOuTeSKDzNtldIQgF
	 SB9RioIPsHWXKJ8l1+zVrLZ1/E1oRKI2SXXA4rUFkJ7syAdHWqfv1Vi/s3wQzwlPcfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798381113;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=9fYqv1wSbuI3eg+1kZ077YCBVl3qX75s1EQKAr2pjA0=;
	b=y0cK8ZniiNv3lWJ5FAfHR+02CX3yxqcScZS4H5X/tKUqHGVSpYmu2Qd/V/F+3Lk7Nr/o
	 ClcK6yFAutaSvMAjjLXSWXpAIBxW9xYJ/gAAYbsIBn6bX68axwqTij0/JqY5RtCJmsnGM
	 6mCbfQz46YWCtYx2mgtOOznoduXQz49PvixgbPB9jFLjb075xghxWPCAieGVyqvzBboy2
	 8uCYvrADsbcCqomYgrrmRu1qxeG1Mbom7FOY+wZZm8RkYri4IHUof9tqhKFTuW0qArzDK
	 qcvT8LN0sxpl5pVDQQFp4y7HqGq/mWsxhlc/WpYrJDbnn3KNygFXCSzNBY3ZZgXeapA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xM3M0Aip;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FDD606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 14:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63FDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xM3M0Aip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=9fYqv1wSbuI3eg+1kZ077YCBVl3qX75s1EQKAr2pjA0=; b=xM3M0AipqkniCpeB6LS77yLJt2
	IuLpC5ObMCUk8h7PUTuAKdc1hcnc/axMIHNMOHFICopkpwNKgCLfKFMUNm3mwdWhweYYLhEaTf0BA
	WwO7caKoIx/1rmKLClUKEJdRxmP4Ky6OQjDfUFAfLXwQMDqnmR/qyShVDT8W5t4KA7N/Fwq5aNg5L
	pjQuizgfh+3JVbD9QwNCWuOH9KA6E5ifjcfAd7K/MfkIx0JGbtH85+4vck9jgmMyGfXuumUoXM2MO
	FjLHdF7wkEui2NXAeImtkug6BJ2TfXlYAkLHnV5+6xQ1oylhQaJPhr/S5bt4zp6wM5LXQE6H9tpxN
	X2DsyNnQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Mark Brown <broonie@kernel.org>, linux-rockchip@lists.infradead.org,
 phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Sugar Zhang <sugar.zhang@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 cassiogabrielcontato@gmail.com, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bui duc phuc <phucduc.bui@gmail.com>
Subject:
 Re: [PATCH v2 1/3] ASoC: rockchip: rockchip_i2s: Restore regcache cache-only
 mode on sync failure
Date: Sun, 27 Dec 2026 15:18:17 +0100
Message-ID: <F9tUe_UBTYuvqZyeu4I4tA@sntech.de>
In-Reply-To: <20261223125105.4862-2-phucduc.bui@gmail.com>
References:
 <20261223125105.4862-1-phucduc.bui@gmail.com>
 <20261223125105.4862-2-phucduc.bui@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Mittwoch, 23. Dezember 2026, 13:51:03 Mitteleurop=C3=A4ische Normalzeit =
schrieb phucduc.bui@gmail.com:
> From: bui duc phuc <phucduc.bui@gmail.com>
>=20
> If regcache_sync() fails during runtime resume, the driver disables mclk
> and returns an error. However, regmap cache-only mode is not re-enabled.
>=20
> Re-enable cache-only mode in the error path so subsequent register
> accesses use the cache instead of accessing hardware while mclk are
> disabled.
>=20
> Fixes: f0447f6cbb20 ("ASoC: rockchip: i2s: restore register during runtim=
e_suspend/resume cycle")
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>



